import Toybox.Lang;
import Toybox.WatchUi;

class FaceCustomizationMenu extends WatchUi.Menu2 {
    private var _layoutItem as WatchUi.MenuItem;
    private var _accentItem as WatchUi.MenuItem;
    private var _gaugeItem as WatchUi.MenuItem;
    private var _sportItems as Array<WatchUi.MenuItem> = [];

    function initialize() {
        Menu2.initialize({:title => "Customize"});
        _layoutItem = new WatchUi.MenuItem("Layout", null, FaceLayouts.KEY, null);
        _accentItem = new WatchUi.MenuItem("Accent Color", null, FaceColors.ACCENT, null);
        _gaugeItem = new WatchUi.MenuItem("Gauge Color", null, FaceColors.RING, null);
        addItem(_layoutItem);
        addItem(_accentItem);
        addItem(_gaugeItem);
        for (var rank = 0; rank < SportOrder.RANKS.size(); rank++) {
            var item = new WatchUi.MenuItem(SportOrder.RANKS[rank] + " Sport", null, rank, null);
            _sportItems.add(item);
            addItem(item);
        }
        refreshLabels();
    }

    function refreshLabels() as Void {
        var layout = FaceLayouts.selected();
        var order = SportOrder.selected();
        _layoutItem.setSubLabel(FaceLayouts.NAMES[layout]);
        _accentItem.setSubLabel(FaceColors.PALETTE[FaceColors.selectedIndex(FaceColors.ACCENT, layout)][0]);
        _gaugeItem.setSubLabel(FaceColors.PALETTE[FaceColors.selectedIndex(FaceColors.RING, layout)][0]);
        for (var rank = 0; rank < _sportItems.size(); rank++) {
            _sportItems[rank].setSubLabel(SportOrder.NAMES[order[rank]]);
        }
    }
}

class FaceCustomizationDelegate extends WatchUi.Menu2InputDelegate {
    private var _menu as FaceCustomizationMenu;

    function initialize(menu as FaceCustomizationMenu) {
        Menu2InputDelegate.initialize();
        _menu = menu;
    }

    function onSelect(item as WatchUi.MenuItem) as Void {
        var preview = new FaceOptionPreview(item.getLabel() as String, item.getId() as String or Number);
        WatchUi.pushView(preview, new FaceOptionDelegate(preview, _menu), WatchUi.SLIDE_IMMEDIATE);
    }
}
