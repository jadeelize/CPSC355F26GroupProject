define(fp, x29)
define(lr, x30)

// Define variables
define(grid_r, x19)                             // Location of the maze
define(ptr_r, x20)                              // Points to array indices
define(k_r, w21)                                // counts the number of characters in 2d array
define(row_r, w22)                              // Current row for loops
define(col_r, w23)                              // Current col for loops
define(px_r, w24)                               // Player's x position
define(py_r, w25)                               // Player's y position
define(f_r, w26)                                // Player's fossil count 

// Size of the maze 
define(ROWS, 11)
define(COLS, 11)
define(FOSSILTOTAL, 4)

.data
// Strings for input and output
fmt_cell:       .string "%4c"                    
fmt_nl:         .string "\n"
fmt_dir:        .string "Pick a direction (W/A/S/D):\n"
fmt_choice:     .string "Enter a number:\n"
fmt_error12:    .string "Please enter a number within the correct range (1-2)\n"
fmt_error13:    .string "Please enter a number within the correct range (1-3)\n"
fmt_encounter:  .string "ENCOUNTER\n"

// INTRO/OUTRO TEXT (JADE)
fmt_intro:
        .ascii "\n"
        .ascii "******************************************************************************\n"
        .ascii "                             THE TYRANT'S TEMPLE                              \n"
        .ascii "******************************************************************************\n\n\n"
        .ascii "The people of Larramidia live by three rules.\n\n"
        .ascii "1. On misty nights, stay inside.\n"
        .ascii "2. Do not enter the Tyrant's Temple.\n"
        .ascii "3. If you ever enter the temple, do not touch the Tyrant's bones.\n\n"
        .ascii "“Or the ghost of the Tyrant will hunt you.”\n\n"
        .ascii "The old man beside me nods. “I see you've heard our stories before, Adventurer.”\n\n"
        .ascii "“So the legend is true?” I follow as he guides me through the Larramidia Museum.\n\n"
        .ascii "“Yes. Over the years, many careless travellers have been ... taken by tyrannosaurus rex's\n"
        .ascii "ghost.”\n\n"
        .ascii "“And you've seen this ghost?”\n\n"
        .ascii "“Yes.”\n\n"
        .ascii "“If it's so dangerous, why do you want me to collect its bones?”\n\n"
        .ascii "We walk past skeletons of ceratopsians and ankylosaurs.\n\n"
        .ascii "“You can probably tell the significance of the dinosauria to us, both historically and\n"
        .ascii "spiritually. The temple was built as a place for us to worship the great reptiles, but we\n"
        .ascii "haven't been able to use it in generations.\n\n"
        .ascii "“We can make do without the structure, but we cannot properly give our respects to the\n"
        .ascii "Tyrant without his completed skeleton. We need an experienced adventurer who can evade the\n"
        .ascii "dangers of his ghost.”\n\n"
        .ascii "I pat on the silver blade strapped to my belt. “That's me. So if I manage to find all the\n"
        .ascii "fossils, what do I get in return?”\n\n"
        .ascii "“One million dollars.”\n\n"
        .ascii "I stop in my tracks. One million is unheard of for a commission like this.\n\n"
        .ascii "Facing the old man, I grin. “Where is this temple?”\n\n"
        .ascii "******************************************************************************\n\n"
        .ascii "Shrouded in mist, I stand before the entrance of the Tyrant's Temple. The carved stone\n"
        .ascii "skull of a tyrannosaurus rex unlatches its jaws, gaping maw beckoning me to enter.\n\n"
        .ascii "I brush my fingers over my belt to make sure my flashlight and weapon are still there.\n\n"
        .ascii "“Are you ready?”\n\n"
        .ascii "I nod. Turning on my flashlight, I step over and past the skull's giant teeth. The inside\n"
        .ascii "of the temple is covered in dirt and cobwebs, weathered from a lack of upkeep. “I don't\n"
        .ascii "see anything important. I'm gonna move further--”\n\n"
        .ascii "The ground rumbles beneath my feet.\n\n"
        .ascii "“Hey, what is that?”\n\n"
        .ascii "“The entrance is collapsing! Stay back!”\n\n"
        .ascii "Before I can react, the old man's warning rings true. A large mass of broken rock plunges\n"
        .ascii "down behind me, and I'm knocked down by a blast of wind. I groan.\n\n"
        .ascii "“Are you okay?” The old man's voice is muffled, barely audible from behind the debris.\n\n"
        .ascii "“I think so.” Coughing up dust, I push myself back up. “I've been through worse.”\n\n"
        .ascii "I immediately start digging through the rubble, but the larger slabs of stone refuse to\n"
        .ascii "budge. “Damn it.”\n\n"
        .ascii "“I'm sorry, you'll have to use another exit. There's one on the other side of the\n"
        .ascii "mountain, but it will take some time for me to find it.”\n\n"
        .ascii "“How long?”\n\n"
        .ascii "“I'm not sure. In the meantime, try to find the fossils.”\n\n"
        .ascii "I sigh. “Alright.”\n\n"
        .ascii "There's silence, and it seems like the old man has already left.\n\n"
        .ascii "Great start.\n\n"
        .asciz "******************************************************************************\n\n"
