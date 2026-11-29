import Toybox.Application.Storage;
import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;

class FaceOptionPreview extends WatchUi.View {
    private var _display as FaceDisplay;
    private var _title as String;
    // Numeric IDs identify sport ranks. String IDs identify the layout and colors.
    private var _setting as String or Number;
    private var _layout as Number;
    private var _order as Array<Number>;
    private var _choices as Array<String>;
    private var _initial as Number;
    private var _choice as Number;
    private var _buffer as Graphics.BufferedBitmap;
    private var _transform as Graphics.AffineTransform;

    function initialize(title as String, setting as String or Number) {
        View.initialize();
        _title = title;
        _setting = setting;
        _layout = FaceLayouts.selected();
        _order = SportOrder.selected();
        if (setting instanceof Number) {
            _choices = SportOrder.NAMES;
            _initial = _order[setting];
        } else if (setting.equals(FaceLayouts.KEY)) {
            _choices = FaceLayouts.NAMES;
            _initial = _layout;
        } else {
            _choices = [];
            for (var i = 0; i < FaceColors.PALETTE.size(); i++) {
                _choices.add(FaceColors.PALETTE[i][0]);
            }
            _initial = FaceColors.selectedIndex(setting, _layout);
        }
        _choice = _initial;
        _display = new FaceDisplay();
        _buffer = Graphics.createBufferedBitmap({:width => 280, :height => 280}).get() as Graphics.BufferedBitmap;
        _transform = new Graphics.AffineTransform();
        _transform.scale(0.71, 0.71);
    }

    function onUpdate(dc as Dc) as Void {
        var layout = _setting.equals(FaceLayouts.KEY) ? _choice : _layout;
        var accent = _setting.equals(FaceColors.ACCENT) ? _choice : FaceColors.selectedIndex(FaceColors.ACCENT, layout);
        var gauge = _setting.equals(FaceColors.RING) ? _choice : FaceColors.selectedIndex(FaceColors.RING, layout);
        var order = _order;
        if (_setting instanceof Number) {
            order = SportOrder.swapped(_order, _setting as Number, _choice);
        }

        _display.draw(_buffer.getDc(), layout, accent, gauge, order);

        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.clear();
        // Leave room for the title and controls outside the face, including bezel data.
        dc.drawBitmap2(41, 32, _buffer, {
            :transform => _transform, :filterMode => Graphics.FILTER_MODE_BILINEAR
        });
        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
        var center = Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER;
        dc.drawText(140, 24, Graphics.FONT_XTINY, _title, center);
        dc.drawText(140, 260, Graphics.FONT_XTINY, "START Save", center);
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(140, 240, Graphics.FONT_SMALL, _choices[_choice], center);
        dc.drawLine(23, 124, 29, 118);
        dc.drawLine(29, 118, 35, 124);
        dc.drawLine(23, 144, 29, 150);
        dc.drawLine(29, 150, 35, 144);
    }

    function cycle(step as Number) as Void {
        var count = _choices.size();
        _choice = (_choice + step + count) % count;
        WatchUi.requestUpdate();
    }

    function save() as Void {
        if (_choice == _initial) { return; }
        if (_setting instanceof Number) {
            Storage.setValue(SportOrder.KEY, SportOrder.swapped(_order, _setting as Number, _choice));
        } else if (_setting.equals(FaceLayouts.KEY)) {
            Storage.setValue(FaceLayouts.KEY, FaceLayouts.IDS[_choice]);
        } else {
            Storage.setValue(_setting, _choice);
        }
    }
}

class FaceOptionDelegate extends WatchUi.BehaviorDelegate {
    private var _preview as FaceOptionPreview;
    private var _menu as FaceCustomizationMenu;

    function initialize(preview as FaceOptionPreview, menu as FaceCustomizationMenu) {
        BehaviorDelegate.initialize();
        _preview = preview;
        _menu = menu;
    }

    function onPreviousPage() as Boolean {
        _preview.cycle(-1);
        return true;
    }

    function onNextPage() as Boolean {
        _preview.cycle(1);
        return true;
    }

    function onSelect() as Boolean {
        _preview.save();
        _menu.refreshLabels();
        WatchUi.popView(WatchUi.SLIDE_IMMEDIATE);
        return true;
    }

    function onBack() as Boolean {
        WatchUi.popView(WatchUi.SLIDE_IMMEDIATE);
        return true;
    }
}
