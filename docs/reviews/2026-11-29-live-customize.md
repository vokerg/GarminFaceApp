# Live customization on fēnix 7X

Opening a setting directly from Customize and keeping the face visible lets the user judge each choice before saving. Customize uses the Connect IQ menu with six entries. The editor draws the same face as normal use, with the proposed layout, color, or sport swap, then scales it to leave room for the setting name and controls. UP and DOWN cycle through choices. START saves, and BACK discards the current edit. Only saving a changed value writes to storage, so confirming an untouched default color keeps that color tied to its layout.

## Simulator review

Connect IQ SDK 9.3.0, fēnix 7X device definition, simulated API 5.2.0 and native 280×280 captures. DEMO identifies the populated fixture.

- Scrolled all six entries and opened each editor directly. [Top of Customize](customize/menu-top.png) · [Gauge and sport entries](customize/menu-primary.png) · [Last two sport slots](customize/menu-sports.png)
- Cycled all nine layouts and wrapped in both directions. [Ember](customize/layout-ember.png) · [Field Compass](customize/layout-field-compass.png) · [Split Clock](customize/layout-split-clock.png) · [Training Ledger](customize/layout-training-ledger.png) · [Signal Bars](customize/layout-signal-bars.png) · [Metric Grid](customize/layout-metric-grid.png) · [Type Study](customize/layout-type-study.png) · [Track Ring](customize/layout-track-ring.png) · [Quadrant Clock](customize/layout-quadrant-clock.png)
- Changed the accent from Violet to Cyan while the Gold gauges stayed visible. Previewed Orange gauges and pressed BACK. Customize still showed Gold. [Violet accent](customize/accent-before.png) · [Cyan accent](customize/accent-after.png) · [Gold gauges](customize/gauge-before.png) · [Orange gauges](customize/gauge-after.png) · [After cancelling](customize/menu-gauge-cancelled.png)
- Edited each sport rank. Both affected sports moved together in the preview. Cancelled a secondary edit and confirmed that the prior order was retained. Saved a tertiary edit and checked the resulting face. [Primary](customize/rank-primary.png) · [Saved primary](customize/menu-primary-saved.png) · [Secondary](customize/rank-secondary.png) · [Tertiary](customize/rank-tertiary.png) · [Saved face](customize/face-saved.png)
- Relaunched after saving Quadrant Clock, Violet, and an edited sport order. The menu and face still showed the saved choices. [Menu after relaunch](customize/menu-relaunch.png) · [Face after relaunch](customize/relaunch.png)

- Inspected long values at 23:59, missing fields at 5% battery, and the regular face at midnight with zero totals. The live build also rendered and accepted input in the preview editor. Live simulator data shows through with no DEMO label. [Long values](customize/extreme.png) · [Wrap to Quadrant Clock](customize/extreme-wrap.png) · [Missing metrics](customize/missing.png) · [Midnight face](customize/midnight-face.png) · [Live build](customize/live.png)

The first scaled render fragmented some thin arcs, and the Track Ring DEMO label touched the option name. Bilinear scaling improved continuity in the simulator. Reducing the preview from 73% to 71% and lowering the option name gave Track Ring room at the bottom. The final editor keeps the entire face in view, including the bezel, with smaller type and thinner strokes than normal display size.

Live and fixture builds succeeded, and all five existing simulator tests passed. Physical watch verification remains open.