fmt_outro:
        .ascii "******************************************************************************\n\n"
        .ascii "There it is.\n\n"
        .ascii "In the middle of the moss-covered wall, a small hole focuses light into the temple. Beyond\n"
        .ascii "it, the old man waves at me. “Help me uncover the opening!”\n\n"
        .ascii "Turning off my flashlight, I get to work. It takes a moment to widen the hole enough for\n"
        .ascii "me to crawl through, but when I finally exit the temple, I revel in the fresh air.\n\n"
        .ascii "“Did you find all the fossils?”\n\n"
        .ascii "I nod, slipping off my bag and showing him the dusty bones. He gives me a pat on the back.\n\n"
        .ascii "“Let's get you back to town.”\n\n"
        .ascii "******************************************************************************\n\n"
        .ascii "In the Larramidia Museum again, we stand in front of the Tyrant's incomplete frame.\n\n"
        .ascii "I start. “So, about the mon--”\n\n"
        .ascii "“Before you receive your reward, could you do one last thing?”\n\n"
        .ascii "“Sure. What is it?”\n\n"
        .ascii "His arm gestures toward the fossil display. “I need your help with assembling the full\n"
        .ascii "skeleton.”\n\n"
        .ascii "“Oh, okay.”\n\n"
        .ascii "So we begin constructing, with me climbing and kneeling to lay the bones wherever he's\n"
        .ascii "unable to. After setting down the final piece, I look up to a small group of townspeople\n"
        .ascii "now gathered around the display. Their eyes are fixated on the total skeleton, filled with\n"
        .ascii "reverence for the creature it came from.\n\n"
        .ascii "\n\n"
        .ascii "             /._                            ,;^^^^^^-***...___                                                    \n"
        .ascii "  ___......''   '''\.^^._        _...'''''''                  *--_                                                \n"
        .ascii ".'    /**-**--.          **==..'' __                              *._                                             \n"
        .ascii "| o   *-._.--*'                  ^. \                                '''''''---....____                           \n"
        .ascii " VVVY,  ,_...,_     _             / |                                                  ''''''';--...__,,,,        \n"
        .ascii "      ''   _.-'\   | \         .-'_.'             .--.       '-.-- -.._                    __;;;--.....,, '''..__ \n"
        .ascii "        _.'  _..  /   '-._    / /          .-'     '--  ;._.--._      _,;|\|\|\|\|\|V'VVV''                       \n"
        .ascii "   _A^^^  _.'  ,-'        '_ / /_      ||||.-'             |    \    \V'                                          \n"
        .ascii "  (\AA^^-'   _/            ./ |. *---..--.'///             |     ';   \                                           \n"
        .ascii "  '.__...--**              |  .|                           ';__    ';  -_                                         \n"
        .ascii "                           '\|''**..__                     __-'.     \  '._                                       \n"
        .ascii "                                      '''--____   _--__--''  | |      ';_  '._                                    \n"
        .ascii "                                               '''       ___.'./        '';  ;                                    \n"
        .ascii "                                                      .-' ,,,/             | |                                    \n"
        .ascii "                                                     |/V''                 | |                                    \n"
        .ascii "                                                                      ,.__/_.'                                    \n"
        .ascii "                                                                                                                  \n"
        .ascii "                                                        \n\n"
        .ascii "The old man smiles at me. “Thank you, Adventurer.”\n\n"
        .ascii "In his hands, I see a large briefcase that wasn't there a few seconds prior. He places it\n"
        .ascii "onto the floor between us, undoing the latch and revealing its contents. “Here is your\n"
        .ascii "reward.”\n\n"
        .ascii "One million dollars in cold, hard cash.\n\n\n"
        .ascii "******************************************************************************\n"
        .ascii "                                   THE END                                    \n"
        .asciz "******************************************************************************\n\n"

// FOSSIL ENCOUNTER DESCRIPTIONS (BRANNON)
fmt_fossil1: 
        .ascii "******************************************************************************\n\n"
        .ascii "You come across the skull of a great and terrible beast, surely belonging to the “Tyrant” the\n" 
        .ascii "old man spoke of. It lays on its side in the middle of the corridor next to some equipment not\n" 
        .ascii "dissimilar to your own. Whoever tried to take this before you abandoned it in a hurry...\n" 
        .ascii "For a moment, you consider the old man's warning. “Do not touch the Tyrant's bones, or the\n" 
        .ascii "ghost of the Tyrant will hunt you. Superstitious fossil. You smile to yourself and bend down\n"
        .ascii "to collect the skull. The moment you lay hands upon it, you feel a presence enter the corridor.\n"
        .ascii "You bolt upright, scanning your surroundings... nothing happens, of course. That old fool put you\n" 
        .ascii "on edge with his ramblings. Skull in hand, you take a deep breath and press on, deeper into the temple.\n\n"
        .asciz "******************************************************************************\n\n"
fmt_fossil2: 
        .ascii "******************************************************************************\n\n"
        .ascii "You enter what looks to have been a place of worship. Laid out on a ceremonial\n" 
        .ascii "altar is the spine and ribcage of an immense creature. A thick layer of dust shrouds the\n" 
        .ascii "remains. You are certain this must belong to the same creature as the skull you found. You\n" 
        .ascii "collect the bones and prepare to move on. Before you can take a step, you feel a gust of hot\n" 
        .ascii "wind hit your back. You whip yourself around in an instant. There are no openings in the\n"
        .ascii "temple ceiling, and the thick clouds of dust in the air appear to expand and contract\n"
        .ascii "rhythmically... these winding corridors must be playing tricks with the wind. You hold your\n" 
        .ascii "breath for a moment, but again, nothing happens. Despite yourself, you begin to feel a\n"
        .ascii "creeping dread. You compose yourself and resolve to leave this place as soon as you can.\n" 
        .ascii "You carry on in search of the next fossil, quicker than before.\n\n"
        .asciz "******************************************************************************\n\n"
