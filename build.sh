#!/usr/bin/env bash

cmake -S . -B build-test \
    -DCMAKE_BUILD_TYPE=Debug \
    -DCMAKE_INSTALL_PREFIX=/usr/local \
    -DNO_XWAYLAND=true \
    -DNO_HYPRPM=true \
    -DPython3_EXECUTABLE=/usr/bin/python3

cmake --build build-test -j$(nproc)

#./build-test/hyprtester/hyprtester -c hyprtester/test.lua -b build-test/Hyprland     -p hyprtester/plugin/hyprtestplugin.so     floatWindowAfterFullscreenStaysFocusable     floatWindowBeforeFullscreenStaysFocusable     nonFullscreenFloatingHitsBeforeFullscreenFloating     unfloatedWindowGoesBackBelowFullscreen     borderGrabBandDoesNotStealOverlappingWindowHit     scrollFloatingStaysAllowedOverDefaultHandledFloatingFullscreen

