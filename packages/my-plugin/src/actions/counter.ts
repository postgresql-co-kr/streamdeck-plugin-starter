import {
  action,
  KeyDownEvent,
  SingletonAction,
  WillAppearEvent,
} from "@elgato/streamdeck";

/**
 * Example Counter Action
 * Demonstrates basic Stream Deck plugin patterns
 */
@action({ UUID: "com.example.my-plugin.counter" })
export class Counter extends SingletonAction<CounterSettings> {
  /**
   * Called when the action appears on the Stream Deck
   */
  override async onWillAppear(
    ev: WillAppearEvent<CounterSettings>
  ): Promise<void> {
    const count = ev.payload.settings?.count ?? 0;
    await ev.action.setTitle(`${count}`);
  }

  /**
   * Called when the key is pressed
   */
  override async onKeyDown(ev: KeyDownEvent<CounterSettings>): Promise<void> {
    const { settings } = ev.payload;
    const count = (settings?.count ?? 0) + 1;

    // Update settings with new count
    await ev.action.setSettings({ count });
    
    // Update the title to show the count
    await ev.action.setTitle(`${count}`);
  }
}

/**
 * Settings for the Counter action
 */
type CounterSettings = {
  count?: number;
};
