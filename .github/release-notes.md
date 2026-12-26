Game Boy and Game Boy Color cores 1.4.2: budude2's 1.4.0 with Analogizer support.

* CRT output: the picture no longer shakes for a few seconds after a scene change or a change of size. The lock to the game is now made by adding or removing whole lines in the vertical blanking, without moving the line frequency, and it is faster.

**This fix has been tested in simulation only, not yet on a CRT.**

No game cartridge support: remove any cartridge before using these cores. Setup: see Analogizer.md.
