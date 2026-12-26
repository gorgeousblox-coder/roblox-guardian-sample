# roblox-guardian-sample

**Deliberately vulnerable** Roblox Luau project (Rojo layout) used to demo
Roblox Release Guardian. It contains intentional mistakes: unvalidated
RemoteEvent arguments, DataStore calls without pcall, an infinite loop,
require-by-asset-id, a fake hard-coded webhook, and client/server mix-ups.

Do not copy this code into a real game.
