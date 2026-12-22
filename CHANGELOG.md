# Changelog

All notable changes to Enhanced Inventory. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## 0.7.46 - beta

### Fixed

- Antistasi's arms dealer sold nothing into the backpack ("Insufficient cargo space") that would also have fitted into
  the uniform or vest: the room was counted over all worn containers in turn, and the first one took it. The container
  chosen in the shop is asked alone now, the Bazaar's check for uniform, vest and backpack too.
- With Enhanced First Aid Kits or Enhanced Utility Pouches, a kit set to "Use items without unpacking" lends one of
  each of its items to the player while the ACE interaction menu is open and an action of it runs. With the worn
  grids full those items had no cell: after about a second the overflow sweep put up to six of them on the ground,
  and the kit took them for used up and lost them (it fits the report "AFAK keep dropping 5 random items", Dewx; not confirmed as that case). The
  sweep now waits as long as a kit lends its items (`fnc_sweepBusy` reads `efak_core_staged`); what really has no
  cell still goes to another worn container or onto the ground afterwards.

## 0.7.45 - beta

### Changed

- Stacking single items in crates, vehicles and piles on the ground (0.7.44) is now a switch and a size (Mia): "Stack
  single items in crates and vehicles" (`aio_storage_crateStackOn`, on by default) turns it on or off, "Single items
  per tile (0 = unlimited)" (`aio_storage_crateStack`, 0 to 100) says how many share a tile. The default is 0, no
  limit: all magazines of a class with the same rounds lie on one tile, which shows the count alone ("240") instead
  of "240/250". **A crate's only limit is its tiles, not weight - with no limit a crate holds any number of these
  items.** Set a size to cap what a tile, and so a crate, takes. A size of 1 saved by 0.7.44 (its "off") turns the
  new switch off.
- A selection moved together (double click, drag onto a container) now takes part of a stack that no container
  takes whole, as a single tile already did: as many as the first container with room has space for, the rest
  stays, the hint says "1 only in part" and the drop shows amber.
- The mouse wheel on a dragged stack takes larger steps on a large stack (by 1 up to 20, by 5 up to 100, by 25 up to
  500, by 100 above) and goes round at the ends: up from all of it is one, down from one is all of it.

### Fixed

- A stack of hundreds dragged or quick-moved onto worn gear no longer lays out one test tile per item to find
  that it does not fit (the window, and the machine that owns the container), and a whole tile of magazines leaves
  its crate in one step instead of one magazine at a time.
- On a tile one cell wide a count of three or four digits covered the magazine's rounds. They stand above the count
  now, with their capacity where it fits ("30/30" over "1440"); beside a count of one or two digits nothing changes.
- A selection moved together was planned into every container that had room for it, not only the first: a tile could
  be sent to the uniform, the vest and the backpack at once, and the extra moves took another stack of the same
  kind along or failed without a word. One tile is one move now.

## 0.7.44 - beta

### Added

- Magazines and other single items stack in crates, vehicles and piles on the ground (Suße Phoenix, Discord): server
  setting "Stack single items in crates and vehicles" (`aio_storage_crateStack`, 1 to 50, default 10, 1 turns it off;
  setup wizard, General page, Looting and searching). Magazines share a tile only with the same number of rounds - a
  partly used one lies in a tile of its own count, the tile shows how many (bottom right) and their rounds (bottom
  left), nothing is merged or refilled. Weapons, uniforms, vests, backpacks and kits never stack, and nothing new
  stacks in what you wear: a stack taken out lies there one to a tile again, and when not all of them fit, as many as
  fit are moved ("Moved 3 of 10").
- A click on a category beside a loot box now also sorts the box, that category first (Suße Phoenix, Discord), so its
  items are on the first page instead of scattered over all of them. Like the Sort button this rearranges the box for
  everyone looking into it; your own setting "Categories sort to the top" (`aio_gui_groupSort`, on by default) turns it
  back into a plain filter.

### Fixed

- A weapon on the back - the second primary of WebKnight's Two Primary Weapons or KJW's Two Primary Weapons, and KJW's
  second handgun - was missing from the weight (ItsNotHardItsEZ, Discord). With WebKnight's it was never counted; with
  both the number did not move when the weapon went onto the back from the ground or a crate. Weapon, attachments and
  loaded magazines now count, with and without ACE.

## 0.7.43 - beta

### Fixed

- Antistasi's arsenal loaded a saved loadout without what was over the engine's load limit - and still took it from the
  rebels' stock (ItsNotHardItsEZ, Discord). What the engine turns down for its load is now added all the same; what
  the stock does not have is still left out and reported, as before.
- The vanilla arsenal's (and Antistasi's) Save / Load window was hidden behind the panel once the mouse had been over
  the panel, its Save and Delete buttons out of reach (ItsNotHardItsEZ, Discord). While it is open the panel leaves it
  the mouse and the keyboard.
- Dragging from a long arsenal list scrolled far down took the item one row above the one pressed (ItsNotHardItsEZ,
  Discord). The row is now worked out the way the game scrolls its lists.

## 0.7.42 - beta

### Fixed

- Antistasi's arsenal still deleted the kits of Enhanced First Aid Kits (IFAK, AFAK, MFAK, MFAK+, Narcotics box) that
  were over the load limit when it opened (ItsNotHardItsEZ, Discord): the fix of 0.7.41 left kits out on purpose. The
  very kit, with its contents, now goes back as well - only when the soldier no longer carries it anywhere.

## 0.7.41 - beta

### Added

- Server setting "Backpacks in backpacks" (`aio_storage_backpackInBackpack`, off by default; setup wizard, General page,
  Containers): a backpack goes into a backpack when it fits the cells - a static weapon's or a drone's bag, a spare
  one, a full one too, which keeps what it holds (it takes its own cells, what it holds takes none of the outer
  one's). A backpack still never goes into itself or into a bag lying in it. Off, as before and as in the game's own
  inventory.

### Changed

- A setup (rules text) may now be up to 1 000 000 characters and 20 000 statements long (was 262 144 and 5 000), for
  servers that give every magazine and round its own rule. The wizard's text boxes take 4 194 304 characters, so a
  text that is too long still arrives whole. Reading scales with the length: a setup four times as long takes about
  four times as long to open, apply and save in the wizard.

### Fixed

- Antistasi's arsenal (JNA) deleted what the soldier carried beyond the engine's load limit of his uniform, vest or
  backpack as it opened (ItsNotHardItsEZ, Discord): opening rebuilds the three containers up to that limit. What was
  turned down is now put back once JNA is open (`aio_compat_antistasi_arsenal_fnc_keepLoad`); magazines came through
  before as well.
- Swapping your own vest, uniform or backpack with a body's made you search your own old one again on the body
  (Cplhardcore, Steam): what the player takes off stays known to him wherever it lands.
- A player who died in a vehicle got a script error in `fnc_soldierLoad` (`setUnitTrait ["loadCoef", NaN]`): the
  engine gives a dead body's load trait as NaN. Dead units are left alone now, and a trait, note or ACE virtual load
  that is no finite number is never written back.

## 0.7.40 - beta

### Changed

- The setup wizard with a large setup: it reads each rules text once while it is open instead of again for every
  page, change and save, and the list of changes shows the first 100 in words and counts the rest. Measured at 250 000
  characters (3 116 rules): opening 4.5 s to 1.8 s, Replace 4.5 s to 2.3 s, Save 3.6 s to 1.4 s, Undo 3.8 s to 1.0 s,
  the General page 1.9 s to 0.5 s. The Containers page still takes about a second at that size: the items' rules are
  asked one by one.

### Fixed

- A setup (rules text) longer than 20 000 characters could not be brought in or taken out: Import cut what was pasted
  at 20 000 characters, mid-statement, and Export's Copy copied only the first 20 000. Since 0.6.1 a setup may have up
  to 262 144 characters; the wizard's text boxes now take that whole (and more, so a text that is too long still gets
  the "too long" note instead of being cut), Copy copies the whole text, and the class list import gets the same room.
- Import's Add and Replace raised a script error (`_values` undefined) whenever the pasted text held no server
  settings; the import itself still went through.

## 0.7.39 - beta

### Added

- Server setting "AI keeps what does not fit" (`aio_storage_aiKeepSurplus`, on): an AI's items that fit no cell go to
  another of its containers, both ways, else stay in its inventory as surplus - never dropped or removed. ACE Arsenal on
  an AI no longer takes adds back, stages the surplus or removes it on closing, so custom AI loadouts (a machine gunner
  with belts in the backpack) stay as they were built.
- Server setting "AI ignores locked containers" (`aio_storage_aiIgnoresUse`, on): AI uses everything it carries,
  whatever the "Use items from ..." settings say. Off, what those settings close to an AI is kept out of its cargo, as
  Strict mode does for players, so it cannot use it.
- Antistasi Ultimate, covered as a whole (`compat_antistasi`):
  - Money taken through the window turns into funds, as Antistasi does on the engine's Take; the funds show on the
    window's footer.
  - Looking into a dead body or an enemy ammo box from the window (searching it, taking or putting something) makes
    Antistasi's undercover check, as opening it the vanilla way does.
  - The layout survives Antistasi's save and load (with what Strict mode keeps out of the containers), a HALO jump - the
    backpack comes back as it was, partial magazines and weapons included - and Mag Repack.
  - The trader and the Bazaar count the grid: the Buy button and the server's check know when the gear is full, and the
    Bazaar puts what does not fit beside the player.
  - An engineer's mine sweep never deletes a pile of this mod; a lockpick kit is used from a container the "Use items
    from ..." settings allow first.