fmt_fossil3: 
        .ascii "******************************************************************************\n\n"
        .ascii "You encounter a great spire jutting out of the earth. In your haste to leave this awful\n" 
        .ascii "place, you almost mistook it for some crumbling monolith or support pillar. On closer\n" 
        .ascii "inspection, this is the tail of the great beast. You take a moment to calm your nerves before\n" 
        .ascii "collecting the remains. Standing up with your prize, you breathe a sigh of relief. Nothing\n" 
        .ascii "happened. Your imagination was getting the better of you, after all. As you begin to enter\n"
        .ascii "the next corridor, an otherworldly, wailing roar reverberates through the ancient halls,\n"
        .ascii "freezing you in your tracks. Daring to look around the corner, you see the something at the\n" 
        .ascii "end of the corridor... translucent, limbless, and thrashing madly against the temple walls.\n"
        .ascii "Bearing only a skull, ribcage and tail like some horribly disfigured serpent, you have no\n"
        .ascii "doubt this is the Tyrant's ghost the old man warned of. It doesn't seem to have noticed you\n" 
        .ascii "yet. Cursing yourself for taking this job, you press on. Somehow, you intuit that collecting\n"
        .ascii "the final fossil is your only hope of escaping this nightmare alive.\n\n"
        .asciz "******************************************************************************\n\n"
fmt_fossil4: 
        .ascii "******************************************************************************\n\n"
        .ascii "Slowing down to catch your breath, you nearly trip over a bizarrely mismatched\n" 
        .ascii "set of limbs--tree trunk legs ending in vicious claws, paired with stubby little arms. You may\n" 
        .ascii "have cracked a smile under better circumstances. With no time to think it over, you collect\n" 
        .ascii "the limbs and hope that you have what you came for. As you move to leave the room, you\n" 
        .ascii "hear a deep rumbling echo throughout the temple, as if the stones are shifting. You can\n" 
        .ascii "faintly hear the old man shouting after you from the northwest. An exit must have opened in\n" 
        .ascii "that direction! With renewed hope you begin to scramble towards freedom. However ...\n" 
        .ascii "another sound chills you to your core. The beast lets loose a terrible, rattling scream,\n" 
        .ascii "followed by booming, rhythmic quakes that appear to be heading the same direction as\n" 
        .ascii "you. Your only chance at escape is to reach the exit before that wretched thing.\n\n"
        .asciz "******************************************************************************\n\n"

// CHOICE ENCOUNTER DESCRIPTIONS + CHOICES (BRANNON)
fmt_flame:   
        .ascii "******************************************************************************\n\n"
        .ascii "You enter a corridor with a series of dinosaur heads sculpted into the wall. Inspecting the\n" 
        .ascii "first, you notice that its throat ends in a pitch-black hole dug into the wall. You cannot see\n" 
        .ascii "what lies beyond. The entirety of the wall opposite the sculptures lacks the thick coat of\n" 
        .ascii "moss you've seen growing on much of the temple. What do you do? (input a number from 1-3)\n\n" 
        .ascii "1. Reach into the first sculpture's mouth\n"
        .ascii "2. Sprint down the corridor as fast as you can\n"
        .ascii "3. Get down on your belly and crawl through the corridor\n\n"
        .asciz "******************************************************************************\n\n"
fmt_pitfall: 
        .ascii "******************************************************************************\n\n"
        .ascii "You come across a section of the temple where the floor has fallen to further ruin. A few of\n" 
        .ascii "the bricks have given way to inky blackness. You cannot make out anything beyond. Tossing\n" 
        .ascii "a small stone into one of the holes, it clatters to the ground after a second of silence.\n" 
        .ascii "What do you do? (input a number from 1-2)\n\n" 
        .ascii "1. Shimmy along the edge of the corridor. The stonework seems to be more secure there\n"
        .ascii "2. Attempt to perform a running jump over the damaged section\n\n"
        .asciz "******************************************************************************\n\n"
fmt_archaeopteryx: 
        .ascii "******************************************************************************\n\n"
        .ascii "Creeping along through the dimly lit halls of the temple, you stop in your tracks. In the\n" 
        .ascii "corridor ahead, you hear a cacophony of shrill, wailing cries. Before you can decide how to\n"  
        .ascii "proceed, the air above you is alight with small, winged dinosaurs. All of them are eyeless, with\n"  
        .ascii "translucent bodies that emit a haunting white glow that illuminates the hall. As they fly,\n" 
        .ascii "some vanish and reappear from thin air, flickering in and out of sight. Others glide back and\n" 
        .ascii "forth, passing through the walls of the ancient temple. They seem to regard you with\n" 
        .ascii "curiosity, for now. What do you do? (input a number from 1-2)\n\n" 
        .ascii "1. Fend off the creatures with your silver sword, attacking them before they can attack you\n"
        .ascii "2. Stand still, watching the strangely beautiful creatures, trusting that they leave you unharmed\n\n"
        .asciz "******************************************************************************\n\n"
fmt_ectoplasm: 
        .ascii "******************************************************************************\n\n"
        .ascii "You stand at the mouth of a corridor coated in a thick, translucent slime. It looks as if some\n" 
        .ascii "great worm passed through here. An eerie white glow emanates from the slime, permeating\n" 
        .ascii "the hall with unnatural moonlight. Littered throughout the corridor are clusters of bricks\n"  
        .ascii "that seem to have fallen from the ceiling, free of the slime coating that covers the rest of\n"  
        .ascii "the hall. What do you do? (input a number from 1-2)\n\n"
        .ascii "1. Walk through the slime. You don't have time to worry about sullying your boots\n"
        .ascii "2. Use the scattered bricks as a path, careful to avoid stepping on the slime\n\n"
        .asciz "******************************************************************************\n\n"

