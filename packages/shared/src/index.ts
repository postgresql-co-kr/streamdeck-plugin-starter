/**
 * Shared utilities and types for Stream Deck plugins
 */

// Re-export Stream Deck SDK types for convenience
export type {
  Action,
  KeyDownEvent,
  WillAppearEvent,
  WillDisappearEvent,
  SendToPluginEvent,
} from "@elgato/streamdeck";

// Example shared utility
export function formatTimestamp(date: Date = new Date()): string {
  return date.toISOString().split("T")[0];
}

// Example shared type
export interface PluginSettings {
  // Add your shared settings here
}
