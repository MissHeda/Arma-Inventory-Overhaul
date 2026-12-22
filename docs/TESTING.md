# Testing 0.4.0

Everything below was built and checked in code only, unless marked tested. Tick what passed, note what failed
with the RPT lines (`%LOCALAPPDATA%\Arma 3\*.rpt`, search for `Error` and `aio`).

## Two instances on one machine

HEMTT launches the dev build with file patching. Two ways:

- **Listen server, two clients.** `hemtt launch test` opens the test scene in Eden; Play > Play in Multiplayer
  hosts it. Then a second instance joins: `hemtt launch -Q test -- -connect=127.0.0.1 -port=2302 -name=Second`
  (`-Q` skips the rebuild, `-name` gives it its own profile). The host is server and client in one; the second
  instance is the real client case, where moves go through the server.
- **Dedicated server, two clients.** `hemtt launch -e arma3server_x64.exe -- -config=server.cfg -port=2302
  "-mod=..."` with the mission exported from Eden to `mpmissions` and listed in `server.cfg`; then
  `hemtt launch -Q -i 2 test -- -connect=127.0.0.1 -port=2302`. Put `kickDuplicate = 0;` into `server.cfg`,
  or the second client is kicked for carrying the same Steam id.

Settings the server forces (`cba_settings.sqf`): `aio_items_rules`, the presets, locks, sounds, hotbar.
A client can see them and cannot change them.

## A. Multiplayer

- [ ] Two players look into one crate: A moves a tile, B sees the new place without reopening.
- [ ] Both grab the same item at once: one gets it, the other sees the refusal, nothing is duplicated.
- [ ] Crate, vehicle, ground pile: take, put, Take all, Put all in, Sort; a player who joins later sees the same places.
- [ ] Vehicles: from outside (Gear key and the action menu; a car, a truck, a helicopter) the cargo shows as a section with the ground
      beside it; inside as driver and as passenger the Gear key opens the vehicle's cargo, W/S/A/D do not close the window, it stays
      open and moves work while it drives, a drop goes into the vehicle; ACE interaction "Inventory" on a car, a helicopter, a boat
      and a static weapon (not on a locked one, not from a seat); with ACE a "Cargo" section under it (Open a loaded crate, Unload);
      with `ace_vehiclelock_LockVehicleInventory` on, a locked vehicle without a key shows as locked. The RPT has `asked:` and
      `open: ... kind vehicle rows x cols ...` for each, and no `Error`.
- [ ] A client (not the host) drops a worn backpack, picks it up, swaps backpacks.
- [ ] A client with another rules text gets the hash warning once; the rules setting cannot be changed on a client.
- [ ] Staging in the Arsenal on a client: move in and out, the crate is deleted on close, nothing lands on the server.
- [ ] Locks: side, group, admins, Zeus; a locked crate shows as locked for the other player.
- [ ] Living persons: open another player, take and put with the server settings.

## B. Inventory window

- [ ] Backpack slot: put on, swap, take off (Ctrl+click), drop (menu Drop, Delete, drag to the ground), contents survive.
- [ ] Context menu rows: a tile has Inspect, Equip / Attach to / Load into where they apply, Drop, Select all (and the item's own
      rows - Open kit, Open radio, other mods' CBA rows, Repack all, the hotbar's); no "Move over", no "Sort". A worn slot has
      Inspect and Drop only (no "Take off"); a weapon also Take off for each part. Several selected tiles: only Deselect (double
      click, drag and Delete still move and drop them). Free cells: Select all; the free cells of an open kit's window have no menu.
- [ ] The name at the mouse is never under a frame: hover the Backpack, Vest and Uniform slots, a weapon card and a hotbar slot - the
      accent ring never lies over "Carryall Backpack (Coyote)"; Ctrl+click tiles while hovering one, hover a vest in a crate (the
      comparison card) and leave the mouse still while a move redraws the window.