- The inspect card of a magazine shows its round: muzzle velocity, damage, splash for an explosive one and penetration
  (Arma's measure in mm RHA at the muzzle); with ACE also bullet weight, ballistic coefficient with its drag model and
  calibre. The velocity is the magazine's - a weapon's barrel (and ACE's barrel length setting) can change it.
- Mike Force (S.O.G. Prairie Fire's game mode, `compat_mikeforce`): eat, drink and take medicine from the window. The
  rows of Mike Force's own item menu (Eat, Drink, Take medicine and whatever else the mission gives an item) are in the
  right-click menu of food, drinks and medicine in your uniform, vest and backpack (a double click opens that menu with
  the "Double click" setting on Menu; by default it stays quick move). What is left of a canteen or a ration goes back
  onto its cell, and these items are not repacked by dragging one onto another, so empty canteens stay. Mike Force's armor bars no longer leave a
  script waiting for the vanilla inventory each time the inventory opens. Outside Mike Force the addon does nothing.
- For other mods: the local event `aio_gui_containerOpened` `[unit, container, root]` when the player looks into someone
  else's container through the window, and `aio_gui_footerInfo`, codes whose text shows on the footer.

### Changed

- Machine gun belts (and GreenMag Rework's belts) take 2x2 instead of 3x2, so they fit the vest pouches again.
- Antistasi Ultimate no longer warns at mission start that this mod is an incompatible extender: the Antistasi addons
  name none of its addons as required any more and do nothing without it.

### Fixed

- Picking something up through ACE or another mod (a placed jammer, a cable, anything a mod hands over with ACE's
  `ace_common_fnc_addToInventory` or the game's `canAdd` / `addItem`) did not arrive in the inventory although the grid had
  room: the game counted the container's weight limit, which the grid does not. New server setting "Cells decide, not
  weight" (`aio_storage_liftLoad`, on): the game's weight limit of every worn uniform, vest and backpack is taken off, so
  the game's own commands work for every mod without a compat. What the grid has no cell for goes to another container
  or onto the ground, as before.
- The same pick-ups with a heavy load (a full backpack): another mod's plain `canAdd` said no once everything carried
  plus the new thing weighed more than the game's 1000 mass for a whole person, whatever the grid had free (EW Drone
  Jammer put its kit at the player's feet). That limit is config (`CfgInventoryGlobalVariable >> maxSoldierLoad`); this
  mod raises it to 100 000. The game's own stamina divides the load by the same number, so the player's `loadCoef` trait
  is raised with it and stamina, the forced walk and ACE's virtual load count exactly as before (measured with and
  without ACE). A trait a mission or another mod sets is kept and scaled. For mission makers: the command `load` now
  returns a hundredth of what it did; `loadAbs` is unchanged.
- ACE Arsenal's and the Virtual Arsenal's load bar of the open container shows the load against the container's own
  limit again.
- S.O.G. Prairie Fire: the Virtual Arsenal's right column was greyed out and took no clicks, the sort box too, and the
  insignia tabs lay over it - in every "vanilla arsenal" setting. The mod's wrapper of the vanilla arsenal ran BI's own
  code in place of S.O.G.'s, which manages those tabs. It now runs the arsenal code another mod put there before it,
  found in that mod's own config at the start (the RPT says which). Should it not be found, the extra tabs are hidden so
  that the right column works, and a compat addon can name the file (`aio_wraps`, see the README).

## 0.7.33 - beta

### Fixed

- After a click on a weapon or attachment slot, every redraw of the window threw a script error and skipped the top layer:
  weapons could no longer be dragged and popups no longer opened until a restart.

## 0.7.32 - beta

### Added

- GreenMag Rework 1.3.0: loose rounds, a box of them or stripper clips let go on a belt go onto that belt ("Refill belt"),
  its own rounds or universal ones, and a belt let go on a belt of the same type joins it; the footprint says why when they do not fit. What GreenMag makes - a split belt, the
  rounds of an unloaded magazine, a refilled belt - lands in the container you did it in.

## 0.7.31 - beta

### Changed

- Weapon cards: a loaded magazine and its rounds stand in the middle of their plate, with the same room on both sides.

### Fixed

- Attachments view: the line "Click a part to change it, ..." stands in the middle of the card and is set smaller where
  it would not fit; with larger text its end was cut off.

## 0.7.30 - beta

### Changed

- The grey frames are one grey everywhere: round the attachments' plates on a weapon card, round an empty box on the
  3D picture and round the tiles of the parts' list that are not on.
- Weapon cards: a loaded magazine's rounds stand a little further right on the plate.

## 0.7.29 - beta

### Changed

- Attachments view: the boxes on the 3D picture are framed as the tiles of the parts' list are - a part that is on in
  the toned-down accent colour instead of the full one, an empty box in the fainter grey.

### Fixed

- Attachments view: the note under the parts' list ("Nothing in your gear or the loot fits here") stands in the middle
  of the list; from the left its first letter was cut off.

## 0.7.28 - beta

### Changed

- Attachments view: in the list that opens on a part, the tile that is on is framed in the toned-down accent colour
  of the line round the inspect card instead of the full accent colour; the other tiles' grey is fainter with it.
- Weapon cards: a loaded magazine's rounds sit closer to its picture on the plate, and as far from the plate's right
  edge as the picture is from its left.

## 0.7.27 - beta

### Changed

- Attachments view: in the list that opens on a part, the tiles that are not on are framed thinly in grey, the one
  that is on in the accent colour as before. The grey frame round the boxes of the row under the picture (0.7.26) is
  gone again.

## 0.7.26 - beta

### Fixed

- Real weapon pictures and the 3D view were black at night and at dusk: the scenes' lights lit nothing, by day the sun
  alone showed the weapon. The lights work now, so a weapon shows the same in the dark (measured in game).

### Changed

- Inspect in 3D: the line that says how to move the view stands on the foot of the picture itself, so its background
  is the picture's whatever the light, and the 3D box has round corners again.
- Attachments view: the boxes of the row under the picture are framed in grey, as the boxes on the picture are.
- Weapon cards: the attachments' plates are framed in grey instead of the accent colour.
- Inspect card: the row "Attached" is called "Attachments".

## 0.7.25 - beta

### Changed

- Inspect in 3D: the line that says how to turn, move and zoom the view is the foot of the 3D box now, on a
  strip in the picture's own background colour, instead of standing loose between the box and the description -
  on one line, in larger letters.

## 0.7.24 - beta

### Fixed

- The red warning opens on top of whatever is open - the inventory, ACE Arsenal - instead of beside it on the mission's
  display, where its OK button could be out of the mouse's reach. A click on OK is also taken by the warning's window
  itself, should the button's own click not come through.

## 0.7.23 - beta

### Fixed

- The update check of 0.7.22 never asked: its address was cut off in the script, with an error in the log.
- The red warning could close the moment it came up, by a key pressed just then (Space or Enter on its button, Esc).
  For its first 1.5 seconds nothing closes it.

### Changed

- Update check: where the address took 3 seconds or more to answer once, it is switched off for that profile - a
  host that never answers holds the game for 21 seconds (measured).

## 0.7.22 - beta

### Added

- Update check: once per game start the mod asks whether a newer version is on Steam, and says so in the red warning
  ("Update available") with how to get it - also when the server runs the same old version as you. A script cannot ask
  Steam itself, so it asks a small file in the mod's GitHub repository; the game stops for a moment (0.2 to 0.5
  seconds measured) while the mission starts. The player setting "Check for updates" switches it off.

## 0.7.21 - beta

### Changed

- The red server warning and the hint name the versions as the window's footer does ("Server: v0.7.2 | You: v0.7.21"),
  without a sentence's full stop behind the number.

## 0.7.20 - beta

### Changed

- The red server warning no longer lists what does not work. For a version mismatch it says who is behind and what to
  do: with the server's version the newer one, repair the mod in the Arma 3 Launcher (MODS, right-click the mod,
  Repair); with yours the newer one, the server has to update.

## 0.7.19 - beta

### Changed

- The red server warning is easier to read: the mod's name small above a short title ("Version mismatch", "Server does
  not answer") that always fits its bar, what is wrong in one bold line, what to do under it, and what does not work
  until then set apart below.

## 0.7.18 - beta

### Changed

- "Waiting for the server" now says what is wrong when a move cannot go through the server: the server runs another
  version of the mod (both versions are named), or it has not answered for a minute and most likely does not run the
  mod at all. Only the first seconds after joining still say "Waiting for the server - try again in a moment".

### Added

- A large red warning over the game, as ACE shows for a version mismatch, when the server runs another version of the
  mod than you, or has not answered for a minute. It names both versions and what does not work until then, and
  shows once per mission.

## 0.7.17 - beta

### Added

- KJW's Two Secondary Weapons: the second handgun has a card of its own under the handgun, "Second handgun" - put a
  handgun there by drag, double click (with one in hand already) or the menu, change its attachments and magazine, swap
  it with the handgun, and that mod's key draws it as one it holstered itself. Its weight is counted by this mod, as
  with KJW's Two Primary Weapons (#75). Tested in game.

## 0.7.16 - beta

### Added

- WebKnight's and KJW's Two Primary Weapons: the weapon on the back is saved with a loadout - ACE Arsenal, exported
  loadouts, anything that uses CBA's loadouts - and comes back on the back when the loadout is loaded, with its
  attachments and magazine. A loadout saved with an empty back leaves the back empty; one saved before this version
  leaves it as it is. In ACE Arsenal, a weapon or part that arsenal does not have is left out (#74). Tested in game
  with WebKnight's.

## 0.7.15 - beta

### Changed

- Inspect in 3D: the view's buttons lie on the picture's foot now - Left, Right, Reset - without the zoom buttons (the
  wheel zooms), and "Show view on slot" is a checkbox that counts for the weapon looked at alone, no longer for
  every weapon.
- Inspect card: a long value has all the room its label leaves - a mod's long name is no longer cut off.

## 0.7.14 - beta

### Fixed

- WebKnight's Two Primary Weapons: switching to the weapon on the back with full containers took its loaded magazine
  away, and the next switch the other weapon's too - that mod puts the magazine into the uniform, vest or backpack
  first, which a full one refuses. The weapon now always comes off the back with its own magazine and rounds, and the
  spare magazines stay as they were (#74). Tested in game.

## 0.7.13 - beta

### Added

- Inspect in 3D: a weapon opens as its card shows it, and how you turn, zoom and move it there is that weapon's own
  view - its card shows it the same way at once, and it is kept per weapon and per player, also after a restart.
  Buttons under the 3D view: from the left side, from the right side, farther, nearer, reset, and "On slot" (on by
  default) to switch all of it off (#73).
- Attachments view: the menu of parts is titled with what it changes - Muzzle, Optic, Rail, Bipod, Magazine.

### Changed

- Real weapon pictures are on by default only where the video options' Picture-in-Picture quality is High, Very High
  or Ultra; below that they are off by default.
- Weapon cards: weapons are shown larger, and the attachments' plates are larger with their pictures in from the frame.

### Fixed

- Arsenal: what a uniform, vest or backpack lying in your uniform, vest or backpack held was deleted when the Virtual
  Arsenal opened, and in ACE Arsenal when another uniform, vest or backpack was picked or a loadout loaded (#72).
  Tested in game.
- 3D pictures follow your field of view now. With another field of view than the game's default, weapons came out
  too small or too large on their cards, and the Attachments view's dots and lines lay beside the parts they name.
- Attachments view: some weapons stood a few degrees off their side.
- Weapon cards in 3D: RHS weapons with an optic or a grenade launcher came out half as large as their card.

## 0.7.12 - beta

### Added

- Layout settings: "Centre weapon pictures", on by default. On, each real weapon picture is put in the middle of its
  card by itself; only with it off the rows for each slot's size and place show.

### Changed

- Real weapon pictures are on by default now.
- Weapon cards: the small plates of the attachments have a thin frame in the accent colour, as the parts' boxes of the
  Attachments view have.

### Fixed

- Layout settings: "Default" did not take back the weapon pictures' place (X, Y), and no value of them while their
  rows were hidden; a value taken back could also return after a restart.

## 0.7.11 - beta

### Changed

- Weapon cards in 3D: a little more room round the weapon, so a sight no longer touches the card's edge, and a folded
  bipod no longer pushes the weapon up on its card. Measured in game again on vanilla and RHS weapons.

## 0.7.10 - beta

### Changed

- Attachments on a weapon's flat picture are the white marks again, now drawn as Arma's own inventory draws them: each
  mark as high as the weapon's config says and as wide as its own shape - the suppressor's bar reaches out past the
  muzzle, the optic's lies wide on top, the rail's is a small square - and the bipod's mark is back under the barrel.
  Until 0.7.5 every mark was stretched to the picture's 2:1, which made the laser's mark twice too wide.
- Weapon cards in 3D: the weapon is now really in the middle of its card and fitted to it, with its suppressor, optic,
  bipod and magazine counted in, and it stays clear of the name line. Changing an attachment fits it anew. Measured in
  game on vanilla and RHS weapons: rifles sit within a few pixels of the middle.
- Inspect card in 3D: a weapon is shown whole and in the middle, and turns round its own middle instead of its grip.

### Fixed

- 3D weapon pictures: weapons sat too high or were cut off at the card's edge, some launchers and pistols came out tiny.
  The game's size of a weapon model counts helper triangles a metre or two off the gun; those are left out now.
- Attachments view: the dots lay a little nearer the middle of the picture than the parts they name.

## 0.7.9 - beta

### Changed

- Ravage: "Search" on furniture is now only a short press, and what it finds no longer lands on the floor. It goes
  into a hidden container in the furniture, which opens in the window and is searched there item by item like any
  crate, with the server's search time for crates. Ravage's rules stay: the first search of the day decides what the
  furniture holds, every later search that day opens the same container again, and what you put into it stays there
  until the next day.

## 0.7.8 - beta

### Added

- ACE Arsenal: the grid panel is there on every tab now, not only on the uniform, vest and backpack tabs. On a
  container's tab it unfolds with that container open; on any other tab (weapons, headgear, NVG, ...) it starts
  folded and can be unfolded with its button or by holding an item from the left list over it. Unfolded there it shows
  the uniform, vest and backpack open and the staging space, so weapons, NVGs and everything else of the left list can
  be dragged straight into them.
- Test mission for Ravage's search (`hemtt launch ravage`): furniture to search with Ravage's own scripts, every
  search finds something, and a scroll-menu action makes all furniture searchable again.

### Fixed

- ACE Arsenal: every item added to the panel logged a script error ("Undefined variable: _census") since 0.7.5.

## 0.7.7 - beta

### Fixed

- Ravage: searching still showed nothing for some players. The game opened its own inventory on the still empty pile
  for a moment, and closing it deleted the pile before Ravage could fill it. The pile is now filled with Ravage's own
  loot function the moment it is opened, so the window opens on the find. Tested in game.

## 0.7.6 - beta

### Changed

- Weapon cards show the mounted attachments' own pictures on the weapon instead of the generic white slot shapes the
  game draws (those looked the same on every weapon). An attachment without a picture keeps the shape.

## 0.7.5 - beta

### Added

- Antistasi Ultimate (new optional addon `compat_antistasi_arsenal`): Antistasi's arsenal (JNA) gets the grid panel beside
  its list, as ACE Arsenal does. Drag items from the list into your uniform, vest or backpack, the other worn containers
  or the staging space. What you take comes out of the rebels' shared stock and what you remove goes back into it, the
  staging space included when the arsenal closes, so nothing is duplicated or lost. Non-members keep the mission's
  minimum; magazines come as whole magazines only. The server setting "Grids in Antistasi's arsenal" switches it off.
  Antistasi's arsenal is no longer sent to ACE Arsenal or blocked by the vanilla arsenal setting.

## 0.7.4 - beta

### Fixed

- Ravage: the find of a search still did not show for some players. When the window is open and a script asks for a
  pile or crate that now has something in it, the window opens again on it; and an empty pile the window opened
  beside is watched for a few seconds and shown once something lands in it.
- KJW's Two Primary Weapons: swapping weapons lowered the weight a little each time, down to a negative load. The
  weapon on the back is now weighed by this mod (KJW's own ACE weight is switched off while both are loaded).

## 0.7.3 - beta

### Added

- ACE Arsenal: the entries of the left list (weapons, uniforms, vests, backpacks, headgear, ...) and of the attachments
  list can be dragged into the panel like the items on the right - a spare rifle into the backpack, a second uniform
  into the vest. Pressing a row still picks it as in ACE.
- TSP Animate - Rewrite support (new optional addon `compat_tsp_animate`): mounting or taking off a suppressor, optic,
  light or bipod in the window plays that mod's attachment gesture, and closing the window plays its close sound.
- Right-click menu rows from `CfgAioMenu` can have a picture in front of the text (`icon`) and a tooltip; both are now
  in the README.

### Fixed

- Ravage: a searched container still opened empty in some missions. The window now waits for Ravage to fill the pile,
  fills it with Ravage's own function if Ravage does not, and opens on it.
- KJW's and WebKnight's Two Primary Weapons: their switch key (4) also is the first hotbar slot's key, and both ran at
  once. The hotbar now leaves a key to the two-primary mod when they share it.
- RHS shotguns (M590 and others with a scripted shell-by-shell reload): with a "Use items from ..." limit active the
  reload key could stop working after two reloads. Weapons that reload by their own script are left to the game.

## 0.7.2 - beta

### Added

- Ravage support: searching a Ravage container ("Search" hold action) now shows what was found. The window opened on
  the pile before Ravage had filled it and then refused Ravage's second opening, so the container looked empty.

## 0.7.1 - beta

### Fixed

- Picking a smaller vest, uniform or backpack in the arsenal deleted everything beyond its weight limit; what the game left out now comes back into the new container, and what has no room there moves on to another container or the staging space.
- "parseSimpleArray format error" (fnc_palette.sqf) on servers that force the colours setting empty or with text that is no palette; a forced empty setting now forces nothing.

## 0.7.0 - beta

The release of everything since 0.6.29 (the beta builds 0.6.30 to 0.6.113 below): real 3D weapon pictures, Tarkov-style
Attachments, Edit layout, the quick move target, one Colours and Layout card with your own font, GreenMag Rework and
BackpackOnChest support, and many fixes.

### Changed

- Real weapon pictures keep more room round the weapon, and a handgun shows at a handgun's size instead of filling its card.

## 0.6.113 - beta

Tested in game (MX with suppressor, optic and bipod, Mk200, P07 with suppressor, NLAW).

### Fixed

- Real weapon pictures are centred and sized right: Arma's own box of a weapon model reaches a metre or two past the gun (a
  helper point), so the P07's middle lay 47 cm beside it and the MX measured 4 m high. Each axis now comes from the model's
  visible, geometry or memory shape, whichever is sane; the suppressor is measured the same way.
- The width the picture holds was worked out 1.46 times too wide, so long weapons came too close.

### Changed

- Every slot's picture size starts at 100 % again (the primary's 80 % made up for the wrong width).

## 0.6.112 - beta

### Changed

- Real weapon pictures: the size per slot goes up to 200 %.

## 0.6.111 - beta

### Changed

- Real weapon pictures centre the whole weapon with its muzzle attachment: a suppressor no longer pushes the weapon off the
  middle of its card.

### Fixed

- Settings set in the window are also kept by the window itself and put back at the next start should they come up otherwise
  (each one put back is named in the RPT) - "Real weapon pictures" was still off after a restart.

## 0.6.110 - beta

### Fixed

- Settings changed in the window (Layout tab, Colours tab font, sizes, palette, the layout editor) were never stored in the
  profile and were lost on a restart - "Real weapon pictures" among them. They are stored now.
- Real weapon pictures: the backdrop is painted darker, closer to the card's colour, and the attachments' plates on it are dark
  and nearly solid, so they show on any backdrop.

## 0.6.109 - beta

### Changed

- Layout tab: a weapon picture's size and place are one row per slot with three values (Size, X, Y; left click more, right
  click less), and these rows only show while "Real weapon pictures" is on - the card fits the screen again.
- The font list in the Colours tab shows the names in the card's own font; Etelka is gone (it came out garbled).

## 0.6.108 - beta

### Added

- Real weapon pictures: move each slot's picture left/right and up/down (Layout tab and CBA settings, -50 to 50 % of the
  weapon's length; 0 is centred).

### Changed

- The Font row in the Colours tab is a dropdown like Style: a click opens the list, each font's name shown in that font.

### Fixed

- A line of the card showed under a real weapon picture's bottom right corner.
- Settings changed in the Layout tab (such as "Real weapon pictures") are written to the profile at once, so a restart keeps
  them.

## 0.6.107 - beta

### Changed

- Real weapon pictures fill the whole card, edge to edge, with the card's round corners: the attachments' plates and the name
  lie wholly on the picture instead of half on it.
- The footer's hint line sits a little higher, level with the key hints' words.

### Fixed

- The Font row in the Colours tab did nothing when clicked.

## 0.6.106 - beta

### Added

- The font can be changed in the Colours tab too: a Font row under Style, a click takes the next font.

## 0.6.105 - beta

### Changed

- Real weapon pictures fill their card down to its foot; the attachments' plates and the name lie over the picture.
- A failed action's line flashes and shakes without the red box behind it, in the same font and on the same line as the
  other footer words.

## 0.6.104 - beta

### Added

- Pick the window's font: Layout tab (and the CBA settings), "Font" - Purista (Arma's and ACE's, the default), Purista Light,
  Roboto Condensed, Roboto Condensed Light, Etelka, Tahoma or Lucida Console.

## 0.6.103 - beta

### Added

- Real weapon pictures: a size per slot (primary, handgun, launcher, second primary) in the Layout tab and the CBA settings,
  50-150 % in steps of 5. The primary starts at 80 %, since the MX came too close at full size.

### Changed

- Real weapon pictures have round corners like their card, and the colour behind the weapon follows the card's colour when
  you change your colours.
- When something fails the footer line now lights up: the words flash nearly white and settle in red, with a red glow behind
  them that fades as it shakes.
- The footer's hint line sits on the same line as the key hints' words.

### Fixed

- A failed action's line came out white instead of red.
- A click on an empty spot of the Colours or Layout card, beside a switch or a button, left the card unclickable until it
  was opened again.
- The mouse wheel scrolled a real weapon picture inside its card.

## 0.6.102 - beta

### Changed

- BackpackOnChest - Redux: the backpack slot's menu rows (on the chest, on the back, swap) show the mod's own icons.

## 0.6.101 - beta

### Fixed

- A failed action showed a script error instead of the red, shaking line of 0.6.98 (seen in game).

## 0.6.100 - beta

### Changed

- A tip in the colour gradient that runs over two or more lines starts the gradient again on each line, instead of running it
  once across all of them.

## 0.6.99 - beta

### Added

- GreenMag Rework stripper clips (GreenMag 1.1 and later): five clips to a 1x1 tile. "Strip rounds off the clip" strips a clip
  where it lies and a double click does the same, as with a box of rounds; from a stack only one clip is stripped.
  Boxes of clips take 2x2 like the other boxes, and a double click opens them into clips.

## 0.6.98 - beta

### Changed

- When something fails - an item that does not fit, a move that is refused - the footer's line says why in bold red and
  shakes briefly, so it stands out. Lines that only say how a move went (some moved, some went back) stay as they were.

## 0.6.97 - beta

### Changed

- The Colours and Layout card grows with Arma's interface size (Options > Game > Layout): very small as before, each step
  up larger, as far as the screen has room.

### Fixed

- The card's tip line and the note under the layout preview are drawn as plain text at an exact size: as structured text
  they came out smaller than asked.

## 0.6.96 - beta

### Fixed

- The tip line of the Colours and Layout card came out tiny in 0.6.95: its words are now about the size of the rows above,
  as is the note under the layout preview.

### Changed

- Every upright line on the footer has one length, the ones between keys and the ones before the double click and the tip.

## 0.6.95 - beta

### Changed

- Footer keys are easier to read: a key made of two parts shows a "+" between them (Ctrl + click), each key's words sit
  close to it in full white, and a short faint line with more room stands between one key and the next.

## 0.6.94 - beta

### Fixed

- The tip line at the foot of the Colours and Layout card was cut off: its words came out at the full text size instead of the
  smaller tip size. They are drawn at their own size again, and a tip that is still too long shrinks until it fits.

## 0.6.93 - beta

### Changed

- Real weapon pictures are off by default: each one keeps a camera filming while the window is open, and its background
  cannot be see-through. Switch them on in the Layout tab.

## 0.6.92 - beta

Tested in game.

### Removed

- The ACE Arsenal look of 0.6.86-0.6.91 (setting "ACE Arsenal look", addon `compat_ace_arsenal`): ACE Arsenal is as it was in
  0.6.85 again.

### Fixed

- Real weapon pictures: each weapon fills its card - a rifle across, a handgun up and down - and sits in its middle (the MX came
  out a fifth of its card).

## 0.6.91 - beta

Tested in game.

### Changed

- ACE Arsenal look, no square corners left: the tabs sit on round tiles and the open one is lit in your accent colour; the picked
  row of a list is a round accent bar (ACE's own white bar with "ACE's own"); the load bar, weight box, search and sort fields
  are round; the menu buttons (Hide ... Close) are solid like Close.
- ACE Arsenal: a card over the menu bar tells of the picked item as the inventory's hint line does - its name, the cells it
  takes, its weight, how many share a cell, a magazine's rounds.
- Real weapon pictures: the grey behind the weapon matches the card, so no box shows round it.

## 0.6.90 - beta

### Fixed

- GreenMag Rework: stripper clips and boxes of clips dragged onto a magazine tile did nothing; they load now, and what is dragged is what goes in (GreenMag 1.2: loose rounds only from loose rounds, clips only from clips).

## 0.6.89 - beta

Tested in game (an unattended test mission, screenshots).

### Fixed

- A script error on every build of the window since 0.6.67 (`fnc_layerOrder`: `apply` has no `_forEachIndex`).
- Real weapon pictures: grey once the still was kept - the engine forgets what a camera filmed once the camera goes, so the
  camera stays while the card is shown. The weapon came out white: softer lights and a dark grey behind it that sits on the card
  (on black the exposure opened up). A handgun is no longer cut off at the bottom.
- ACE Arsenal look: the panels are round and outlined whatever the theme's corners (with a sharp theme it looked like ACE's own).

## 0.6.88 - beta

### Fixed

- ACE Arsenal look: its panels were not drawn at all, so the lists lay bare over the world. They now lie in ACE's own background
  layer (new addon `compat_ace_arsenal`, loaded only with ACE Arsenal), under every ACE control, as the inspect card's: the
  theme's fill with a faint round outline.
- Real weapon pictures stayed empty: an item's box blown up by its hit geometry put the camera far off. The framing is held to
  the weapon's base and to the inspect card's sizes.

## 0.6.87 - beta

### Changed

- Real weapon pictures are on again, now as a still: each weapon is filmed for a few frames when its card is drawn, then the
  picture is kept and nothing films any more (no cost while the window is open). On black, which stays black in the light.
- Picking a quick move target no longer builds the window again: the outline shows at once, without the short stutter.
- A double click on a uniform, vest or backpack (its picture beside the grid, or on the doll) puts it onto the ground at once.
- Footer: the double click's key hint goes back to "Quick move" when the mouse leaves an item.

## 0.6.86 - beta

### Added

- ACE Arsenal in this mod's look (setting "ACE Arsenal look", default on): ACE's square backgrounds - the list blocks, the menu
  buttons, the stats, info, actions and message boxes, the search fields and sort boxes - become round glass panels in your
  theme's colours, the list frames go, the lists take the theme's font and text colour. Same lists, same order, same buttons;
  mods that add to ACE Arsenal (ACE Arsenal Extended) keep working. "ACE's own" brings back the look as it was (when the
  arsenal opens next).

## 0.6.85 - beta

### Fixed

- Loading a loadout lost heavy things beyond a container's config load (Discord, NandoPBR: the second demolition charge in a
  Carryall). The top-up after the load only looked at containers nine tenths full; it now adds back whatever the engine turned
  down because it did not fit the load that was left.

## 0.6.84 - beta

### Changed

- A double click (or the quick move key) that drops out of your own gear drops at once, as a drag does - it no longer waits for
  the hands like the drop key may.

## 0.6.83 - beta

### Changed

- Real weapon pictures are off by default: a filmed picture cannot be see-through. Switch them on in the Layout tab.
- Footer: the double click's key hint stays all the time - the last action, or "Quick move" until the mouse was on something -
  instead of coming and going; its picture sits in the middle of its cap.

## 0.6.82 - beta

### Fixed

- Real weapon pictures: the weapon sits in the middle of its card - by its whole model, stock included - and the camera stands so
  far off that all of it fits what the card shows, at any card size the layout gives it.

## 0.6.81 - beta

### Changed

- Footer: what a double click does is a key hint like the others - the double click's mouse in a key cap, its words beside it -
  followed by the same thin line as after the keys.

## 0.6.80 - beta

### Changed

- Quick move with no target picked: out of your own gear onto the ground (seated: the vehicle). Pick a crate or your vest by a
  click on it to send things there instead. From the loot it still goes into your gear.
- Footer: the line after the keys sits right after them, the line after the double click looks the same, and the double click is
  written in the keys' colour.
- The quick move target's picture keeps only its soft outline: no crosshair in the corner, no tooltip.

### Fixed

- Real weapon pictures stayed empty, with a script error in fnc_cardScene.

## 0.6.79 - beta

### Added

- Real weapon pictures: the weapon cards show each of your weapons as it really looks - optic, suppressor, light, bipod and
  magazine on it - filmed in 3D, side on, instead of the flat picture with white marks. Needs Picture-in-Picture; setting
  "Real weapon pictures" (Layout tab) switches it off.

## 0.6.78 - beta

### Changed

- Footer: right after the keys comes what a double click does on what the mouse is on - always, also the plain "Quick move",
  "into <container>" with a target picked, "Put on" on the ground -, then a line, then the item's hints.
- The footer's mouse buttons are this mod's own pictures, with or without ACE; the double click is one picture of its own.

### Fixed

- Quick move target: picking a container showed nothing until the window was built again for another reason.

## 0.6.77 - beta

### Changed

- Quick move target: the container's picture beside its grid gets a soft accent outline and a small crosshair, instead of a
  crosshair on the caption line. A click on the picture picks it (again: stops) - for a crate, the ground, and your uniform,
  vest and backpack, also on the doll.
- The hint line shows one double click picture, white, instead of two tinted mouse buttons.
- The hint line always says what a double click does when it is not a quick move: your own weapon's "Modify", an item's own
  action, or the menu where the setting opens it.

## 0.6.76 - beta

### Changed

- The quick move target's crosshair sits in a box with a rounded accent outline, as the inspect card's attachment points.
- The hint line shows a double click as two mouse pictures instead of the words "Double click".
- Mouse buttons in the footer and the hint line have pictures of this mod's own where ACE is not loaded (were words).

### Fixed

- GreenMag Rework: a double click on a box of rounds moved it instead of opening it.

## 0.6.75 - beta

### Changed

- One header button for how the window looks: the palette and the settings card are one card with two tabs, Colours and Layout
  (sizes, spacing, what the window shows and how it behaves). It opens on the tab you used last. Where the server sets the
  colours it opens on Layout; settings a server or mission forces stay locked as before.
- "Mark the quick move target" is in the Layout tab too.

## 0.6.74 - beta

### Added

- Quick move target: click a free cell of a container - a crate, a pile, your vest - and double clicks and the quick move key
  put items into it from then on, from either side. A crosshair on its caption line shows which one (setting "Mark the quick
  move target"); click a free cell of it again to stop. An item that lies in it already goes the usual way.
- The hint line names what a double click does on an item that has its own action ("Double click: Unpack"), or where it goes
  while a target is picked.
- GreenMag Rework: a double click on a box of rounds opens it, and the rounds lie on the cells the box took.

## 0.6.73 - beta

### Changed

- Machine gun belts and boxes are 3x2 (were 2x2).
- GreenMag Rework items: loose rounds stack up to 20 on a 1x1 tile, a speedloader is 1x2, a box of rounds 2x2 and a belt 3x2.

### Fixed

- Weapon cards: a bipod no longer draws a stray mark below the weapon's picture; it still shows as a plate beside the name.

## 0.6.72 - beta

### Added

- Works with GreenMag Rework: drag loose rounds, a pack or a belt onto a magazine in your uniform, vest or backpack and GreenMag
  loads it, as its own drag does in the vanilla inventory. A magazine it cannot load turns red with GreenMag's reason. Its
  right-click entries (Refill, Unload, Unpack, Pack, the belt's) show in the window as before.

## 0.6.71 - beta

### Fixed

- Inspect card: the close button is a square with rounded corners, matching the part boxes, not a circle.

## 0.6.70 - beta

### Fixed

- Right-click menu: "Put on the hotbar" and "Take off the hotbar" have an icon, as the other rows.

## 0.6.69 - beta

### Fixed

- Modify view: the boxes on a weapon's parts have clearly rounded corners, not nearly square ones.

## 0.6.68 - beta

### Fixed

- Inspect card: the close button's surface is round, as the card's corners, not a square.

## 0.6.67 - beta

### Added

- Edit layout: each frame has two buttons, to the front and to the back - where panels overlap, you choose which lies on top (a weapons panel over the loot column, for example).

### Changed

- A new Attachments icon: a scope on its rings over the rail.

### Fixed

- Edit layout: the frames' names and the bar's words (Tiles, Text, the hint, Done) were cut off. The columns' names sit on their top edge now, as tabs, clear of the parts' names inside.
- Edit layout: the bar's buttons (Reset, Done, the size steps) could not be pressed. The display takes the press now and looks which button was under the mouse.

## 0.6.66 - beta

### Changed

- Edit layout looks and works like a desktop window: every edge and corner is a grip with the arrows the mouse shows there, a whole edge resizes one way, and the frame follows the mouse as an outline with its size, on a finer grid, until you let go. Each frame has a title chip; the bar on top is tidier, with Done in the accent colour (#67).
- The parts of the equipment column - weight, weapons, gear and hotbar - have their own frames in the edit mode: drag one out and it stands on its own panel anywhere on the screen; the button on its title puts it back. Items let go over such a panel go into the slot that takes them, as over the column. The settings card's preview shows them.

### Fixed

- Your settings: Edit layout (and Default) could only be pressed right after the card opened. Once the window behind it had been built again, the click never came; they act on the press now.

## 0.6.65 - beta

### Fixed

- Reloading a spent launcher (or any weapon with no magazine in it) with R while a "Use items from ..." setting limits something - for example the backpack on "Only whitelisted" with only launcher rounds allowed: the round was in at once while the reload animation still played, so the launcher fired during its reload, again and again. The mod put the magazine in by script and played the animation on top. Now the empty muzzle is given an empty magazine of that class, as a weapon fired dry has, and the game reloads from it as it always does - its animation, its time, no firing until it is done. Should the game not start that reload within a second, the magazine goes in by hand as before (an RPT WARNING `did not reload ... loaded by hand`). The same for the hotbar's magazine keys and AIME's Change Ammo Type. Not tested in the game (#63).

## 0.6.64 - beta

### Fixed

- Your settings: "Hotbar shown for" says its unit, seconds.

## 0.6.63 - beta

### Added

- **Edit layout** (Your settings), like Arma's own layout editor: drag the equipment, your gear and the loot column anywhere and resize them at their corners, with the tile and text size at hand. A grid column cannot get narrower than its grid; the tile size makes it narrower (#67).

### Changed

- The picture on Your settings shows the columns at their real places and sizes, so a change of the tile size shows there too (#67).

## 0.6.62 - beta

### Changed

- The line round the Inspect and Attachments cards is much fainter.
- Attachments, Attach to and Load into in the right-click menu have clear white pictures of their own.
- Double click: the setting is now for items with none of their own. Your weapons always open Attachments, and what a mod or the mission set for an item always applies.

### Fixed

- Your settings: no names and values cut off, and a smaller hint line.

## 0.6.61 - beta

### Added

- **Your settings**: the size button in the header is now a cog and opens a card with your own settings in one place: sizes, what the window shows, where the columns stand, the tiles and how it behaves. A small picture shows the layout, the window behind changes with each row, and everything stays in sync with CBA's Addon Options (#66).

### Changed

- The setup wizard's button in the header and its row in the right-click menu have a server icon.

## 0.6.60 - beta

### Added

- Switch off what you do not use (client settings): the weight, the gear slots, the small slots, the hotbar and the footer. What is off gives its room to the rest; hotbar keys keep working (#66).
- **Column order** (client setting): place equipment, loot and your gear - for example equipment on the right with your gear beside it (#66).

## 0.6.59 - beta

### Added

- For modders and mission makers (#65): `CfgAioMenu` in a mod's config adds rows to the right-click menu with their own names (`$STR_` keys work) and pictures, hides rows by id, changes the name or picture of the window's own rows and sets what a double click does on their items. The same from script: `aio_gui_fnc_addMenuEntry`, `aio_gui_fnc_hideMenuEntry`, `aio_gui_fnc_changeMenuEntry`, `aio_gui_fnc_setDoubleClick`.
- Server setting **Hidden menu entries**: rows of the right-click menu nobody should see, by id.

## 0.6.58 - beta

### Changed

- The right-click menu has pictures on Load into, Attach to and Select all, and the one on Attachments is white (#64).
- The Inspect and Attachments cards have a line in the accent colour round them, so they stand out from what is behind (#64).

### Fixed

- The hint at the mouse: a text that fits one line got a box for two and sat above its middle; the words now lie in the middle of a box of their height (#64).

## 0.6.57 - beta

### Changed

- Text size also sets the names and counts on the tiles, so they can be made larger without larger tiles. Larger words have less room on a small tile: a name is cut sooner, and a magazine's rounds may show without the capacity (#62).

## 0.6.56 - beta

### Added

- A double click on a weapon you carry opens its Attachments.
- The right-click menu has pictures on its main rows: Inspect, Attachments (in the accent colour), Drop, Swap and Settings.

### Changed

- Weapon cards: a magazine's rounds are on the same plate as its picture, so it is plain which count belongs to which magazine.
- The right-click menu of a weapon you carry no longer lists Take off for each part: Attachments has them all. A weapon on a body keeps those rows.

### Fixed

- With a menu open, what lies under it no longer lights up or fills the hint while the mouse is on the menu.

## 0.6.55 - beta

### Changed

- A weapon card lifted by its header is a plate with round corners, as the theme has them; a square theme stays square.

### Fixed

- Attachments: the boxes over the weapon were framed green all the time, NONE too. They are framed in the accent colour again while a part is on them, and light up green only while a part they take is dragged.

## 0.6.54 - beta

### Added

- Setting **Double click on an item** (client, General): quick move as before, open the right-click menu - which also has what other mods add to CBA's item menu, as a double click does in the vanilla inventory - or nothing. The quick move key keeps working either way (#60).

## 0.6.53 - beta

### Added

- Ukraine FPV Drone (Workshop 3475006113) works with the window, new optional addon `compat_fpv` (loads only with that mod): an FPV item dropped on the ground - drag out of the window, the drop key, Drop in the menu - deploys the drone, by the mod's own function. The mod listened for the engine's "Put" event, which a drop through this window never raises, so the item just lay there. Where the mod's own pack-up says there is no room although the grid has a free spot, ACE interaction > Pack up drone packs it into that spot (#59).

## 0.6.52 - beta

### Changed

- Weapon cards: the bar along the header shows only after you held it for 1 second, and the card lifts at 2 seconds. The bar stays inside the header's line, under its words, and no longer runs into the card below.
- Weapon cards: the header's tip is now just **Fold away | Hold to move**.
- Attachments: **NONE** is always the first tile of a box's list, what is on the part comes second, framed. With nothing on the part, NONE is framed - and it is there even when nothing fits.

### Fixed

- 3D view (Inspect and Attachments): models did not load at all since 0.6.51. The texture's size was refused by the engine.

## 0.6.51 - beta

### Added

- Attachments, as in Tarkov's weapon builds: point at a part in a box's list and the weapon in the 3D view shows it on, for as long as the mouse stays on its tile - nothing is moved until you click.
- Attachments, as in Tarkov and Arma Reforger: while you drag a part, every box on the Attachments card that takes it - over the weapon and in the row under it - lights up green, as the slots of your gear do.

### Changed

- Attachments: the weapon starts side on, the muzzle to the right and a little from above, as Tarkov and Reforger show it, and tilts up or down at most 30 degrees so the parts round it stay readable. A double click goes back to that view.
- 3D view (Inspect and Attachments): sharper. The picture had the shape of the screen stretched into a 2:1 texture, and a 2048 texture drawn into a box of some 600 pixels skipped pixels, so edges stepped and shimmered. The texture now has the screen's shape (the box shows its middle, also on screens wider than 2:1) and twice the box's pixels, placed on whole pixels, so edges are sampled down evenly. While it is open, the Picture-in-Picture view distance is 300 m (yours comes back on close).
- 3D view: when the Picture-in-Picture quality in the video options is lower than the view needs, the line under it says so instead of how to turn the item.

## 0.6.50 - beta

### Changed

- Weapon cards move by their header now, not by a grip: hold the header still for 3 seconds - a bar fills along it meanwhile - and the header pops out and follows the mouse up or down; let go where the card should go. A short click still folds or opens the card. The grip icon at the right end of the header is gone, so the caption has that room.

## 0.6.49 - beta

### Fixed

- Attachments: a click on the row of parts under the picture opens the parts right there, not at the box over the weapon.
- Attachments of a weapon lying in a container: its parts can be dragged out too - onto a grid or the ground.
- A part dragged onto a weapon showed red although it went on: every way of putting a part on - the weapon card, a weapon's tile, the Attachments boxes and row - now asks the very same check for the colour and for the drop.

## 0.6.48 - beta

### Added

- Weapons lying in a container show small pictures of their parts in the bottom right corner of their tile, and their right-click menu has **Attachments**: change their parts as on a weapon you carry. A part dropped straight onto a weapon's tile goes on it where it fits (what was on that part goes where the new one lay), else it shows red.
- Attached parts of a weapon you carry can be dragged out of the Attachments view's boxes and row - onto a grid or the ground.

### Changed

- **Modify** is now **Attachments**, and its card is as large as Inspect's. **Inspect** only looks again - no part boxes, no row of parts.
- A part box's tiles start with the part that is on now, framed in the accent colour, then NONE, then what else fits.
- The drop highlight on the Attachments view's boxes and row has round corners like every other one.

### Fixed

- The marks of the attachments on a weapon's picture were gone in 0.6.46: they show again, as the weapon's own shapes, but never larger than a fixed share of the picture.

## 0.6.47 - beta

### Fixed

- The hint at the mouse lay behind an open popup - the part tiles of the modding view, a context menu, the colour, size and sound popovers. A popup holds the focus and the game draws it after everything else; the hint now moves into the open popup and lies over it, and back once it closes.
- The part tiles no longer show "Nothing fits" as if it were a part: NONE (only while a part is on) and the parts that fit are the only tiles, and that nothing fits is a line of text under them - or, with nothing on the part either, just the hint.

## 0.6.46 - beta

### Changed

- The white marks of the attachments on a weapon's picture (the weapon cards and tiles) are clean silhouettes of the slot - muzzle, optic, rail, bipod - all of one size that grows and shrinks with the picture, instead of the weapon's own glowing shapes, of which the laser's was far too big.

## 0.6.45 - beta

### Changed

- Modify shows the weapon in the inspect card's own 3D picture again (Picture-in-Picture, as in 0.6.41): the attempts with the game's own camera are gone, the world behind the window stays untouched. The card can be moved again.
- The part boxes around the weapon are smaller.

## 0.6.44 - beta

### Changed

- Modify's parts look like Tarkov's weapon builds: square glass boxes with rounded corners above and below the weapon, each with the part's picture and short name (NONE when empty), and a thin line to a dot on the part's place. A click on a box opens the parts as picture tiles right under it - NONE first, then what fits from your gear and the loot.

## 0.6.43 - beta

### Changed

- Modify leaves the world around the window as it was: the weapon with its parts is placed, small, right in front of your eye and shows in the card's picture on a dark plate, at full game quality. While the card is open your own figure is hidden for you (it would stand in the way). In a vehicle, or where a wall stands too close, it falls back to the view of 0.6.42.
- The weapon cards' headers lie closer together.
- A point's list shows only the parts that fit, with **None** at the top to take the part off - no title row.

### Fixed

- After turning the weapon, its points could not be clicked any more.
- The weapon cards (and tiles) showed only the optic on the weapon's picture: muzzle devices, lasers and lights show again.

## 0.6.42 - beta

### Changed

- Modify shows the weapon with the game's own camera, at full quality like any weapon in the world, instead of the coarse Picture-in-Picture texture. Its card sits between the equipment column and your gear, over the loot column, which hides while it is open; it also works with Picture-in-Picture switched off. The small Inspect card keeps its 3D picture as before.

## 0.6.41 - beta

### Added

- Weapon modding as in Tarkov (#56): right-click one of your weapons and pick **Modify** - a wide inspect card shows it in 3D with a point on each part (muzzle, optic, rail, bipod, magazine, second magazine), following the weapon as you turn, move and zoom it. Click a point for the parts from your gear and the open loot that fit there, right-click it to take the part off into your gear, or drag a part from any grid onto it. A row under the picture lists the same parts, also for weapons whose model names no place for one, and in 2D. **Inspect** on your own weapon has the points and the row too, on the usual card.

### Changed

- The weapon cards have no attachment and magazine boxes any more - half of them stood empty. A card shows the weapon's picture and name and small pictures of what is on it, the loaded magazines with their rounds. Dropping an attachment or a magazine on the card still puts it on.

## 0.6.40 - beta

### Changed

- A weapon card's attachment boxes are in the same places on every card: muzzle, optic and rail on top; bipod, magazine and second magazine below. The handgun and the launcher leave the places of what they cannot take empty.
- The grip's two chevrons sit closer together, with a longer dash between them.

### Fixed

- The tip of a fold caption or grip in the equipment column still went away on a click. Those buttons now take the click the way the fold tabs of the gear columns do, and keep their tip.

## 0.6.39 - beta

### Added

- The sections of the equipment column - Equipment, Gear and Hotbar - fold away with a click on their caption, like the weapon cards: hide the hotbar if you never use it. Kept in your profile.

### Changed

- A weapon card's grip shows a chevron up and one down with a dash between them.

### Fixed

- After a click on a fold caption the tip at the mouse went away until the mouse moved; it shows again at once now, for every button that builds the window anew.

## 0.6.38 - beta

### Added

- Each weapon card has a header line now: click its caption to fold the card away to that line and again to open it; the folded line names the weapon and still takes one dragged onto it. The second primary's card starts folded while nothing is on your back. What you fold is kept in your profile.
- Drag a weapon card by the grip (the six dots at the right end of its header) to put it anywhere in the column - the handgun on top and the primaries at the bottom, say. A line shows where it goes; your order is kept in your profile.

### Fixed

- With a larger text size the handgun's picture vanished from its card and the cards got cramped: the key moved into the header, and a weapon's picture always keeps at least half its card.
- Setup wizard: the text box of "Message when not allowed" (Vanilla Arsenal) started far right of the other controls; it lines up with them now.

## 0.6.37 - beta

### Changed

- BackpackOnChest Redux: the backpack slot's menu offers its moves only where that mod allows them (not while its setting turns them off, not under a parachute).

## 0.6.36 - beta

### Fixed

- Size popover (issue #51): the tips of its rows lay behind the card. They show on a hint line inside it now, as in the colour popover.
- Size popover: "Rows per page" seemed to do nothing. It only cuts a crate or vehicle of the loot that is filled with more rows than a page; where nothing looted is, its name is dimmed and its tip - and a press on its slider - say so.
- With large tiles, the rounds of a loaded magazine ("0/30") in the small boxes beside a weapon were cut off or ran into the box's caption. A slot's words now never take more than its height allows, and the rounds are set smaller where the box is too narrow - at every tile and text size.

## 0.6.35 - beta

### Fixed

- After the first inventory opening the soldier could not walk until V was pressed: the engine left him in its inventory pose, which only its own inventory ends. The window and the closed vanilla inventory now take him out of it (issue #49).
- Quick move no longer puts things on a pile at your feet that the loot column shows - dropping is G's; with nothing else looted it moves within your own gear (issue #50).
- A soldier you lead, told to open his inventory, walked back into formation and the window closed at once: he stays put while it is open and follows again when it closes (issue #48).

## 0.6.34 - beta

### Added

- BackpackOnChest (original and Redux): the right-click menu of your backpack slot puts the backpack on your chest, back onto your back, or swaps the two - that mod's own actions (issue #34).
- Antistasi Ultimate: "Loot around" of a loot truck or crate now takes what lies in this mod's piles on the ground as well - it looted only the engine's own piles by their class and passed over everything dropped or moved out of a body or a box through the window (issue #35).

## 0.6.33 - beta

### Added

- Second primary weapon as a slot of its own (issue #52), with WebKnight's or KJW's Two Primary Weapons loaded: the rifle on your back gets a card under your primary, with its magazine and attachments beside it, as on the primary. Drag a rifle onto it or off it, drop it, Ctrl+click it into your gear, change its optic, magazine and other parts like on any weapon. Drag the primary and the second primary onto each other, or pick "Swap with primary" / "Swap with second primary" in the right-click menu, and they trade places. A double click on a rifle with your hands full puts it on your back when that is free. The card's corner shows that mod's own switch key. Everything goes through that mod's own way of keeping the weapon (its variables, the weapon hanging on your back, with KJW's its weight in ACE), so its key switches to a rifle put there in the window as to one it put there itself; KJW's blacklist and whitelist decide what may go on the back. KJW's mod keeps the back weapon of the player only, WebKnight's of any soldier - your subordinates' too.

### Changed

- With WebKnight's Two Primary Weapons, a move in the window that empties your hands no longer brings the weapon on your back into them: it now has a slot you see and move yourself.

## 0.6.32 - beta

### Added

- Size menu in the window (issue #51): a new button in the header, beside the palette, opens a popover with a slider for **Tiles** (the tile scale), **Text** and **Rows per page**. The window grows and shrinks behind it while you drag - no reopening. "Default" takes all three back. They are your CBA client settings, both ways: what you set here is saved there, and a change in CBA's Addon Options shows at once in an open window and in the popover. A size the server forces is greyed out.
- Text size (`aio_gui_textSize`, client, 0.8 to 1.4, default 1): the window's words on top of what the tile scale gives them - larger words on small tiles, or smaller ones. The 12-pixel floor that keeps them readable stays.

### Changed

- The tile scale (`aio_gui_cellScale`) and the rows per page (`aio_gui_pageRows`) take effect at once in an open window instead of at the next opening; the tile scale moves in steps of 0.05.

## 0.6.31 - beta

### Changed

- Quick move (double click, F) with nothing being looted no longer drops the item at your feet: it moves it within your own gear - out of the backpack into the vest, then the uniform; out of the vest or the uniform into the backpack, then the other one (issue #50). Dropping stays on G. Seated, it still goes into the vehicle.

### Fixed

- Telling a soldier you lead to open his inventory (command menu) opened your own gear instead: the window now shows your gear with his beside it, whole, as for any person - he has to stand next to you (issue #48).

## 0.6.30 - beta

### Fixed

- Without ACE, the line that says why a reload or a throw was held back ("Use items from ..." set to Nothing or Only whitelisted) and the arsenal's "removed, as they did not fit" came as the game's hint box in the corner of the screen, which stays there; they are CBA notifications now, as every other short message without ACE.

## 0.6.29 - beta

### Added

- Grid panel in the vanilla Virtual Arsenal (issue #45): with the uniform, vest or backpack picked, the same grid as in ACE Arsenal opens beside BI's list - drag rows from the list onto a free spot, sort and turn tiles, drag them out or right click to take them out, the wheel and Ctrl+wheel, the staging space. BI's own "+" and "-" are followed, and the counts and load bar in BI's list follow the grid. The server setting "Vanilla Virtual Arsenal" has a new choice, "Vanilla with grids" (`"grid"`); without ACE the default keeps the vanilla arsenal with the grid panel.

### Fixed

- With "Open ACE Arsenal", every vanilla arsenal opened wrote a script error to the log when the mission did not set `aio_arsenal_biPassThrough`.

## 0.6.28 - beta

### Changed

- ACE is optional (issue #43): CBA is the only requirement. Without ACE, the inventory, looting, the hotbar for grenades, magazines and food, the weight tiers and the setup wizard work as before; the grid in ACE Arsenal, magazine repacking and treating from the hotbar need ACE and are simply not there. Where ACE gave the answer - the player's unit, whether a unit is awake or may handle something, a unit's name, a short message at the bottom of the screen (CBA's notification without ACE) - the engine's own is used without it (`aio_main_fnc_isAwake`, `fnc_canInteract`, `fnc_unitName`, `fnc_showText`, the `PLAYER_UNIT` macro). Without ACE the weight tiers slow the player through the engine's own sprint and walk switches. `hemtt launch noace` starts the test scene with CBA alone.

## 0.6.27 - beta

### Fixed

- Inspect card 3D view: moving the camera with the middle mouse button went the wrong way across - the item follows the mouse now.

## 0.6.26 - beta

### Fixed

- Inspect card 3D view: holding the middle mouse button did not move the camera - the engine reports that button to no control, so the frame now asks for it itself while the mouse is over the view.

## 0.6.25 - beta

### Changed

- An item let go on the loot column off its grids goes onto the ground now, whatever container the column shows - before, it was pushed into the container at the top (a desk, a crate) and refused there when it did not fit. Quick move still fills the first open container.
- Inspect card 3D view: holding the middle mouse button moves the camera across and up or down (at most the item's size away; a double click puts it back), and a uniform shows as it is worn - its soldier model in the uniform's textures - instead of the bundle it lies on the ground as.

## 0.6.24 - beta

### Changed

- Inspect card 3D view: rendered at 2048 x 1024 instead of 1024 x 512, so the item is sharper and its edges smoother.

## 0.6.23 - beta

### Fixed

- A weapon lying turned showed none of its attachments (a suppressor, an optic): they are drawn onto its picture before it is turned now, so they turn along.

## 0.6.22 - beta

### Fixed

- A turned picture (a weapon turned with R while dragged) flashed white for a moment before it showed: it now comes in see-through and gets its colour a few frames later, once the engine has drawn its texture, and the texture is taken anew in the very next frames, not only after a tenth of a second.

## 0.6.20 - beta

### Fixed

- Inspect card 3D view: after turning the item, the 2D/3D switch went behind the view and could not be clicked - the area that turns the item lay under the switch too, and a held control is drawn over everything. It now leaves the switch out.

### Changed

- Inspect card 3D view: the item fills more of the box at the start, several notches of the wheel zoom as far as they turn, and Arma's own magazines show their real model instead of the ammo box they lie on the ground as.
- Custom tile colour: picking one also takes away an earlier "No colour" of the item, so Default goes back to its category's colour.

## 0.6.19 - beta

### Added

- Single slots that grow with their item (issue #42): in the setup wizard's Containers step, a single slot ("One item, any size") has a second switch, "Grows with the item". Such a slot takes the size of the item in it instead of drawing it scaled into the slot - a 1x1 slot holding a 3x3 item becomes 3x3 - and is its drawn size again while empty. The compartments after it move aside: flowed ones by the flow, on a painted canvas everything right of the slot moves right and everything below it moves down by what it grew. In the rules text it is the word `grow` instead of `one` (`grid=1x1:grow`). Only the view changes: the places and the multiplayer checks keep the slot as drawn.

## 0.6.18 - beta

### Added

- Custom tile colour per item (issue #41): the item editor's Colour row has "Custom...", which opens the colour picker; Apply gives the item its own tile colour, shown as a swatch beside the chip. It goes before any category's colour - picking a category or "No colour" takes it away again. In the rules text it is `color=c83232` (six hex digits, as a category's).

### Changed

- Inspect card 3D view: the 2D/3D buttons are one switch, the 3D box is twice as wide as high so the item is no longer squeezed, the controls are written under it instead of in a tooltip, dragging turns the item the way the mouse goes and faster, and the world behind the window no longer changes its brightness while 3D is on.

## 0.6.17 - beta

### Added

- 3D view on the inspect card: a 2D/3D switch in the corner of its picture shows the item turning in a lit scene of its own, right in the card - drag to turn it round, the wheel to zoom, a double click to reset. A weapon shows with its attachments. Only for items with a model of their own (not for those with only the stand-in ammo box, such as most ACM medical items), and only with Picture-in-Picture on in the video options, which renders it. The choice is kept. Built on the showcase of KPBLM Item Preview, with its author's permission; that mod is no longer needed, and "View in 3D" left the context menu.

## 0.6.16 - beta

### Fixed

- Tile colours (issue #40): "No colour" and an item in no category now give the plain tile - before, they fell back to the look's hint of the item's kind, so a medical item stayed green and a magazine kept its ammo colour. "No colour" was lit already when none of the item's categories had a colour, so picking it wrote nothing. The setup wizard's tile preview follows the categories and the colour as they are picked, not the rules in effect.

## 0.6.15 - beta

### Changed

- KPBLM Item Preview: "View in 3D" is only in the context menu (no button on the inspect card any more) and only for items with a model of their own - not for items that only have the stand-in ammo box, such as most ACM medical items.

## 0.6.14 - beta

### Fixed

- An item in several categories took the wrong tile colour: picking a category without a colour of its own in the Colour row still showed another category's colour, and the row could light a different category than the tile used.

## 0.6.13 - beta

### Added

- Works with KPBLM Item Preview: the context menu has a "View in 3D" entry that opens that mod's 3D showcase for the item. Closing the showcase brings the window back as it was.

## 0.6.12 - beta

### Changed

- Setup wizard, Containers: a right click on a cell of the painted canvas picks its compartment, whatever colour is the brush; the single slot ("One item, any size") says what it does beside its chip (issue #38).

## 0.6.11 - beta

### Added

- An item in several categories can say which colour its tile takes: `tint=tool` takes that category's colour, `tint=none` the look's plain tile, without it the first. The setup wizard's Items step has a Colour row under Category: a chip for each category ticked and No colour, the one in effect lit (issues #37, #38).
- A container's compartments that take only some categories can say which picture they show: `show=food` that category's, `show=all` a small picture of each in the compartment's top left corner, on top of the items too (the corner icons are back as an option), `show=none` none, without it the first. The wizard's Containers step has a Picture row under the compartment's attributes - a chip for each category it takes, Small, all in the corner, and No picture -, and its preview follows it (issues #37, #38).
- An item can be in no category at all: untick every category in the Items step (`cats=none`). A compartment that takes only some categories does not take it; its tile keeps the look's plain colour.

### Changed

- The setup wizard has a look of its own: the plain theme, whatever colours, gradients and transparency are picked for the inventory - a see-through inventory no longer makes the wizard see-through too.

### Fixed

- Setup wizard, Items: the picture's Zoom and place steppers sit right beside the preview again - with a small item they stood far off to the right.

## 0.6.10 - beta

### Fixed

- Pressing on the window - a tile, Sort, a fold tab - no longer hides the turned pictures and the tip at the mouse while the button is held. The control pressed took the focus, and the engine drew its whole column over everything made on the window, the turned pictures and the name at the mouse among them (found in game). A button of the window's own now gives the focus back at once and gets its click at the release (`ctrlActivate`, once, when the mouse is still on it); the tip stays for the press and is read again once a click drew its button anew (Sort shows the next order right away) (issue #28).

## 0.6.9 - beta

### Changed

- Setup wizard: the custom override shows as you type the start of a class name - `B_Assault` offers `B_Assault*` as well, no `*` needed (it shows when classes start so).

## 0.6.8 - beta

### Changed

- Setup wizard, Items and Containers: "Edit all" is replaced by custom overrides. Type the start of a class name and a `*` (`B_Assault*`) and an entry of its own shows above the classes found: "B_Assault* - custom override", with how many classes it covers. Picked - after a question the first time -, the editor shows the first of them and what you apply is the one rule `class=B_Assault*` for all of them, the classes a mod adds later too. The overrides you have show in the list as such entries (all of them with nothing typed). The mod filter stays (issues #31, #32).
- Setup wizard, Categories: a click on a category's colour opens a colour picker - the colour square and hue strip of the window's colour panel, the hex digits, Default and Apply. The switches in front of the rows and the row for colouring several at once are gone (issue #33).

### Fixed

- Turned pictures (0.6.7) no longer go blank when the tiles are drawn again - after a right click, say: a new control showing a turned texture gets it empty from the engine until the texture is drawn again, which now happens every time, and the window checks twice a second that every turned texture it shows is still there (issue #28).
- Setup wizard, Categories: "All" of the old mass edit raised a script error (fnc_drawCategories line 214) - gone with the row.
- A button's tip (Sort, fold a box, ...) stays while the button is clicked: the engine reports the mouse leaving a button as it is pressed.

## 0.6.7 - beta

### Fixed

- A weapon or other item turned with R no longer looks squeezed: its picture showed short and fat in the tile and on the dragged ghost. Arma turns a control in its UI units, which are not square to the screen's pixels, and cuts the picture to the control's rectangle before the turn - no size or order of the control's own got around that (measured in game). The picture is now turned inside a texture of its own (ui-to-texture, `aio_gui_fnc_turnedTexture`): square, with the picture in its own shape, and shown on a plain square control, so it comes out exactly as the item lies. Two small textures per turned picture, made once per game session (issue #28).

## 0.6.6 - beta

### Fixed

- Setup wizard, Categories: giving a built-in category (Medical, Ammo, ...) its first colour raised a script error - the row it changes was read before anyone asked whether there was one. The colour is now set without it and shows on the tiles as soon as the setup is saved (issue #30).

## 0.6.5 - beta

### Fixed

- Helmet on Ass - Helmet Slinging (Workshop 3487820370): a slung helmet or facewear no longer shows as loot. That mod hangs it on you with a ground holder of its own (`hoa_groundholder`, `hoa_groundholder_facewear`), which the vicinity box took for a pile on the ground - and an item dropped beside you could go into it. Such holders are now left out of the nearby list, never joined by a drop and not opened from the engine's inventory action (`aio_storage_fnc_isForeignHolder`, issue #36).

## 0.6.4 - beta

### Added

- Wildcards for class names: `class=USP_AssaultBackpack*` is every class whose name starts so - all colours of a backpack in one rule, and the classes a mod adds later too (3 letters at least before the `*`). The old tables (grid sizes, stacks, cells per container) take `Class*:...` as well, and the tips of those CBA settings and of the rules text now explain every way to name classes, with examples (issue #31).
- Setup wizard, Items and Containers: a mod filter over the list ("All mods" or one mod) and "Edit all N": with a search or a mod picked, what you apply on the right goes to every class found, in one undo step. A search like `USP_AssaultBackpack*` is written as the one rule `class=USP_AssaultBackpack*`, anything else as a rule per class. The classes it goes to are lit in the list (issue #32).

### Fixed

- Setup wizard, General page: the cross at the end of a line of "What you changed" takes that change back again - the line under it took the click and opened the class instead (issue #29).

## 0.6.3 - beta

### Fixed

- Import in the setup wizard reads `cba_settings` lines of the old name (`force einv_gui_searchTime = 0.5;`) as the new one (`aio_`), so the server settings saved before the rename can be brought over: ESC > Options > Inventory setup > Import.

## 0.6.2 - beta

- The mod is now called AIO - Arma Inventory Overhaul (was Enhanced Inventory), and so is everything in it: the mod folder is @aio, the prefix of its addons, classes, functions and settings is aio (was einv). **Everything saved before starts over:** CBA settings and keybinds, the colours, the hotbar, a server's setup in the wizard. A setup exported from the wizard before (headed einv1) still imports.

### Added

- Page Up / Page Down turn the page of a tall crate or vehicle: the box a dragged item is over, else the box under the mouse, else the one box with pages on the window - an item can be carried to another page of the same box. The drag hint says so where a box has pages.
- Import and Export in the colour panel (beside Reset all): Export puts your colours as text on the clipboard and in a field to copy, Import takes text pasted into the field. The same text is a client setting, Colours (text) (`aio_gui_paletteText`, Configure Addons - Client, General): it follows the colour panel, and text pasted there is taken. A server or mission that forces it gives everyone those colours and hides the colour button.
- Where the titles' gradient shows, part by part, in the colour panel (Titles row, "Shows on"): Titles, Headings, Names, Counts, Buttons (and the key hints), Other text and Mouse (the name and tips at the mouse). By default the titles, the headings and the mouse's. Counts take the gradient's start colour - too short to run. Most styles bring a gradient of their own; Classic, the default, runs plain. The Gradient switch turns it off.
- Tips of the window's buttons and fields (fold a box, sort, close, the colour panel, ...) show on the same round glass as the name at the mouse instead of Arma's square tooltip box.
- Tile colours per category in the setup (General step, Categories card): each category can give its items' tiles a colour (`category=medical > color=C83232` in the rules text, saved and exported with them). A switch on each row selects it for the mass edit below the list, which colours all selected categories at once or clears them. An item in several categories takes the first one's colour.
- Works with Better Inventory (`compat_betterinventory`): its inventory handler no longer starts a script at every opening that waits for the vanilla inventory this window replaces (they piled up for the whole mission).
- Works with WebKnight's Two Primary Weapons (`compat_wbk_twoprimary`): when a move in the window leaves your hands empty, the weapon on your back comes into them, as that mod does in the vanilla inventory. The weapon on the back of WebKnight's or KJW's Two Primary (and Secondary) Weapons never opens as loot, so it cannot be taken out twice; other things hanging on a soldier (BackpackOnChest's pack) open as their mod asks.
- Rotate key (`aio_gui_rotate`, Configure Addons - Controls, R by default): turns the item you drag. The drag's hint names the key you set. Quick move and Drop were already keybinds.
- Mavic 3 - Improved (Workshop 3401580668) works with the window, new optional addon `compat_mavic` (loads only with that mod): dropping a Mavic item on the ground - drag out of the window, the drop key, Drop in the menu, the hands' queue - deploys the drone again, by the mod's own function on the dropper's machine. The mod listened for the engine's "Put" event, which a drop through this window never raises, so the item just lay there. A deployed drone has ACE interaction > Pack up drone, which asks the grid for room instead of the engine's load and never loses the item: if the mod's own pack-up does not get it into a container, it is put into one with room, else on the ground beside you (the mod's own action did nothing once the engine thought you were full, and deleted the drone anyway). `fnc_opPutGround` raises the local event `aio_storage_groundPut` [unit, payload, piles] for such addons.
- Search starts on click (server setting `aio_gui_searchOnClick`, Looting and searching, on by default): a box with unsearched loot shows its caption chip with a Search button and waits for it; only one box searches at a time, and a click on another box pauses the running one and searches the clicked box first, then the paused one goes on. Off starts every box by itself, as before.
- ACE Arsenal and Enhanced First Aid Kits (issues #4, #19): the kits button in ACE's left bar (that mod's kits tab) gives the panel a section under the backpack for the kit picked in the tab's list, "Kit: <name> (<used>/<room>)", with the uniform, vest and backpack folded above it and the shared staging space below; picking another kit there switches the section and keeps the scroll. Items are dragged from the tab's list into the kit's grid (onto the free cell let go on, else the first that fits; red with the reason when the kit refuses), out of it onto the list to take them away, and between the kit, your containers and the staging space, in either room mode; Ctrl+wheel adds or takes one and right click > Remove takes a tile out. With a grid of its own the tab's rows grey where no cell is left. The kit type's Arsenal setting (Remove only lets things out, not in) and "Use CBA default" (locked) count as in that tab, what the tab staged is written before the panel changes the kit, the panel redraws when the tab changes it, and a kit taken away in the panel - or left in the staging space when the arsenal closes - gives its instance back to that mod's pool. A kit not in your gear or the staging space shows "Take the kit first". The other tabs show no kit grid; a drop on a kit's tile there still packs into it.
- Pages for big containers: a compartment of what you loot (a crate, a vehicle) taller than "Rows per page of a container" (`aio_gui_pageRows`, per player, 4 to 39, 10 by default, 0 or 40 for no pages) shows that many rows at a time. A bar under it turns the pages: a round arrow button at each end (its surface fades light under the mouse and out again, dimmed when there is no page that way; the hit area is the button and 2 pixels around it), and the bar says in one line where you are and what lies elsewhere - "Page 2 / 5 · +37 items on other pages", with "· 12 queued" when moves of the hands' queue wait on tiles of other pages. On the last page the bar itself says "Last page · 256 items on earlier pages", with the arrow back lit and its icon in the accent, so a box that opens on its last page is not taken for an empty one; a click on the words jumps to the first page (a last page that would hold only the spare rows after the last item is no page: the rows join the page before it). Nothing lies over the tiles. A page ends above a tile that would be cut, so every tile lies whole on one page. The pages replace the folded empty rows for such a box: there is no "+32 empty rows" line under it and the pages end two rows after the last one in use. A dragged item held over the outer third of the bar on either side turns the page after a short moment (and again while it stays), so it can be let go on a page that is not shown; let go on the box or on the middle of the bar it lies in the first free spot of the whole container, as on the fold line. Quick move, Take all, Sort and placing use the whole container - the pages are only the view - and only the shown page's tiles and cells have controls, which makes a crate with hundreds of items much lighter for the engine to draw. Turning a page draws only that box. The page is kept for the container for the mission. The wheel keeps scrolling the column (a column with several boxes needs it); your own gear is never paged; selecting (Ctrl+A, Shift+click) works on the shown page.
- The search finds an item on any page: the search field (the tiles that do not match fade, as before) now looks at every page of a paged box. Typing turns each such box to its first page with a match when the page it shows has none (it stays while it still shows one); the bar's arrows wear a small mark with the number of matches before and after the page, the bar's text counts the matches on other pages, and emptying the field gives back the pages the search moved (not one you turned yourself).
- Drop on a key you choose: a CBA keybind in Configure Addons (`aio_gui_drop`, "Drop (inventory window)", G by default, next to the quick move). It drops the selection, else the tile under the mouse, takes off and drops the item of a worn slot, empties a hotbar slot and takes the item out on ACE Arsenal's panel; the footer shows the key you set and leaves the hint out while it is unbound.
- The hands' queue: what takes the hands waits its turn, shown only in the caption line of the box it comes from. The quick move (F, double click), Take all, Put all in and dropping with the drop key or Drop in the menu each go one item after another, the hands' time per item; the caption line (the bar with Take all and Sort) gets a small chip: a ring that goes round, "Grabbing items 3 / 12" (or "Putting items away ..." for Put all in and the quick move into a box, "Dropping items ...", "Moving items ..." between own containers, "Changing gear ...") and a red cross that cancels what still waits of that box. The waiting tiles are tinted in the accent colour and their picture fades; they have no ring, number or circle (a click on one, or Cancel in its right click menu, still takes it out of the queue, and closing the window cancels what still waits). **A drag never waits**: what you let go of lands at once, within a container, onto a slot, between containers and onto the ground, and so does a group dragged together. When an item is sent it goes exactly as before, so multiplayer works as it did - nothing is reserved or changed before, and a move that fails (the item is gone, no room left) shows its hint while the queue goes on. Rearranging within a container, turning, splitting a stack and ACE Arsenal's panel stay instant. Server settings on the wizard's General page, under "Looting and searching": the three times "Time to drop an item" (`aio_gui_handDrop`, 0.3 s), "Time to move to another container" (`aio_gui_handMove`, 0.4 s) and "Time to put on or take off" (`aio_gui_handEquip`, 1 s), 0 for no wait; and four switches for what waits at all - "Quick move waits" (`aio_gui_waitMove`, on), "Dropping waits" (`aio_gui_waitDrop`, on), "Uniform, vest, backpack and helmet wait" (`aio_gui_waitWorn`, off: they are put on and taken off at once) and "Equipping other items waits" (`aio_gui_waitEquip`, off). The times do not depend on an item's weight.
- Searching, as Tarkov shows it: an item not searched yet is a diagonally striped tile in its real footprint (no "?", no ring and no magnifying glass on it). How far the search is shows only in the caption line of its box: a ring that goes round, "Searching 0:07" (the time that is left) and a red cross that stops the search of that box; a stopped box says "Stopped 0:07" and its button reads "Search" - it takes the search up again from the next item. The tiles are revealed one by one as before.
- A strip of categories at the side of a loot box (not on your own containers): All, weapons (with their parts), ammunition, gear and clothing, medical, food and drink, tools and electronics, other. A click shows ONLY that kind of item in the box - the rest is hidden, and the cells it lay on show as the empty cells they look like (the search field still dims what it does not find, on what the category leaves: a tile has to match both); a paged box shows only the pages that hold a match - its bar counts them ("Page 1 / 2" is the first of the two pages with a match), its arrows turn to the next page with a match and are off when none lies that way, and a category with no match in the box says "Nothing of this kind here" - and turns to the first page with a match, the bar saying how many matches lie on other pages; a click on the same icon, or on All, shows everything and gives the box back the page the choice moved it from - also while another box still has a category chosen. Hidden items are still in their cells (a drop from another box on such a cell lays the item in the first free spot of the box, as the box's picture and the bar's middle do - never a swap or merge with the hidden item) but the mouse does not find them. The strip is one rounded bar the colour of the caption chips; the chosen one is a lighter field with a white picture (no accent colour) that ends exactly where the bar ends, round at the bar's top and bottom corners; the mouse resting on an icon lights its field a little and shows its name. The strip takes its room from the box's picture (which gives way in half cells), not from the grid, and is left out where the column cannot spare it.
- Tile scale (`aio_gui_cellScale`, 0.8 to 1.3, per player): larger or smaller cells and pictures, from the next opening. Where both columns would no longer fit the screen the largest scale that fits is used and the RPT says so once; ACE Arsenal's panel caps it for itself so its ten columns still fit beside ACE's list.
- Rounds on magazines (`aio_gui_magazineText`, per player, beside the fill bar): off hides the "17/30" on magazine tiles and keeps the fill bar.
- Where other storage opens (`aio_gui_lootSide`, per player, "Enhanced Inventory - Client", General): by default your own storage column stays at the right edge and the column of what you loot (the ground, a crate, a vehicle, a body, what lies nearby) opens left of it, in the place between your equipment and your storage, so nothing you were looking at moves when a pile appears; "Right of my storage - my storage moves aside" brings back the old order, with the loot column at the right edge and your storage moving in. The camera on the soldier moves to the narrower middle in both without ending, so third person stays; kit windows, drags between the columns and quick move work as before. An open window follows a changed setting at its next build.
- Camera when opening (`aio_gui_cameraDefault`, per player): the soldier (third person, as before) or off (first person). The header's camera button still turns it for the open window; the choice is no longer remembered in the profile.
- The RPT names why the window closed, one line each time: `window closed: <reason>` (a movement key, Escape, the Gear key, the close button, the unit died or passed out, the vanilla inventory under it, another mod or script, ...).
- Weight: the CBA setting "Weight tiers" (`aio_weight_enabled`) switches the tiers off completely - no sprint block, no walking only, no extra fatigue, no tier messages; the weight card shows only the kilograms and ACE's own fatigue works alone.
- ACE interaction "Inventory" on other people (new optional addon `compat_ace_interaction`, loads with ACE's interaction menu): opens them as the action menu's "Inventory" does, under the same "Living persons" settings and reach.
- The rules selector `all`, everything else (`all > size=1x1 stack=10`, `all kind=uniform > grid=5x5`), which is asked after the preset and before the built-in answer, so it fills only the gaps - a rule, a table, a mod's config key or a preset rule with a condition still wins; a preset's own rules without a condition (its everything else) give way to it. The setup wizard's General page writes one for each kind of container.
- ACE interaction "Inventory" on vehicles (cars, tanks, static weapons, helicopters, planes, boats; `compat_ace_interaction`): opens the window on the vehicle's cargo as the action menu's "Inventory" does, shown only on foot within reach, for a vehicle with a cargo space or a grid of its own that is not locked to the player.
- Kits of Enhanced First Aid Kits and pouches of Enhanced Utility Pouches get cells of their own if you want: a new container kind `kit` (the kit types that mod registers, prototypes and the instances it makes of them), with a "Kits" chip in the setup wizard's Containers list, kits in its tree view and the same Paint / Blocks editor, Export and Import. Without a grid of its own a kit stays as it was - Enhanced First Aid Kits' capacity limits what goes in and its window's grid grows ("Now: capacity 35 (EFAK)"). Once a rule (`class=efak_IFAK+ > grid=4x3`, `kind=kit > grid=12`; the wizard writes the first, which reaches every kit of the type players carry) or the class's config key (`aio_grid = "4x3";`) gives it one, its cells are all its room: the capacity no longer counts in the inventory, in kit windows (the title says "8 / 12 cells") or in ACE Arsenal, where an item dragged from ACE's list onto a kit's tile in the panel is now packed into that kit (as many as the kit takes; the kit type's Arsenal setting in Enhanced First Aid Kits decides whether it may be filled there). Kits keep their sizes and stacks: `kind=item` and the presets' item groups still reach them, `kind=kit` reaches only kits. `aio_compat_efak_fnc_roomMode [kit]` says which counts, "capacity" or "cells".

- A picture of its own per item: the new rule value `picture=` (`class=My_Kit > picture=/A3/Weapons_F/Data/UI/gear_acc_rail_ca.paa`) and the item config key `aio_picture = "a3\ui_f\data\gui\cfg\hints\gear_ca.paa";` show another texture instead of the one the item's config names. A rules text writes the path with forward slashes, a space as `%20` and any other special character as `%XX` (a backslash typed into the rules box now becomes a slash instead of being dropped); a file the game does not have falls back to the config picture and is named once in the RPT. Everything that draws the item uses it (tiles, slots, cards, the inspect card, the hotbar, a kit window's title), `getInfo` has the new keys `picture` (the one shown), `pictureOverride` and `configPicture`, and Export, Import, Review and the tree view's `class=X+` rule know it.
- The setup wizard's Items step has a Picture row under Name: the current texture path (the rules' own, else config's greyed), Pick... and Reset. Pick... opens a picker with a search over the pictures of every item the wizard indexes (by name, class or path, wildcards too; the catalog is built in the background and kept), a page of 6 x 4 thumbnails with the item's name under each - a click picks, a second click or Use picture takes it -, and a field for any texture path with a live thumbnail that checks the file exists. The preview tile, the canvas and the zoom block show the chosen picture at once; Apply writes `picture=`.
- Container pictures follow `icon=` and `picture=`: the box of a crate or vehicle in the inventory (and the ACE cargo cards) draws its picture - the rules' own, else the editor's - larger, smaller or moved and cut to the box, as tiles do; a uniform, vest or backpack box and a kit window's title picture do the same. The Containers step has the same Picture row, zoom and shift (Zoom and place) beside a live preview of the box as the window draws it, under the preview of the cells; Apply writes `icon=` and `picture=` with the cells, Back to the preset takes them away too.
- Export at the Items and Containers editors asks what for: "Config entry (for a mod)" is the config lines with the class name, as before; "Layout only (to share)" is a short text that starts with `aio-layout:` and holds the values alone (grid, size, stack, weight, name, icon, picture), no class name.
- Import at the editors no longer takes a foreign class: a layout, or config lines or class rules whose class this game does not have (another mod's, not loaded), apply their values to the class selected in the editor (the selected tree, when the edit is for one) and the result line says so. For classes the game has, a question asks "Apply to the selected class" or "Apply to the classes named in the text" - the selected class is the default when the text names one class - and a class the game lacks never gets a rule.
- Picture zoom and shift per item: the new rule value `icon=` (`class=My_Kit > icon=1.4`, `icon=1.4@0.1:-0.05`) and the item config key `aio_icon = "1.4@0.1,-0.05";` draw an item's picture 0.25 to 4 times as large in its tile and move it up to a full tile across and down (a share of the tile; the text uses a colon between the offsets because a comma ends a statement). Tiles, the dragged item (also turned with R, the offsets turning with it), slots, the equipment cards, the inspect card and the hotbar bar all draw by it, and a picture that would reach out of its tile is cut at the tile's edge. The setup wizard's Items step has a Picture block next to the preview - a zoom stepper with 50/100/150/200 % chips, Across and Down steppers and Reset - and the preview draws the real tile with the inventory's own routine, so Apply writes what was seen; Export, Import, Review and the tree view's `class=X+` rule know it. `getInfo` has the new key `icon` (`[scale, across, down]`, default `[1, 0, 0]`).
- Setup wizard, Picture row: the whole texture path is text in the field now - click it, Ctrl+A and Ctrl+C copy it (read only; Ctrl+C or Return gives the wizard its keys back) - and Pick... opens the picker (a long path used to be cut at its beginning).
- Setup wizard, Zoom and place: the steppers step 1 % (Shift and click: 10 %) instead of 5, and a small text box beside Zoom, Across and Down takes an exact number (25 to 400 %, -100 to 100 %), read on Enter or when the cursor leaves the box, cut to the range, put back if it is no number; the stepper, the preview tile and the chips follow. The quick chips stay.
- Setup wizard, picture picker: chips "Item icons", "Uniforms & gear", "Vehicles & boxes" and "All" under the search (a picture belongs to the group of the classes that own it; a crate's or vehicle's editor picture is catalogued too), opening on the group of the class being edited. It opens on the picture the class has now - the one set, else config's - ringed and on its page; the chip turns to All when that picture is in another group.
- Use from containers: three server settings, "Use items from the uniform / vest / backpack" (`aio_storage_useUniform`, `useVest`, `useBackpack`, category "Use from containers"), each Everything (default, as in the game), Only whitelisted or Nothing. Magazines, grenades, medicine, food, kits and radios that lie in a limited container are no longer *usable*: they wear a small padlock on their tile and the footer says "Cannot be used from the backpack" (or "Whitelisted: can be used from the backpack"); the hotbar will not bind them, counts only what is usable, and loads, opens or takes only from where it may ("Cannot be used from the backpack - take it out first"); the context menu leaves out Open radio, Use as active radio and CBA rows that use the item up; and the keyboard's reload key loads no magazine from a blocked container (the fullest allowed one is loaded with the game's own reload action, and with none a line names where to take one out). Weapons, attachments and clothing are never limited, nor are moving, equipping and dropping. The game's own throw key, ACE's own medical and self-interaction menus, a gamepad reload and scripts still reach every container - a mod cannot change that; the setting's text says so.
- A new rule value `use=` and item config key `aio_use` whitelist an item for containers that are set to Only whitelisted: `kind=grenade > use=backpack+vest`, `class=ACE_elasticBandage > use=uniform+vest+backpack`, `use=none` takes a broader whitelist back (a comma would end a statement in the rules text, so it joins with `+`; config also takes `"backpack,vest"`). `getInfo` has the new key `use` (the containers in the order uniform, vest, backpack), and Export, Import, Review and the tree view's `class=X+` rule know it.
- The setup wizard's Items step has a "Use from" row under Picture: a Uniform, Vest and Backpack chip each, on for the containers the item is whitelisted for, with a line of what the settings limit now ("Limited now: Backpack: only whitelisted."); Apply writes `use=`, an emptied list `use=none`, and Back to the preset takes it away.
- Use from containers, fourth option **Strict (hidden)** per setting (`strict`): Only whitelisted, and the blocked items - magazines, grenades, medicine, food, kits, radios that are not whitelisted for that container - are kept out of the container's cargo altogether, in a hidden holder on the unit (a public variable, `aio_storage_hidden`, no object), so nothing but Enhanced Inventory can reach them: not ACE medical or rations, not the engine's reload or throw, not ACE Advanced Throwing, not a script's `items`. They still show as the container's tiles with a small crossed eye after the padlock ("Hidden: kept out of the backpack, so nothing else can use it"), move, drop, go onto the ground and into crates and slots, weigh (their whole mass goes through ACE's virtual load) and keep their places; whitelisted items stay in the container and work as usual. A new op `strict` keeps holder and cargo in line on the unit's owner (what a script, a loadout or ACE puts into a Strict container is hidden a moment later; switching the setting back gives everything back), every few seconds for every unit here with a holder. On death everything goes into the body's containers (looting works), on taking a uniform, vest or backpack off into that item, while an arsenal is open on your machine into the containers (and back after). A CBA loadout set on the unit replaces the holder with the loadout; a container swapped, dropped or replaced by another mod takes its hidden things with it where it still exists. Honest limits in the setting's text: loadouts saved outside an arsenal lack the hidden items, radios and kits in the holder are unknown to their mods, a Zeus editing a remote player does not see them, and it may misbehave on respawn or with Zeus - use only if you need it. `aio_storage_fnc_hiddenCounts` and `fnc_hiddenClasses` give what a container's holder keeps, for anyone counting cargo by hand.
- Use from containers, tighter: a reload from the scroll-wheel action menu, a gamepad button or a script no longer keeps a magazine out of a closed container. The player's magazines are noted by id once a second and after every move (`fnc_useTrack`); when the game's "Reloaded" event shows that the loaded magazine came from a container that is closed to it (`fnc_onReloaded`), the reload is taken back a frame later (`fnc_reloadUndo`): the magazine goes out of the weapon and back into its container, the magazine the weapon had goes back in, every step is checked by counting so none is lost or doubled, a line says "Cannot reload from the backpack.", and the fullest magazine that may be used is loaded instead. The throw key holds back too (`fnc_throwGuard`): with only closed grenades left the game's Throw key does nothing and says where to take one out, a selected throwable that is closed moves on to one that may be thrown, and ACE Advanced Throwing's "Prepare grenade" is blocked through ACE's `blockThrow` status effect while nothing may be thrown (`fnc_throwTick`). The settings' texts and the README now list exactly what is enforced and what is not (ACE medical and rations and other mods that read the unit's items, ACE Advanced Throwing's choice of throwable, a closed copy of a type that also lies in an open container, scripts).
- Items swap places when you drag one onto another (Tarkov's behaviour): let go of a tile over a taken tile and, when both fit the other's place, the dragged one lands where you hold it and the other goes to the cell the dragged one came from - in one container or between two (own gear, crates, the ground, bodies and living persons by their settings), in one transaction through the hub (`exchange` in `fnc_sendMoves`: take both, put both, nothing lost or doubled; within one container a `placeMany`). The footprint of both tiles shows in the accent colour with "Swap places with <name>" in the footer. Only a plain tile on a tile of another class: the whole of a stack, the footprint over exactly one other tile, that tile finding room at the cell you came from (as it lies, else turned); repacking magazines, loading and attaching, and putting into a kit keep what they do (a stack of the same class is never swapped), and a pile on the ground never loses its last item that way.
- Hotbar: drag a filled slot of the bar to rearrange or remove it - let go on another slot and the two swap, let go anywhere outside the bar and the binding is removed (the item stays where it is), let go on the bar between its slots and nothing happens. The ghost fades where it would be removed and the footer says what letting go does. G (or Delete) over a slot still clears it.
- Shift+click on a stack splits it: half goes onto the nearest free cell of the same container as a stack of its own. Dropping on a free cell no longer joins a stack of the same class elsewhere in the container, and part of a stack let go in its own container is split off onto that cell. The storage keeps them apart now (see below); `aio_storage_stackSplits` switches the window's side of it off again, then Shift+click selects a range and drops join as before. Quick move and Take all keep filling partial stacks.
- Separate stacks in the storage: two stacks of one class lie apart in one container (5 of 10 on one cell and 1 on another stay two tiles). The places' records of a stackable tile carry how many it holds as an eighth element; `fnc_getContents` cuts the cargo along them and reconciles with what the cargo really holds, so an item added or taken by the engine, a script or another mod is never lost or doubled (surplus tops up the last stack with room, then opens new ones; missing items come from the last stacks first). Records without a count - older saves, loadouts - read as before. Part of a stack taken out lowers its own tile's count; a put without a cell joins the stacks with room first, which is what Quick move, Take all, Sort and the plan do. New op `split` (part of a stack to a stack of its own, on a cell or the free spot nearest to the source) and the options `separate` and `merge into` on the ops `put` and `move`; kits keep working without them.
- Dropping on a stack of the same class with room merges into that very stack: the footprint lies on it in the accent colour with "Add to the stack of ...", as many join as fit (all, or what the wheel left) and the rest stays where it lay, with no free cell needed. Within one container it is a take and a put into that stack in one transaction.
- Right click menu, "Settings for <name>" (only for whoever may open the setup wizard, `aio_setup_fnc_canOpen`): on a tile, a worn slot, the box of an opened uniform, vest or backpack and the free cells of a crate or vehicle. It closes the window and opens the wizard at that item's page - Containers for what holds things (uniform, vest, backpack, crate, vehicle, kit), Items for the rest - with the class picked. The step is found by its id in `aio_setup_steps`, so the page order may change.
- Setting "Item names on tiles" (`aio_gui_tileNames`, per player, General, off by default): the short name in the top corner of every tile. Off, the tiles show the picture alone (count, rounds and marks stay) and the name still shows at the mouse. ACE Arsenal's panel follows it; the setup wizard's preview always shows the name.
- Setup wizard, General: the first page, with the settings that hold for everything. Under *Containers* each kind - uniforms, vests, backpacks, vehicles, crates - is Auto, the size its load gives, or Fixed, every container of the kind the same size across x down (all uniforms 5x5 is one row; the rule `all kind=uniform > grid=5x5`, so a class with a rule of its own or a mod's `aio_grid` still wins), each with a small reset button back to Auto. *How room is worked out* explains in plain words, with the numbers as they are now, how a load turns into cells for each kind of container, how big an item is and what stacks, and holds the load per cell (`cell=`, with its reset). Import, Export and Reset to default are in its top row.
- Setup wizard, server settings: every setting of the mod that is the same for everyone (searching, living persons, weight, the hotbar, repacking, locks, the vanilla arsenal, the players' colours, ...) is a control of the General page - a switch, a stepper, a drop-down, a text box, grouped by topic, the description in the tooltip - with a small reset button while it is off its default. Each is at the same time a CBA setting of its own under its old name, a row of CBA's Addon Options > "Arma Inventory Overhaul - Server" sorted into the same topics: the two are linked 1:1. The wizard shows the values in effect and Save writes each one you changed through CBA, into the place CBA's own Server tab (in Eden its Mission tab) writes to, so CBA's menu shows it; something set in CBA's menu shows in the wizard, an open wizard included (its row follows at once unless you changed that setting yourself). Only what you changed is written, so a value the mission sets is never copied into the server's profile; a setting the server's or the mission's `cba_settings.sqf` sets is greyed. A short line at the top of the General page and the first row of CBA's Server page ("Also in the setup wizard (recommended)") say so. Settings are registered with `aio_main_fnc_addSetting` (the same arguments as `CBA_fnc_addSetting` less the category and the scope); CBA reads, saves and broadcasts them as any other setting, and `cba_settings.sqf` lines for their names (`force aio_gui_searchTime = 0.6;`) work - the wizard's Export gives them. What a player sets for themselves stays in CBA's menu. The one text box of the test builds 0.4.27 to 0.5.42 (`aio_main_settings`) is gone; what is still saved in it - the server's profile or file, a mission, a scenario - is moved into the settings of their own by itself (`aio_main_fnc_migrateSettings`; the server's profile once and for good, a scenario as the wizard or CBA's menu opens in Eden).
- Setup wizard, a small reset button beside every setting of the General page and beside the size, stack, weight, name and use of an item and the cells of a container, there only while the value is not the default (what the class would be without a rule of its own for it); a click takes it back at once. The header's "4 changes" opens the list of what Save would store, with a cross to take each change back.
- Stack whitelist: the default preset lets a short list of consumables stack - bandages, tourniquets, injectors and small infusions of ACE and ACM ten to a tile, sutures, cable ties and earplugs twenty, rations, splints, bigger infusions, chest seals and first aid kits five, the heaviest infusions and blood bags two. The rules are keyed by class (`@stack_10: class=ACE_fieldDressing|ACM_IV_16g+|...`), so they match nothing where the mod is not loaded; a rule of the text for a class wins over them. Chalk, anything that is a magazine to the game and what keeps a state of its own (canteens, fresh blood bags) never stack.
- Container patterns `pouches` (magazine pouches, a tall 1x2 then a square 2x2, and so on, up to 20) and `block` (one block 6 wide) for `grid=pouches:20`, `grid=block`; they are what a vest and a uniform get when nothing says otherwise.
- Quick move on a key: F over a tile does what a double click does (moves it over, opens a uniform, vest or backpack lying in a container, moves a whole selection); the double click still works. The key is a CBA keybind in Configure Addons (`aio_gui_quickMove`, "Quick move (inventory window)") and the footer shows it as "F Quick move".
- A container whose empty rows are folded away ("+34 empty rows") takes what is dragged onto it anywhere: onto its box, the fold line under the grid, or a cell that does not take the item (taken, or the item taller than the rows shown), the item is laid down in the first free spot of the whole container, folded rows included - no need to unfold it first. The footprint shows the shown compartment at half strength and the hint says "Goes to the first free spot - the folded rows too".
- Popup windows can be dragged by their title bar: the wizard's picture picker, Export and Import (with their choice cards and text windows), Import classes, "Same as another class" and the list of changes, the confirm cards (closing with unsaved changes, resetting, deleting a preset, ...), ACE Arsenal's "Gear does not fit" card and the blocked-arsenal screen. Press on the bar (not on the close cross or a button) and move; the window follows, anything dimmed behind it stays, and it cannot leave the screen - the bar always stays reachable. A faint highlight shows the bar under the mouse. The wizard remembers where each window was let go for the rest of the session (the confirm cards open in the middle every time). Dropdown lists are not moved. Nothing runs while no window is dragged. The helper is `aio_gui_fnc_dragHandle`.
- Swapping two tiles by dragging one onto the other also works in the ACE Arsenal panel between the container and the staging space (a swap, or a tile joining a stack of its own class there); ACE is told of both classes. Within the open container it already did.
- The outline under the mouse is the square frame of the Ctrl selection (two pixels in the accent colour, no fill): every item tile in the grids (containers, the ground, vehicles, kits) and every free cell of those grids gets it when the mouse is on it. The weapon, attachment, worn gear (headgear, uniform, vest, backpack), small gear and hotbar slots keep a round ring with the corners of their own panel instead, as before. A tile gets it around its whole footprint (a long, tall, turned item too, a shaped item on its own cells), a free cell around that one cell. One outline at a time, made for what is under the mouse and gone when it leaves; it also goes while an item is held, where the footprint shows instead.
- The speaker in the header opens a sound dropdown under it (closes on a click beside it, on Escape and on a click on the speaker again): a row for each kind of sound you hear - "Moving items" (picked up, moved, dropped, put on, taken off, attached, turned), "Magazines" (loaded, unloaded, reloaded, repacked), "Opening containers", "Searching" (the rustle and an item found) and "Other" (inspecting, the click or warning of something refused) - each with a switch and its own volume slider (0 to 100 % in steps of 5 %, the percentage follows the knob as you drag); there is no master volume. Turning a switch off sets its slider to 0 and silences the kind; turning it on brings the volume back to what it was; dragging a slider up from 0 turns the kind on. A right click on the speaker mutes everything or brings it all back. The dropdown is a small card, darker than the panels behind it, with a one-pixel border and a shadow, in neutral greys (white and grey switches, tracks and fills, no accent), right-aligned to the window's right edge - flush with the Close button - under the header's line, with the same padding on both sides and the same gap between switch, name, slider and percentage. A master volume saved by an earlier build is worked into the kinds' volumes once. Letting go of a slider plays a sample. The speaker shows muted, dimmed, while nothing is audible. The volumes are each player's own, kept in the profile (`aio_gui_soundMix`) when the dropdown closes; the old speaker's muted state (`aio_gui_muted`, `aio_gui_searchMuted` before it) is taken over as "everything off". They scale what you hear only: the others near you still hear you loot as the server's setting `aio_gui_soundsWorld` says. The click of a refused opening, the blocked arsenal's sound and a repack's finished sound are played at the "Other" and "Magazines" volumes too (`aio_gui_fnc_playClass`).
- A category per item, and you can change it: the new rule value `cats=` (`class=ACE_fieldDressing > cats=medical+misc`) and item config key `aio_cat = "medical,misc";` put an item in one or more categories instead of the built-in one. The categories are weapon, ammo (magazines), grenade (new: hand grenades, smokes, flashes, 40 mm rounds, mines and charges), gear, medical, food, tool and misc. The built-in mapping moved from the window into the rules engine (`aio_items_fnc_defaultGroup`), so the loot strip, the compartments that accept only some categories and the wizard all read one answer: `aio_items_fnc_getInfo` has `"cats"` (what the rules say) and `"groups"` (what counts, never empty). The strip shows an item under each of its categories. The key is `cats=`, not `cat=`, because `cat=` already is the condition on the tile's colour.
- The setup wizard's Items step has a Category row under Use from: a chip each for the eight categories, more than one on when the item is in several, a reset button back to the built-in one. Apply writes `cats=` (nothing when it is the built-in one again); export and import of config lines and layouts carry `aio_cat`, the change list names it, and the tree view and mass edits apply it to a class and everything built on it.
- Lock a compartment to a category: after a compartment's colon `grid=` takes its attributes, `grid=1x2:ammo+1x1:grenade+6x4` (a list of categories joined with `|`: `2x2:ammo|grenade`) - only items in one of them go in, and a compartment without a list takes everything, as before. On a canvas each letter has its own: `aab/aab:a=ammo:b=grenade`. Texts without attributes are read and written exactly as they were. Storage enforces it wherever a spot is looked for or checked - the layout (so also stale place records, hasSpace and the plan), op put, move, place, place many, split, quick move, take all, the migration of overflow and the arsenals' checks -, so an item never lands in a compartment that refuses it on any machine: it goes to another compartment or counts as no room. Dropping on a refusing compartment shows the footprint red with "Only magazines here"; an empty locked compartment shows a faint picture of its category.
- Single slots: `grid=1x1:grenade:one` (the word `one`; `2x2:ammo|one`, `aab/aab:b=one`) is a compartment that holds one tile, whatever the item's size, and the item takes the whole compartment: a 2x2 grenade in a 1x1 loop is drawn scaled into it, the layout never moves, and lifted out the item is its own size again. A stack counts as one tile. The place record is the slot's box, 0, 0, so records stay valid and every machine agrees.
- The setup wizard's Containers editor (Blocks) has two rows under its tools for the picked compartment: Accepts (All or chips for the categories) and "One item, any size". Each compartment shows what it takes under its cells. The Paint way has the same two rows for every compartment it paints: a stepper "Compartment 2 / 5" and the chip "Select on canvas" (a click on the drawing picks the compartment instead of painting) choose it, the picked one is framed in white, and Apply writes the canvas letters with the attributes (`aab/aab:a=ammo:b=grenade|one`). The attributes stay with their compartment while you repaint (a split compartment keeps them on the larger part, a merge takes the first one's), survive switching between Paint and Blocks and "Copy cells of ...", show in Export, Import and the "What you changed" list ("takes only: Ammo; Grenade · one item"), and the preview draws the category watermark in a compartment that accepts only some.
- Dropping onto the cells of an item that a chosen category or the search field hides puts the item on the first free spot of that box ("Goes to the first free spot of this box"), never swaps or merges with the hidden item; Take all in a box with a category or search chosen takes only the items that show.
- A locked compartment always says what it takes: an empty compartment shows its category's picture large and faint, one with something in it the same picture small on each free cell (up to 12 free cells), also on every page of a paged box and in kits. Hovering a tile or a free cell of a locked compartment says in the footer what it takes ("Only medical items here", "holds one item, whatever its size"). There is no badge in the corner of the compartment (Mia, 0.5.12: the faint pictures are enough).
- Categories of your own: the setup wizard's General page has a Categories card that lists the eight built-in categories and yours with their picture, name, Picture..., a reset and (yours) a delete. Add makes a new one from a name; the names of the built-in ones and their pictures can be changed (not removed). Picture... opens the picture picker, which has a new first chip, Category icons (this mod's own icons), next to the item pictures. They are statements of the rules text - `category=bandit > name=Bandit_loot picture=/a3/ui_f/data/gui/cfg/hints/gear_ca.paa` (the picture and the name optional, at most 16 of your own, an id of letters, digits and `_`) - so they are saved on the server, reach every client and export and import with the rules (Export, Import, the lists of changes: "Category bandit: name Bandit loot"). An item is put in one by `cats=bandit` / `aio_cat`, a compartment accepts one by `grid=2x2:bandit`; the Items step's Category chips, the Containers step's Accepts chips, the strip at the side of a loot box (with more than eight categories its last field, "more", turns to the next seven), the badge and watermark, the hint "Only ... here" and the changes list all follow. Deleting one in the wizard takes it out of every item rule and every compartment that names it (one undo step); a category a text names but does not define is ignored where it is used - a compartment that named only it takes anything again - and the General page's notes say so.
- Searching can be left out for a single object, and for what Zeus places (Mia, 0.5.12). The object variable `aio_noSearch` was always read; now there is a way to set it everywhere: the Eden attribute **Skip searching** (an object's attributes, category Enhanced Inventory, on crates, vehicles and bodies), the public function `[_object, false] call aio_gui_fnc_setSearchable;` (`true` gives the object back to the settings; public, so JIP-safe), and in Zeus Enhanced the right-click choices **Searching: turn off** / **Searching: turn on** on crates and vehicles. The new server setting **Search Zeus-placed crates and vehicles** (General, Looting and searching; on = as before) marks every crate and vehicle a game master places when it is off. The text of *Search crates and vehicles* names the ways.
- ACE Arsenal panel: a button at the right end of its title bar (a round chevron, like the header's buttons) folds the whole panel to the title bar - no grid, staging space or hint line, and nothing of it left over ACE's lists and 3D view - and unfolds it again as it was, the column scrolled to where it stood. The choice is kept for the session and per player in the profile. Dragging an item out of ACE's list onto the folded title bar and holding it there for a moment unfolds the panel under it. "Keep editing" in the card for gear that does not fit unfolds a folded panel (Mia).
- Search time per kind of box (issue #16): seven server settings under "Search time per cell" on the wizard's General page - "Search time: uniforms", "vests", "backpacks", "crates", "vehicles", "ground" and "bodies" (`aio_gui_searchTimeUniform`, `...Vest`, `...Backpack`, `...Crate`, `...Vehicle`, `...Ground`, `...Body`). Each is a factor of the time per cell, 1 by default (the same as before), 2 twice as long, 0 shows that kind at once. A uniform's, vest's or backpack's own factor counts wherever it is - worn, on the ground, in a crate -, and what a body carries takes the body's factor on top.
- Stack multiplier for crates and vehicles (issue #21, server setting `aio_storage_stackMultiplier`, wizard General page under Looting and searching, 1 to 10, 5 by default, 1 turns it off): in a crate, a vehicle and a pile on the ground what stacks stacks that many times higher - a crate with a hundred vials is four tiles of 25 instead of twenty tiles of 5 - while a uniform, vest, backpack and a vest lying in the crate keep the plain stacks. A class that does not stack stays one to a tile. `aio_storage_fnc_stackFor [holder, class]` is the one place a stack is read for a holder; the layout, the room checks, the plan, the put, the "n/stack" badge, the inspect card and the merge drop all go through it. Moving 15 vials from a crate into a vest makes three tiles of 5 (Quick move plans a spot for each); turning the setting down cuts the tiles of a crate to the new stack and keeps every item.
- `aio_storage_fnc_addToUnit [unit, class, count, rounds]` for missions and other mods: adds new things to a person through the grid - into the uniform, vest or backpack, the first with free cells (one with a slot for the item's category first), with the cargo commands that ignore the config `maximumLoad` - and returns how many it placed. Never into a weapon, never onto the ground, any machine (it runs where the unit is local). The engine's `addItem` / `addMagazine` / `addWeapon` stop at the config load, which the grid ignores, and `addMagazine` loads an empty weapon instead of the pockets, so a script that checked `canAdd` or took the item from somewhere first could lose it. `aio_storage_fnc_addNew` takes the rounds of a magazine as a fifth argument. Documented in the README and the architecture notes.
- Colour palette: a button right of the speaker in the header opens a popover where each player sets the accent colour, a secondary colour, the colour of the panels and the transparency of the panels, and sees them at once - the window is built again while a colour is dragged, the columns keeping their scroll. Each colour is a row (name, swatch, and a small button that takes the choice away) with a colour picker under it, one open at a time: click the row to open it (the open one folds), click the open one to fold it. The picker is a colour square (saturation across from white to the full colour, value down to black) with a round cursor, a strip of hues beside it and fields for red, green and blue (0 to 255) and the hex code, which take what you type - read when the cursor leaves the field (Return does that), so a colour can be pasted in; dragging the square or the strip is live. "Use my Arma colour", "Match accent" and "Default" take a single choice away, "Reset all" every one. The accent is still the colour of Options > Game > Colors until it is changed; an accent too dark for the panels is brightened as before. The secondary colour tints the faint films of the window - caption tabs and chips, buttons and what lights under the mouse, bar tracks - and the soft accent (queued tiles, picked rows, banners), white being the tint they had; without a choice nothing changes. The panels' colour is the background of the columns, the header and the footer (near-black by default). It is kept dark so the text stays readable: its value is cut at 30 %, which keeps white text at 8.7 : 1 against it and the grey second-line text at 5 : 1, the muted grey is lifted where a lighter panel would take it under 3 : 1, and the accent is brightened to keep 3.3 : 1 against the panel; a lighter colour typed in comes back as the lightest the panels have, and the picker's square shows only the dark values. The transparency is the panels' alpha, 0 to 75 % see-through (8 % by default; a saved value beyond the range is cut to it). Kept in the profile (`aio_gui_palette`) when the popover closes; the setup wizard and the ACE Arsenal panel take the colours at their next opening. Server setting "Players may pick their colours" (`aio_gui_playerColours`, topic Look, on by default): off hides the button and ignores what players saved, so everyone gets the Arma colour of their profile and the standard look.
- Colour palette by element (owner's feedback: the cells, slots and tiles took on a little of the background with it): the popover has a row for each part of the window - Accent, Secondary, Panels, Transparency, Cells, Tiles, Text and Lines - each with its swatch, its button that takes the choice away ("Default" for the new ones) and the one picker, which opens under the row you click, and every colour of the window now follows exactly one of them. Cells is the empty grid cells and the slot boxes, Tiles the background of the item tiles (weapons, ammunition, gear and medical keep their own hint of colour as a shift from it), Text the captions, names and labels with their dimmer greys worked out from it, Lines the tint of the hairlines, borders and the stripes of unsearched items; the cards follow the panels, the comparison card, the inspect card and kit windows take the panels' colour too. The cells, slot boxes and tiles no longer follow the panels: they were see-through films over the panel (a cell is white at 5 %), so a blue panel showed through them blue and a see-through panel made them see-through as well. As soon as the panels' colour or transparency is set they are drawn solid in the very colour they had on the plain panel, and a colour picked for them is solid too; the mouse's light on a solid tile and the unsearched tile's step above its cell are worked out towards white instead. Cells and tiles are kept as dark as the panels (value 30 %), and the text, its greys and the counts are lightened where they would fall under 4.5 : 1 (the muted grey 3 : 1) against the lightest of panels, cells and tiles. The loot colours, the status colours and the screen's dim stay as they are. The rows are a little lower, so the card stays under half the screen with the picker open. A palette saved before reads the new rows as unset - nothing changes until a row is touched; a scrolled column keeps its place while the text colour is dragged too. The square's and the strip's cursors are each placed as the one control they are (the code also moved a second one that is not there).
- Search this first (Tarkov style, tester request): a click on a hidden item of a box that is being searched - or still waits for its Search button - searches that item next, before everything ahead of it, so a first aid kit at the end of a full body is found without waiting for the rest. The item the box was at starts again from nothing later; the box then goes on from the top left. The hover card of a hidden item says "Click: search this first".
- The item being searched shows it (owner's feedback: a click on a hidden item gave no sign of what it did): in every box that searches, the hidden tile it is at right now gets an accent outline and a bar along its foot that fills as its time runs. A click on a hidden item moves the outline and the bar to it at once and the rummage sound plays, so the click is seen and heard to do something.
- Palette: the Transparency slider goes all the way to 100 % see-through (was 75 %), and a new Tile transparency row makes the item tiles see-through as well, up to 100 %.

### Changed

- Classic is the default style now (AIO's red style is gone): your Arma colour on the plain glass, no gradient anywhere. Most styles bring a light gradient of their own - Arma 3, Contact, Tanks, Jets, Tactical and Stealth on their titles and a part or two that suits them, Apex as before; Laws of War and Modern run plain.
- Help texts shortened (issue #8): the 42 longest CBA setting descriptions and wizard helps are one or two short lines now.
- The hatching of an unsearched box fills its block to the edges and follows the round corners - it kept a corner's width free on both sides.
- The loot column's title icon has the same colour as the other columns' icons (it was in the accent, red beside white).
- New default look "AIO (default)": a red accent and the deep red films behind Open, Unload and the Unsearched box; new players start with it and Reset all goes back to it. Classic stays as the old look with your own Arma colour. The colour panel's Text row has a new group Surfaces: Bars (weight bar, ammo bars), Buttons and chips, and Header lines can run in the gradient too.
- Colour panel: where the gradient shows (the checkboxes, each part's own colours and gradient switch) moved from the Titles row to the Text row, and shows whether the Titles row's gradient is on or not. A part with an end colour of its own runs even with it off; one without takes the Titles row's start and end. The Text row's Default takes the parts and their colours back too.
- Colour panel, a part's own colours: each half of its pill picks its start or its end straight away. The line under the checkboxes has a Gradient On/Off switch of the part's own (the same as its checkbox): off, the part shows in one colour of its own (Colour) instead of running, where one is set.
- The gradient's checkboxes flip their tick at the click, before the window is built again for it.
- Colour panel, "Shows on": two parts to a row instead of three, so their names show whole; each part's colour pill sits right beside its checkbox.
- The hint in the footer starts right after the key hints, parted from them by a thin upright line, left-aligned, instead of in the middle of the screen.
- Colour panel, Titles: every part of "Shows on" can run in colours of its own. A small pill at each checkbox shows the part's start and end; a click on it opens a line under the checkboxes with the part's name, its own Start and End (the picker bound to the one outlined) and Main, which takes the part back to the main gradient's colours. Unset, a part follows the main gradient. Saved with the palette, exported and imported with it. New part "Weapon ammo" (the rounds on the weapons' cards and in their magazine slots), apart from the magazines' counts on the tiles.
- Styles: some say where the gradient shows and give parts colours of their own where it suits the look - Apex's jade weapon ammo and keys, Jets' amber read-outs (weight and rounds), Laws of War's red keys, Night vision's green rounds and weight, Modern gradient's cyan weapon names and violet rounds, Tactical's sand weapon names. The others keep where the gradient shows as you set it; picking any style takes the own colours away.
- An item let go on the loot column off its grids goes into the column's first container, laid down in its first free spot as on a folded box, or onto the ground where the column shows the ground (or nothing). The column lights at half strength while it is held there.
- Colour panel: the list of styles starts at the popover's left edge, without an indent of its own.
- The right-click menu is round like the window's panels, and the row under the mouse is a round film in the secondary colour, in from the card's edge as the slots' are.
- Colour panel, "Shows on": the gradient's parts are checkboxes as in CBA's settings, in four groups instead of a catch-all: Window (window title, column titles, sections, slot captions, box tabs), Items (item names, weapon names, stack counts, ammo counts, keys), Info (weight, values, tooltips, notes) and Controls (buttons, key hints, right-click menu). The choice is saved anew: what was ticked before 0.5.72 is back to the default (the window's titles and headings and the tooltips). The colour and sound panels never take the gradient, whatever is ticked. A count, a single letter and ink on a lit badge take one colour of the gradient - the start, or the end on the accent - so the selected weapon's key and a name like MX follow it too.
- Colour panel: Titles is a row of its own (the window's title, column titles, headings, slot captions, the name at the mouse and the cards' names). Titles and Panels have a Gradient switch: on, two boxes Start and End, a click on one binds the picker to it; the panels then run from the End colour on the left into their own. Secondary and Lines got transparency sliders. The Night (OLED) style is gone.
- Setup, Categories: the colour field is wide enough for its text again.
- Colour panel styles are now all dark: Classic, Arma 3, Apex, Contact, Tanks, Jets, Laws of War, Tactical, Night vision, Night (OLED), Modern and Modern gradient. The text gradient now shows: it runs over the titles (the window's title, the column titles, Equipment / Gear / Hotbar) - before, it only reached text in the accent colour, which the window hardly has.
- Colour panel reworked: a Style dropdown at the top (Classic, Modern, Modern gradient, Tactical, Night (OLED), Neon; "Custom" once you change a row). Every row folds to one line and opens on a click, its picker and its transparency slider together, one row at a time - folding it hides the slider too. Empty cells have their own transparency. New row Text gradient: accent texts run from the accent into a second colour, left to right, as Discord's gradient names do. Lines now draw visible hairlines and a frame round panels, slot boxes and tiles (before, the colour sat on an 8 % film and showed nothing). Item tiles keep only their transparency here: their colours come from the setup, per category.
- Help texts are short (issue #8): CBA setting descriptions, the setup wizard's explanations and tooltips are cut to one or two lines with the facts an admin needs; setting names and keys are unchanged.
- What you loot and what you carry look apart (issue #7): the loot column is titled "Loot - <name>" ("Loot - Nearby", "Loot - Ground") with a steel blue accent strip under its title and its icon in that colour, a pane tinted a little cooler and ringed in the same blue, and its caption tabs and hairlines a film of it; a body's or a person's uniform, vest and backpack say whose they are ("Backpack - Miller"). Your own column is titled "Your gear" and keeps the plain dark pane and the orange accent. The same whichever side the loot column opens on (`aio_gui_lootSide`); ACE Arsenal's panel is unchanged.
- Kit windows show at most 10 rows of cells; a bigger grid, or several compartments one under the other, scrolls inside the window instead of covering the screen.
- Setup wizard, Items and Containers editors (Mia): the Apply button is at the right end of the editor's button row, as wide as the footer's Save (`fnc_footerButtonW`) and ending at the editor's right edge, so it lies above Save. Discard, Back to the default and Same as another class keep their order to its left; where they do not fit a narrow screen, Back to the default and Same as another class shrink to their icon (the tooltip says what they are) and never reach under Apply.

- ACE Interaction Menu Expansion (AIME, Workshop 1376867375) under this mod's rules, new optional addon `compat_aime` (loads only with AIME). Its "Change Ammo Type" in the self interaction listed the magazines of every container, the backpack too, and loaded one the engine's reload picked - past "Use items from ...". It is replaced by one of the same name and place that offers only the magazines the settings leave open and loads the fullest of the chosen class. AIME's "Inventory" on a vehicle and "Open backpack" on a living person show only where the window may open (reach, locks, "Living persons"); beside ACE interaction's own "Inventory" of this mod the vehicle entry is left out; they all open this window as before. AIME's one-click pick-up from a ground pile opens the window on the pile instead while the ground has to be searched.
- Loading a magazine is one function now (`aio_storage_fnc_loadMagazine`): the reload key's guard, the undo of a refused reload, the hotbar and AIME's menu use it. A weapon that holds a magazine gets the game's reload action as before; a weapon with no magazine in it is loaded by hand.
- The faint picture of an empty locked compartment is drawn after the tiles instead of once behind them, so it follows the compartment filling and emptying, and shows for a paged compartment too.
- Round corners follow the container: an item tile, a free cell, the Ctrl selection (fill and frame), the outline under the mouse, the outline of a move waiting for the hands and the footprint of a dragged item that touch a corner of their compartment's panel are round at that corner only (a tile across the whole width touches two), with the panel's radius less the pad it lies past the cells, so the corner no longer pokes over the rounded edge. A shaped tile rounds the runs of its surface that touch a corner; the corners of a paged box are those of the page's own rows. Compartments with a hole, the overflow and square looks stay square.
- The buttons at the top right (cog, speaker, camera, Close) and the search field's frame are dark like the inventory's panels - the panel colour one step lighter, one step lighter again under the mouse - the same size and the same gaps (the bright grey ones did not fit). A button that is on shows it by an accent icon and a thin accent line under it, not by a fill: the camera while it is on, the speaker while its dropdown is open; the camera off and the speaker muted show a dimmed icon.
- CBA's Addon Options are split in two categories: "Enhanced Inventory - Client" for what each player sets for himself (tile scale, camera, nearby, magazines, hotbar look, weight messages, moving to stop) and "Enhanced Inventory - Server" for every server setting, the rules and the older tables. The keybinds stay in Controls > Enhanced Inventory. A setting's name does not carry its category, so `cba_settings.sqf` lines and saved values are untouched; the "Inventory setup" button on Addon Options now sits on the Server page.
- The footer's key hints are spaced evenly: one gap between the caps of a key and between a cap and its words, one larger gap between hints (measured by the words as they are, not by a padded width), every cap the same height on whole pixels, mouse caps as large as a one-letter key cap with a smaller picture. In a narrow window the hint line gives way first, then the hints from the last backwards, Esc staying.
- The number under the dragged item (how many of the stack are held, "4 / 6", or "x3" for a group) is a chip with rounded corners like the footer's key caps.
- Delete no longer drops anything: the drop is the one keybind above (G by default), in the window, over the hotbar and on ACE Arsenal's panel alike. Bind Delete to it in Configure Addons to get the old key back.
- Colours: the leftover blue-tinted darks and greys are neutral like the inventory window now. The setup wizard's popovers and menus (Import, Export, the right-click menu) use the theme's inspect background (near-black instead of blue-black), the Containers canvas's filled cell and its hover are neutral greys, and every colour a window falls back to when the theme lacks a key (text, text 2, muted, button text, on-accent ink, tooltip, inspect and panel backgrounds, in the inventory, the wizard, the ACE cargo cards and the weight card) is the theme's own neutral value. The arsenal's blocked screen and close confirmation dim and card are black and the theme's panel instead of blue-black. The weapon tile tint, the compartment paint colours and the info blue stay.
- Setup wizard: only the server, a hosted game's host, single player and logged-in admins see it at all (`aio_setup_fnc_canOpen`, no setting): the inventory's cog is not drawn for anyone else, CBA's Addon Options button is hidden, the keybind does nothing and ESC > Options leaves out "Inventory setup" (asked each time the pause menu opens; CBA's entries take no condition, so it is taken off the list again as the menu opens). Eden always opens it. The setting "Who may open the setup" (`aio_setup_access`) is gone; whoever may not change the setup no longer sees it read-only. An admin who logs in or out is noticed at the next draw of the header or the menu.
- Closing the wizard with unsaved changes asks "You have unsaved changes." in a card centred on the wizard, its words centred and its answers right-aligned with the same gap: "Save and close" (saves as the footer's Save does, then closes; not offered where saving is not allowed), "Close without saving" (in the loss colour) and "Keep editing", which Escape is as well. The old "Close" / "Cancel" pair that read as closing the popup is gone.
- The context menu holds only what belongs to what is under the mouse. A tile: Inspect, Equip / Attach to / Load into where they apply, Drop, Select all in its container, and the item's own rows (Open kit, Unpack everything, Open radio, Use as active radio, Repack all, the hotbar's, other mods' CBA rows, Open arsenal on an ACE arsenal box). A worn slot: Inspect and Drop (to the ground), a weapon's Take off for each part, the radio rows. A selection of several tiles: Deselect. Free cells: Select all. Moving over is the double click and the drag, dropping is Delete, taking a worn item off is Ctrl+click, sorting is the Sort button.
- The Sort button on a section's caption line and on a kit window's title row cycles through the orders and says which it sorts by: "Sort: Name", "Sort: Weight" (heaviest first), "Sort: Size" (largest first, as Sort always did) and "Sort: Type" (weapons, ammo, gear, medical, the rest). A click steps to the next order and sorts by it, every Sort button on the window changes its words at once, and the choice is kept per player in the profile. The container is sorted where it is local, so everyone looking into it sees the same places.

- Lifting an item no longer drops the frame rate: the green highlight of the slots that take it is made once per window (ahead of time, while nothing is held) and only shown and hidden by a drag instead of some fifteen new controls per slot, the soldier's loadout is read once instead of once per weapon part, what a weapon takes is looked up in config once, a click-selected tile that is dragged keeps its frame instead of drawing it again, a dragged group makes its extra footprints only when it can keep its arrangement, and while an item is held the slot, weight forecast, mass and free-cell answers are worked out once per target instead of every frame.
- "Log window timings (debug)" also writes, when the window opens with it on, `timing: frames idle 0.06 ms avg ... / hover held ... / hover same ... / hover new ... / drag ...` (the script's cost of a frame while idle, with the mouse over tiles and dragging, every 1500 frames, at a drag's start and when the window closes), the controls on the display by class with each build (`timing: build 12 ms (1850 controls on the display, 1210 of them shown: AIO_PanelRect 900, ...)`), and the drag line now starts `timing: drag`. What a frame costs beyond that script time is the engine drawing the display.
- Holding an item no longer costs frames while it is held. Where it would land is worked out only when something changes - the mouse comes onto another cell, slot or panel, the count or the turn changes, a column scrolls. A mouse that stands still costs nothing; one that moves inside a cell moves the picture and nothing else. Where the slots and grids lie on the screen is read once per drag (again after a column scrolled), which cells of a grid are taken once per grid. "Log window timings (debug)" writes one line per drag instead of `timing: lift N ms`: `drag: start 2.3 ms, frames 412, update avg 0.04 ms max 1.31 ms (slowest: ...)`.
- Painted containers (a canvas, `grid=aab/acc`, the setup wizard's Paint) show where one compartment ends and the next begins. Where two compartments touch, the drawing opens up along that whole column or row line by the room flowed compartments have between them (about a fifth of a cell), so the compartments keep their painted places relative to each other, line up as painted, and every cell keeps its one size and the normal gap; a compartment beside an empty place, or one whose neighbour only touches it at a corner, keeps its cells where they were. A compartment that reaches across such a line (a wide one under two narrow ones) has that room between two of its own cells. Every compartment, painted or flowed, now lies on a faint rounded panel of its own behind its cells (a shaped one's holes left open), so painted and flowed containers look alike; a canvas with such lines comes out a little wider and taller than its cells. Tiles, footprints, selection frames, the selection band and the mouse use the same places, and the room between two compartments is no cell. The setup wizard's "This is how it looks" preview draws it the same way, with smaller cells where a wide canvas would not fit.
- Drop is G now (the footer says so; Delete still drops, too). G over a worn slot drops its item to the ground as the slot's menu does, and over a slot of the hotbar clears it. It does nothing in the Arsenal's window, where ACE's keys stay.
- Room for stackable items counts the stacks: the plan (Take all, Put all in, group moves) fills the partly filled stacks of a class first and gives only what is left a cell of its own, and a put without a cell no longer needs a free cell when it fits into the room of the stacks it joins. Two partly filled stacks of a class count as two tiles. ACE Arsenal's panel lowers the count of the tile it removes part of, and an item added to a chosen cell is a stack of its own there.
- One preset, and it is realism: rifles from 4x2 to 7x2, magazines 1x1, 1x2 or 2x2 by weight, backpack tiles 4x4, 5x5 and 5x6, uniforms, vests and backpacks a fifth roomier than their load, and nothing stacks but the whitelist above (grenades, magazines and small items stack 1 - they stacked 5 and 10). Default, Realism and Weight-like are gone from the wizard; a saved text that names `base=realism`, `base=weight` or `base=tarkov` still loads, as the default, with no error. The default sets no rule for a container's grid any more, so the General page's kind sizes decide for every container no class rule or mod answers; the built-in answer for an unruled uniform, vest or backpack is a fifth more than its load (`grid=120%`), for a crate or vehicle the load itself.
- Containers by load, without chance: a vest is magazine pouches - a tall 1x2 and a square 2x2 after each other, as many as the load asks for - and a uniform one block 6 wide and 2 to 5 rows high (6x2 for a plain uniform, a row or two more for one that carries more). Both worked out from the load alone: the old patterns picked by a sum over the class name (pockets, rig, mixed, plate, long) are still there by name (`grid=rig`). Backpacks are one big block as before; vehicles and crates too.
- Setup wizard, three pages: General, Items, Containers. The Start page (the preset cards, "Everything else", the cell size under Advanced) and the Review page are gone; what was useful in them is on General (the cell size, Import and Export, Reset to default, where Save goes and the switch to force it over the mission, the notes about what the engine left out) or behind the header's change count. "What you changed" lists what single classes change on top of the General page's settings - when all uniforms are 10x10 by their kind and one is 5x5, only that one - and a click on a line opens the class at its step (also for a rule for a class and everything built on it); Export shows the setup as text (own rules, the whole of it, or the lines for a `cba_settings.sqf` - the rules and one line per server setting off its default) in one box, Import reads those lines.
- Setup wizard, Items and Containers: the List | Tree switch is a button. In the list it opens the tree where the picked class stands among its relatives (the highest class above it with at most 2000 built on it, the class ringed and its page and place turned to), so a wrong pick is one click from the right class; in the tree it takes the list back, and "Go to picked" brings the picked class into view again.
- Tile names: a name that does not fit a one-cell tile is set a fifth smaller before it is cut, so more of it shows; the tile scale (`aio_gui_cellScale`) is 1.1 by default instead of 1.
- The weight tiers' master switch and the other server settings are on the setup wizard's General page as well (above), linked 1:1 with their rows in CBA's menu, which stay; the wizard is the recommended place.
- A dragged item is held by its middle: its picture centres on the mouse whatever cell it was pressed on, and the footprint follows the picture's corner (for an even width or height the half of the cell the mouse is in decides). Near the edge of a container the footprint stops at the edge instead of hanging out red.
- The footer's key hints show ACE's mouse pictures instead of the words "Right click", "Double click" and "Ctrl+Click" (a modifier stays a key cap before the picture), in the order Esc Close, Quick move (F), G Drop, the hotbar's 4-0, Ctrl+click Select, right click Options. Without ACE's pictures they fall back to words.
- While the inventory window is open, keys it has no use for no longer reach the game behind it. Escape, PrintScreen and the talking keys (chat, push to talk, so TFAR and ACRE2 keep working) are left to the engine; a key typed into a field is the field's. The mouse is unchanged.
- The hands' queue is much lighter to queue and to run (it lagged with a long queue). Queuing N items made the window draw the whole queue again for each of them and scan every tile of every grid for each entry; finishing an entry deleted and made every remaining mark again - up to three controls per entry - several times, and faded every waiting tile out and in. Now: the entries of a Take all, a Put all in or a group drag are added together and their marks are made once, in the next frame; the tiles are found through an index by cell instead of scanning every tile for every entry, and what waits is looked up by cell; the marks are kept and only touched when something changed (an entry moving up gets its number written in place, only the one that becomes the first changes its look, and the tiles of a section the window drew again get new marks); the answer of a finished entry no longer fades the waiting tiles in and out; cancelling renumbers once in the next frame. The ring of the first entry costs the same per frame whatever the queue's length. Behaviour is the same: every waiting tile is marked, the first ring fills, a click cancels, closing cancels the rest, and a move is sent only when its ring is full.

- The inventory window is lighter to have open, to search in and to queue moves in. A move answered, a queued item taken, a change another player made: only the tiles that changed are drawn again - an unchanged tile keeps its controls (and the hands' queue its marks on it) instead of every tile of the section being made anew, so taking one item from a pile of ninety makes one tile instead of ninety. The faint squares of the cells are made only where no tile lies (a full pile made one square per cell only to hide it under its tile). A stack's "3/10" and a hotbar slot's count are one control each (the label carries its box as its own background), a "?" tile two instead of three. Once a second the window no longer writes every shown container's whole cargo out as text to compare it, nor builds every entry of each pile around only to see that it holds something. Nothing looks different.
- "Log window timings (debug)" says where the time goes: with the frames' line comes `timing: frame parts - whole frame 4.02 ms avg ... (249 fps) / start ... / hover ... / search ... / queue ... / answers ... / check ... / contents ...` and how many controls, tiles and cell squares the display holds; a build writes its parts (`timing: build parts (ms) - ...`), a redraw how many tiles it kept and made and what the signature took, and every item found by searching what that cost (`timing: search found an item - ...`).
- Buttons are easy to hit and keep to their place: the caption line of a section is 0.8 of a row high and its buttons (Take all / Put all in, Sort, a kit window's buttons) are 0.6 of a row high, centred on the line with a clear gap above the container. Every button - those, the header's settings, speaker, camera and close buttons and the page bar's round arrows (the bar itself is 1.15 of a row tall) - has a hit area of the drawn button and 2 pixels on each side (`fnc_uiButton`): easy to hit by a hair's breadth, but a button never takes the clicks of the room beside it. The tab that folds a section and the fold line are hit by their own width the same way.

- The caption line's buttons (Take all, Put all in, Sort, and the chip of the hands' queue and of the search) are a little smaller than the line and stand in its middle, with a clear gap above the container's top edge, instead of sitting on the line under it.
- A count badge or the rounds' box of a tile at a round corner of its panel keeps in from that corner, so its square corner no longer pokes out over the round edge; an unsearched tile there is striped a little in from the corner for the same reason.
- The caption line's chips are all round now (Mia, 0.5.7): the tab with the container's name and the fold arrow is a pill as high as Take all and Sort and with their text size, and so are the chip of the hands' queue and of the search (its stop button is a round one inside it), the fold line of a tall box ("+32 empty rows"), the tab of a locked box and the tab of ACE cargo's cards; the sharp-edged tab was the one chip that was not.
- The search field in the header is exactly as light as the buttons beside it: it lay on a second film (a frame of its own and the field's), now it has the one the buttons have.
- The page bar of a big container is part of its box (Mia, 0.5.10): the compartment's rounded panel now runs down to include the bar, with no gap between the grid and the bar (the bar floated as a strip of its own). The bar is a darker footer inside the panel, as wide as it, and the panel's bottom corners are the bar's; the cells' bottom corners are square, only the top corners of the grid are round. A last page with fewer rows keeps the panel as tall as the others, so the bar never leaves it. A box without pages is unchanged.
- Default sizes and stacks for the medical items of ACE, ACM, ACME and Enhanced First Aid Kits (issue #9): the default ruleset now lists each by class (`class=ACE_fieldDressing|... > size=1x1 stack=2`, one rule per size and stack, `class=X+` for all types of a blood bag, plasma, saline, PlasmaLyte, body bag and syringe, `class~ACM_Vial_|ACME_Vial_|ACME_MannitolVial` for every vial at three to a tile), replacing the stack values of 0.4.27 for these classes. Bandages and injectors take two to a tile, cannulas, seals and airways three, IV lines and lozenges five, blood bags and most devices one; a defibrillator, ventilator or kit takes 2x2 to 3x3. Classes the game counts as magazines (paracetamol, inhalers, syringes, the oxygen tank) share a tile through the same `stack=`, and the EFAK kits' sizes reach their instance classes (`efak_IFAK_1` and on).
- The accent colour is yours (issue #14): the window, the setup wizard, the Arsenal panel and their chips, buttons, rings, highlights and bars use the active element colour you set in Arma's Options > Game > Colors (profile `GUI_BCG_RGB_*`) in place of the fixed orange; a colour too dark for the dark panes is brightened, lighter and see-through shades are worked out from it, and a profile with no colour keeps the orange. Warning, error and status colours are unchanged.
- Searching works as in Tarkov for every box (issue #16): a crate, a vehicle's cargo (also the one you sit in), a pile on the ground (with "Search the ground"), a bag lying about and a uniform, vest or backpack opened from inside a container now start as the sealed UNSEARCHED block that bodies had - no grid, no weight, no time on the chip. After Search (or by itself with "Search starts on click" off) the first find takes about two seconds (five cells of the box's time) and opens the box: the block turns into the real grid with every item a hatched footprint in its place and size, and the items are then found one by one as before. A box whose every item you put there yourself (a pile you dropped onto) is open to you at once.
- Several boxes search at the same time (issue #16): every box you click runs its own search with its own clock - a soldier's uniform and vest clicked one after the other both run, and a click no longer pauses the box that is running (the one-at-a-time order of 0.5.28 is gone). "Search starts on click" and the chip's stop and Search for each box stay; with the setting off every open box searches by itself, all at once. One frame handler steps all of them, and a find still draws only its own tile.
- The search chip in a box's caption is as wide as what it says (issue #16): the ring, the words and the button with one gap between each. "Unsearched 0:02" had a wide empty space before Search, sized for the longest time ("99:59"); the chip now measures its words and is made anew only when they change width (another state, a time that loses a digit).
- A sealed block says why it takes nothing: a tile dragged over it tints the block red and its line reads "Search it first"; let go there, the footer says it too (there was no hint at all, so a drop from the ground onto a body's unsearched backpack seemed broken).
- First fit prefers locked compartments: wherever an item is placed without a cell (quick move, take, put, loadout top-up, surplus moved on, ACE Arsenal) it goes first into a compartment whose categories include its own - magazines into magazine slots - and only then into an unrestricted one, in the same order on the owner and every client.
- Stacks of the medical items raised for play (issue #21, default ruleset revision 5; the sizes stay): vials, dressings, wraps and gauze, pressure bandages, trauma dressings, IV cannulas, IO devices, chest seals, airways, flushes and syringes are five to a tile (vials were three, dressings two, cannulas, seals and airways three), tourniquets, injectors, sprays, splints and kits four (were two), lozenges, IV lines and Y tubing ten (were five). Blood bags, IV bags and bulky devices stay one to a tile, magazines still never stack unless a rule lists them. The wizard's Stacking paragraph says so.
- Every word of the window grows with the tile size (issue #24): the equipment column (slot captions such as Primary, Headgear and Uniform, the weapon names under the weapons, the weapon numbers, the Equipment label and the hotbar's caption and numbers), the weight card, the count boxes of the slots, the marks on tiles, the slots of a body's gear in a section, the inspect card, the comparison card, the name at the mouse, the context menu and the drag counter now follow the same text scale as the columns, sections and kit windows. The text scale follows the tiles both ways now - a tile scale under 1 shrinks the words as well, never under the readable floor of 12 pixels.

### Removed

- The camera on the soldier in the middle of the window, its button in the header and its setting `aio_gui_cameraDefault` ("Camera when opening"). The middle shows the world as seen from your eyes.
- The client settings for sound: `aio_gui_soundVolume` ("Sound volume"), `aio_gui_sounds` ("Sounds") and the Sounds subcategory of "Enhanced Inventory - Client". The volumes are set in the window now, in the dropdown under the speaker in the header (see Added); the old values are not taken over, apart from a muted speaker.
- The looting animation, with its setting `aio_gui_animation` ("Looting animation": off, while looting, always), its entry on the wizard's General page and its texts: the soldier no longer lowers his weapon, kneels or looks into his gear while the window is open, and a suppressor is not screwed on or off with a gesture. The weapon in the hands keeps its reload animation when a magazine is loaded through the window. The window still closes when the soldier is taken away from the loot or moves off. A mission's or a server's box that still names `gui_animation` is read without a word (nothing in the RPT).
- The keybind "Open inventory setup" (`aio_setup_openWizard`): the wizard opens from ESC > Options > Inventory setup, CBA's Addon Options, Eden's Tools menu and the cog in the inventory's header.
- The preset choice (Default, Realism, Weight-like) and the "Keep my own rules" switch, the Start page's "Everything else" for items (one size and stack for items no rule answers; the rules selector `all` still reads and writes), the Review page and the Show as text box with its typing (the settings Import takes a text pasted instead) - see Changed.
- `aio_items_massPerCell` and `aio_items_stackSmall` have no control any more: the load per cell is the General page's (the header's `cell=`; the setting stays at 5 for texts without one), and nothing stacks by default but the whitelist, so "Small items per tile" only means something moved off 10 - in CBA's menu (Server page, Grids), where both stay.
- The context menu rows "Move over", "Move N items over", "Drop N items", "Sort <container>" and "Take off" (a worn slot keeps "Drop"; "Take off" put the item into the player's own gear first, which Ctrl+click on the slot still does).
- Alt+click no longer puts an item on: equipping stays a drag onto a slot, a double click on the ground and the menu's Equip. The footer's "Alt+Click Equip" is gone.
- The frame dragged out from an empty cell to select the tiles it touches is gone: pressing and dragging on an empty cell does nothing now. Ctrl+click, Shift+click and Ctrl+A still select, and a plain click on an empty cell still clears the selection.
- The "Take all" and "Put all in" buttons of the caption lines and of kit windows are gone (Sort stays), with their texts and code; the quick move and the group moves are unchanged.

### Fixed

- A large setup no longer loses every rule: past 16,384 characters (a few hundred classes with drawn grids) the rules engine read the whole text as the default, so the next Apply or Save in the wizard turned every vest, uniform and backpack back to built in. A setup may now be 262,144 characters and 5,000 statements long, and the wizard turns down a change that would go past that instead of dropping the rest.
- Import in the colour panel no longer throws a script error: the field took only 40 characters, which cut every palette off. Text that is no palette just says so.
- Export has a Copy button beside Done.
- The tip at the mouse stays on top after a click (Sort, a page, a click into a column) - it went behind the list. It is checked every frame now, as the context menu is, and hides while a mouse button is held (the engine draws the pressed tile's group over everything then) - back on the release.
- The colour and sound buttons in the header keep their gradient (Buttons and chips) when their popover opens or closes or the volumes change - they turned flat.
- ACE cargo cards: Open and Unload have their icon and words centred.
- The page bar's arrows have a light film of their own (they were the secondary colour on a bar of the secondary colour - red on red) and the bar runs in the gradient with Buttons and chips.
- The name at the mouse is made again over whatever a click drew after it (a page turned, a crate opened) - it lay behind them.
- Colour panel: the style list and an open row no longer show at once - together they ran the card off the top of the screen; the card's top stays on the screen.
- Paged boxes no longer grow a page to the end of the container when every row is reached over by a tile (a full crate of staggered magazines): the page is cut where the fewest tiles reach over and shows the rows its last tiles reach down to. Every page is as tall as the tallest, so one page of 24 rows left a big empty area on all the others.
- The ACE cargo list's "Cargo" caption is a pill on its line like the sections' tabs above it (it was a lower box at the line's top).
- Magazine bars on tiles, slots and the inspect card have round ends again. Gradient buttons show no step at their round ends (the middle runs as two fades over nothing, each end in its own colour) and keep their gradient under the mouse.
- Gradient surfaces (bars, buttons and chips, header lines) are filled to their round ends: the left end takes the start colour, the right end the end colour - the left end showed the end colour (white with the default gradient).
- A script error "Undefined variable _default" (fnc_hook) when the window was built from a scheduled script - a hook asked without a default gave back a variable that was not there.
- The "Unsearched" box's hatching no longer shows square corners inside its round ones: it keeps a corner's width in from the left and right edges and runs the full height.
- The name at the mouse sits centred under the pointer, a fixed gap below it, and is pushed in from a screen edge instead of jumping to the pointer's other side - near the right edge it flipped from right to left and back as names of other widths came along.
- Colour panel: the hint line at the bottom is as tall as its longest tip wraps to - two lines cut the Titles row's tip off mid-sentence.
- Colour panel: with a dark titles colour (a deep violet, say) the titles ran in their End colour alone instead of the gradient - dark ink was taken for a key's badge on the accent. Only keys and buttons count as that now. The titles' Start box shows the accent while the titles have no colour of their own and the gradient is on, as the gradient really starts there.
- Colour panel: after one click nothing in it could be clicked any more. The panel lies over the window only while a control in it holds the keyboard focus; once the focus went elsewhere it sank under the columns, which took the clicks. The frame now gives the focus back to the panel while it is open. The same focus is why a tip floating over the panel always lay under it: the tips of the panel's controls now show on a hint line at the bottom of the panel, and stay there after a click.
- Colour panel rows in three sections with headings: Text and gradient (Titles, Text with the gradient parts) first, then Colours (Accent, Secondary), then Surfaces (Panels, Empty cells, Item tiles, Lines).
- The name at the mouse in the gradient showed only its first letters ("M" for the MX): a letter of its own in each colour runs wider than the name was measured, and the line broke. The glass gets that room, and one-line names and titles in the gradient never break.
- Colour panel: a tip that was showing stays over the panel when the panel is drawn again (a click, a tick) with the mouse standing still; the two-colour swatches of a gradient (the row's and each part's) have round corners like the others, and the Start and End boxes are rounder; on a part's colour line Main no longer lies over End - Start and End give it room.
- The colour panel's buttons and checkboxes were hard to hit and a click could land on the wrong one: each tip shown over the panel made the panel be made again, which raised the tip again, every frame - a click pressed on one control was let go on its successor. Tips no longer count as lying over a menu.
- A click on the colour panel between its controls no longer closes it; only a click beside the panel does.
- A part's own Start and End were set on the main gradient instead: the picker stayed bound to the Titles row's colour.
- TFAR: a radio TFAR has not set up opens at once, as the prototype it is, not after three seconds.
- The tips of Sort and the fold tab (and of any button over the columns' empty room) show when the mouse rests on them: the hover gave up early where what lay under the mouse - nothing - had not changed, before it asked for a button's tip.
- TFAR: "Open radio" on a radio TFAR has not set up opens it all the same after three seconds, as the prototype it is - TFAR's beta server never answers the radio request with newer CBA, so its radios stayed prototypes. The vanilla radio, which has no dialog of its own, says it is not ready and the RPT why.
- The key of the weapon in hand (its 1 on the accent) stays readable with the gradient on: it takes the gradient's end or start, whichever stands out from the accent at 3 : 1, else its own ink.
- Tips of buttons the engine reports no mouse entering for - a section's fold tab and Sort among them - show anyway: the window looks for the button under the mouse by its place, over the columns, as in ACE Arsenal.
- TFAR's "Open radio" waits until no dialog is open any more (up to 2 s) before it asks TFAR, which opens nothing while one is; where TFAR still refuses, the RPT says why.
- With the gradient on, the tips of the fold tab and Sort show when the mouse rests on them again, over the column: the gradient's words took the mouse and, clicked, the focus, which drew their column over the tip. They are words only now.
- TFAR: a right click on a radio in the backpack offers "Open radio" again even where "Use items from the backpack" is off (that setting is about using things up). The vanilla radio in the radio slot, or a radio TFAR has not made the player's own yet, gets "Open radio" too: TFAR is asked to swap it now and the radio it gives is opened.
- In ACE Arsenal's panel the tips of its buttons (the fold arrow of Staging, ...) show when the mouse rests on them, not only after a click: there the window finds the button under the mouse by its place, as the engine reports the mouse entering it unreliably on another mod's display.
- The tips of the colour, sound and right-click menus' buttons show over the menu again instead of behind it.
- With the gradient on, words no longer sit a little higher than they do without it; the structured text is placed where a label centres its line.
- With the gradient on, keys and numbers on badges (the hotbar's keys, the weapon cards' 1/2/3, the footer's key caps, page marks) no longer vanish: they keep their own colour, as does any line of one or two letters and any dark ink or ink on the accent, where the gradient's accent start sank into the badge.
- Words in the gradient were cut at the end ("Clos", "Hotba"): their line gets a little more room, as a letter of its own in each colour runs wider. Long tips break onto several lines and show over the colour panel instead of under it.
- The footer's hint line sits in the middle of the screen; only a line too long for that takes the whole room.
- Count boxes on tiles have round corners in a look with round corners; the window's icon at the top left stays white; the style list shows names only.
- The name at the mouse has round corners like the comparison card, and its words sit in the middle of the box (with the titles' gradient on they sat too high).
- Reset all and picking a style in the colour panel threw a script error (a style's name in the palette is text, which it tried to copy as a colour).
- The hint line in the footer (the item under the mouse, what a drag does, refusals) is centred between the key hints and the version instead of starting on the left.
- ACE Arsenal: opening it logs where the time goes ("Log window timings (debug)": `timing: arsenal open - ...` lines for the panel's first build, each part of the first settle, ACE's own list look and the totals of the greying and picture passes), and the greying of ACE's rows no longer starts one pass per pick when ACE picks several rows in a frame.
- Opening a category on a box whose holder is no object (a kit, the arsenal's staging) threw a script error in the category filter.
- Wizard switches were orange whatever the player's colour (the texture had it baked in): they are now a white track tinted with the accent and a white knob. Selected items are no longer filled with the accent (frame only), found items appear without a fade, and the base search time is shorter by default (0.25 s).
- No more coloured pulse on tiles: clicking, landing a move and finding an item while searching only show the outline or fade the item in.
- The inventory did not open: the profile accent colour's brightness check passed the colour itself instead of wrapping it, so a script error stopped the window.
- Reload with "Use items from the backpack" on Nothing or Only whitelisted took its magazine from the closed backpack (issue #13; the cause issue #2 kept reporting): the list of what may be used (`aio_storage_fnc_useCarried`) dropped the first magazine of that class and those rounds, not the one that lies in the closed container, so with 30-round magazines in the vest and in the backpack the vest's was dropped and R, the hotbar and AIME's menu loaded the backpack's - Strict hides the closed ones, so it never showed there. It drops the entry whose location is the closed container now. The reload and throw hints always name a container, and the main display's key handler answers a Boolean whatever a guard returned. A script error reported with these settings was not found by reading the code and needs its text from the RPT.
- Search bypass (issue #17): a body's backpack (or uniform, vest) dragged onto the ground and opened with right click > Open showed what it held without a search. The search now goes with the container: taken off a body or a living AI or captive unsearched, it stays an UNSEARCHED block on the ground, in a crate and opened from either, as "Search bodies" or "Search living persons" says; searching it there or on the body is the same search, and a player who searched it keeps it searched wherever it is moved. What a player knows of it is kept by an id the container carries (`aio_storage_searchState`, public, carried to every new object the engine makes of it); your own gear that you drop is not marked.
- Kits (issue #19): a kit is alone on its tile whatever a rule says, like a weapon or a backpack (kind `kit` joins the kinds whose stack is forced to 1; the wizard's Stack is no longer offered for kits): a rule giving IFAKs a stack let two kits share one tile and its moves. Room by Enhanced First Aid Kits' capacity asks that mod for a kit's used capacity by the kit's class, as the window title and the hint always did - the room check was the one caller passing the contents.
- Kits (issue #19): an empty uniform, vest or backpack let go on a free cell of a pouch that takes one (the CBRN bag of Enhanced Utility Pouches) landed on the first free cell instead - its key was the payload's, which no tile in the kit has. What Enhanced First Aid Kits hands out of its tables is copied before the window changes it or notes it, so a write never changes that mod's table in place and the "packing off" note of a kit cannot follow the kit.
- Items could not be put on a body (issue #18): a tile from the ground, a crate or your own gear let go on a slot of the body's paper doll in the loot column is now put on the body - headgear, face cover, night vision, uniform, vest, backpack and the assigned items, never a weapon -, and what the body wore there goes back on the cell the tile lay on; the slot shows green or red as your own slots do ("That does not go there"). A body's uniform, vest and backpack take items from the ground and your gear like any container once they are searched (an unsearched one is a sealed block without a grid, so there is nothing to let go on until it is searched). A living person's slots stay as the settings keep them.
- Setup wizard, General page (issue #15): "What you changed" listed only the classes' own rules, so the cell size, the server settings, the size of a kind of container and the categories you had changed never showed up in it (since 0.4.27, which measured the classes against what the page itself sets). It lists everything that differs from the default now: "Search on click: on » off", "Every backpack: compartments 8×6", the cell size, a category, next to the classes. The cross on a row takes that change back, a click on a class opens it at its step, and the count reads "N changes from the default setup". The header's list of what Save stores, its count and Save itself covered these changes already.
- The footer's info line (hovered item, weight) was cut short: it now takes all the room between the key hints and the version.
- The loot column no longer has a blue tint and frame; it looks like the own gear again and is told apart by its header ("Loot - name" / "Your gear").
- Searching bodies works as in Tarkov (issue #6): a body's or a searched person's uniform, vest and backpack show as one fixed block, hatched and marked UNSEARCHED, until you have searched them - no grid of their real size, no hatched cells, no weight, no Take all or Sort, no time left on the chip (it would tell how much is in it), and Put all in does not put into them. The caption ("Backpack - Miller") carries the Search chip as for a crate; with "Search starts on click" the box waits for it, or for a click on the block, and the last box clicked goes first; the chip's cross stops it and Search goes on. The block shows a ring while it is searched and says whether it waits, runs or was stopped. When everything in it was searched the window shows the real grid with what lies in it; the search is yours alone and stays done when you open the body again.
- The window's words grow with the tile size (issue #10): section captions and their chips (Backpack, Tactical rig, Take all, Put all in, Sort, the activity chip, the weight), the column titles, the box's name, "+N empty rows", the page bars, the kit windows' title rows, the footer's key hints, hint and version, the window title, ACE cargo's cards and the Arsenal panel's staging subtitle stayed small when "Tile scale" (`aio_gui_cellScale`) was raised. They now take the same factor as the cells - the cell the window really gets over the cell at size 1, after every cap, ACE Arsenal's panel's too - never below the size they had at scale 1, and never so small that a caption is under 12 pixels (a low resolution gets larger words). At the default 1.1 the words are a tenth larger than before. The caption lines, buttons and title rows grow with their words, and the buttons are as wide as their larger labels.
- ACE Arsenal: switching the tab folds the panel anew (issue #3). The section of the picked uniform, vest or backpack opens, every other container's section folds to its caption and the staging space stays as it was; sections opened by hand stayed open on a switch before. The order (uniform, vest, backpack, staging) and the scroll position are kept.
- A backpack thrown on the ground could be opened without searching it (it counted as a crate, and the crate search may be off); it is now searched whenever the ground or the crate search is on. ACE cargo's Open is refused while the vehicle still has unsearched loot.
- ACE Arsenal: loading a loadout no longer throws items out although there is room. Places noted before the load are dropped, nothing is moved for a few frames while the loadout is filled in, and what has no cell then goes first to the next worn container with a free spot and only then to the staging space.
- ACE Arsenal's panel keeps its scroll position across every rebuild (clicking or moving an item no longer jumps the column to the top; only a changed set of shown containers starts at the top), and its containers stay in the order uniform, vest, backpack - the open ACE tab only decides which one is unfolded.
- Loading an ACE loadout duplicated EFAK kits (IFAKs): the top-up after setUnitLoadout took a kit made again under a new instance class for a missing one. Kits are never topped up now, and only a container the engine filled to its load is topped up at all.
- Loadouts keep what the containers' config load would cut (Mia): the engine's `setUnitLoadout` stops filling a uniform, vest or backpack at its `maximumLoad`, so 20 toe popper mines in a leg strap bag came back as 8 after a save and load in ACE Arsenal, though the grid holds them. A loadout set with CBA (`CBA_fnc_setLoadout`, which ACE Arsenal's Load uses; event `CBA_loadoutSet`) is now compared with what the unit holds and the difference is added with the cargo commands that ignore the load (`fnc_topUpLoadout`: items by class, magazines by class and rounds, weapons by class and attachments, backpacks), once at once and once a frame later, never twice; what then lies beyond the grid moves on as before. New public function `[unit, loadout] call aio_storage_fnc_setUnitLoadout` does `setUnitLoadout` plus the top-up for missions (any machine; sent to the unit's owner when it is not local).
- ACE Arsenal panel, folded (Mia): the small inventory button at the top right had a light square round its icon (the header buttons' film lying inside the dark panel, and the engine's focus frame). It is one surface now - the panel's colour, lighter under the mouse - with no second square, no frame and no keyboard focus.
- ACE Arsenal panel (Mia): picking another uniform, vest or backpack no longer re-sorts the other containers. ACE makes all three new when one is picked, which threw away the places the player had chosen and merged separate stacks (one tourniquet per cell became a stack); the arrangement of each container is noted (`aio_arsenal_fnc_keepPlaces`) and written back to its new object when its class did not change. Only the container that was picked is laid out fresh.
- ACE Arsenal panel (Mia): what has no cell after another container was picked, or when the arsenal opens on gear that does not fit, goes into the staging space (`fnc_stageOverflow`) instead of staying red; ACE's list is told of it. The "Gear does not fit" card also names everything that lies in the staging space, as that goes when the window closes.
- ACE Arsenal panel (Mia): every tab shows the other two worn containers, folded to their captions and unfolded by a click on them, so items can be dragged between uniform, vest and backpack; the staging space is the same one in every tab.
- ACE Arsenal panel (Mia): the folded panel is a small square button with the inventory's picture instead of the title bar strip; a click on it unfolds the panel.
- ACE Arsenal panel (Mia): the title strip of the "Gear does not fit" card no longer lights up under the mouse (it still moves the card).
- Reload with use limits (Mia): with an allowed magazine in the vest, R no longer takes a magazine from a blocked backpack and puts the old one into it. With the limits active R always loads the magazine `fnc_reloadPick` chose by the engine's `LoadMagazine` action, and a magazine the game then put away in a blocked container is moved to the container the new one came from, when it has room (`fnc_reloadTidy`).
- Turned items (Mia): a picture is never rotated any more. The attempts to turn it with `ctrlSetAngle` (a square control, then one in the picture's own proportion) kept coming out squashed or out of the tile for pictures that are not square, and cost a texture lookup and a rotated control per tile. A tile that lies turned (R) draws its picture like any other tile: upright, in one plain control, fitted with its shape kept into the turned footprint - so a picture of a rifle or another long item is small in a turned tile; pictures that are square fill any footprint (make item pictures square). The footprint itself - R while dragging, the swapped width and height, placement, records - is unchanged. `fnc_turnedSize` and `fnc_uiPictureTurned` are gone, and so are the turned parameters of `fnc_uiItemPicture`; the dragged ghost, single slots, kit windows and ACE Arsenal's panel draw the same way.
- Loading by hand ignores the use limits: a magazine dragged from any container - the backpack when "Use items from the backpack" blocks it for reloads, Strict's hidden entries too - onto a weapon or its magazine slot, or loaded with the menu's "Load into", goes in. The limits are about using items in the field (R, hotbar, ACE actions); the setting texts say so. A magazine put on a weapon by the window is noted for 1.5 s (`fnc_noteHandLoad`) and the reload undo (`fnc_onReloaded`) leaves it alone should the engine raise `Reloaded` for it.
- Loading after unloading by drag and drop (Mia, 0.5.16): nothing is held for ever any more. ACE's "is reloading" flag, which a reload that did nothing never cleared, is believed for 5 s only (`fnc_reloadBusy`, used by the reload key's guard, the hotbar and AIME's menu); the reload undo's busy mark is a time that runs out; taking a magazine out of a weapon's magazine slot clears the hand-load note and the key's repeat gap and renews where the magazines lie. R on a weapon with an empty muzzle (after unloading, a script or a loadout) is loaded by the mod by hand (fullest usable magazine) whatever the "Use items from ..." settings say, unless a reload is under way; the game's own key was seen doing nothing for such a weapon. The first muzzle of a weapon that names it (`muzzles[]` not starting with `this`) is asked for by that name when a magazine is put on.
- The green or red footprint over a weapon, attachment, worn-gear, small-gear or hotbar slot while dragging has round corners with the slot's own radius (it was a sharp rectangle over the rounded slot and its glow).
- Reloading an empty weapon (Mia, 0.5.13): with no magazine in the weapon, R loaded nothing - whatever lay where, with a popup that the backpack's magazines do not work. When "Use items from ..." closes a container, the reload key's guard now loads the fullest magazine the settings allow (uniform, then vest, then backpack for equal rounds) into the muzzle by hand, with the reload gesture and sound, and says "Cannot reload" only when no allowed magazine exists. The same load serves a pistol, a launcher and a grenade launcher's second muzzle. Not tested in the game.
- Dragging a magazine onto an empty weapon or its magazine slot: putting a magazine on a weapon now tries the arsenal's form of `addWeaponItem`, then one without the muzzle, then the plain class with its rounds set, and looks at the weapon after each; the RPT names the form that was needed or says none worked. Not tested in the game.
- Setup wizard, Items: Apply was lit whenever the drawn shape was one piece, even with nothing changed. It is now grey until the working copy differs from what the item is.
- The script error "Error max: Type String, expected Number" in `fnc_animateStatus` while grabbing or searching (Mia, 0.5.7): `max` binds tighter than `find`, so the verb of the hands' queue was asked for its maximum before it was looked up. Parenthesised; no other file has the pattern.
- Pages and filters: turning a page of a box with a search or a category on lit every tile up for a moment (the page's new tiles were made at full strength and faded to the dimmed state over a tenth of a second). A tile made new takes its state at once now.
- The sound dropdown's sliders only gave 0 and 100 % (Mia, 0.5.7): the slider read the mouse from the arguments of the control's press and the display's move, which were not in the space of the track's place, so every place was off the track. The mouse is read with `getMousePosition`, as everything else does, and the volume goes in steps of 5 % along the track (the knob's middle runs from one end of the track to the other).
- Clicking a button fast no longer takes the frame rate down (Mia, 0.5.6: spamming the fold button of a backpack went to 15 fps, a way to crash the game): every click built the whole window. The state a click changes (folded, rows opened, the camera, the order of Sort, the chosen category, the page wanted, the typed search) is changed at once, and what is heavy - building the window, drawing the kit windows, the paged boxes, the fade of the tiles, a Sort, Take all / Put all in, the sound dropdown - runs through one gate (`fnc_coalesce`): the first click runs at once as before, the clicks that follow within a rest of 0.1 s (0.3 s for requests to the authority and plans of a whole container; 1.5 times as long as the last run took when that is longer) are one run more, with the state the last of them left, at most one run waiting per button and container. A run of clicks on a page arrow draws the page the last click asked for, a typed search follows 0.15 s after the last key, and Sort writes the profile once instead of once per click. Nothing is queued per click, and the table is emptied with the window.
- Pages, search and mouse: after a page was turned (an arrow, a dragged item held over the bar, the search jumping to the page with the hit) the tiles on it were not the grid's own - the page was drawn from a copy of the tile list - so the search did not fade the tiles that do not match, the mouse showed no outline on them (the name and hint still came) and a Ctrl selection or the queue's marks did not find them. The tiles of a page are the grid's own HashMaps now; the page's hover geometry is worked out again after every turn, and a tile that has lost its box is boxed again where its cells lie before the outline is drawn. The outline of a move waiting on another page of a box no longer lies over what is there.
- Scrolled down in a column, folding or unfolding a section (or any redraw of the window) made the list jump to its top for a moment: a group made anew starts at the top and learns its height a frame later. A column scrolled down and drawn again in the same place with the same title now keeps its panel, its title and its scroll group; the new sections are drawn into the group first and what stood in it goes in the same call (as the wizard's General page does), and the scroll is put back at once and a frame later.
- Pages of a big container showed through each other: faint tiles of another page lay under and over the tiles of the page shown (a tester's crate on page 3 of 3), and the orange "+180 items on other pages" chip covered the first row's tiles. The chip and the fade over the page's edge are gone (the count is in the bar under the box, "Page 3 / 3 | +180 items on other pages | 12 queued"), nothing lies over the tiles any more. The controls a tile made are now all deleted when its page is left or its box drawn anew - the grid keeps a list of every control its tiles made, so even one a tile no longer names (the faded copies the search field's fade had touched) is cleared with the page - and drawing a tile over controls it still holds deletes them first, and every redraw of a paged box deletes a control that belongs to no tile (the RPT says "A paged box held N controls that belong to no tile - deleted"). Only the shown page has tiles, cell squares and marks of the hands' queue; what waits on tiles of other pages is counted on the bar.
- A move that finished lit up or touched more than it had to: the colour of every kept tile was set again on each redraw (only a tile the mouse had lit is now), the flash that shows where an item landed stayed on the window invisible for good (hundreds after a long Take all; it is deleted when it has faded), the page bar was drawn anew on every redraw (it is left alone while what it says is the same) and the numbers of the hands' queue counted down on every waiting tile once a second (above, under Changed).
- Holding the quick move key (F) over a big container no longer drags the frame rate down (from about 280 to 25 fps in a tester's crate) and no longer sends more than one move per finished wait. A held key repeats, and every repeat asked a lot: it laid the three target containers out anew for the room (and the move once more), looked through the whole queue for the tile, searched the grids for it again for the mark and drew the queue's marks from the first entry to the last at every frame; on a backpack or a kit in a crate each repeat even opened or closed it and built the window. Now the first press of a hold does what a double click does, the repeats only queue; a tile that waits or is on its way costs one look; the room of a container is worked out once per change of the container (`fnc_roomFor`) and the room the waiting moves will take is counted, so a held key stops queuing where the container is full instead of queuing what would bounce; the queue is indexed by cell and the marks are drawn for the new entries only. The server (and other players) only ever get one move per finished circle - the key repeats never leave the window - and, with the hands' times at 0, a tile asked for again before the answer is no longer sent twice.
- Third person view lost as soon as an item was dropped: the camera on the soldier was ended and made anew whenever the free middle of the window changed - the pile that a drop makes on the ground opens the loot column and the middle moves - and ending a camera ("terminate") leaves the player in first person. A camera that already frames the soldier is now moved and re-aimed instead, and whenever it ends (window closed, camera switched off, a vehicle) the view the player had before it began (third person, first person, gunner) is switched to again.
- A tile the Strict mode keeps in the unit's hidden holder showed as a "?" tile (not searched yet) instead of the crossed eye, and could not be picked up in the window: `fnc_getContents` and the window used the entry key `hidden` for two things. The storage's entries say `strict` now; `hidden` is only "not searched yet". Such a tile is movable as the design says, and the repack leaves it alone.
- Setup wizard, Items: on a narrow card the picture's Across and Down steppers ran into each other and past the card. They now go one under the other when both do not fit side by side, lined up with the zoom stepper, and the text below moves down with them.
- Setup wizard, General: a click on a + or - or a pick in a dropdown no longer throws the page up. The page was drawn as a new scroll group after every change; a new group starts at the top and only knows its height a frame later, so the page showed at its top for a few frames before the saved place was put back. The page's scroll group now stays and only what stands on it is drawn anew (the new controls first, the old ones deleted after), so the page does not move at all.
- Setup wizard, Items: a "Use from" chip cut its name to "Ve..." once switched on. A box made exactly as wide as its text lost the text to rounding; text fitting now allows a hair more room.
- ACE Arsenal: the list lit rows for items that fit nowhere. ACE leaves every row lit that the container's weight allows, and this addon only lit rows ACE had greyed, so a vest with four free cells in singles still offered 2x2 items (6.5 mm 100Rnd magazines) with a working "+". Every row is now put right by the grid both ways, asked as an add asks it (a free spot of the item's shape, upright or turned, in one of the compartments, or a pile of the same kind with room left): rows with no spot are greyed as ACE greys them and the "+" of the picked row is disabled, rows with a spot are lit. One look at the grid per item shape (per class for stackable items), done in turns of 3 ms a frame so long lists stay smooth.
- Picture picker: the picture in use is found by its whole path (lowercase, slashes unified, leading slash dropped - `aio_setup_fnc_pictureKey`) and only the card of that file is ringed and turned to. A crate or vehicle with no picture of its own is drawn by its editor picture, so that is the one in use now, not its config picture (the white silhouette). A file shared by several classes is one card, and a class whose list picture and editor picture are the same file counts once in "+N".
- ACE Arsenal, "Gear does not fit" card: the wheel no longer moves the card, both answers act when clicked, and the click sound plays only on an answer. The glass over the window was a focused button: the engine draws the focused control over every other and gives it the mouse first, so it lay over the two answers - they got no clicks and no hover, and every press anywhere played the button sound. The glass is now a plain dimming rectangle, the focus goes to the focus sink (a control of no size) while the card is up, and the card, dimming and answers are made straight on the display instead of in a controls group (which the wheel scrolled by the pixel its content overran it). The display itself takes the answers' clicks (press and release on the same answer) and the wheel while the card is up, as it already did their hover; Escape is still Keep editing.
- A crate or vehicle picture in a box (inventory, ACE cargo cards, the setup wizard's preview) no longer smears when it is zoomed and moved: the box's three pieces moved the picture by a share of their own width and height instead of the box's, so each showed a different slice.
- ACE Arsenal, "Gear does not fit" card: the labels of Keep editing and Remove and close sat below the middle of their buttons and the buttons did not light up under the mouse. The label of every centred button (the card's, ACE cargo's, the section captions') now sits in a box as high as its text with its middle on the button's, so it stands in the middle whichever way the engine places the line, and the card's two answers are lit up from the mouse's place every frame as well as by the buttons' own events, which did not reach them on ACE's display. The setup wizard's buttons (its "You have unsaved changes." card, the picture picker's Use picture, Close and pager among them) are laid out the same way - the label centred by the engine in the middle of the button, an icon beside it at the left padding - instead of by its measured width.
- ACE Arsenal: things that no longer fit after a smaller vest, uniform or backpack was put on stay as red tiles while the window is open, but no longer in the gear after it: Close and Escape ask first ("N items do not fit your gear and will be removed: ...", Keep editing / Remove and close), and Remove and close takes exactly those out, as the panel's Remove does. A window closed by something else removes them right after, with a line in the RPT and a message on the screen (they used to be moved on to another container or stay as red overflow outside the arsenal).
- Setup wizard: percent signs were missing in words - "picture at 220 , moved 20  across and 0  down" in What you changed and Review, "Zoom 100" on the steppers, "Collecting pictures... 40" - because the engine's `format` drops a lone `%`; they read "picture at 220 %, moved 20 % across and 0 % down", "Zoom 100 %" and so on.
- Setup wizard: a line of What you changed (and of Review's list) for a crate or vehicle opens the Containers step with that class picked, whatever it sets - a rule with only a name, picture or zoom opened the Items step, which lists no crates or vehicles. A uniform, vest, backpack or kit opens Containers for a rule with `grid=` or `like=` or with nothing of an item's own (size, stack, weight, name), Items otherwise.
- The camera button in the header is white like the other header icons (it was the accent colour while the camera was on) and shows the camera off by dimming the icon. Where a server or mission forces "Camera when opening" (a CBA force line) the button is no longer drawn: there is nothing for the player to switch.
- Hovering costs fewer frames: the places of all grids, slots and info areas are kept instead of walked again for every mouse move (the groups they lie in are read only to notice a scroll), only the grids under the mouse are asked for a cell, and a mouse moving inside the tile or slot it was on ends the lookup at once. The idle frame skips calls that had nothing to do (the context menu's raise while none is open, the search animation with nothing searched, the slot highlights once all are made, the window hook when none attached).
- The window closing at once with SFX Project: Remastered (workshop 2129532219) loaded, and with any other mod whose own InventoryOpened handler comes after this window's: the engine then opens the vanilla inventory as well, the guard closed it again a frame later with a bare close that could land on the window made in between (the window hung under that display and went with it, "window closed: from outside ... exit code 2" in the RPT). Now the window is not made while a vanilla inventory the guard closed is still held, that second close goes through the guard which sees where the window stands, the window's handler is put behind the other mods' handlers again (a few seconds after the mission display exists, on every unit change, and whenever a vanilla inventory came up although the handler had answered - the RPT says so), and a vanilla inventory nobody asked the window for opens the window in its place. The other mods' handlers are left as they are, so their sounds go on.
- The name at the mouse is no longer covered by the accent ring of a slot: the ring round the slot under the mouse (the Backpack slot's, over "Carryall Backpack (Coyote)") was made after the name and drawn over it; the name, and the comparison card, are now made again over anything made after them.
- The context menu no longer hides behind the tiles: it is a layer of its own that takes the focus and is made again on top when anything is drawn after it; a menu on a tile whose crate was redrawn by another player's change closes. A section's button no longer keeps the focus after its click.
- The window closing at once with some mods loaded: when another mod lets the engine open the vanilla inventory as well, the window no longer opens on top of it (made a frame later as its child, it was closed along with it); the guard closes only the vanilla inventory (IDD 602), never the window or another mod's display, and opens the window again should it have been closed with it.
- ACE Arsenal: dragging from ACE's list into the grid works on the first press: the row is taken where the press was, the drag starts after 5 pixels in any direction (up and down too), and a press is no longer forgotten in the frame it came. A press on ACE's "-"/"+" never drags; an item ACE would not add says "ACE does not allow this item here" instead of doing nothing.
- ACE Arsenal: the panel's title, its name and the hint line are sized in ACE's own grid, as ACE's list beside them, instead of the inventory window's units, which stood a size off ACE's texts on some screens.
- ACE Arsenal: the list no longer goes grey after a click on a row. ACE looks at its list again at every pick and greys every row by the container's weight (a backpack with a load of 0, like ACE's Telescopic Ladder given cells by the rules, refuses everything), and only the "+" of the row picked was lit again; now the whole list is lit again by free cells a frame after each pick, as it is after an add. What the grid has room for stays lit; adding already ignored the weight.
- The small stutter on every move: an answered move draws again only the sections it touched (and the weight card and hotbar counts when it was the soldier's own gear) instead of building the whole window, the camera on the soldier is no longer restarted by every build or fold, and ACE's weight arriving a moment later redraws only the weight card. "Log window timings (debug)" (`aio_gui_debugTiming`, per player, off) writes build and redraw times to the RPT.
- A magazine dragged into the weapon in the hands plays the weapon's reload animation again, not only its sound.
- Another person's night vision slot is captioned "Night vision" (was "Eyewear", which read as the goggles' slot).
- Painted compartments (a container drawn as a canvas, `grid=aab/acc`) show every cell the same size with the same gap to the next, in the inventory window, in kit windows and in the setup wizard's "This is how it looks" preview. Cells next to another compartment were drawn in by half the compartment gap, so they came out narrower than the cells inside a block, one-cell compartments came out tiny, and the gaps and frames overlapped or were cut at the seams. A canvas is now one uniform grid of cells, a compartment is just the cells it covers (where two touch, the drawing opens up between them - see Changed), and tiles, footprints, selection frames and the mouse all use that same cell geometry. The wizard's preview, and the Paint and Blocks editors, also take their cell and padding in whole pixels, so no cell is a pixel wider than its neighbour and no gap a pixel wider than another.
- Vehicles: seated in one, a movement key no longer closes the window (W, S, A and D are the vehicle's there), and moves in a driving vehicle are always in reach; something opened from a seat outside the vehicle closes once out of reach. An opening that names nothing to loot - a vanilla inventory that comes up without the unit's handler being asked, a script's `action ["Gear", objNull]` - opens on the vehicle the player sits in or looks at (in reach, not locked) instead of only the soldier's own gear. The RPT names what each opening asked for (`asked: ...`), what the window opened on with its grid (`open: <class> kind <family> rows x cols ...`) and why one was refused (`refused: ...`).
- Vehicle inventories show the vehicle again (0.4.9: the Gear key or the action menu's "Inventory" on a vehicle could open the window with no loot column, only the soldier's own gear). Since 0.4.9 a vanilla inventory that comes up without the unit's handler having been asked opens the window in its place on a guess; when that display came up before the engine's event, the guess was queued ahead of the engine's own opening of the vehicle and won, and the vehicle's opening found a window open and was dropped without a word. What the engine names now always wins: the guess is made a frame later and only when the handler was not asked in the frame the vanilla inventory came up or since and no other opening waits for it, it gives way while it waits for the display to go, and a window already open on a guess closes for the engine's opening and opens again on the vehicle (`replaced: ...` in the RPT). A queued opening that finds a window open says so (`refused: a window is open already - <class> ...`).
- Kit windows (IFAKs, pouches): the title row is laid out like a section's caption line. Take all and Sort are the caption's buttons - as high as a caption line, in its text size, their labels centred, as wide as on a section, Sort saying "Sort: Name" and changing with the order - and stand together on the right before the fill text and the cross, one gap between each; the picture, the name, the buttons, the fill text and the cross (now as high as the buttons) all sit on the row's middle line. Where "Sort: Weight" does not fit, Sort gets compact before anything goes - the sort icon and "Sort", then the icon alone, the order in its tooltip ("Sort: Weight - click for Name") -, then it is left out, then Take all, and only then is the name cut. Take all and Sort answer on a kit opened just now (the title's light no longer lies over them), a press on them no longer raises or moves the window and so loses no click, and Take all has the section's tooltip.
- ACE Arsenal: items in the staging space can be rearranged, turned and moved on again. A move that only changed the staging space (a tile moved or turned inside it) was never seen by the window - the staging crate is no section of the soldier's gear, which the window's check reads - so its tiles stayed where they were drawn and the next lift answered "Someone else was quicker"; only an add from ACE's list drew it anew. The window now reads the staging space's cargo and places too and draws the panel at once after every move into, out of or inside it.
- ACE Arsenal: the picture the rules give an item (`picture=`, `aio_picture`) shows on ACE's own lists as well - the left list, the right list of the weapon tabs and the container tabs' list - instead of the config picture; the panel's tiles had it already.
- The editor's picture of a crate or vehicle (box in the loot column, ACE cargo cards, kit and Containers previews) no longer shows a lighter rectangle where the picture sits: ACE's previews lie on a lighter grey than BI's, and the box's backdrop could not be told it, so the edges of the image now fade into the backdrop's colour over a few pixels.
- A box picture zoomed by `icon=` over 1 can no longer be scrolled with the mouse wheel - the engine scrolled its clip group after the handler had put it back, so each turn left it one step down; the group is put back every frame for a few frames after a turn - and keeps the box's round corners: the picture is cut in three pieces that leave the corner squares to the backdrop, instead of one square group over them.
- Dragging: the script error "Not a Number, expected Number" in `fnc_updateDrag` (the dragged picture's position). The picture is positioned from the mouse and its size alone now, a position that is not a finite number is never handed to the control, and the RPT says once per drag what it was made of should it happen again.
- Dragging: the dragged picture and the green or red footprint lay under the column, the backpack's box and other panels. A control with the focus is drawn over every other, and the one that took the press kept it while the button was held; while something is held the focus now goes back to the window's sink every frame (`fnc_takeFocus`).
- Setup wizard, Categories: adding a category threw "Error 0 elements provided, 0 expected" in `fnc_setCategory` (Mia, 0.5.12): `[a, b] select cond` evaluates both branches, so the entry of a category that was not there yet was asked for at index -1. It is an if now.
- Swapping a uniform, vest or backpack no longer moves anything in the other containers: for a minute after a worn container changed, the surplus pass (`fnc_requestMigrate`) leaves the unit alone, so only the changed container gets a fresh layout and the others keep their cells.
- Reloading is plain vanilla again while every use limit is on "Everything": `fnc_reloadGuard` no longer takes the key for an empty weapon then. With limits active, the undo's follow-up reload only loads by hand into a muzzle the undo left empty, so it can no longer repeat the game's reload animation in a loop.
- ACE Arsenal, "Gear does not fit" card: it follows the mouse 1:1 now; `fnc_dragHandle` reads the mouse position with `getMousePosition` instead of the event's numbers, which ran on another scale there.
- Setup wizard, Containers: the slot restriction (Accepts chips, single slot) of a compartment shows again after Apply; `fnc_classBlocks` dropped the attributes of the applied grid.
- Reload with use limits (issue #2): R is one vanilla reload again - one animation, the fullest allowed magazine, no loop, no backpack magazine when the vest holds one. Two causes found by reading: the reload and throw guards were two KeyDown handlers on the main display, and the throw guard's `false` (it answers only its own key) could undo the reload guard's `true`, so the engine reloaded by its own pick as well; and the reload guard asked ACE's "is reloading" flag, which ACE's own KeyDown handler sets for that very press, so it swallowed R without loading. Now one handler answers for both, and with limits active R is the mod's alone on foot (held key and a reload under way - the weapon's reload phase - swallowed, a full weapon does nothing). `fnc_loadMagazine` writes a one-shot token before the game's `LoadMagazine` action; the first `Reloaded` event of the unit spends it, leaves the asked-for magazine alone and moves the ejected one once out of a blocked container (`fnc_reloadTidy`, a frame after the event instead of on a 0.4 s timer that ran before the reload was done). The undo's restores are marked as hand loads, so an event they raise cannot undo the undo. With every limit on "Everything" nothing of this runs.
- Opening a crate with hundreds of items, the ACE Arsenal panel or a kit window no longer freezes the game for seconds: the first fit of the layout looked at every cell again for every tile and now continues where the last one of its size stopped (a 300-item crate lays out in a few milliseconds), and the plan and the free-spot search do the same.
- With "Use items from ..." limits active, R with a full magazine in the weapon did nothing; it now swaps it for the fullest allowed magazine as the game does, and the full one goes back into a container as any ejected magazine.
- Picking an RHS RPG round (any magazine) up from a ground pile with AIME's one-click action while a launcher was carried (issue #20): the round was "loaded into the RPG" or gone from both the pile and the pockets. AIME added it with the engine's `addMagazine` after a `canAdd` and cleared the pile whatever the add did; the engine's add stops at a container's config load, which this mod's grid ignores, and loads an empty compatible weapon. With searching off for the ground the click now takes the thing from the pile and puts it into the first container with free cells, the way the quick move out of a pile does (a transaction, so the round goes back to the pile if anything goes wrong, never lost); with no container having room it stays on the ground and the hint "No container has room for that" shows. A weapon you could wield at once and a backpack are still AIME's own pick-up. The engine's own Take (scroll menu) that empties one of this mod's ground piles now deletes the empty pile.
- Items an engine add or another mod's action put into your gear beyond the grid (Mia, 0.5.46: picking a laptop up from the ground with an ACE interaction) stayed as a lone red tile outside the grid for ever, because the engine accepted them (its config load allows it) and the surplus pass only moved them on to the next container. The overflow of your own uniform, vest and backpack now goes to another worn container with a free cell - the ones after its own first, then the ones before it, a compartment with a slot for its category first - and, when none has room, onto the ground next to you (the same two phases as dragging it out of the window, so the server finds or makes the pile at your feet and nothing is lost or copied; you know what you dropped, so the Ground section opens at once), with the hint "No room for <name> - put on the ground", after the same overflow was seen twice half a second apart (a layout read while places are still arriving must not drop anything). Never for an AI, a body, a crate or a vehicle, whose overflow stays as it was. It waits while you are mid-move - ACE Arsenal or the vanilla arsenal open (and its quiet frames after a loadout is loaded), a tile pressed or dragged, a move of the window in flight or in the hands' queue, a magazine repack - and for a minute after you swapped a worn container; while seated or with nothing under your feet the item stays a red tile until you are on foot. It runs within about a second of the add, with the window shut as well: CBA's loadout event, the engine's Take and InventoryClosed, a loadout set (not before 1.5 s after it, once the top-up and the places are in), a new unit (JIP, respawn, team switch: four seconds after it arrived, so a loadout with more than fits is tidied) and the open window's own check each ask for it, and a new watch (`fnc_sweepTick`, once a second, five numbers: the load of the three containers and the counts of items and magazines; about a tenth of a millisecond a second) catches an add that raised none of those. The server setting "Move overfull items on" (`aio_storage_migrate`, now "Overfull items go to another container, else to the ground.") switches all of it off - then nothing moves, as before. New: `fnc_queueSweep`, `fnc_sweepTick`, `fnc_requestSweep`, `fnc_sweepBusy`, `fnc_wornHeld` (the hold after a swapped container, shared with `fnc_requestMigrate`), `fnc_migratePasses`, and op `migrate` takes `[unit, wide]`.
- The overflow sweep writes one RPT line per new verdict ("Overflow sweep: ..."), and a planned move into another worn container that fails writes "Migrate: ... not moved (reason)": issue #23 still showed in 0.5.51, these lines say where the tile stops. Since 0.5.54 also when the sweep is switched off or sees no overflow at all (with any Strict tiles on no cell), the two cases that wrote nothing in a tester's 0.5.53 RPT.
- A magazine unloaded with ACE (Left Alt+R) or an item detached (ACE IR strobe, a radio's UHF antenna) stayed a red overflow tile in the uniform although the backpack had room (issue #23). The hold after a swapped worn container (`fnc_wornHeld`, 60 s) started after every loadout as well - ACE Arsenal makes all three containers new objects, a loadout, a respawn -, so for a minute after the arsenal nothing was moved, by the sweep or the surplus pass. The hold now starts only when some containers changed and others did not (a real swap), and ends as soon as something new comes in (more items or magazines than at the swap). The hold after a pass that could put nothing on the ground (up to a minute) held back the moves into another worn container's free cell too; it is the ground's only now. After three asks to move a tile that moved nothing, the sweep started over with three more instead of going on to the ground, so a tile could stay red for ever; the asks now start again only when the overflow changed. A place record that names a cell outside every compartment is never used, not even for a single slot (`fnc_getLayout`).
- Picking another vest, uniform or backpack in ACE Arsenal re-sorted everything in it, also for one with the exact same grid (issue #22): ACE makes all three containers new objects and the arrangement came back only when the class was the same. `aio_arsenal_fnc_keepPlaces` now writes the old records to the new container whatever its class, as far as they fit its grid (`aio_storage_fnc_fitRecords`: inside a compartment, on no hole, overlapping no other); only what has no room where it lay gets a fresh first fit. Changing the insignia in ACE Arsenal does not make new containers (ACE 3.21 calls only `BIS_fnc_setUnitInsignia`); re-picking the uniform does, and keeps everything now.
- A turned item flipped upright while the mouse was on it and turned again when the mouse left (issue #25): the name at the mouse counted as something over the tile, so the upright picture showed under it. The name and the comparison card are now made again over the turned pictures instead.
- Split stacks of grenades, smokes, chemlights and small charges (one round, light) can be put together again (issue #26): dragging one onto the other said "Add to the stack" but the dropped one lay down as a stack of its own. Anything put into a container now joins a stack of its kind with room, as other items do.
- Turned items show their picture turned (issue #24): a tile turned with R, the item held turned while dragged and the tiles of a dragged group that lie turned draw the picture a quarter clockwise instead of upright. The turned picture is a plain picture control in the texture's own shape (no keep-aspect style, which squashed it in 0.5.17) turned about its middle, made on the display rather than inside the scrolling columns and kit windows (a turned control inside a moved or scrolled controls group lands in the wrong place) and kept on its tile every frame; where it cannot show whole - a tile half scrolled out of view, under a kit window or a card - the upright picture shows as before. With "Log window timings (debug)" on, the RPT gets one line per turned picture size saying what the texture and the control measured.

## 0.4.0 - unreleased

### Added

- ACE Arsenal panel: a grid panel on ACE's own display for the selected uniform, vest or backpack tab. Items ACE adds land on the grid, tiles are re-sorted by drag, a tile dropped outside leaves the container, and an add with no free cell is taken back with ACE's message.
- Arsenal staging space: a grid under the container that holds items while the soldier rearranges; it is deleted with ACE's window and grows with its contents.
- Arsenal list drag and wheel: a row of ACE's list can be dragged straight onto a cell, the wheel sets the count while dragging, Ctrl+wheel over a tile adds or removes one. The panel's sections fold.
- Backpack as the fourth slot of the gear row (headgear, uniform, vest, backpack).
- Shaped grids: `grid=` takes a mask (`grid=xxxx/x--x+2x3`, `x` a cell, `-` a hole) and a whole container can be one canvas with a letter per compartment (`grid=abbbbbc/abbbbbc/-bbbbb-`), drawn where it was painted.
- Shaped items: `size=xx/x-` makes an L of three cells; the footprint follows the shape in both orientations, and R turns it. Place records gain an optional rotation.
- `like=CLASS`: a class takes another class's resolved size, stack and grid.
- Config keys for mod authors, written exactly like the rules: `aio_grid = "1x3+5x7+1x3";` (any `grid=` value, shapes and canvases too) on a custom uniform, vest, backpack, crate or vehicle class, and `aio_size = "2x1";` (also a mask like `"xx/x-"`), `aio_stack = 10;`, `aio_weight = 0.5;` (kilograms, as `weight=`), `aio_name = "Short name";` on any item. A subclass inherits them as config does. They sit below the server's rules text and above the presets; the older `aio_gridSize[]`, `aio_stackSize`, `aio_grids[]` and `aio_slots` still work, the new keys win. A value that cannot be read is named in the RPT once.
- `aio_items_fnc_configEntry [class]` writes the config lines of a class from what it is now (only the keys that differ from what the class gets without the rules text, from its own config and the preset), and `aio_items_fnc_parseConfigEntry [text]` reads such lines back, one class or several - for the wizard's export and import.
- Grids up to 10 cells wide.
- Presets Default and Realism. Default gives containers 20 % more room; Realism is the former Tarkov preset and stacks as Default does.
- Setup wizard: paint the compartments with colours, a Blocks mode for the block-by-block editor, "Same as another class" (follow with `like=` or copy the cells), a plain preset choice on Start with the cell size under Advanced, a welcome page and a "What you changed" list that removes a rule or jumps to its class.
- Setup wizard, Items: a Weight field (kilograms, as `weight=`) and a Name field next to size and stack, with the same Apply, Discard and Back to the preset; a field emptied takes its own value away.
- Setup wizard, Containers and Items: Export copies the config lines of the picked class (`class CfgVehicles { class B_Carryall_blk { aio_grid = "1x3+5x7+1x3"; }; };`, worked out from the draft, so a design can be exported before Save; for an edit of a whole tree one line per class), and Import applies pasted config lines - or rules, as Review's Import reads them - to the draft in one undo step.
- Setup wizard, class lists: the search takes wildcards (`B_Bergen*`, `*Carryall*`, `?` for one character), and a List | Tree switch shows a class with every class built on it as an indented tree with counts ("Up one level" starts it at the parent, which finds a family that shares a hidden `_Base` class). A class picked in the tree is edited with everything built on it: Apply writes one rule `class=X+ > ...` instead of one per class, a class with a rule of its own further down keeps it, and the lists say which rule covers a class ("your rule", "inherited from X", "preset").
- Window details: a right-click on another tile while a menu is open moves the menu, and counts and fill texts sit on a dark pill so white pictures do not hide them.

### Changed

- Cells are the only room: what fits into a container is decided by free grid cells alone. Weight is still shown and drives the weight bar and ACE fatigue, but no move is refused because of it.
- The own arsenal window is replaced by the panel inside ACE Arsenal (the vanilla Virtual Arsenal handling stays, with "ace" in place of "enhanced").
- The weight bar loses its yellow and red ticks: the fill colours by tier and the texts name the next limit and its effect on movement.
- Stackable tiles show n/stack in a flat box bottom right, nothing for a stack of one.
- Backpacks with load 0 take an own grid and are listed by the wizard.
- The engine's own commands (`addItem`, `addItemToUniform`, `addMagazine`, `addWeapon`, loadouts, ACE, mission scripts, the arsenals) no longer overfill a container: whatever a unit's uniform, vest or backpack holds beyond its grid is moved on to the next of its containers with free cells (uniform, then vest, then backpack) by the machine the unit is local on, a moment after its cargo changed - on the player's loadout change, the engine's Take / Put / InventoryClosed, a loadout set, a changed rule set and while a window shows the overflow, bodies and looted persons included. What fits nowhere stays overflow, as before; nothing is dropped or copied. Nothing moves while ACE Arsenal or the vanilla arsenal is open (the arsenal gives back what has no free cell), and once it closes the surplus moves on before the overflow is reported.
- The wizard has four steps: Start, Items, Containers, Review.
- The window is the only inventory. The unit's `InventoryOpened` handler always keeps the vanilla one away (on a respawn, a team switch and in Zeus remote control as well), and a vanilla inventory that another mod or script brings up anyway is closed at once - by its load event and by a check every quarter second, with the window open or not. Crates, the ground, vehicles, bodies and persons open here for every player.
- A window that cannot be created opens nothing (the RPT says why) instead of falling back to the vanilla inventory.
- Section captions: "Take all", "Put all in" and a new "Sort" button (the context menu's Sort row stays) stand beside the tab as high as it and in its text size, with the labels centred in their buttons both horizontally and vertically - the engine centres them now, so the button no longer reads lopsided. Sort is on every container section the player may change, also on kit windows, and is greyed while a move out of it is under way; the tab gives up room to the buttons first, then Sort goes, then Take all.
- Kit windows: Take all and the new Sort button are as tall as the cross, and the name and the fill text are centred in the title row's height.
- The ACE Arsenal panel is drawn like one of the inventory's columns: the inventory's glass and corner radius instead of ACE's black block, the container's picture and name in a title row of the columns' title size (the font no longer ACE's RobotoCondensed, 0.66 UNIT, centred on the picture) with a hairline under it, one padding (0.4 UNIT) round and between all bands so the picture, tabs, grids and loads sit on common edges, the staging subtitle in the caption's size, and the hint line in the inventory footer's size under a hairline.

### Removed

- The container weight limit: `roomByWeight`, `getLoadState`, the "Limit by room only" setting, the load bars, "full" chips, red free cells, weight marks and every TooHeavy path. `getMaxLoad` stays only to size a container's default grid.
- The own arsenal window.
- The greyed "Groups" step of the wizard; group rules (`@group > ...`) are edited in the Review step's text.
- The vanilla inventory: the setting `aio_gui_replaceVanilla` ("Replace the vanilla inventory"), `aio_gui_fnc_openVanilla` and every path to it - the fallback when the window cannot open, the backpack-only vanilla view of a person, the vanilla route for locked containers, the hint that shared containers always open here, the hotbar's "Put on the hotbar" / "Take off the hotbar" entries of CBA's vanilla item menu, and the lock addon's closing of the vanilla display.

### Fixed

- Better Inventory (workshop 2791403093) no longer pulls its vanilla display in over the window: a vanilla inventory that loads is closed at once (display load event, plus a check every quarter second), and its Shift/Ctrl stack move, which needs state only its own display sets up, stays off while the window is open.
- A backpack dropped to the ground no longer vanishes. The cause, found in game: `removeBackpack` leaves the backpack just taken off in a plain holder of the engine's own until the end of the frame and deletes both then - the pile search took that holder for a pile with something in it and put the new backpack into it. A backpack now joins only a pile of ours (`GroundWeaponHolder_Scripted`) or a fresh one, the backpack taken off is marked so its holder is never a target, and the RPT names the pile a backpack goes onto.
- Setup wizard, Containers: Paint and Blocks preview the same configuration identically and as the inventory shows it - a painted layout that matches the flow is handed over without positions - and the Paint canvas cells are the same size as the Blocks cells.
- Taking a backpack off no longer loses it: the slot is read again a frame later when the engine is late, an arrived backpack is also recognised by the pile's count, and a failed drop puts the backpack back on.
- `hasSpace` counts partial stacks, and the arsenal lights its rows by the same answer.
- A press on the blank part of ACE's list no longer drags the old selection.
- The arsenal's hint no longer sinks under ACE's list: the focus leaves the list while the mouse is over the panel, and goes back to it when the mouse leaves, so ACE's arrow keys work without a click on the list first.
- The staging holder is made only when the soldier is this machine's own root, and a local-only root is never broadcast.
- Legacy place records without a rotation element are read without an out-of-range select.
- The wizard no longer uses commands newer than 2.16; Apply in the cell editor stays off until the drawing changed; `size=mass` items stay within the 8-wide item drawing.
- The count badge keeps its right alignment without a theme box.
- The Ctrl state follows every mouse and key event.