// CHOICE ENCOUNTER RESPONSES (BRANNON)
fmt_flame_response1: 
        .ascii "******************************************************************************\n\n"
        .ascii "Blindly reaching into the dinosaur's mouth, you recoil at the touch of a thick, viscous liquid.\n"  
        .ascii "It doesn't seem to be harmful, so you reach further into the sculpture's throat. With your\n" 
        .ascii "body pressed right against the sculpture now, you just barely reach what feels like a\n" 
        .ascii "small lever. It flips down with little effort. You jump suddenly at the sound of two pieces of\n"  
        .ascii "stone slamming together! At the end of the hall, you see the sculptures snapping their jaws\n" 
        .ascii "shut in sequence. No sooner than you pull your arm free, the sculpture in front of you\n" 
        .ascii "slams itself shut with tremendous force! Your arm is coated in what looks to be oil, but\n"  
        .ascii "otherwise unharmed. With a sigh of relief, you press on.\n\n"
        .asciz "******************************************************************************\n\n"
fmt_flame_response2: 
        .ascii "******************************************************************************\n\n"
        .ascii "You take a few steps back and prepare yourself to sprint through the corridor. Just as you\n"  
        .ascii "pass the first statue, you feel one of the stones shift under your foot and the statue roars to\n"  
        .ascii "life, bathing the opposite wall with searing flames. As you run, you narrowly avoid the\n" 
        .ascii "dreadful breath of the other sculptures.\n\n" 
        .asciz "******************************************************************************\n\n"
fmt_flame_response3: 
        .ascii "******************************************************************************\n\n"
        .ascii "You get as low to the ground as you can, making yourself as small as possible, and begin\n" 
        .ascii "to inch your way through the corridor. Halfway through your journey, you feel a stone\n" 
        .ascii "depress beneath your hand. The corridor is suddenly awash in flame, bellowing forth from\n"  
        .ascii "each of the statues. The roaring inferno mere feet above your head is nearly unbearable,\n" 
        .ascii "but you persist, making it to the other end of the corridor.\n\n"
        .asciz "******************************************************************************\n\n"
fmt_pitfall_response1: 
        .ascii "******************************************************************************\n\n"
        .ascii "You press yourself flat against one of the walls and slowly inch your way past the\n" 
        .ascii "damaged floor. Halfway to the other side, the bricks in front of you fall in unison, revealing a\n" 
        .ascii "pit lined with what looks to be sharpened dinosaur teeth. With no other choice, you\n" 
        .ascii "continue along the narrow path that remains, eventually reaching the other side.\n\n" 
        .asciz "******************************************************************************\n\n"
fmt_pitfall_response2: 
        .ascii "******************************************************************************\n\n"
        .ascii "You remove your equipment and toss it across the damaged floor as far as you can.\n" 
        .ascii "It lands safely on the other side without damaging the floor. With a running start, you leap as\n" 
        .ascii "far as you can across the pit, just shy of where your pack landed. As you steady yourself\n" 
        .ascii "from your landing, the floor suddenly gives way under your heels. Before you can fall from\n" 
        .ascii "the ledge, you grab onto your heavy pack to anchor yourself and pull away from the freshly\n" 
        .ascii "formed chasm. Turning to peer into it, you see rows upon rows of sharpened dinosaur teeth\n" 
        .ascii "lining the bottom of the pit. With a sigh of relief, you pick up your equipment and press on.\n\n" 
        .asciz "******************************************************************************\n\n"
fmt_archaeopteryx_response1: 
        .ascii "******************************************************************************\n\n"
        .ascii "Unwilling to take any chances, you quickly unsheathe your silver sword. With practiced\n" 
        .ascii "swordplay, you cleave multiple of the strange creatures in twain. The split halves dissipate\n" 
        .ascii "into light before they can touch the ground. Frightened by your violent outburst, the\n" 
        .ascii "remaining creatures shriek at you and fly through the walls of the corridor, escaping deeper\n" 
        .ascii "into the temple. You are alone again, for now. Placing your sword back in its scabbard,\n" 
        .ascii "you continue.\n\n"
        .asciz "******************************************************************************\n\n"
fmt_archaeopteryx_response2: 
        .ascii "******************************************************************************\n\n"
        .ascii "In a moment of otherworldly kinship, you marvel at the creatures as they flutter in place,\n" 
        .ascii "staring back at you without eyes. The light of their wings dances on the ancient temple\n" 
        .ascii "walls. For the moment, you forget the dreadful situation you are in. Somewhere nearby, a\n" 
        .ascii "brick comes loose and hits the floor, crashing into your reverie and scattering the odd\n" 
        .ascii "creatures with a chorus of wailing cries. They fly off through the walls to other sections of\n" 
        .ascii "the temple. You take a moment to collect yourself and continue onward.\n\n"
        .asciz "******************************************************************************\n\n"