- [ ] Weight bar: colour by tier, the texts (next limit, effect), the preview on pick-up, no ticks.
- [ ] Right-click on another tile while a menu is open opens the new menu; right-click on empty space closes.
- [ ] Count badges `n/stack` only for stackable classes; magazine rounds bottom left; hotbar slots alike.
- [ ] Searching a crate: the UNSEARCHED block opens after about 2 s, then the hatched tiles reveal one by one, also on a painted compartment's cells.
- [ ] Holes in grids: no hover on a hole, the footprint turns red over one, a drop beside a hole.
- [ ] L-shaped items: tile border, R turns around the grabbed cell, a small item fits into the L's corner.
- [ ] Grids 10 wide: cell 37 px at 1080p, the storage column scrolls, the camera stays visible while looting.
- [ ] Painted compartments: where two touch there is a gap as wide as between flowed blocks, along the whole column or row
      line, and each compartment lies on its own faint rounded panel, so every compartment reads as a block (the owner's
      15-compartment canvas: each one tellable from its neighbours); compartments line up as painted; every cell the same size
      with the same gap, one-cell compartments too; a wide compartment under two narrow ones shows the gap between two of its
      own cells, inside its one panel; an L-shaped one's panel follows its cells with no brighter overlap; the ring `aaa/aba/aaa`
      (the ring's panel open in the middle, the inner cell on a panel of its own); flowed containers have the same panels. The
      same in the window, a kit window and the wizard's "This is how it looks" preview (Paint and Blocks alike). Tiles,
      footprints, selection frames and the band exactly on their cells, a tile over a gap inside its compartment hovered and
      dropped on all along, the gap between two compartments no cell (no hover, no footprint); a wide canvas in a column and in
      a kit window: nothing cut on the right.
- [ ] Section captions: Take all / Put all in and Sort sit right of the tab, as high as it and in its text size, the labels in
      the middle of their buttons both ways (the same on all UI sizes), Sort with its icon; Sort lays out an own container, a
      crate, the ground and a kit window, and is greyed while a move out of that container is under way;
      none on a body's worn gear, on a living person's gear that the settings keep look-only, nor in the Arsenal; a narrow window
      drops Sort first, then Take all, before the tab is cut under three letters.
- [ ] Size popover (issue #51): the size button in the header (between the palette and the speaker) opens a card under the header with
      Tiles, Text and Rows per page. Dragging a slider grows and shrinks the window behind it while the card stays open and the knob
      keeps following the mouse; "Default" shows only when a size differs and takes all three back. Close it and open CBA's Addon
      Options: the values are there. Change one there (if the window is open behind it) or reopen the window: the popover shows it.
      Forced on the server, a row is grey and does not move. Text at 0.8 on 1280x720 stays readable (12 px floor).
- [ ] Text follows the tile size (issue #10): at 1920x1080 set "Tile scale" (`aio_gui_cellScale`) to 1.3 and open the window -
      section captions and chips (Backpack, Tactical rig, Take all, Put all in, Sort, the weight, the search chip), the column
      titles, the box's name, "+N empty rows", the page bar's words, a kit window's title row, the footer's key hints, hint and
      version and the window title are about a fifth larger than at the default 1.1 (a third over 1.0), nothing overlaps or is cut, Take all and Sort are as wide
      as their labels; at 0.8 the words are as at 1.0; at 1280x720 (or a small UI size) the captions stay readable (12 px); in ACE
      Arsenal's panel the words follow the panel's own capped tiles and the panel still fits.
- [ ] Sealed body containers (issue #6): kill a soldier with a full backpack and loot him - his uniform, vest and backpack
      each show one hatched block of 3 rows marked UNSEARCHED beside their box (the same size for a small pouch and a big
      backpack), no tiles, no weight in the caption, no Take all or Sort, no strip, a chip that says no time; the hint over the
      block and the caption says nothing of the load; Put all in from your gear does not go into them. With "Search starts on
      click" on: the chip says Unsearched, a click on Search or on the block starts it (the block's ring turns, "Searching..."),
      the cross stops it ("Stopped"). After about 2 s the block turns into the real grid with every item a hatched footprint,
      then the items are found one by one; closing and opening the body keeps what was found; a second player still sees it
      sealed. An empty backpack opens after the 2 s and shows its empty grid. With the setting off every block starts by itself.
      A living person (search persons on) the same.
- [ ] Tarkov reveal everywhere (issue #16): a crate, a vehicle opened from outside and the vehicle you sit in (searching on),
      a pile with "Search the ground" on, a bag lying about and a backpack opened from inside a crate each start as the
      UNSEARCHED block; Search opens it after about 2 s into the grid with hatched footprints, then the tiles reveal one by
      one. A pile you dropped an item onto (nothing else in it) is open to you at once.
- [ ] Parallel searches (issue #16): open an AI's body, click Search on the uniform, then at once on the vest: both rings turn
      and both chips count down, neither waits for the other; the cross stops only its own box, Search resumes it. Set
      "Search time: vests" to 3 on the General page: the vest takes three times as long as the uniform; "Search time:
      bodies" at 2 doubles both; a factor at 0 shows that kind at once. Frame time stays flat with five boxes searching.
- [ ] Search chip width (issue #16): the chip reads "[ring] Unsearched [Search]" (sealed) or "[ring] Searching 0:07 [x]" with
      one even gap between the parts and no empty space before the button; it keeps its place while the seconds tick and is
      remade when the time goes from 1:00 to 0:59.
- [ ] A drag over a sealed block (issue #16): drag a bandage from the ground onto a body's unsearched backpack block: the block
      tints red and reads "Search it first", letting go there moves nothing and the footer says "Search it first".
- [ ] Search bypass (issue #17): kill an AI with a full backpack, do not search it, drag the backpack onto the ground and right
      click > Open it: it is an UNSEARCHED block, and so is it in a crate you drag it into. Search it there to the end, then
      drag it back onto the body's backpack slot: on him it is open to you with every item found, while a second player
      (multiplayer, body local to the server and to a headless client) still sees it sealed until he searches it. Search a second body's vest on the body,
      then drop it: on the ground it is open to you at once with every item found. Drop your own backpack: no block for anyone
      while "Search the ground" is off.
- [ ] Items onto a body (issue #18): kill a soldier and open him with a pile on the ground beside you (drop a helmet, a vest, a rifle and a bandage there). Search his vest and backpack to the end, then drag the bandage from the Ground section onto the vest's grid and from your own gear onto the backpack's: both go in (multiplayer too, with the body local to the server, to a headless client and to a player); a sealed block takes nothing. Drag the helmet onto the doll's "Headwear" slot: green, it goes on, his old helmet lies on the cell the new one came from; the same for the vest and backpack (the old one comes with what it holds); the rifle on any doll slot is red "That does not go there", a helmet on his vest slot too; an item out of an open kit is red. A living person's doll takes nothing, whatever the settings say.
- [ ] Loot and own apart (issue #7): open a body - the loot column reads "Loot - <name>" with a blue strip under its title, a
      cooler pane ringed in blue and blue-tinted caption tabs; the body's uniform, vest and backpack read "Pockets - <name>",
      "Tactical rig - <name>", "Backpack - <name>", yours "Pockets", "Tactical rig", "Backpack" in the plain "Your gear" column with the
      orange accent; a crate reads "Loot - <crate>", the ground "Loot - Ground", what lies around "Loot - Nearby"; the same with
      "Where other storage opens" (`aio_gui_lootSide`) on either choice; ACE Arsenal's panel looks as before.
- [ ] Sort cycles: the button reads "Sort: Size" (or the last order used) and a click sorts by the next one - Name (A to Z), Weight
      (heaviest first), Size (largest first), Type (weapons, ammo, gear, medical, the rest) - with every Sort button of the window
      (all sections, an open kit's window) changing its words at once and the caption line not moving; the tooltip names what the next
      click sorts by; the order survives closing the window and restarting the game; a second player looking into the same crate sees
      the same places; Sort on an empty container and a kit still works.
- [ ] Kits (EFAK) open and pack by drag; the kit window's title row: Take all and Sort as tall as the cross, the fill text and
      the name centred in the row's height beside them; radios (TFAR / ACRE2) hint, menu, Open radio; ACE cargo cards, Unload.
- [ ] Kits (issue #19): an IFAK with contents in capacity mode - its window's title says "n / 35 mass" with n > 0, and a full IFAK
      refuses one more bandage ("Not enough space"); in the debug console `[["efak_IFAK_1"] call efak_core_fnc_getUsedCapacity,
      [["efak_IFAK_1"] call efak_core_fnc_getContents] call efak_core_fnc_getUsedCapacity]` - the first (the class, which
      `fnc_canPack` and `fnc_fillState` now both pass) is the used mass with no RPT error; if only the second is, switch both.
- [ ] Kits (issue #19), two players: B opens an IFAK lying in a crate, A packs a bandage into it and takes one out - B's kit window
      follows within a second; EFAK's own window used on A's own IFAK the same for A's open kit window.
- [ ] Kits (issue #19): `inheritsFrom (configFile >> "CfgWeapons" >> "efak_IFAK_1")` is `efak_IFAK` (rules `class=efak_IFAK+` reach
      the instances); a rule giving IFAKs `stack=3` leaves two IFAKs two tiles with no count badge, the wizard offers no Stack for a kit.
- [ ] Kits (issue #19): the CBRN bag (Enhanced Utility Pouches) takes an empty uniform let go on a free cell, on that cell; arrange
      an IFAK, save and load the loadout in ACE Arsenal - the kit comes back with its contents (its arrangement inside may start
      fresh under its new instance class); a full backpack with an IFAK as the last thing saved and loaded - the IFAK is there.
- [ ] Magazine repack by drop, Repack all, the fill bar.
- [ ] Surplus moves on: `player addItemToUniform` of more than the uniform's grid holds (a loop of 30 bandages, with the window
      shut and open): within a second the rest lies in the vest, then the backpack, none of it as overflow while a cell is
      free; a full unit keeps it as overflow (red); `addItem` / `addMagazine` / `addWeapon` and a loadout set the same way. On
      an AI in the group (listen server and dedicated), on a body opened from the window and on a looted person. ACE Arsenal
      open: nothing moves, an add with no free cell is taken back; after the close the surplus moves on first and the notice
      names only what fits nowhere. The setting "Move overfull items on" off: nothing moves. The RPT: no `Error`, no item lost
      or doubled (count before and after).
- [ ] Overflow sweep (the player's own gear): with every container full, `player addItem "Laptop"` (or ACE's pick-up of a laptop from the
      ground, window shut): within about two seconds the laptop lies on the ground at your feet, the hint "No room for <name> - put on
      the ground" shows, one RPT INFO line, and opening the window shows the Ground section with the laptop at once (not hatched,
      no search). With a free cell in another container (the item landed in the backpack, the uniform has room) it moves there
      instead, from the backpack to the uniform too. Window open: the red tile goes the same way. A loop of 30 bandages into a full
      unit: six tiles at a time, all on the ground after a few passes. Nothing is swept: while ACE Arsenal is open (after the close
      the arsenal's own card decides, then the sweep sees what is left); during a drag; with moves in the hands' queue; within a
      minute after a worn container was swapped (it goes when the minute is over); seated in a vehicle or swimming (it goes when you
      stand on the ground); an AI, a body, a crate or a vehicle keeps its overflow. A respawn or JIP with a loadout beyond the grid
      is tidied about four seconds after the unit arrived; a loadout set by `CBA_fnc_setLoadout` 1.5 s after it, after the top-up.
      The setting "Move overfull items on" off: nothing moves and nothing is dropped. Multiplayer (listen server and dedicated):
      the same, the pile is the server's, other players see it. The RPT: no `Error`, no item lost or doubled; the frame time with
      the profiler or diag_captureFrame shows no cost from the watch (about a tenth of a millisecond a second).
- [ ] Sounds, a movement key closes the window.
- [ ] Colour palette by element: the palette (header, right of the speaker) has eight rows - Accent, Secondary, Panels, Transparency,
      Cells, Tiles, Text, Lines - and the card fits under the header with the picker open. Panels a strong blue and Transparency 75 %:
      the columns, header and footer turn blue and see-through, while the empty cells, slot boxes and tiles look
      exactly as before (no blue, not see-through); the inspect card and a kit window take the blue. Cells red: the empty cells and
      slot boxes turn dark red, the tiles do not; Tiles green: every tile takes it, a rifle still a little bluer, a magazine warmer.
      Hover a tile and an unsearched (hatched) one: both still light up. Text pure blue: captions and names light blue, the second
      line and muted words dimmer shades of it; Lines red tints the hairlines and the stripes of an unsearched item. Drag each picker
      with the storage column scrolled down: live, and the column stays where it is. "Default" on each row and "Reset all" bring the
      look back exactly; the choices survive closing the window and a restart; a profile saved with 0.5.46 (four entries) loads with
      the new rows unset. The wizard's paint canvas still lights the cell under the mouse with Cells set. "Players may pick their
      colours" off: no button, the standard look.
- [ ] Pages: a crate with more than 10 rows of loot shows a bar; arrows turn the page; a dragged item held over an arrow turns it; the search finds an item on another page; holding F over a crate stays smooth.
- [ ] Hotbar 4 to 0: bind by drag, use, the HUD strip.
- [ ] Attachments 3D view (0.6.51): open Attachments on the MX (with suppressor, laser, optic, bipod): the weapon starts side on,
      muzzle to the right, a little from above - not end on. Turn up and down: it stops at about 30 degrees; double click: back
      to the side view. The picture is not stretched (a round optic tube is round, compare the 0.6.49 screenshot) and its edges
      are smoother than before; the boxes' dots still sit on the parts, also near the left and right ends of the picture. Open a
      box's tiles and move the mouse over a part: the weapon shows that part on, off the tile it goes back; NONE shows the part
      off; close the tiles (click beside them, Escape) - the weapon is as it was. Click a tile: it goes on as before. Drag a
      suppressor from the backpack: the muzzle box over the weapon and the muzzle box in the row light up green, the optic box
      does not; the same with a weapon lying in a crate (Attachments from its tile's menu). PiP quality Low or Normal in the video
      options: the line under the view names it and asks for Very High or Ultra (and does NOT show at Very High / Ultra - if it
      does, `diag_log getVideoOptions` and send the pipQuality line). A 21:9 or 32:9 screen: the picture fills the box, no
      bars. Inspect the MX, then Attachments of the same MX with Inspect still open: Attachments starts side on; the other way
      round Inspect starts front left. Sweep the mouse quickly across the tiles: the weapon always shows the tile under the mouse. Inspect (look only): the 3D view is sharper
      too, starts front left as before. Look through a PiP scope right after closing the window: its view distance is as
      before. Compare a screenshot of the same weapon with 0.6.49 for the quality.
- [ ] Weapon card order by holding its header (0.6.50): no grip at the right end of a weapon card's header any more, the caption
      runs to the end. A short click on the header folds or opens the card as before. Hold the header still: a bar in the accent
      colour fills along its foot for 3 s, then the header pops out as an accent plate a little larger than the line and follows
      the mouse up and down, with the drop line between the cards; let go - the card moves there, the order survives closing the
      window and a restart, and the card does NOT fold or open on that release. Let go before 3 s: the card folds, no move. Hold
      without moving at all: the bar fills every time (not only now and then). Move the mouse sideways along the header by
      more than its height, or off it, while holding: the bar goes away and nothing lifts; let go on the header - it folds.
      Hold on a folded card's header: it moves too. The section captions (Equipment, Gear, Hotbar) still fold with a click and
      never lift. The tip on a header reads "Fold away - hold 3 s to move the card"; while a card is lifted no tip or hover
      ring shows over the plate. Round theme (Glass): the words on the plate stand where the header's stood. While holding or
      lifted, a new pile appearing nearby (another player drops something) does not rebuild the window until you let go; an
      Escape or another window opening over it drops the card where it was, no script error.
- [ ] Your settings (#66): the cog in the header opens the card, the server icon opens the wizard. Each row changes at once behind the card and in the picture beside it; right click goes back in a list; "Default" takes everything back; CBA's Addon Options show the same values, also the other way round; a setting forced by the server is dim and does not change.
- [ ] Elements off (#66): weight, gear, small slots, hotbar, footer each go and their room goes to the rest, with no gap and no script error; with the hotbar off its menu rows and footer hint are gone and its keys still work; with the footer off the hint line causes no error.
- [ ] Column order (#66): all five orders, with nothing looted and while looting, with Where other storage opens on both: dragging to every column and to the ground, an open kit's window, Inspect and Attachments, and the orders without a free middle on a narrow window.
- [ ] Modders (#65): a test addon with `CfgAioMenu` Entries (own name, `$STR_` key, picture), Hide, Change (a window row's name and picture), DoubleClick.
- [ ] Edit mode (#67): Your settings > Edit layout: each column a frame; drag one, resize at each corner, the window follows at the release and the picture on the card shows it; tile and text buttons take effect at once; a column stays on the screen and no smaller than its grid; Reset and Done; Escape mid-drag; while looting and not; dragging items, kit windows and Inspect with columns overlapping; another resolution keeps the places.
- [ ] Edit mode 0.6.66: edge strips and the eight arrow knobs resize, the outline with its size follows smoothly; drag weight, weapons, gear and hotbar out of the equipment column, each gets its own panel (drop gear on it, refresh after a move into the backpack), the undo button on its title puts it back; all four out leaves no empty column panel; Edit layout and Default on the card still work after changing a few rows.
- [ ] Real weapon pictures 0.6.79: each weapon card shows the weapon in 3D with its attachments, side on, muzzle left; changing an
  attachment updates it; Picture-in-Picture off or the setting off falls back to the flat picture; frame rate with four weapons.
- [ ] GreenMag Rework 0.6.72: rounds, a pack and a belt dragged onto a half-empty magazine in the vest light it in the accent colour and load
  it with GreenMag's hold action; a wrong caliber, a full magazine and a magazine on the ground are red with the reason; GreenMag's
  right-click entries (Refill, Unload, Unpack, Pack) work from the window; a reload still works with both reload guards on.
- [ ] Edit mode 0.6.67: names and bar words whole; Reset, Done and the size steps press at once, also after a few drags; to front / to back on two overlapping frames changes which panel lies on top in the window, and dragging over the top one hits its tiles; Reset clears the order too.
- [ ] No vanilla inventory: the Gear key, ACE's "Inventory" on an unconscious soldier, ACE's "Open backpack", a crate and a
      vehicle all open ours; after a respawn, a team switch and in Zeus remote control as well; with Better Inventory
      loaded `findDisplay 602` stays null; the setting "Replace the vanilla inventory" is gone from the CBA menu.

- [ ] Ammo on the inspect card (Steam comment): Inspect a `30Rnd_65x39_caseless_mag` - Muzzle velocity, Damage, Penetration
      ("~... mm RHA at the muzzle"); with ACE also Bullet weight (g and gr), Ballistic coefficient ("0.xxx G7") and Calibre. A
      `HandGrenade` shows Damage and Splash, no velocity; a smoke grenade and a chemlight none of the rows. A weapon or vest none.
      No RPT error, the card's height fits the extra rows.

## C. ACE Arsenal panel

- [ ] Panel only on the uniform, vest, backpack tab; as tall as the side lists; the inventory's glass and corner radius.
- [ ] Add an item: it lands on the grid; no free cell: taken back with ACE's message; greyed rows light up again.
- [ ] Re-sort by drag, R, stacking; drop outside removes; right-click Remove / Remove all of this kind; Delete.
- [ ] Drag a row of the list onto a cell; a plain click stays ACE's; wheel sets the count while dragging;
      Ctrl+wheel over a tile adds or removes one; plain wheel scrolls.
- [ ] Staging grows with its contents, scrolls, the footer warns, deleted on close.
- [ ] Tab switch folds anew (issue #3): open the vest and backpack sections by hand in the uniform tab, switch to the vest tab -
      only the vest's section is open, uniform and backpack folded, staging as it was, order uniform, vest, backpack, staging,
      scroll kept; the same for the backpack tab and for picking a kit (IFAK) in ACE's left list (its sections open, they fold by hand).
- [ ] Kit grid (issue #4), once in the default (capacity) and once with a rule giving the kit cells (`class=efak_IFAK+ > grid=4x3`,
      `aio_compat_efak_fnc_roomMode` says "cells"): pick the IFAK in the left list, drag a row of ACE's right list onto a free cell
      and onto a taken one, drag from staging into the kit and a kit tile out to staging, move a tile inside the kit and turn it (R),
      drop one outside the panel, Delete, right-click Remove, Ctrl+wheel; a kit lying in the staging space and one in the vest.
- [ ] Kit grid (issue #19): picking an IFAK, an AFAK and a pouch of Enhanced Utility Pouches in the left list each shows that kit's
      grid; with the IFAK's field packing off and Arsenal packing on, staging -> kit and kit -> staging work like ACE's list; with
      Arsenal packing off both are red "This kit cannot be filled in the arsenal" and moving inside the kit still works; filling
      the kit with EFAK's own kits tab redraws the grid at once; "+" an IFAK from ACE's list and pick it - its grid takes items
      within a second (the prototype made ready); a kit packed in a kit there takes a drop on its tile.
- [ ] Sections fold and stay folded per class; the title row: the container's picture, its name beside it in the title size of
      the inventory's columns and centred on the picture, a hairline under it; picture, tabs and grids on one left edge, the
      weights on one right edge, the same room round everything; the staging subtitle on the caption's baseline.
- [ ] The first press on a tile drags; ACE's arrow keys work after hovering the panel; Escape closes ACE; search.
- [ ] The hint at the mouse lies above ACE's list.
- [ ] Loadout load and import, Remove all, picking another backpack: the panel rebuilds.
- [ ] A load-0 backpack with an own drawing holds items in the Arsenal.
- [ ] Vanilla Virtual Arsenal: setting ace / block / vanilla; Zeus and Eden.
- [ ] Eden's ACE Arsenal: the panel and drag on the clone.

Another mod's `BIS_fnc_arsenal` (0.7.36, `fnc_biChain`; written from BI's initFunctions and fn_arsenal.sqf and the
command descriptions, not run in the game):

- [ ] Without S.O.G.: the RPT has no `BIS_fnc_arsenal:` line (or only `adds to its entry` for a mod that sets no file);
      `uiNamespace getVariable "aio_arsenal_biChainFile"` is `""`, `uiNamespace getVariable "aio_arsenal_biLost"` false. The
      vanilla arsenal opens and works in "vanilla", "grid", "ace" and "block" as before (Preload, a crate's "Arsenal" action,
      the right column's "+"/"-", sort, Export/Import).
- [ ] With S.O.G. Prairie Fire (needs the CDLC): first in the debug console
      `copyToClipboard str [getText (configFile >> "CfgFunctions" >> "A3_Bootcamp" >> "Inventory" >> "arsenal" >> "file"), configSourceAddonList (configFile >> "CfgFunctions" >> "A3_Bootcamp" >> "Inventory" >> "arsenal"), uiNamespace getVariable ["aio_arsenal_biChainFile", "?"], uiNamespace getVariable ["aio_arsenal_biLost", "?"]]`
      and send the result. Expected: the file is this mod's `fnc_biArsenal.inc.sqf`, S.O.G.'s addon is in the list, and the
      chain file is S.O.G.'s path; the RPT has `BIS_fnc_arsenal: <addon> replaces it with <path>` and `the wrapper hands on to`.
- [ ] With S.O.G., setting "vanilla": open the Virtual Arsenal - the right column takes clicks, the sort combo opens, the
      insignia tabs work as without this mod. The same with "grid" (the grid panel beside the list) and with "ace" (ACE Arsenal
      opens instead).
- [ ] With S.O.G., if the chain file is `""` and `biLost` true (S.O.G.'s config not readable): the RPT WARNING names the
      addon; the right column takes clicks, the insignia tabs are gone (RPT `controls of another mod's lost arsenal hidden`).
      Then the path for `aio_wraps` is needed - send the RPT and the first line's result.

## D. Setup wizard

- [ ] Opens from ESC > Options, the cog in the inventory, Eden's Tools menu; every button works in Eden.
- [ ] Start: switch Default / Realism / Weight, "Keep my own rules", What you changed (remove, jump), Advanced.
- [ ] General, What you changed (issue #15): turn a server setting off its default, set Backpacks to Fixed 8x6, change the cell size, add a
      category, give one class a rule on Items - each is a row ("Search on click: on » off", "Every backpack: compartments 8×6") and the
      header says "N changes from the default setup"; the cross takes one back and the control above follows; the header chip's list
      (marked new / changed) and Save cover the same; Reset to default empties the list.
- [ ] Items: search, kind chips, "Only classes with own rules" lists no containers, steppers, drawing an L,
      Apply / Discard / Back to the preset, the preview.
- [ ] Containers: search, chips, load-0 backpacks listed, Paint (colours, drag-painting, the preview with gaps),
      Blocks mode and switching between the two, Same as (Follow, Copy cells, Unlink), Fill / Clear, rows up to 40,
      the limits 400 cells and 24 compartments.
- [ ] Items: the Weight field (kg, a comma works, empty is config's own, "abc" is refused with a hint) and the Name field:
      Apply writes `weight=` and `name=` next to size and stack, the inventory shows them, emptied they go; Back to the preset
      takes all four away.
- [ ] Search with wildcards in Items, Containers and Same as: `B_Bergen*`, `*Carryall*`, `*_F`, `B_?ergen*`; a plain word still
      finds itself anywhere; the page count and Ctrl+F keep working.
- [ ] Tree view (List | Tree beside the search): pick a backpack, switch to Tree - the rows are indented with counts; "Up one
      level" finds the family under its hidden `_Base` class; the arrow at a row starts the tree there; "Start at picked".
      Click a row: the editor says "Applies to X and the N classes built on it"; Apply writes ONE `class=X+ > grid=...` rule
      (Review's text), every row then says "inherited from X"; give one deeper class its own grid - it keeps it after a second
      tree Apply; "Only this class" and Back to the preset in tree mode; Undo; the same on Items with size and weight.
- [ ] Export / Import in both editors: Export on one class and on a tree (one line per class), alone and as a client in
      multiplayer (a box to copy by hand); Import of those lines, of rules and of nonsense ("Nothing to import"), one Undo each.
- [ ] Kits (with Enhanced First Aid Kits and Enhanced Utility Pouches): the Kits chip lists IFAK, AFAK, MFAK and the pouches, no
      numbered `efak_IFAK_7` anywhere, also not in Tree; the IFAK says "Now: capacity 35 (EFAK)" (the mission's capacity setting
      shows) and the note; paint 4x3 and Apply - Review shows `class=efak_IFAK+ > grid=4x3`, the card "4x3 (your rule)"; after
      Save a carried IFAK's window shows a 4x3 grid and "n / 12 cells", takes items only while a cell is free (never "not enough
      space" by mass), refuses with "No room" when full, an IFAK already fuller than 12 cells shows the rest apart and loses
      nothing; hint and inspect card say cells; Back to the preset returns the capacity and the open grid; `kind=kit > grid=12`
      and a test addon's `aio_grid = "3x3";` on `efak_IFAK` do the same; Export and Import of the IFAK's line. ACE Arsenal: drag
      bandages from ACE's list onto the IFAK's tile in the panel - with the grid, as many as there are cells ("Only 3 of 5 fit"),
      without it, as many as the capacity takes; a kit type set to "nothing" in its Arsenal setting says it cannot be filled there;
      EFAK's own kits tab still goes by the capacity. Multiplayer: two players packing the same kit of a crate one after the other.
- [ ] Review: edit the text, Import, Copy, Save to the server (admin) and to the mission, Undo / Redo, Reset,
      personal presets.
- [ ] After Save the inventory shows the drawn shape; an old setting with `base=tarkov` still loads.
- [ ] The class index builds without stutter, shows progress, mod names are right.
- [ ] Button widths at UI size small; 4:3.

## E. Other

Engine weight limit (0.7.35, `aio_storage_liftLoad`). Run in the game on 0.7.38, single player with CBA and ACE
(2026-12-01, a scripted scene): limits `1e+006` after the start, after a new backpack and a new vest (0.3 s) and on a new AI;
with the setting off the config's limits come back and, over the config load, `canAdd`, `CBA_fnc_canAddItem` and
`ace_common_fnc_addToInventory` refuse (ACE puts the item into a pile - the reported bug); with it on they accept, `addItem`
adds, and nothing was lost or copied ten seconds later; a loadout of six satchels in a Carryall arrived whole, once, also when
set twice. A plain `unit canAdd class` was false at a total load of 1139 and true at 869. Not run: multiplayer (a client on
a dedicated server, a player who joins later), ACE Arsenal, a respawn.

The person's whole load (0.7.39, `fnc_soldierLoad`, `maxSoldierLoad` 100 000). Run in the game, single player, a scripted
scene (2026-12-01). Before, with the game's 1000: `canAdd` and `canAddItemToUniform` / `Vest` / `Backpack` of a ToolKit
(mass 80) turn false at a load of 932 (with ACE at 979), `canAdd [class, 1, true]` and `CBA_fnc_canAddItem` stay true,
the trait `loadCoef` changes neither; without ACE the stamina after `setStamina 60` is 28.08 at a load of 532, 4.08 at 932,
0 with a forced walk at 1332, and 0 at 532 with `loadCoef` 2. With 0.7.39: all four true up to 1379 (with and without
ACE); `load` is 0.00532; the trait is 100 a moment after the start; the stamina numbers are the same (28.08, 4.08, 0 and
the forced walk at 1332; `loadCoef` 2 gives 0, 0.5 gives 44.04; a six second sprint costs 2.46 against 2.43 before). With
ACE: 500 of virtual load makes the trait 150 the frame after ACE wrote 1.005, back to 100 when taken off; a trait of 0.5
set by script becomes 50 and ACE's note 0.5, then 75 with the 500. EW Drone Jammer (3804407201), its own events
`EWDJ_returnKit` and `EWDJ_giveItem` at loads of 499, 819, 1059 and 1459: the kit and the handheld jammer are in the
inventory each time, none on the ground. Not run: multiplayer, a respawn, a unit taken over from another machine, a
full grid with the jammer (the kit should go to the ground through the surplus pass), a mod that writes `loadCoef`
every frame, Military Container Systems.

- [ ] Debug console, local: `[maxLoad uniformContainer player, maxLoad vestContainer player, maxLoad backpackContainer player]`
      gives `[1e+006, 1e+006, 1e+006]` a few seconds after the start; again after a new vest (dragged on, by `addVest`), after a
      respawn and after closing ACE Arsenal. No WARNING "The weight limit of ... did not change" in the RPT.
- [ ] Fill the backpack by the grid until `loadAbs backpackContainer player` is above its config load, cells still free:
      `player canAdd ["FirstAidKit", 1, true]` is true, `[player, "FirstAidKit"] call ace_common_fnc_addToInventory` returns
      `[true, ...]` and the kit is in the grid. With the setting off (and a new backpack) both say no, as before.
- [ ] Grid full: the same call adds the kit and it is put on the ground with the hint a moment later; nothing is lost.
- [ ] A saved loadout with more than a container's config load (two demolition charges in a Carryall, issue #69) loads whole,
      once: nothing missing, no second radio.
- [ ] ACE Arsenal: swap to a smaller vest (issue #70) keeps the contents; the load bar of the open container moves with its fill.
- [ ] A client on a dedicated server: the three numbers above on the client, and for a player who joins later.
- [ ] Backpack filled until `loadAbs player` is above 1000, cells still free: `player canAdd "ToolKit"` is true; place and
      take back EW Drone Jammer's ground jammer - the kit is in the inventory, not at the feet.
- [ ] `player getUnitTrait "loadCoef"` is 100 (150 with 500 of ACE's virtual load); after a respawn again within a frame.
      Without ACE's advanced fatigue: the stamina bar empties under load as it did before 0.7.39, and above a load of 1000
      the soldier only walks.
- [ ] A client on a dedicated server: the trait is 100 on the client for its own player, also for one who joins later.
- [ ] An AI placed in Eden and one spawned by Zeus: `maxLoad backpackContainer _unit` is `1e+006`.
- [ ] Setting off in a running mission: the numbers are the config's again within a few seconds.

Mike Force (0.7.37, `compat_mikeforce`; read from Mike Force's source, needs S.O.G. Prairie Fire and a Mike Force mission,
not run in the game):

- [ ] Outside Mike Force (the test scene): no `Mike Force:` line in the RPT, `call aio_compat_mikeforce_fnc_isLoaded` is false,
      no new rows in any right-click menu.
- [ ] Mike Force: the RPT has `Mike Force: <n> rows of its item menu on <m> items` (n, m above 0). In the debug console
      `vn_mf_fnc_armor_calc isEqualTo aio_compat_mikeforce_armorCalcWrapper` is true.
- [ ] Take a canteen (`player addMagazine "vn_prop_drink_01"`) and a ration (`player addMagazine "vn_prop_food_meal_01"`), open
      the inventory: right-click the canteen in the vest - "Drink" is there, no "Repack"; click it. Thirst rises (Mike Force's HUD),
      the canteen shows 66 of 100 on the same cell. Twice more: 32, then an empty canteen (`removeonempty = 0`) on its cell.
      The ration: "Eat", hunger rises, the remainder stays on its cell. A double click on either quick-moves it (setting
      "Double click" on Move); with the setting on Menu it opens the right-click menu. Drag one part-full canteen onto
      another: no repack, the hint says it cannot be repacked.
- [ ] Antivenom / dysentery pills: "Take medicine", the poison / diarrhea attribute goes.
- [ ] The same items in a crate or on the ground: no Mike Force row there (Mike Force's consume only works on your own gear).
- [ ] Two canteens, one at 66, one full, in different containers: Drink - both stay on their cells (a total of 132 is re-added as
      100 + 32; the RPT has no `Error`, nothing lands on the ground).
- [ ] Open and close the inventory 20 times, then in the debug console `count (diag_activeSQFScripts select {(_x select 0) find "armor" >= 0})`
      (or the whole list): no growing number of Mike Force armor scripts.
- [ ] Multiplayer on a dedicated Mike Force server: the same on a client; the server's stats change (the `eatdrink` call).

- [ ] Config keys (a test addon with `aio_grid = "1x3+5x7+1x3"` on a vest and a backpack class, `aio_size = "xx/x-"`,
      `aio_stack`, `aio_weight = 0.5`, `aio_name` on a few items): the window shows the compartments, the L, the stack,
      the weight in kg and the name; a subclass that sets nothing has the same; `aio_grid = ""` on a subclass takes it back;
      a rule for the class in the rules text beats the key; the older `aio_grids[]` still works and loses to `aio_grid`;
      a wrong value (`aio_size = "2x"`) is one RPT line `Config of <class>:` and the other keys still count.
- [ ] `copyToClipboard ([["B_Carryall_blk", true]] apply {_x call aio_items_fnc_configEntry} joinString endl)` after changing a
      class in the wizard gives its lines; `[text] call aio_items_fnc_parseConfigEntry` on them gives the class and the values
      back (`aio_grid` as the rules write it).
- [ ] A kit lends its items, the grid is full (0.7.46; Enhanced Utility Pouches, or an EFAK kit with "Use items without unpacking" on): fill uniform, vest and
      backpack to the last cell, put earplugs, cable ties and a wire cutter into the pouch, hold the ACE self interaction menu open for five seconds and
      close it. Nothing lies on the ground, no "No room for ..." hint, and the pouch holds what it held. Then add an item by script
      (`player addItemToUniform "acc_flashlight"`): it still goes onto the ground after about two seconds.
- [ ] Medical defaults (issue #9 and #21, ACE + ACM + ACME + EFAK loaded; set the stack multiplier to 1 to see the worn stacks): in a box, `ACE_fieldDressing` and `ACM_PressureBandage` stack 5, `ACE_tourniquet` 4, `ACM_ChestSeal`, `ACM_IV_16g`, `ACM_IO_EZ` and `ACM_Syringe_10` 5, `ACM_Lozenge_Fentanyl` and `ACME_IVLine` 10, `ACM_Vial_Morphine` and `ACME_MannitolVial` 5 on 1x1, `ACM_Paracetamol`, `ACM_Syringe_10` types and `ACM_OxygenTank_425` (1x2) obey their rule although they are magazines, `ACM_BloodBag_*` and `ACE_plasmaIV_*` do not stack, `efak_IFAK_1` is 2x1 and `efak_MFAKPlus_1` 3x3; the check script reports no size or stack differences.
- [ ] Weight of the weapon on the back (0.7.44; WebKnight's Two Primary Weapons, then KJW's instead, each with and without ACE): note the weight card, drag a rifle with a scope and a loaded magazine from the ground onto "Second primary" - the card rises by the rifle's weight within about a second; drag it off again - back to the old number. Take the rifle from the hands to the back with the mod's own key: the total stays the same (it was counted in the hands before). Swap hands and back: the total stays the same. The weight tier (Heavy/Overloaded) follows. Without either mod: no script error, the card as before.
- [ ] Single items stack in crates (0.7.44; since 0.7.45 set "Single items per tile" to 10 for this item - the default is no limit): a crate with 25 full 30-round magazines, 3 with 12 rounds and 1 with 7 shows tiles "10/10", "10/10", "5/10" (rounds 30), one "3/10" (rounds 12) and one "1/10" (rounds 7) - never mixed, and the rounds are the same after taking each out. Grenades and attachments stack the same; rifles, launchers, pistols, uniforms, vests, backpacks and kits do not. Drag a stack of 10 onto a vest with three free magazine pouches: three go, seven stay, the hint says "Moved 3 of 10"; with none free: "No room", nothing moves. Quick move does the same; with the key held over several stacks no more is announced than arrives. With searching on and the crate searched: take three of a stack of ten - the seven left stay visible, not searched again; the three in a searched vest lying on the ground are all visible. Select a stack of 10 and two other tiles and drag them into a vest: they are packed (no arrangement kept), the stack goes whole or, since 0.7.45, as far as there is room. Shift-drag splits a stack, a drop on a tile of the same rounds merges up to 10, a drop on one of other rounds does not merge. 10 magazines from the vest back into the crate are one tile. Sort, Repack magazines and "Take all" on a crate with stacks: nothing lost, doubled or changed in rounds (count before and after with `magazinesAmmoCargo`). Vehicle cargo and a pile on the ground behave like the crate; a vest lying in the crate does not stack. Turn the switch off (or set the size to 1) with the crate open elsewhere: the stacks are cut to single tiles (what does not fit is shown apart as overflow, not lost). A client of a dedicated server sees the same tiles as the host.
- [ ] Single items with no limit, the switch and the size (0.7.45; server settings "Stack single items in crates and vehicles", default on, and "Single items per tile (0 = unlimited)", default 0): with the defaults a crate with 240 full magazines of one class, 3 with 12 rounds and 1 with 7 shows three tiles - "240", "3" and "1", the count alone, no "/1e+006" anywhere (tile, inspect card "Stackable: Yes, no limit here", drag counter "240 / 240"). Add 1200 more by script (`addMagazineCargoGlobal`): the tile reads "1440" inside its cell with the rounds above it ("30/30" over "1440"; beside a count of one or two digits the rounds stay at its left), the window does not stall when it is opened, sorted or dragged. Drag the tile onto a vest with six free pouches: six go at once (no stall), "Moved 6 of 1440". Double click it: the same into the first container with room. Select that tile and two others and double click: the others move, the stack goes in part, the hint ends "1 only in part"; drag the same selection onto the backpack: amber, and the same. Wheel on the dragged tile: down 1400, 1300 ... 500, 475 ... 100, 95 ... 20, 19 ... 1, once more: 1440; up from 1440: 1, 2 ... 20, 25 ... Size 30: tiles "30/30" ... and a remainder; size 100 on a 1x1 tile: "100/100" fits or the count stands alone, never past the tile's edge. Switch off: one tile per magazine again (a crate with more than it has cells shows the rest as overflow, nothing lost - with 1440 expect a long list and a slow redraw, that is the cost of turning it off on a full crate). Size 1 behaves like the switch off. Both settings sit under Looting and searching in the wizard and in CBA's "Arma Inventory Overhaul - Server". Migration: with 0.7.44 set the old slider to 1 and save, start 0.7.45 - the switch is off, the size 0, one RPT line says so. A client of a dedicated server sees the same tiles as the host. Other mods: a crate filled past its config load refuses the engine's own `canAdd` (Antistasi's trader, ACE's pick-ups into it) - note what stops working.
- [ ] Category buttons sort (0.7.44; client setting "Categories sort to the top", default on): a crate of two pages with medical items scattered over both - click the medical category beside it: the box is sorted, medical first on page 1, the rest hidden as before; a second player looking into the crate sees the new order. Click the category again: the filter is off, the order stays. Setting off: a click only hides. A box without a Sort button (a sealed one, one the player may not change, a list that only shows what it is given) is not sorted, only filtered; a click while a move out of that box is still under way only filters too.
- [ ] Stack multiplier (issue #21; wizard General page, Looting and searching, default 5, 1 off): a crate, a vehicle's cargo and a pile on the ground show stacks five times the worn ones (`ACM_Vial_Morphine` "25/25", `ACE_fieldDressing` "25/25"), a worn vest, uniform and backpack and a vest lying in the crate do not; a class that does not stack (a rifle, a magazine, a blood bag) is not multiplied (a magazine goes by "Stack single items in crates and vehicles" instead). 15 vials from the crate dropped on an empty vest cell make three tiles of 5, Quick move does the same (and moves nothing when the vest has fewer than three free cells), a drop of 3 onto a vest tile of 2 merges to 5, 30 back from the vest into the crate are one tile; the badge, the inspect card ("Stackable: up to 25") and the green/red drop highlight follow the container they are over. Change the setting to 1 with a full crate open elsewhere: the places with counts of 25 are cut to tiles of 5, nothing is lost or doubled, no RPT error. A client of a dedicated server sees the same tiles as the host.
- [ ] Weight tiers: no sprint from Overloaded, walking from Critical, ACE fatigue follows.
- [ ] Zeus Enhanced: Inventory lock in the right-click menu and the module.
- [ ] Reload with an empty weapon (take the magazine out of the rifle first): R with a magazine only in the vest loads it; with
      the backpack on "Nothing" and magazines in vest and backpack loads the vest's, never the backpack's; with magazines only in
      the backpack the popup says to take one out and nothing loads; the RPT shows no `did not go into` line. The same with a
      pistol, a launcher and the grenade launcher's second muzzle (switch to GL, R). Drag a magazine from the vest onto the empty
      rifle, onto its magazine slot, and use "Load into" in the menu: it loads; read the RPT for `only without a muzzle name` /
      `only as a plain magazine`.
- [ ] Spent launcher with use limits (0.6.65): backpack on "Only whitelisted", only the launcher's rounds whitelisted for it,
      rounds in the backpack. Fire the launcher, R: the reload animation plays and the launcher cannot fire until it is done
      (hold the fire button through it); then it fires once and is empty again. Hold R or press it again during the reload: still
      one reload. Switch to the rifle in the middle: no round in the launcher afterwards, and R with the launcher in the hands
      reloads it. The same with the rifle's magazine dragged out in the window, and with a pistol. The hotbar's magazine key and
      AIME's Change Ammo Type on the empty launcher: the same animation. Inventory after each: no empty rocket left in a
      container. The RPT: no `did not reload ... loaded by hand` line (if there is one, the game refused the reload and the old
      instant load ran - send the RPT).
- [ ] Reload with use limits (issue #2): backpack on "Nothing", a partly used magazine in the rifle, allowed magazines in the vest
      and a full one in the backpack. R once: one animation, the vest's fullest magazine goes in, the old one goes where the game
      puts it (moved to the vest if it landed in the backpack), no hint, no second animation; hold R: still one reload. Fire the
      weapon empty and R: the vest's again. Drag the magazine out of the rifle in the window, close it, R: loads at once from the
      vest. Only backpack magazines left: R loads nothing and the popup says to take one out. With every limit on "Everything"
      R is the game's own (it may take the backpack's). The RPT shows no `asked for ... but the game loaded` and no `could not be
      loaded` line.
- [ ] AIME (Workshop 1376867375): self interaction > Change Ammo Type lists only the magazines the settings allow (backpack on
      Nothing: its magazines are not listed, and with nothing else a "take one out first" entry), loads the fullest of the class,
      also into an empty weapon; Inventory on a vehicle shows once (not twice with ACE interaction), not for a locked one or one
      out of reach; Open backpack on a living person only where "Living persons" allows; the click on a ground pile with a single
      item opens the window (diagonal stripes) while ground searching is on, and picks it up at once with searching off.
- [ ] Performance: a big mod pack, a crate with 300 items, the window opens in under a second.
- [ ] The RPT after every test: no `Error`, read every `aio` line.
