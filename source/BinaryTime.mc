using Toybox.Graphics;
using Toybox.Time;
using Toybox.Time.Gregorian;

import Toybox.Lang;



class BinaryTime {

    private static const BIT_TO_GAP_RATIO = 3;
    private static const BITS_PER_ROW = 4;
    private static const BITS_PER_COLUMN = 4;
    private static const BOX_WIDTH_FRACTION = 0.6;
    private static const BOX_HEIGHT_FRACTION = BOX_WIDTH_FRACTION;

    private static const OUTLINE_COLOR = Graphics.COLOR_TRANSPARENT;

    private static const HOUR_ON_COLOR = Graphics.COLOR_LT_GRAY;
    private static const HOUR_OFF_COLOR = Graphics.COLOR_DK_GRAY;
    private static const HOUR_OUTLINE_COLOR = OUTLINE_COLOR;

    private static const MINUTE_ON_COLOR = 0xFF0000; // red
    private static const MINUTE_OFF_COLOR = 0x660000; // dark red
    private static const MINUTE_OUTLINE_COLOR = OUTLINE_COLOR;

    // private static const MINUTE_ON_COLOR = 0xFF8000;
    // private static const MINUTE_OFF_COLOR = 0x663300;
    // private static const MINUTE_OUTLINE_COLOR = OUTLINE_COLOR;

    private static const SECOND_ON_COLOR = Graphics.COLOR_LT_GRAY;
    private static const SECOND_OFF_COLOR = Graphics.COLOR_DK_GRAY;
    private static const SECOND_OUTLINE_COLOR = OUTLINE_COLOR;

    private static const BIT_OUTLINE_THICKNESS_RATIO = 0.1;


    private var _time = Gregorian.info(Time.now(), Time.FORMAT_SHORT);

    private var _bitsPerRow = BITS_PER_ROW;
    private var _bitsPerColumn = BITS_PER_COLUMN;
    private var _bitToGapRatio = BIT_TO_GAP_RATIO;
    private var _boxWidthFraction = BOX_WIDTH_FRACTION;
    private var _boxHeightFraction = BOX_HEIGHT_FRACTION;

    private var _width;
    private var _height;
    private var _boxWidth;
    private var _boxHeight;
    private var _gapWidth;
    private var _gapHeight;
    private var _bitWidth;
    private var _bitHeight;
    private var _boxLeft;
    private var _boxTop;
    
    private var _hourOnColor = HOUR_ON_COLOR;
    private var _hourOffColor = HOUR_OFF_COLOR;
    private var _hourOutlineColor = HOUR_OUTLINE_COLOR;

    private var _minuteOnColor = MINUTE_ON_COLOR;
    private var _minuteOffColor = MINUTE_OFF_COLOR;
    private var _minuteOutlineColor = MINUTE_OUTLINE_COLOR;

    private var _secondOnColor = SECOND_ON_COLOR;
    private var _secondOffColor = SECOND_OFF_COLOR;
    private var _secondOutlineColor = SECOND_OUTLINE_COLOR;

    private var _bitOutlineThicknessRatio = BIT_OUTLINE_THICKNESS_RATIO;


    function initialize() {

        var settings = System.getDeviceSettings();
        _width = settings.screenWidth;
        _height = settings.screenHeight;
        _boxWidth = (_boxWidthFraction * _width).toNumber();
        _boxHeight = (_boxHeightFraction * _height).toNumber();

        var gapsPerRow = (_bitsPerRow * _bitToGapRatio) + (_bitsPerRow - 1);
        var gapsPerColumn = (_bitsPerColumn * _bitToGapRatio) + (_bitsPerColumn - 1);

        _gapWidth = _boxWidth / gapsPerRow;
        _gapHeight = _boxHeight / gapsPerColumn;

        _bitWidth = _gapWidth * _bitToGapRatio;
        _bitHeight = _gapHeight * _bitToGapRatio;
        
        _boxLeft = (_width - _boxWidth) / 2;
        _boxTop = (_height - _boxHeight) / 2;

    }

    function forTime(time as Gregorian.Info or Time.Moment) as BinaryTime {
        _time = (time instanceof Time.Moment) ? 
                Gregorian.info(time, Time.FORMAT_SHORT) : 
                time;
        _time.hour %= 12;
        if (_time.hour == 0) {
            _time.hour = 12;
        }
        return self; 
    }

    function draw(dc as Graphics.Dc) as BinaryTime {

        _drawHours(dc);
        _drawMinutes(dc);
        _drawSeconds(dc);

        return self;

    }

    private function _drawHours(dc as Graphics.Dc) as BinaryTime {
        return _drawBits(dc, _time.hour, 0, 4, _hourOnColor, _hourOffColor, _hourOutlineColor);
    }

    private function _drawMinutes(dc as Graphics.Dc) as BinaryTime {
        return _drawBits(dc, _time.min, 4, 10, _minuteOnColor, _minuteOffColor, _minuteOutlineColor);   
    }

    private function _drawSeconds(dc as Graphics.Dc) as BinaryTime {
        return _drawBits(dc, _time.sec, 10, 16, _secondOnColor, _secondOffColor, _secondOutlineColor);
    }

    private function _drawBits(dc as Graphics.Dc, 
                               time as Number,
                               startIndex as Number, 
                               endIndex as Number, 
                               onColor as Graphics.ColorType, 
                               offColor as Graphics.ColorType, 
                               outlineColor as Graphics.ColorType) as BinaryTime {

        for (var i = startIndex; i < endIndex; ++i) {
            var position = _indexToPosition(i);
            var x = _boxLeft + (position[:x] * (_bitWidth + _gapWidth));
            var y = _boxTop + (position[:y] * (_bitHeight + _gapHeight));
            var bit = _bitAt(time, endIndex - i - 1);
            _drawBit(dc, x, y, bit, onColor, offColor, outlineColor);
        }

        return self;

    }

    private function _drawBit(dc as Graphics.Dc, 
                              x as Number, 
                              y as Number, 
                              status as Boolean, 
                              onColor as Graphics.ColorType,
                              offColor as Graphics.ColorType,
                              outlineColor as Graphics.ColorType) as BinaryTime {
        
        var outline = (_bitWidth < _bitHeight ? _bitWidth : _bitHeight) * _bitOutlineThicknessRatio;
        var radius = outline * 2;

        if (status) {
            dc.setColor(onColor, Graphics.COLOR_TRANSPARENT);
        } else {
            dc.setColor(offColor, Graphics.COLOR_TRANSPARENT);
        }
        dc.fillRoundedRectangle(x, y, _bitWidth, _bitHeight, radius);

        dc.setColor(outlineColor, Graphics.COLOR_TRANSPARENT);
        dc.setPenWidth(outline);
        dc.drawRoundedRectangle(x, y, _bitWidth, _bitHeight, radius);
        dc.setPenWidth(1);

        return self;

    }

    private function _bitAt(number as Number, index as Number) as Boolean {
        return ((number >> index) & 1) == 1;
    }

    private function _indexToPosition(index as Number) as Dictionary<Symbol, Number> {
        var x = index % BITS_PER_ROW;
        var y = index / BITS_PER_COLUMN;
        return {:x => x, :y => y};
    }

}