fmt_ectoplasm_response1: 
        .ascii "******************************************************************************\n\n"
        .ascii "You begin to move through the slime. Oddly, the slime does not impede your progress.\n" 
        .ascii "You glide through it as if through air. A short way into the hallway, you notice something\n" 
        .ascii "strange. Your feet are sinking into the slime... and, impossibly, into the stones beneath, as if\n" 
        .ascii "they were made of soft mud. The process was so gradual that you didn't notice until your\n" 
        .ascii "feet were halfway buried in what should be solid rock! Panicked, you hasten towards the\n" 
        .ascii "end of the corridor. By the time you reach it, you are nearly waist-deep into the ground. With\n" 
        .ascii "significant effort, you pull yourself out of the floor. Strangely, none of the slime or debris\n" 
        .ascii "seems to have stuck to your clothes. You press on deeper into the temple, more wary of\n" 
        .ascii "your surroundings than ever.\n\n"
        .asciz "******************************************************************************\n\n"
fmt_ectoplasm_response2: 
        .ascii "******************************************************************************\n\n"
        .ascii "You carefully make your away through the corridor, careful to only step on the bricks that\n" 
        .ascii "are free of the strange glowing slime. Standing on the first set of bricks, scanning for a path\n" 
        .ascii "forward, you notice something strange. Your makeshift pathway seems to be sinking into\n" 
        .ascii "the floor below, taking you with it! It seems you don't have the luxury of patience. Hurriedly,\n" 
        .ascii "you leap from brick to brick, careful not to stand on any one of them for too long. When you\n" 
        .ascii "reach the end of the corridor, you look back to see that the path you took has been\n" 
        .ascii "consumed by the slime. With no other choice, you press onward.\n\n" 
        .asciz "******************************************************************************\n\n"

fmt_in:         .string "%s"
fmt_in_num:     .string "%d"

// array containing the walls of the maze, each wall is represented by 4 numbers:
// first number: 0 for horizontal wall, 1 for vertical wall
// second number: row or column number of the wall
// third number: starting coordinate of the wall
// fourth number: ending coordinate of the wall
walls:
        .word 0, 2, 1, 2
        .word 0, 2, 6, 8
        .word 0, 4, 2, 3
        .word 0, 4, 6, 8
        .word 0, 6, 4, 6
        .word 0, 8, 2, 4
        .word 0, 8, 6, 7
        .word 1, 2, 6, 7
        .word 1, 4, 2, 5
        .word 1, 6, 1, 1
        .word 1, 6, 5, 5
        .word 1, 8, 6, 9

.bss
        .balign 4
n_m:            .skip 8                         // Must be skip 8, otherwise choice_num doesn't work/encounter system breaks
choice_num:     .skip 4                         // Records player choice during encounters
grid:           .skip ROWS * COLS * 4           // Space for the maze    

.text
        .balign 4
        .global main
main:
        // Gives location to save callee-saved registers
        save_s = 16                              
        save_2s = 32
        save_3s = 48
        save_4s = 64
        save_5s = 80
        alloc = -(16 + 16 + 16 + 16 + 16 + 16) & -16                    
        dealloc = -alloc

        stp     fp, lr, [sp, alloc]!
        mov     fp, sp
        // Save the callee-saved registers
        stp     x19, x20, [fp, save_s]           
        stp     x21, x22, [fp, save_2s]
        stp     x23, x24, [fp, save_3s]
        stp     x25, x26, [fp, save_4s]
        stp     x27, x28, [fp, save_5s]

        // Player starting location
        mov     px_r, 1                         
        mov     py_r, 1
        mov     f_r, 0
        ldr     grid_r, =grid                   // Get location of the maze 

        ldr     x0, =fmt_intro                  // Introduction text
        bl      printf

        mov     row_r, 0                        // Start at row 0
        b       row_check

row_body:
        mov     col_r, 0                        // Start at column 0
        b       col_check

col_body:
        mov     w9, COLS                        // Get total number of columns
        madd    w10, row_r, w9, col_r           // Get offset  

        // Upper boundary     
        cmp     row_r, 0                        // If at the top edge
        b.eq    add_wall                        // Add a wall

        // Lower boundary
        mov     w0, ROWS                        // Get total number of rows
        sub     w1, w0, 1                       // Get last row index  
        cmp     row_r, w1                       // If at the bottom edge
        b.eq    add_wall                        // Add a wall

        // Left boundary
        cmp     col_r, 0                        // If at the left edge 
        b.eq    add_wall                        // Add a wall 

        // Right boundary
        mov     w0, COLS                        // Get total number of columns
        sub     w1, w0, 1                       // Get last column index       
        cmp     col_r, w1                       // If at the right edge
        b.eq    add_wall                        // Add a wall

        ldr     x11, =walls                     // Load address of walls array
        mov     w12, 0                          // Wall counter

        // Inner walls
        inner_walls:
                cmp     w12, 12                 
                b.ge    add_space               // After all walls are added, add spaces

                ldr     w13, [x11]              // Determine direction of wall
                ldr     w14, [x11, 4]           // The row or column number the wall should be placed in
                ldr     w15, [x11, 8]           // Beginning coordinate of wall
                ldr     w16, [x11, 12]          // End coordinate of wall

                cmp     w13, 1                  // Check if wall is vertical
                b.eq    wall_check

                // If current wall is horizontal
                cmp     row_r, w14              // if current wall's row is different from the row being initialized
                b.ne    next_wall               // Check next wall
                cmp     col_r, w15              // if current wall begins after the column being initialized
                b.lt    next_wall               // Check next wall
                cmp     col_r, w16              // if current wall is in correct column range
                b.le    add_wall                // Add wall
                b       next_wall 

                // If current wall is a column
        wall_check:
                cmp     col_r, w14              // if current wall's column is different from the column being initialized
                b.ne    next_wall               // Check next wall
                cmp     row_r, w15              // if current wall begins after the row being initialized
                b.lt    next_wall               // Check next wall
                cmp     row_r, w16              // if current wall is in correct row range
                b.le    add_wall                // Add wall

        next_wall:
                add     x11, x11, 16            // Increment to check next wall
                add     w12, w12, 1             // Increment wall counter by 1
                b       inner_walls             // Loop back

