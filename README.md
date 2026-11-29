# ExponentialOverheat.lua
This script makes each shot add more heat the hotter a weapon already is, so sustained fire overheats it faster and faster.

## Step 1: Component Setup
1. Select the main (root) game object of your weapon in Unity
2. Add a `Scripted Behaviour` component to it
3. Add a `Data Container` component to the same object
4. Set the Source of the Scripted Behaviour to your script file. The file must be named exactly `ExponentialOverheat.lua`
5. Enable `Keep Scripts On Third Person` in the `Weapon` script
6. Enable `Apply Heat` in the `Weapon` script. Its `Heat Gain Per Shot` is the heat a shot adds while the weapon is cold

## Step 2: Data Container Setup
Open your Data Container and add these 2 keys exactly as written:
- `maxHeatGain` — **Float**
  - The heat a single shot adds once the weapon is at `maxHeatThreshold` or hotter (e.g., `0.1`). Heat runs from 0 to 1, and the weapon overheats at 1
- `maxHeatThreshold` — **Float**
  - The heat level, above 0 and up to 1, where shots reach `maxHeatGain` (e.g., `0.5`). Below it, the heat per shot rises evenly from `Heat Gain Per Shot` to `maxHeatGain`

This script needs no Animator setup.
