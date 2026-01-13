# Garmin Binary Time

A minimalist, elegant, nerdy, Garmin Connect IQ watch face that displays the current time as a series of filled or empty squares, representing binary digits.

![Binary Time Time](resources/graphics/BinaryTimeHero-small.png)

Available from [Garmin Connect IQ Developer portal](https://apps.garmin.com/apps/0b7eb912-c415-4534-ba48-0f0fb1b5ca5e) or through the Connect IQ mobile app.

> **Note**  
> Binary Time is part of a [collection of unconventional Garmin watch faces](https://github.com/wkusnierczyk/garmin-watch-faces). It has been developed for fun, as a proof of concept, and as a learning experience.
> It is shared _as is_ as an open source project, with no commitment to long term maintenance and further feature development.
>
> Please use [issues](https://github.com/wkusnierczyk/garmin-binary-time/issues) to provide bug reports or feature requests.  
> Please use [discussions](https://github.com/wkusnierczyk/garmin-binary-time/discussions) for any other comments.
>
> All feedback is wholeheartedly welcome.

## Contents

* [Binary Time time](#binary-time)
* [Features](#features)
* [Fonts](#fonts)
* [Build, test, deploy](#build-test-deploy)

## Binary Time

Binary Time displays time as a grid of squares. Each square represents a binary digit, with brighter color for 1 and darker color for 0.
The squares are organized as follows:

* Hours: first row.
* Minutes: entire second row and half of third row.
* Seconds: half of third row and entire fourth row.

Most significant digits are on the left.

## Features

The Binary Time watch face supports the following features:

|Screenshot|Description|
|-|:-|
|![](resources/graphics/BinaryTime1_resized.png)|**Binary time**<br/> Time displayed as squares representing binary digits. Minutes highlighted in a different color.|
|![](resources/graphics/BinaryTime2_resized.png)|**Outline**<br/> Squares displayed with an outline. A customize menu setting allows the user to toggle the outline on an off.<br/> _This feature is not available in the basic version._|
|![](resources/graphics/BinaryTime3_resized.png)|**Color themes**<br/> Squqres displayed in a variety of colors, including the on (digit 1), off (digit 0) and outline color. A customize menu setting allows the user to choose from a variety of predefined themes. <br/> _This feature is not available in the basic version._|


## Fonts

The Binary Time watch does not use any fonts.

## Build, test, deploy

To modify and build the sources, you need to have installed:

* [Visual Studio Code](https://code.visualstudio.com/) with [Monkey C extension](https://developer.garmin.com/connect-iq/reference-guides/visual-studio-code-extension/).
* [Garmin Connect IQ SDK](https://developer.garmin.com/connect-iq/sdk/).

Consult [Monkey C Visual Studio Code Extension](https://developer.garmin.com/connect-iq/reference-guides/visual-studio-code-extension/) for how to execute commands such as `build` and `test` to the Monkey C runtime.

You can use the included `Makefile` to conveniently trigger some of the actions from the command line.

```bash
# build binaries from sources
make build

# run unit tests -- note: requires the simulator to be running
make test

# run the simulation
make run

# clean up the project directory
make clean
```

To sideload your application to your Garmin watch, see [developer.garmin.com/connect-iq/connect-iq-basics/your-first-app](https://developer.garmin.com/connect-iq/connect-iq-basics/your-first-app/).