add_space:
        mov     w1, '-'                         // Character for empty space
        str     w1, [grid_r, w10, sxtw 2]       // Change that spot in memory
        b       encounter_insert

add_wall:
        mov     w1, '#'                         // Character for wall
        str     w1, [grid_r, w10, sxtw 2]       // Change that spot in memory
        b       encounter_insert

encounter_insert:
        mov     w1, '1'                         // Encounter value
        mov     x2, 45                          // Location of flame encounter
        str     w1, [grid_r, x2, lsl 2]         // Change that spot in memory

        mov     w1, '2'                         // Encounter value
        mov     x2, 83                          // Location of pitfall encounter
        str     w1, [grid_r, x2, lsl 2]         // Change that spot in memory

        mov     w1, '3'                         // Encounter value
        mov     x2, 27                          // Location of the archaeopteryx encounter
        str     w1, [grid_r, x2, lsl 2]         // Change that spot in memory

        mov     w1, '4'                         // Encounter value
        mov     x2, 53                          // Location of ectoplasm encounter
        str     w1, [grid_r, x2, lsl 2]         // Change that spot in memory

fossil_insert:
        mov     w1, 'F'                         // Fossil value
        mov     x2, 18                          // Location of first fossil
        str     w1, [grid_r, x2, lsl 2]         // Change that spot in memory

        mov     x2, 60                          // Location of second fossil
        str     w1, [grid_r, x2, lsl 2]         // Change that spot in memory

        mov     x2, 63                          // Location of the third fossil
        str     w1, [grid_r, x2, lsl 2]         // Change that spot in memory

        mov     x2, 101                         // Location of fourth fossil
        str     w1, [grid_r, x2, lsl 2]         // Change that spot in memory 

add_done:
        mov     w0, 'x'                         // Value for player marker
        mov     w2, COLS                        // Get total number of columns
        madd    w1, py_r, w2, px_r              // Get offset for current player location
        str     w0, [grid_r, w1, sxtw 2]        // Change that spot in memory
        add     col_r, col_r, 1

col_check:
        cmp     col_r, COLS                     // Check if reached the end of the row
        b.lt    col_body                        // If not, loop back to add more columns
        add     row_r, row_r, 1                 // Walk over the maze (create the next row)

row_check:
        cmp     row_r, ROWS                     // Check if reached the end of the maze
        b.lt    row_body                        // If not, loop back to add more rows

        mov     ptr_r, grid_r                   // Set pointer to start
        mov     k_r, 0                          // Set printed characters counter to 0
        b       walk_check                      // Check if finished printing 

walk_body:
        ldr     x0, =fmt_cell
        ldr     w1, [ptr_r], 4                  // Get the value of that location   

        mov     w9, COLS                        // Get total number of columns
        udiv    w10, k_r, w9                    // Get current row
        msub    w11, w10, w9, k_r               // Get current column

        sub     w12, w10, py_r                  // Get difference between current row and player row
        sub     w13, w11, px_r                  // Get difference between current column and player column
        
        // COMMENT THIS OUT IF YOU NEED TO SEE THE WHOLE MAZE FOR TESTING 

        // Check if the current cell is within 2 indices of the player, otherwise branch to dark
        cmp     w12, 2
        b.gt    dark 
        cmp     w12, -2
        b.lt    dark                            
        cmp     w13, 2
        b.gt    dark  
        cmp     w13, -2
        b.lt    dark
        

        // Hide the encounter tiles by replacing their visuals with regular floor tiles
        cmp     w1, '1'
        b.eq    floor

        cmp     w1, '2'
        b.eq    floor

        cmp     w1, '3'
        b.eq    floor

        cmp     w1, '4'
        b.eq    floor

        b       not_floor

dark:
        mov     w1, ' '                         // Replace with a blank space
        b       not_floor

floor:
        mov     w1, '-'

not_floor:      
        bl      printf                          // Print it out
        add     k_r, k_r, 1                     // Increment current tally of printed characters

        mov     w9, COLS                        // Get total number of columns
        sdiv    w10, k_r, w9                    // Get current row
        msub    w10, w10, w9, k_r               // Get current column
        cmp     w10, 0
        b.ne    walk_check                      // If not at end (last column)                 
        ldr     x0, =fmt_nl                     // Get new line (new row)
        bl      printf                          // Print it out

walk_check:
        cmp     k_r, ROWS * COLS                // Check if printed whole maze
        b.lt    walk_body                       // If not, loop back

loop:
        ldr     x0, =fmt_dir                    // Get direction prompt 
        bl      printf                          // Print it out
        ldr     x0, =fmt_in                     // Get input 
        ldr     x1, =n_m
        bl      scanf
        ldr     x9, =n_m
        ldr     x27, [x9]                       // Get the value of the input 
                
        cmp     x27, 90                         // Check if the input is lowercase
        b.le    uppercase                       // If uppercase, nothing needs to be done

        sub     x27, x27, 32                    // If lowercase, subtract 32 to change to its uppercase partner

uppercase:
        // Find which direction
        cmp     x27, 'W'                        
        b.eq    north
        cmp     x27, 'S'
        b.eq    south
        cmp     x27, 'D'
        b.eq    east
        cmp     x27, 'A'
        b.eq    west
        cmp     x27, 'E'                        // End game, for testing
        b.eq    done_game
        b       loop                            // If other value, try again

