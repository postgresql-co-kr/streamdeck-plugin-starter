import streamDeck, { LogLevel } from "@elgato/streamdeck";

import { Counter } from "./actions/counter";

// Set the log level
streamDeck.logger.setLevel(LogLevel.DEBUG);

// Register the action(s)
streamDeck.actions.registerAction(new Counter());

// Connect to Stream Deck
streamDeck.connect();
