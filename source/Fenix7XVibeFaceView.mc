import Toybox.Graphics;
import Toybox.WatchUi;

class Fenix7XVibeFaceView extends WatchUi.WatchFace {
    private var _display as FaceDisplay;

    function initialize() {
        WatchFace.initialize();
        _display = new FaceDisplay();
    }

    function onUpdate(dc as Dc) as Void {
        var layout = FaceLayouts.selected();
        _display.draw(dc, layout, FaceColors.selectedIndex(FaceColors.ACCENT, layout),
            FaceColors.selectedIndex(FaceColors.RING, layout), SportOrder.selected());
    }

    function onShow() as Void { _display.invalidate(); }
    function onEnterSleep() as Void { WatchUi.requestUpdate(); }
    function onExitSleep() as Void { WatchUi.requestUpdate(); }
}