fossil_check:
        mov     w2, COLS                        // Get total number of columns
        madd    w1, py_r, w2, px_r              // Get offset
        ldr     w28, [grid_r, w1, sxtw 2]       // Get value of current player location
        cmp     w28, 'F'                        // Check if player is standing on a fossil
        b.eq    add_fossil                      // If so, add that fossil to their total
       
        // Check for each individual encounter
        cmp     w28, '1'
        b.eq    encounter1
        cmp     w28, '2'
        b.eq    encounter2
        cmp     w28, '3'
        b.eq    encounter3
        cmp     w28, '4'
        b.eq    encounter4

        b       back                            // Go back

// When a player picks up a fossil, display a different encounter message based on player's current fossil count
// Because of this, the encounters play in a fixed order regardless of what order player collects fossils
add_fossil:
        cmp     f_r, 0
        b.eq    fossil1

        cmp     f_r, 1
        b.eq    fossil2

        cmp     f_r, 2
        b.eq    fossil3

        cmp     f_r, 3
        b.eq    fossil4

// Update the player's fossil count. Open the exit if all 4 are collected       
update_fossils:
        add     f_r, f_r, 1                     // Add to fossil collection
        cmp     f_r, FOSSILTOTAL                // If all fossils found 
        b.eq    open_exit                       // Open the exit
        b       back                            // Go back

// Display encounter text for fossil 1 (Skull), then update fossil count
fossil1:
        ldr     x0, =fmt_fossil1                
        bl      printf
        b       update_fossils

// Display encounter text for fossil 2 (Ribs), then update fossil count
fossil2:
        ldr     x0, =fmt_fossil2                
        bl      printf
        b       update_fossils 

 // Display encounter text for fossil 3 (Tail), then update fossil count
fossil3:
        ldr     x0, =fmt_fossil3               
        bl      printf
        b       update_fossils 

// Display encounter text for fossil 4 (Limbs), then update fossil count
fossil4:
        ldr     x0, =fmt_fossil4                
        bl      printf
        b       update_fossils 

// Print description for flame trap encounter
encounter1:
        ldr     x0, =fmt_flame                  
        bl      printf 

// Get the player's choice for how to respond to flame trap encounter.
choice1:
        ldr     x0, =fmt_choice               
        bl      printf

        ldr     x0, =fmt_in                     
        ldr     x1, =choice_num
        bl      scanf
        ldr     x9, =choice_num
        ldrb    w3, [x9]

        // Display the appropriate response based on player choice.
        cmp     w3, '1'
        b.eq    flame_response1
        cmp     w3, '2'
        b.eq    flame_response2
        cmp     w3, '3'
        b.eq    flame_response3
        
        // Print an error if player selects a choice out of bounds. Ask for input again
        ldr     x0, = fmt_error13
        bl      printf
        b       choice1

flame_response1:
        ldr     x0, =fmt_flame_response1
        bl      printf
        b       back

flame_response2:
        ldr     x0, =fmt_flame_response2
        bl      printf
        b       back

flame_response3:
        ldr     x0, =fmt_flame_response3
        bl      printf
        b       back

// Print description for pitfall encounter
encounter2:
        ldr     x0, =fmt_pitfall               
        bl      printf

// Get the player's choice for how to respond to pitfall encounter.
choice2:
        ldr     x0, =fmt_choice                    
        bl      printf

        ldr     x0, =fmt_in                     
        ldr     x1, =choice_num
        bl      scanf
        ldr     x9, =choice_num
        ldrb    w3, [x9]

        // Display the appropriate response based on player choice.
        cmp     w3, '1'
        b.eq    pitfall_response1
        cmp     w3, '2'
        b.eq    pitfall_response2
        
        // Print an error if player selects a choice out of bounds. Ask for input again
        ldr     x0, = fmt_error12
        bl      printf
        b       choice2

// Display the appropriate response based on player choice.
pitfall_response1:
        ldr     x0, =fmt_pitfall_response1
        bl      printf
        b       back

pitfall_response2:
        ldr     x0, =fmt_pitfall_response2
        bl      printf
        b       back

// Print description for archaeopteryx encounter
encounter3:
        ldr     x0, =fmt_archaeopteryx        
        bl      printf 

// Get the player's choice for how to respond to archaeopteryx encounter.
choice3:
        ldr     x0, =fmt_choice                    
        bl      printf

        ldr     x0, =fmt_in                     
        ldr     x1, =choice_num
        bl      scanf
        ldr     x9, =choice_num
        ldrb    w3, [x9]

        // Display the appropriate response based on player choice.
        cmp     w3, '1'
        b.eq    archaeopteryx_response1
        cmp     w3, '2'
        b.eq    archaeopteryx_response2
        
        // Print an error if player selects a choice out of bounds. Ask for input again
        ldr     x0, = fmt_error12
        bl      printf
        b       choice3

archaeopteryx_response1:
        ldr     x0, =fmt_archaeopteryx_response1
        bl      printf
        b       back

archaeopteryx_response2:
        ldr     x0, =fmt_archaeopteryx_response2
        bl      printf
        b       back

// Print description for ectoplasm encounter
encounter4:
        ldr     x0, =fmt_ectoplasm             
        bl      printf 

