'use strict';

var streamDeck = require('@elgato/streamdeck');

function _interopDefault (e) { return e && e.__esModule ? e : { default: e }; }

var streamDeck__default = /*#__PURE__*/_interopDefault(streamDeck);

function _ts_decorate(decorators, target, key, desc) {
    var c = arguments.length, r = c < 3 ? target : desc === null ? desc = Object.getOwnPropertyDescriptor(target, key) : desc, d;
    if (typeof Reflect === "object" && typeof Reflect.decorate === "function") r = Reflect.decorate(decorators, target, key, desc);
    else for(var i = decorators.length - 1; i >= 0; i--)if (d = decorators[i]) r = (c < 3 ? d(r) : c > 3 ? d(target, key, r) : d(target, key)) || r;
    return c > 3 && r && Object.defineProperty(target, key, r), r;
}
class Counter extends streamDeck.SingletonAction {
    /**
   * Called when the action appears on the Stream Deck
   */ async onWillAppear(ev) {
        const count = ev.payload.settings?.count ?? 0;
        await ev.action.setTitle(`${count}`);
    }
    /**
   * Called when the key is pressed
   */ async onKeyDown(ev) {
        const { settings } = ev.payload;
        const count = (settings?.count ?? 0) + 1;
        // Update settings with new count
        await ev.action.setSettings({
            count
        });
        // Update the title to show the count
        await ev.action.setTitle(`${count}`);
    }
}
Counter = _ts_decorate([
    streamDeck.action({
        UUID: "com.example.my-plugin.counter"
    })
], Counter);

// Set the log level
streamDeck__default.default.logger.setLevel(streamDeck.LogLevel.DEBUG);
// Register the action(s)
streamDeck__default.default.actions.registerAction(new Counter());
// Connect to Stream Deck
streamDeck__default.default.connect();