// Get the player's choice for how to respond to ectoplasm encounter.
choice4:
        ldr     x0, =fmt_choice                    
        bl      printf

        ldr     x0, =fmt_in                      
        ldr     x1, =choice_num
        bl      scanf
        ldr     x9, =choice_num
        ldrb    w3, [x9]

        // Display the appropriate response based on player choice.
        cmp     w3, '1'
        b.eq    ectoplasm_response1
        cmp     w3, '2'
        b.eq    ectoplasm_response2
        
        // Print an error if player selects a choice out of bounds. Ask for input again
        ldr     x0, = fmt_error12
        bl      printf
        b       choice4

ectoplasm_response1:
        ldr     x0, =fmt_ectoplasm_response1
        bl      printf
        b       back

ectoplasm_response2:
        ldr     x0, =fmt_ectoplasm_response2
        bl      printf
        b       back

open_exit:
        mov     w1, '-'
        mov     x2, 3                           // Location of the exit 
        str     w1, [grid_r, x2, lsl 2]         // Set exit to open space to open

back:
        cmp     x27, 'W'                        // Check which direction came from and go back to it
        b.eq    north2
        cmp     x27, 'S'
        b.eq    south2
        cmp     x27, 'D'
        b.eq    east2
        cmp     x27, 'A'
        b.eq    west2

north:
        sub     py_r, py_r, 1                   // Move player location
        cmp     py_r, 0                         // Check if in through exit 
        b.lt    done_game                       // If so, game is finished 
        mov     w2, COLS
        madd    w1, py_r, w2, px_r
        ldr     w0, [grid_r, w1, sxtw 2]        // Get current player location
        cmp     w0, '#'                         // If is a wall
        b.eq    n_fix                           // Cancel out move
        b       fossil_check                    // Check for fossil

north2:
        mov     w2, COLS
        mov     w0, '-'
        add     w3, py_r, 1
        madd    w1, w3, w2, px_r                // Get offset for prev player location
        str     w0, [grid_r, w1, sxtw 2]        // Change where player was to empty space 
        mov     w0, 'x'
        madd    w1, py_r, w2, px_r              // Get offset for new player location
        str     w0, [grid_r, w1, sxtw 2]        // Change that to player marker 
        b       add_done                        // Loop back to print out new state of maze 

n_fix:
        add     py_r, py_r, 1                   // Revert movement
        b       loop                            // Loop back up

south:
        add     py_r, py_r, 1                   // Move player location
        mov     w2, COLS
        madd    w1, py_r, w2, px_r
        ldr     w0, [grid_r, w1, sxtw 2]        // Get current player location
        cmp     w0, '#'                         // If is a wall
        b.eq    sFix                            // Cancel out move 
        b       fossil_check                    // Check for fossil

south2:
        mov     w2, COLS
        mov     w0, '-'
        sub     w3, py_r, 1
        madd    w1, w3, w2, px_r                // Get offset for prev player location
        str     w0, [grid_r, w1, sxtw 2]        // Change where player was to an empty space 
        mov     w0, 'x'
        madd    w1, py_r, w2, px_r              // Get offset for current player location
        str     w0, [grid_r, w1, sxtw 2]        // Change that to player marker 
        b       add_done                        // Loop back to print out new state of maze

sFix:
        sub     py_r, py_r, 1                   // Revert movement 
        b       loop                            // Loop back up

east:
        add     px_r, px_r, 1                   // Move player location
        mov     w2, COLS
        madd    w1, py_r, w2, px_r
        ldr     w0, [grid_r, w1, sxtw 2]        // Get current player location
        cmp     w0, '#'                         // If is a wall
        b.eq    e_fix                           // Cancel out move
        b       fossil_check                    // Check for fossil

east2:
        mov     w2, COLS
        mov     w0, '-'
        sub     w3, px_r, 1
        madd    w1, py_r, w2, w3                // Get offset for prev player location
        str     w0, [grid_r, w1, sxtw 2]        // Change where player was to an empty space 
        mov     w0, 'x'
        madd    w1, py_r, w2, px_r              // Get offset for current player location
        str     w0, [grid_r, w1, sxtw 2]        // Change that to player marker 
        b       add_done                        // Loop back to print out new state of maze 

e_fix:
        sub     px_r, px_r, 1                   // Revert movment 
        b       loop                            // Loop back

west:
        sub     px_r, px_r, 1                   // Move player location
        mov     w2, COLS
        madd    w1, py_r, w2, px_r
        ldr     w0, [grid_r, w1, sxtw 2]        // Get current player location
        cmp     w0, '#'                         // If is a wall
        b.eq    w_fix                           // Cancel out move
        b       fossil_check                    // Check for fossil

west2:
        mov     w2, COLS
        mov     w0, '-'
        add     w3, px_r, 1
        madd    w1, py_r, w2, w3                // Get offset for prev player location
        str     w0, [grid_r, w1, sxtw 2]        // Change were player was to an empty space
        mov     w0, 'x'
        madd    w1, py_r, w2, px_r              // Get offset for current player location
        str     w0, [grid_r, w1, sxtw 2]        // Change that to player marker 
        b       add_done                        // Loop back to print out new state of maze

w_fix:
        add     px_r, px_r, 1                   // Revert movement 
        b       loop                            // Loop back up

done_game:
        ldr     x0, =fmt_outro                  // Outro text
        bl      printf

        mov x0, 0 

        // Return the value of the callee saved registers
        ldp     x19, x20, [fp, save_s]           
        ldp     x21, x22, [fp, save_2s]
        ldp     x23, x24, [fp, save_3s]
        ldp     x25, x26, [fp, save_4s]
        ldp     x27, x28, [fp, save_5s]
        ldp     fp, lr, [sp], dealloc
        ret
        