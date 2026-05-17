import Foundation

struct QuestionBank {
    static let topics: [Topic] = [
        Topic(
            name: "Cell Biology",
            icon: "circle.hexagongrid.fill",
            color: "green",
            questions: [
                Question(
                    text: "Which organelle is primarily responsible for producing ATP in a cell?",
                    choices: ["Ribosome", "Mitochondria", "Golgi apparatus", "Endoplasmic reticulum"],
                    correctIndex: 1,
                    explanation: "Mitochondria are the powerhouses of the cell, converting glucose into ATP through cellular respiration.",
                    analogy: "Think of mitochondria like a power plant in a city. The city (cell) needs electricity (ATP) to run everything — lights, computers, factories. The power plant burns fuel (glucose) and sends electricity through wires to every building. Without the power plant, the whole city shuts down."
                ),
                Question(
                    text: "Which structure controls what enters and exits a cell?",
                    choices: ["Cell wall", "Nucleus", "Cell membrane", "Cytoplasm"],
                    correctIndex: 2,
                    explanation: "The cell membrane is selectively permeable, regulating the movement of substances in and out of the cell.",
                    analogy: "The cell membrane is like a bouncer at a club. It checks IDs and decides who gets in and who has to leave. Some people (small molecules) walk right through, while others need a VIP pass (transport proteins) to enter. It keeps the party inside safe and controlled."
                ),
                Question(
                    text: "Plant cells differ from animal cells because plant cells have:",
                    choices: ["A nucleus", "Mitochondria", "Ribosomes", "A cell wall and chloroplasts"],
                    correctIndex: 3,
                    explanation: "Plant cells have a rigid cell wall for support and chloroplasts for photosynthesis, which animal cells lack.",
                    analogy: "Imagine animal cells are like tents — flexible and soft. Plant cells are like brick houses with solar panels on top. The brick walls (cell wall) give them rigid support so they stand tall, and the solar panels (chloroplasts) let them make their own energy from sunlight."
                ),
                Question(
                    text: "The process by which a cell divides to produce two identical daughter cells is called:",
                    choices: ["Meiosis", "Mitosis", "Fertilization", "Differentiation"],
                    correctIndex: 1,
                    explanation: "Mitosis produces two genetically identical daughter cells for growth and repair.",
                    analogy: "Mitosis is like photocopying a document. You put the original in, and out come two perfect copies — same text, same format, everything identical. Your body does this constantly to grow new skin, heal cuts, and replace worn-out cells."
                ),
                Question(
                    text: "Which molecule carries the genetic instructions for cell function?",
                    choices: ["ATP", "RNA", "DNA", "Glucose"],
                    correctIndex: 2,
                    explanation: "DNA (deoxyribonucleic acid) stores the genetic code that directs all cell activities.",
                    analogy: "DNA is like the master blueprint stored in a building's main office. It contains every instruction for building and running the entire structure — from the plumbing to the electrical wiring. Workers (RNA) make copies of specific pages and carry them to the construction site (ribosomes)."
                ),
                Question(
                    text: "Water moves across a cell membrane by the process of:",
                    choices: ["Active transport", "Osmosis", "Endocytosis", "Phagocytosis"],
                    correctIndex: 1,
                    explanation: "Osmosis is the diffusion of water across a selectively permeable membrane from high to low water concentration.",
                    analogy: "Osmosis is like people naturally spreading out in a crowded room. If one side of a room (separated by a curtain with holes) is packed and the other side is empty, people will move through the openings until both sides feel equally comfortable. Water does the same thing across membranes."
                ),
                Question(
                    text: "Which organelle contains enzymes for intracellular digestion?",
                    choices: ["Ribosome", "Lysosome", "Nucleus", "Vacuole"],
                    correctIndex: 1,
                    explanation: "Lysosomes contain digestive enzymes that break down waste materials and cellular debris.",
                    analogy: "Lysosomes are the cell's recycling center and cleanup crew. Like a garbage disposal in your kitchen sink, they break down old, worn-out parts and waste into smaller pieces that can be reused or removed. Without them, junk would pile up and the cell couldn't function."
                ),
                Question(
                    text: "The movement of molecules from an area of high concentration to low concentration is called:",
                    choices: ["Active transport", "Osmosis", "Diffusion", "Endocytosis"],
                    correctIndex: 2,
                    explanation: "Diffusion is the passive movement of molecules down their concentration gradient.",
                    analogy: "Diffusion is like spraying perfume in one corner of a room. At first the scent is strongest right where you sprayed it, but over time the molecules spread out on their own until the whole room smells the same. No fans needed — it happens naturally from crowded to less crowded areas."
                ),
                Question(
                    text: "Which cell structure is responsible for protein synthesis?",
                    choices: ["Mitochondria", "Ribosome", "Nucleus", "Cell membrane"],
                    correctIndex: 1,
                    explanation: "Ribosomes read mRNA and assemble amino acids into proteins.",
                    analogy: "Ribosomes are like 3D printers in a factory. They read a digital file (mRNA instructions) and build a product (protein) by adding material one layer at a time (amino acid by amino acid). Each finished product has a specific shape and job in the cell."
                ),
                Question(
                    text: "A cell placed in a hypertonic solution will most likely:",
                    choices: ["Swell and burst", "Shrink", "Stay the same", "Divide"],
                    correctIndex: 1,
                    explanation: "In a hypertonic solution, water moves out of the cell by osmosis, causing it to shrink (crenation).",
                    analogy: "It's like putting a grape in a bowl of thick sugar syrup. The water inside the grape gets pulled out toward the sugary liquid, and the grape shrivels into a raisin. The cell does the same — water leaves to try to balance the concentration outside, and the cell shrinks."
                ),
                Question(
                    text: "The rough endoplasmic reticulum (RER) differs from the smooth ER because the RER:",
                    choices: ["Produces lipids", "Has ribosomes attached", "Stores calcium", "Detoxifies substances"],
                    correctIndex: 1,
                    explanation: "Ribosomes on the rough ER give it a 'bumpy' appearance and are responsible for synthesizing proteins destined for export or the cell membrane.",
                    analogy: "Think of the rough ER as a factory floor covered in assembly workers (ribosomes). The smooth ER next door is like the factory's warehouse — no workers building things, just storing and processing supplies like lipids. Same building, different departments."
                ),
                Question(
                    text: "The Golgi apparatus is best described as the cell's:",
                    choices: ["Power plant", "Post office and shipping center", "Recycling center", "Control center"],
                    correctIndex: 1,
                    explanation: "The Golgi apparatus packages, modifies, and ships proteins and lipids to their destinations inside or outside the cell.",
                    analogy: "The Golgi is exactly like a post office. Proteins arrive from the rough ER like packages off a truck. Workers sort them, slap on address labels (carbohydrate tags), and ship them to the right destination — some stay in the cell, some go outside."
                ),
                Question(
                    text: "Which of the following best describes the difference between prokaryotic and eukaryotic cells?",
                    choices: [
                        "Prokaryotes have a nucleus; eukaryotes do not",
                        "Eukaryotes have a membrane-bound nucleus; prokaryotes do not",
                        "Prokaryotes are larger than eukaryotes",
                        "Eukaryotes lack a cell membrane"
                    ],
                    correctIndex: 1,
                    explanation: "Eukaryotic cells have a true membrane-bound nucleus and organelles. Prokaryotes lack a nucleus and membrane-bound organelles.",
                    analogy: "A prokaryote is like a studio apartment — everything's in one open room with no walls separating the kitchen, bedroom, and living room (DNA just floats in the cytoplasm). A eukaryote is a mansion with separate rooms (nucleus, organelles) each with its own door."
                ),
                Question(
                    text: "Active transport differs from diffusion because active transport:",
                    choices: ["Moves substances down their gradient", "Requires no energy", "Requires ATP energy", "Occurs only in plant cells"],
                    correctIndex: 2,
                    explanation: "Active transport moves substances against their concentration gradient and requires energy in the form of ATP.",
                    analogy: "Diffusion is like rolling a ball downhill — it happens naturally with no effort. Active transport is like pushing that ball back uphill — you need to do work (spend ATP energy) to move something from where it's scarce to where it's already concentrated."
                ),
                Question(
                    text: "During the cell cycle, DNA replication occurs during which phase?",
                    choices: ["G1", "S phase", "G2", "M phase"],
                    correctIndex: 1,
                    explanation: "DNA replication occurs during the S (synthesis) phase of interphase, ensuring each daughter cell receives a full copy of the genome.",
                    analogy: "The S phase is like the photocopying shift at an office. Before the team splits (mitosis), someone has to copy all the files so each new team gets a complete set. The S phase is that copying shift — no division happens yet, just duplication."
                ),
                Question(
                    text: "The large central vacuole found in plant cells primarily functions to:",
                    choices: ["Produce glucose", "Store water and maintain turgor pressure", "Synthesize proteins", "Carry out photosynthesis"],
                    correctIndex: 1,
                    explanation: "The central vacuole stores water, helping maintain turgor pressure that keeps plant cells rigid and plants upright.",
                    analogy: "The central vacuole is like an inflatable air mattress inside the cell. When fully inflated with water, it presses outward against the cell wall, keeping the plant stiff and upright. When the mattress deflates (the plant loses water), the plant wilts."
                ),
                Question(
                    text: "Which statement correctly describes the cell membrane?",
                    choices: [
                        "It is a rigid structure that prevents any movement",
                        "It is a fluid mosaic of phospholipids and proteins",
                        "It is found only in animal cells",
                        "It is made entirely of carbohydrates"
                    ],
                    correctIndex: 1,
                    explanation: "The fluid mosaic model describes the cell membrane as a flexible phospholipid bilayer with proteins embedded throughout.",
                    analogy: "The cell membrane is like a crowded dance floor where the dancers (proteins) move around in a sea of tiles (phospholipids). Some dancers are just floating around (peripheral proteins), while others are planted through the whole floor (integral proteins). The whole thing is always shifting."
                ),
                Question(
                    text: "Which phase of mitosis involves chromosomes lining up along the cell's middle?",
                    choices: ["Prophase", "Metaphase", "Anaphase", "Telophase"],
                    correctIndex: 1,
                    explanation: "During metaphase, chromosomes align at the cell's equator (metaphase plate), which ensures each daughter cell receives the correct number of chromosomes.",
                    analogy: "Metaphase is like lining up teams before a game. Before anyone runs to their side, all the players (chromosomes) stand in the center of the court in a straight line. Once the ref blows the whistle (anaphase), they sprint to opposite ends."
                ),
                Question(
                    text: "An organism is placed in a hypotonic solution. What will happen?",
                    choices: ["It will shrink", "It will swell and potentially burst", "Nothing will happen", "It will divide faster"],
                    correctIndex: 1,
                    explanation: "In a hypotonic solution, the solute concentration is lower outside the cell, so water flows in by osmosis, causing the cell to swell.",
                    analogy: "It's like putting a dry sponge in a bowl of water. The sponge soaks up water because the water rushes in to fill the dry spaces. A cell in a hypotonic solution does the same — water floods in until the cell swells or even bursts like an overfilled water balloon."
                ),
                Question(
                    text: "Which organelle modifies, sorts, and packages proteins for transport?",
                    choices: ["Ribosome", "Lysosome", "Golgi apparatus", "Smooth ER"],
                    correctIndex: 2,
                    explanation: "The Golgi apparatus receives proteins from the rough ER, modifies them (e.g., adds sugar chains), and packages them into vesicles for delivery.",
                    analogy: "The Golgi apparatus is the cell's post office combined with a gift-wrapping station. Proteins arrive from the rough ER like plain boxes. Golgi workers add gift wrap (carbohydrates), attach shipping labels, and send each package to its correct destination — inside the cell, outside the cell, or to the membrane."
                )
            ]
        ),
        Topic(
            name: "Genetics & DNA",
            icon: "DNA",
            color: "blue",
            questions: [
                Question(
                    text: "In DNA, adenine always pairs with:",
                    choices: ["Cytosine", "Guanine", "Thymine", "Uracil"],
                    correctIndex: 2,
                    explanation: "In DNA base pairing, adenine (A) always pairs with thymine (T), and cytosine (C) pairs with guanine (G).",
                    analogy: "Think of DNA base pairs like puzzle pieces — each piece only fits with one specific partner. A and T are best friends who always sit together, and C and G are the other pair. You'd never see A hanging out with C — they just don't click."
                ),
                Question(
                    text: "An organism with the genotype Bb is said to be:",
                    choices: ["Homozygous dominant", "Homozygous recessive", "Heterozygous", "Codominant"],
                    correctIndex: 2,
                    explanation: "Heterozygous means having two different alleles (one dominant B and one recessive b) for a trait.",
                    analogy: "Imagine you have two different shoes — one Nike (B) and one Adidas (b). You're wearing a mismatched pair (heterozygous). If both were Nike (BB), that's homozygous dominant. People see the Nike shoe first because it's louder (dominant), but the Adidas is still there, hidden."
                ),
                Question(
                    text: "Which process results in cells with half the normal chromosome number?",
                    choices: ["Mitosis", "Meiosis", "Replication", "Translation"],
                    correctIndex: 1,
                    explanation: "Meiosis produces gametes (sex cells) with half the chromosome number (haploid).",
                    analogy: "Meiosis is like splitting a full deck of 46 cards into two half-decks of 23. Each parent contributes a half-deck, and when sperm meets egg, you shuffle them together to get a brand-new full deck of 46. That's why kids are a mix of both parents."
                ),
                Question(
                    text: "A change in the base sequence of DNA is called a:",
                    choices: ["Replication", "Translation", "Mutation", "Transcription"],
                    correctIndex: 2,
                    explanation: "A mutation is any change in the DNA base sequence, which may or may not affect the organism.",
                    analogy: "A mutation is like a typo in a recipe. Changing 'add 1 cup of sugar' to 'add 1 cup of salt' completely ruins the cake. But changing 'mix well' to 'mix good' doesn't really matter. Some DNA typos are harmful, some are harmless, and rarely one makes the recipe even better."
                ),
                Question(
                    text: "If both parents are carriers (Aa) for a recessive trait, what percentage of their offspring are expected to show the recessive phenotype?",
                    choices: ["0%", "25%", "50%", "75%"],
                    correctIndex: 1,
                    explanation: "A cross of Aa × Aa yields 1 AA : 2 Aa : 1 aa. Only aa (25%) shows the recessive phenotype.",
                    analogy: "Think of it like flipping two coins — each parent flips one. You need both coins to land tails (a) to see the recessive trait. Heads-heads (AA), heads-tails (Aa), tails-heads (Aa), tails-tails (aa). Only 1 out of 4 combinations is tails-tails, so there's a 25% chance."
                ),
                Question(
                    text: "The process of copying DNA before cell division is called:",
                    choices: ["Translation", "Transcription", "Replication", "Mutation"],
                    correctIndex: 2,
                    explanation: "DNA replication produces an exact copy of the DNA molecule so each daughter cell receives identical genetic information.",
                    analogy: "DNA replication is like unzipping a zipper down the middle, then rebuilding each half into a complete new zipper. You start with one zipper and end with two identical ones. The cell does this before dividing so each new cell gets the full set of instructions."
                ),
                Question(
                    text: "Which type of RNA carries the genetic code from the nucleus to the ribosome?",
                    choices: ["tRNA", "rRNA", "mRNA", "DNA polymerase"],
                    correctIndex: 2,
                    explanation: "Messenger RNA (mRNA) is transcribed from DNA and carries the genetic code to ribosomes for translation.",
                    analogy: "mRNA is like a food delivery driver. The restaurant kitchen (nucleus) has the master recipe (DNA) but can't leave the building. So a driver (mRNA) copies the order and delivers it to the customer's house (ribosome) where the meal (protein) is assembled."
                ),
                Question(
                    text: "Sex-linked traits are most commonly carried on the:",
                    choices: ["Y chromosome", "Autosomes", "X chromosome", "Mitochondrial DNA"],
                    correctIndex: 2,
                    explanation: "Most sex-linked traits are carried on the X chromosome. Males (XY) are more likely to express recessive X-linked traits.",
                    analogy: "The X chromosome is like a big suitcase full of genes, while the Y is a tiny backpack with very few. Girls (XX) have two big suitcases — if one has a broken item, the other suitcase has a backup. Boys (XY) only have one big suitcase, so if something's broken, there's no backup to cover it."
                ),
                Question(
                    text: "A codon is a sequence of how many bases on mRNA?",
                    choices: ["1", "2", "3", "4"],
                    correctIndex: 2,
                    explanation: "A codon is a three-base sequence on mRNA that codes for a specific amino acid during translation.",
                    analogy: "Codons work like three-letter words in a secret code. Each group of three letters (bases) spells out one specific 'word' that means one amino acid. The ribosome reads the message three letters at a time — AUG means 'start,' UAA means 'stop,' and everything in between builds the protein."
                ),
                Question(
                    text: "Genetic engineering involves:",
                    choices: [
                        "Selective breeding only",
                        "Directly altering DNA sequences",
                        "Natural selection",
                        "Spontaneous mutations"
                    ],
                    correctIndex: 1,
                    explanation: "Genetic engineering directly manipulates an organism's DNA, often by inserting genes from another organism.",
                    analogy: "Genetic engineering is like editing a Word document — you can cut a paragraph from one file and paste it into another. Scientists literally cut a gene from one organism's DNA and paste it into another's. That's how we get bacteria that produce human insulin."
                ),
                Question(
                    text: "Incomplete dominance is best illustrated by:",
                    choices: [
                        "A red flower crossed with a white flower producing only red flowers",
                        "A red flower crossed with a white flower producing pink flowers",
                        "A red flower crossed with a white flower producing both red and white flowers",
                        "Eye color being determined by multiple genes"
                    ],
                    correctIndex: 1,
                    explanation: "In incomplete dominance, neither allele is fully dominant, and the heterozygote shows a blended phenotype.",
                    analogy: "Incomplete dominance is like mixing red and white paint — you get pink, not one color dominating the other. Neither the red nor white gene fully 'wins,' so you end up with a middle-ground pink flower that's a blend of both parents."
                ),
                Question(
                    text: "In codominance, the heterozygous phenotype:",
                    choices: [
                        "Shows only the dominant trait",
                        "Is a blend of the two traits",
                        "Expresses both traits simultaneously",
                        "Shows only the recessive trait"
                    ],
                    correctIndex: 2,
                    explanation: "In codominance both alleles are fully expressed, showing both traits at the same time (e.g., AB blood type, roan coat color).",
                    analogy: "Codominance is like a tie-dye shirt with both red and blue patches — not purple, but actually red AND blue side by side. In AB blood type, red blood cells display BOTH A and B markers at the same time, fully expressing both alleles."
                ),
                Question(
                    text: "A karyotype is used to:",
                    choices: [
                        "Sequence the DNA base pairs",
                        "Show the complete set of chromosomes of an organism",
                        "Identify which proteins a cell makes",
                        "Measure the rate of mutation"
                    ],
                    correctIndex: 1,
                    explanation: "A karyotype is an image of an organism's complete set of chromosomes, arranged in homologous pairs, used to detect chromosomal abnormalities.",
                    analogy: "A karyotype is like a team photo where everyone is sorted by height into matched pairs. Scientists take a snapshot of all your chromosomes, line them up in pairs, and check if the 'team' looks right — 46 players in 23 pairs. An extra player (like in Down syndrome) shows up immediately."
                ),
                Question(
                    text: "Down syndrome is caused by:",
                    choices: [
                        "A gene mutation",
                        "Having an extra chromosome 21 (trisomy 21)",
                        "A missing chromosome",
                        "A recessive gene on the X chromosome"
                    ],
                    correctIndex: 1,
                    explanation: "Down syndrome results from nondisjunction, where chromosome 21 fails to separate properly during meiosis, giving the zygote three copies.",
                    analogy: "Nondisjunction is like a sorting machine that jams and accidentally puts two copies of the same book into one box instead of splitting them. The box that gets both copies has trisomy (three total), and the other box is missing a copy entirely."
                ),
                Question(
                    text: "During transcription, which molecule is produced?",
                    choices: ["Protein", "DNA", "mRNA", "Glucose"],
                    correctIndex: 2,
                    explanation: "Transcription is the process of reading a DNA template to produce a complementary strand of mRNA.",
                    analogy: "Transcription is like photocopying a page from a book that can't leave the library. The DNA 'book' stays locked in the nucleus, but a librarian (RNA polymerase) makes a handwritten copy (mRNA) that the customer can take outside to the ribosome."
                ),
                Question(
                    text: "The purpose of tRNA during translation is to:",
                    choices: [
                        "Carry the genetic code from the nucleus",
                        "Build the ribosome",
                        "Bring specific amino acids to the ribosome",
                        "Replicate DNA"
                    ],
                    correctIndex: 2,
                    explanation: "Transfer RNA (tRNA) recognizes codons on mRNA and delivers the corresponding amino acids to the ribosome for protein assembly.",
                    analogy: "tRNA is like a delivery worker who only handles one specific item. Each tRNA reads a three-letter order slip (codon) and brings exactly the right amino acid. The ribosome is the assembly line, and tRNA workers keep dropping off parts in the correct order."
                ),
                Question(
                    text: "Which of the following is an example of selective breeding?",
                    choices: [
                        "Wolves naturally evolving into dogs",
                        "Farmers choosing the largest cattle to breed together",
                        "A random mutation in a wild plant",
                        "Bacteria becoming antibiotic-resistant"
                    ],
                    correctIndex: 1,
                    explanation: "Selective breeding (artificial selection) is humans deliberately choosing organisms with desired traits to reproduce.",
                    analogy: "Selective breeding is like a talent show where humans are the judges. Farmers pick the biggest, tastiest, or most disease-resistant plants and animals to reproduce, and reject the rest. Over generations, the 'best' traits stack up — the same thing nature does, but humans are in charge of the judging."
                ),
                Question(
                    text: "A trait controlled by many genes is called:",
                    choices: ["Codominant", "Sex-linked", "Polygenic", "Recessive"],
                    correctIndex: 2,
                    explanation: "Polygenic traits (like height and skin color) are controlled by two or more genes and show a continuous range of phenotypes.",
                    analogy: "Polygenic traits are like a volume knob controlled by several hands at once. Each gene is one hand slightly turning the knob up or down. The final volume (your height or skin tone) is the sum of all those small adjustments — which is why these traits show a smooth range, not just three or four options."
                ),
                Question(
                    text: "Which enzyme is responsible for unzipping the DNA double helix during replication?",
                    choices: ["RNA polymerase", "DNA polymerase", "Helicase", "Ligase"],
                    correctIndex: 2,
                    explanation: "Helicase breaks the hydrogen bonds between base pairs and unwinds the double helix to expose the template strands for replication.",
                    analogy: "Helicase is like a zipper pull. It runs down the middle of the DNA zipper, pulling apart the two strands so each side can be copied. Without helicase, the double helix stays locked shut and nothing can be read or copied."
                ),
                Question(
                    text: "Which of the following is an example of a frameshift mutation?",
                    choices: [
                        "One base is substituted for another",
                        "A single base is inserted into the DNA sequence",
                        "A chromosome fails to separate during meiosis",
                        "An entire chromosome is duplicated"
                    ],
                    correctIndex: 1,
                    explanation: "A frameshift mutation (insertion or deletion) shifts the reading frame of codons, altering every amino acid downstream and usually producing a nonfunctional protein.",
                    analogy: "A frameshift mutation is like removing one letter from a sentence written in three-letter words: 'THE CAT ATE' becomes 'HEC ATA TE…' — every 'word' after the deletion is scrambled. Swap one letter instead and only one word changes. That's why insertions and deletions are usually far more destructive than substitutions."
                )
            ]
        ),
        Topic(
            name: "Evolution",
            icon: "leaf.arrow.triangle.circlepath",
            color: "purple",
            questions: [
                Question(
                    text: "Natural selection is best described as:",
                    choices: [
                        "Survival of the strongest organisms",
                        "Organisms choosing beneficial traits",
                        "Survival and reproduction of the best-adapted organisms",
                        "Random changes in a population"
                    ],
                    correctIndex: 2,
                    explanation: "Natural selection is the process where organisms with favorable variations survive and reproduce more successfully.",
                    analogy: "Natural selection is like a job market. Not the strongest person gets hired — the best fit for the job does. If the environment is an office, being strong doesn't help, but being organized does. Whatever traits help you succeed in your specific environment give you an edge."
                ),
                Question(
                    text: "Structures that have a similar structure but different function in different species are called:",
                    choices: ["Analogous structures", "Homologous structures", "Vestigial structures", "Adaptive structures"],
                    correctIndex: 1,
                    explanation: "Homologous structures (e.g., human arm, whale flipper) suggest common ancestry despite different functions.",
                    analogy: "Homologous structures are like different tools built from the same basic kit. A human arm, a whale flipper, and a bat wing all have the same bones arranged differently — like how the same LEGO set can build a car, a plane, or a boat. Same parts, different builds, one ancestor."
                ),
                Question(
                    text: "The fossil record provides evidence for evolution because it shows:",
                    choices: [
                        "All species appeared at the same time",
                        "Changes in organisms over time",
                        "No changes in organisms",
                        "Only extinct species"
                    ],
                    correctIndex: 1,
                    explanation: "Fossils show a progression of changes in organisms over geological time, supporting evolutionary theory.",
                    analogy: "The fossil record is like scrolling through someone's old Instagram posts from years ago. You can see how they changed over time — different hairstyles, fashion, interests. Fossils show organisms 'posting' snapshots of themselves across millions of years, revealing gradual transformation."
                ),
                Question(
                    text: "Which scientist is most associated with the theory of natural selection?",
                    choices: ["Gregor Mendel", "Louis Pasteur", "Charles Darwin", "James Watson"],
                    correctIndex: 2,
                    explanation: "Charles Darwin proposed the theory of evolution by natural selection after studying organisms on the Galápagos Islands.",
                    analogy: "Darwin was like a detective visiting different islands and noticing that finches on each island had different beaks. He realized the environment was shaping which birds survived — seed-eating islands had thick-beaked birds, insect-eating islands had thin-beaked ones. The environment was picking the winners."
                ),
                Question(
                    text: "A vestigial structure is one that:",
                    choices: [
                        "Has an important function",
                        "Is newly evolved",
                        "Has reduced or no function in the current organism",
                        "Is found in only one species"
                    ],
                    correctIndex: 2,
                    explanation: "Vestigial structures (e.g., human appendix) are remnants of structures that were functional in ancestors.",
                    analogy: "Vestigial structures are like the DVD player still built into your old laptop. It was essential back when people used discs, but now it's basically useless. Your body has similar leftovers — like your appendix or wisdom teeth — from ancestors who needed them but you don't."
                ),
                Question(
                    text: "Overproduction of offspring is important to natural selection because it leads to:",
                    choices: [
                        "Less genetic variation",
                        "Competition for resources",
                        "Identical offspring",
                        "Fewer mutations"
                    ],
                    correctIndex: 1,
                    explanation: "Overproduction leads to competition, and those best adapted to their environment are more likely to survive.",
                    analogy: "It's like a classroom with 30 students but only 10 seats for the honors program. Not everyone can get in, so students compete. The ones with the best grades (best adaptations) get selected. Overproduction guarantees competition, and competition drives natural selection."
                ),
                Question(
                    text: "Two species that have very similar DNA sequences most likely:",
                    choices: [
                        "Live in the same habitat",
                        "Share a recent common ancestor",
                        "Are the same species",
                        "Have no evolutionary relationship"
                    ],
                    correctIndex: 1,
                    explanation: "Similar DNA sequences indicate a close evolutionary relationship and a recent common ancestor.",
                    analogy: "Similar DNA is like two essays with almost identical wording — they probably came from the same source. If humans and chimps share 98% of their DNA, it's strong evidence they copied from the same 'original document' — a recent common ancestor."
                ),
                Question(
                    text: "Geographic isolation can lead to speciation because:",
                    choices: [
                        "It increases gene flow",
                        "Separated populations cannot interbreed and evolve independently",
                        "It prevents mutations",
                        "All organisms adapt the same way"
                    ],
                    correctIndex: 1,
                    explanation: "When populations are geographically separated, they cannot exchange genes and may evolve into different species.",
                    analogy: "It's like two friend groups that split up after one moves to a different country. Over years, they develop different slang, fashion, and habits. Eventually they're so different they can barely communicate. Separated animal populations do the same — they evolve apart until they become different species."
                ),
                Question(
                    text: "Which of the following is required for natural selection to occur?",
                    choices: [
                        "Genetic variation within a population",
                        "Identical organisms",
                        "Unlimited resources",
                        "No predators"
                    ],
                    correctIndex: 0,
                    explanation: "Genetic variation is essential so that some individuals have traits better suited for survival and reproduction.",
                    analogy: "Genetic variation is like having different phone cases in a group. If everyone has the same flimsy case and drops their phone, they all crack. But if some have tough cases, those phones survive. Without differences, natural selection has nothing to 'select' from."
                ),
                Question(
                    text: "Antibiotic resistance in bacteria is an example of:",
                    choices: [
                        "Artificial selection",
                        "Genetic engineering",
                        "Natural selection",
                        "Spontaneous generation"
                    ],
                    correctIndex: 2,
                    explanation: "Bacteria with resistance survive antibiotic treatment and reproduce, passing on resistance — a clear example of natural selection.",
                    analogy: "Imagine spraying bug killer in your apartment. Most bugs die, but a few are naturally immune. Those survivors have babies who are also immune. Next time you spray, even fewer die. Antibiotics work the same way — they kill most bacteria but the resistant survivors multiply."
                ),
                Question(
                    text: "Convergent evolution is the process by which:",
                    choices: [
                        "Related species become more different over time",
                        "Unrelated species develop similar traits due to similar environments",
                        "Two species evolve from one common ancestor",
                        "A species goes extinct"
                    ],
                    correctIndex: 1,
                    explanation: "Convergent evolution produces analogous structures in unrelated species that face similar environmental pressures.",
                    analogy: "Convergent evolution is like two rival companies independently inventing a nearly identical product because they were solving the same problem. Dolphins and sharks look similar (streamlined, fins) even though one is a mammal and one is a fish — the ocean shaped both of them the same way."
                ),
                Question(
                    text: "The gene pool of a population refers to:",
                    choices: [
                        "The genes found only in dominant individuals",
                        "All the alleles present in a population",
                        "The genes passed to one offspring",
                        "Only the mutated genes in a species"
                    ],
                    correctIndex: 1,
                    explanation: "The gene pool is the total collection of all alleles found in all individuals of a population at a given time.",
                    analogy: "The gene pool is like the music library of a streaming service. Every song (allele) available to all the subscribers (individuals) is in the library. Some songs are super popular (common alleles), others are rare. The whole catalog — not just what you play — is the gene pool."
                ),
                Question(
                    text: "Genetic drift is most likely to have a large effect in:",
                    choices: [
                        "Large, stable populations",
                        "Small, isolated populations",
                        "Populations with high genetic variation",
                        "Populations in tropical climates"
                    ],
                    correctIndex: 1,
                    explanation: "Genetic drift causes random changes in allele frequencies, and its effects are most pronounced in small populations where chance events have a larger impact.",
                    analogy: "Genetic drift is like flipping a coin. If you flip it 1,000 times, you'll get close to 50/50. But if you only flip it 4 times, you might get 4 heads in a row just by chance. Small populations are like small coin flip samples — random luck has a huge impact on which traits survive."
                ),
                Question(
                    text: "Which of the following provides the STRONGEST evidence that two species share a common ancestor?",
                    choices: [
                        "They live in the same habitat",
                        "They have similar body size",
                        "They have nearly identical DNA sequences",
                        "They eat the same food"
                    ],
                    correctIndex: 2,
                    explanation: "DNA similarity is considered the most direct molecular evidence of evolutionary relatedness and shared ancestry.",
                    analogy: "Shared DNA is like finding nearly identical diaries from two strangers. The more paragraphs that match word-for-word, the more certain you are they come from the same family. Living in the same neighborhood is coincidence — identical diary entries mean they're definitely related."
                ),
                Question(
                    text: "The bottleneck effect is a type of genetic drift that occurs when:",
                    choices: [
                        "A population grows rapidly",
                        "A population is drastically reduced in size by a random event",
                        "New mutations appear frequently",
                        "A small group colonizes a new area"
                    ],
                    correctIndex: 1,
                    explanation: "The bottleneck effect drastically reduces a population's size, greatly reducing genetic diversity in the survivors.",
                    analogy: "The bottleneck effect is like shaking a jar of mixed candies through a narrow opening. Most candies stay inside — only a few make it through, and what comes out is a random, non-representative sample. If the jar had 100 colors and only 3 came through, future generations only have those 3 colors."
                ),
                Question(
                    text: "Analogous structures are those that:",
                    choices: [
                        "Have the same structure but different function",
                        "Are shared between closely related species",
                        "Have different structures but the same function",
                        "Have no function in the organism"
                    ],
                    correctIndex: 2,
                    explanation: "Analogous structures perform similar functions but evolved independently in unrelated species and have different underlying structures.",
                    analogy: "Analogous structures are like a bird wing and an insect wing. Both help things fly, but look inside and they're totally different — one has bones, the other doesn't. They arrived at the same solution independently, like two chefs inventing similar recipes without ever meeting."
                ),
                Question(
                    text: "What does it mean for a population to be in Hardy-Weinberg equilibrium?",
                    choices: [
                        "Evolution is occurring rapidly",
                        "Allele frequencies are changing due to selection",
                        "Allele frequencies remain constant from generation to generation",
                        "Only dominant alleles are present"
                    ],
                    correctIndex: 2,
                    explanation: "Hardy-Weinberg equilibrium describes a population where allele frequencies don't change — meaning no evolution is occurring.",
                    analogy: "Hardy-Weinberg equilibrium is like a perfectly balanced bank account where you never deposit or withdraw money. In reality, life is always depositing and withdrawing (selection, mutation, drift), so true equilibrium is theoretical — a baseline to measure how much evolution IS happening."
                ),
                Question(
                    text: "Which statement about mutations is correct?",
                    choices: [
                        "All mutations are harmful to an organism",
                        "Mutations always improve survival",
                        "Mutations are the original source of genetic variation",
                        "Mutations only occur during meiosis"
                    ],
                    correctIndex: 2,
                    explanation: "Mutations are random changes in DNA that are the ultimate source of all new genetic variation; they can be harmful, neutral, or occasionally beneficial.",
                    analogy: "Mutations are like random autocorrect changes in a text. Most are annoying errors ('duck' instead of the word you wanted), some are neutral (slightly different word, same meaning), and very rarely autocorrect suggests something actually better. Mutations work the same — mostly random, occasionally useful."
                ),
                Question(
                    text: "The Galápagos finches are a classic example of:",
                    choices: [
                        "Convergent evolution",
                        "Adaptive radiation",
                        "Genetic drift",
                        "The bottleneck effect"
                    ],
                    correctIndex: 1,
                    explanation: "Adaptive radiation is the rapid evolution of a single ancestral species into many diverse forms that fill different ecological niches.",
                    analogy: "Adaptive radiation is like one style of Swiss Army knife evolving into dozens of specialized tools — one for woodworking, one for cooking, one for surgery. All started from the same ancestor but branched out to fill every available job. Darwin's finches did exactly this with their beaks on each island."
                ),
                Question(
                    text: "Which term describes the ability of an organism to survive and reproduce in its environment?",
                    choices: ["Homeostasis", "Fitness", "Adaptation", "Variation"],
                    correctIndex: 1,
                    explanation: "In evolutionary biology, fitness refers specifically to an organism's reproductive success — how many offspring it leaves that survive to reproduce.",
                    analogy: "Evolutionary fitness isn't about being the strongest at the gym — it's about leaving the most descendants. A small, timid mouse that raises ten healthy offspring is more 'fit' than a massive mouse that raises two. The real scoreboard of natural selection is grandchildren, not muscles."
                )
            ]
        ),
        Topic(
            name: "Ecology",
            icon: "leaf.fill",
            color: "teal",
            questions: [
                Question(
                    text: "In a food chain, which organism is always the producer?",
                    choices: ["Herbivore", "Carnivore", "Green plant", "Decomposer"],
                    correctIndex: 2,
                    explanation: "Green plants (autotrophs) are producers that convert sunlight into food through photosynthesis.",
                    analogy: "Producers are like the farmers at a farmers' market — they're the only ones actually making food from scratch. Everyone else (herbivores, carnivores) is just a customer buying and reselling. Without the farmer growing the crops, nobody in the market eats."
                ),
                Question(
                    text: "Which level of an energy pyramid contains the most energy?",
                    choices: ["Top consumers", "Secondary consumers", "Primary consumers", "Producers"],
                    correctIndex: 3,
                    explanation: "Producers at the base of the pyramid contain the most energy. Only about 10% transfers to each successive level.",
                    analogy: "Think of energy transfer like passing money through a chain. You start with $1000 (producers), but each person keeps 90% and passes on only 10%. The next person gets $100, then $10, then $1. By the time it reaches the top predator, there's almost nothing left."
                ),
                Question(
                    text: "A relationship in which one organism benefits and the other is harmed is called:",
                    choices: ["Mutualism", "Commensalism", "Parasitism", "Competition"],
                    correctIndex: 2,
                    explanation: "In parasitism, the parasite benefits at the expense of the host organism.",
                    analogy: "Parasitism is like someone secretly using your Netflix account. They're binge-watching for free (benefiting), and you're paying a higher bill or getting kicked off your own account (harmed). One side wins, the other loses — that's parasitism in nature."
                ),
                Question(
                    text: "The role an organism plays in its ecosystem is its:",
                    choices: ["Habitat", "Niche", "Community", "Biome"],
                    correctIndex: 1,
                    explanation: "An ecological niche includes everything about how an organism lives — what it eats, where it lives, and how it interacts.",
                    analogy: "Your habitat is your address — where you live. Your niche is your entire lifestyle — your job, what you eat, your daily schedule, who you hang out with. Two people can live at the same address (habitat) but have completely different lifestyles (niches)."
                ),
                Question(
                    text: "Which cycle involves the processes of evaporation, condensation, and precipitation?",
                    choices: ["Carbon cycle", "Nitrogen cycle", "Water cycle", "Phosphorus cycle"],
                    correctIndex: 2,
                    explanation: "The water (hydrologic) cycle moves water through the environment via evaporation, condensation, and precipitation.",
                    analogy: "The water cycle is like boiling pasta. Water in the pot (ocean) heats up and becomes steam (evaporation). The steam hits the cool lid (atmosphere) and turns back into water droplets (condensation). Those drops fall back into the pot (precipitation). It's an endless loop."
                ),
                Question(
                    text: "An ecosystem includes:",
                    choices: [
                        "Only living organisms",
                        "Only nonliving factors",
                        "Both living organisms and nonliving factors",
                        "Only plants and animals"
                    ],
                    correctIndex: 2,
                    explanation: "An ecosystem includes all biotic (living) and abiotic (nonliving) factors interacting in an area.",
                    analogy: "An ecosystem is like a fish tank. It's not just the fish (living things) — it's also the water, rocks, temperature, filter, and light (nonliving things). Take away the filter or change the water temperature, and the fish suffer. Everything is connected."
                ),
                Question(
                    text: "The carrying capacity of an environment is:",
                    choices: [
                        "The total number of species",
                        "The maximum population an environment can sustain",
                        "The minimum population needed to survive",
                        "The number of predators"
                    ],
                    correctIndex: 1,
                    explanation: "Carrying capacity is the maximum number of individuals of a species that an environment can support long-term.",
                    analogy: "Carrying capacity is like the maximum number of people allowed in an elevator. The elevator (environment) can hold 10 people with available food, water, and space. Cram in 15, and things break down — not enough air, too heavy. Nature enforces its limits the same way."
                ),
                Question(
                    text: "Biodiversity is important because it:",
                    choices: [
                        "Decreases ecosystem stability",
                        "Increases ecosystem stability and resilience",
                        "Has no effect on ecosystems",
                        "Only benefits humans"
                    ],
                    correctIndex: 1,
                    explanation: "Greater biodiversity increases ecosystem stability, making it more resilient to environmental changes.",
                    analogy: "Biodiversity is like having a diverse friend group. If all your friends are only good at math and you need help moving, you're stuck. But a diverse group has someone strong, someone with a truck, someone who can cook — together they handle anything. Ecosystems work the same way."
                ),
                Question(
                    text: "Decomposers are important in an ecosystem because they:",
                    choices: [
                        "Produce oxygen",
                        "Are primary consumers",
                        "Recycle nutrients back into the soil",
                        "Are top predators"
                    ],
                    correctIndex: 2,
                    explanation: "Decomposers break down dead organisms and waste, returning essential nutrients to the soil for producers to use.",
                    analogy: "Decomposers are nature's recycling program. Like a recycling plant that breaks down old cardboard boxes into fresh paper, decomposers break down dead leaves and animals into nutrients that go back into the soil so new plants can grow. Without them, dead stuff would just pile up."
                ),
                Question(
                    text: "The process of ecological succession leads to:",
                    choices: [
                        "A less diverse community",
                        "A climax community",
                        "Extinction of all species",
                        "Decreased biodiversity"
                    ],
                    correctIndex: 1,
                    explanation: "Succession is the gradual change of species in an area over time, eventually reaching a stable climax community.",
                    analogy: "Ecological succession is like rebuilding a neighborhood after a fire. First, weeds grow in the empty lots (pioneer species). Then small bushes show up, followed by trees. Eventually, you have a mature forest with a stable mix of residents. Each stage paves the way for the next."
                ),
                Question(
                    text: "Biomagnification refers to the process where:",
                    choices: [
                        "Large organisms eat more food",
                        "Toxins become more concentrated at higher trophic levels",
                        "Producers grow larger over time",
                        "Populations increase in size"
                    ],
                    correctIndex: 1,
                    explanation: "Biomagnification occurs when toxins like pesticides accumulate and become increasingly concentrated as they move up the food chain.",
                    analogy: "Biomagnification is like a rumor that gets louder at every retelling. A tiny amount of mercury in the water gets absorbed by thousands of tiny fish. A bigger fish eats many small fish and concentrates all that mercury. A tuna eats many medium fish and gets an even bigger dose — the top predators get it worst."
                ),
                Question(
                    text: "In the nitrogen cycle, which organisms convert atmospheric nitrogen (N₂) into a usable form?",
                    choices: ["Plants", "Animals", "Nitrogen-fixing bacteria", "Decomposers"],
                    correctIndex: 2,
                    explanation: "Nitrogen-fixing bacteria (like Rhizobium) convert inert atmospheric N₂ into ammonia, which plants can absorb and use to build proteins.",
                    analogy: "Nitrogen-fixing bacteria are like currency exchangers at an airport. Atmospheric nitrogen (foreign currency) is everywhere but useless to plants. The bacteria convert it into ammonia (local currency) that plants can actually spend to build proteins. Without the exchanger, the money is worthless."
                ),
                Question(
                    text: "Which of the following is an abiotic factor in an ecosystem?",
                    choices: ["Bacteria", "Trees", "Temperature", "Insects"],
                    correctIndex: 2,
                    explanation: "Abiotic factors are nonliving physical and chemical components of an ecosystem, such as temperature, sunlight, water, and soil.",
                    analogy: "Abiotic factors are the stage, not the actors. The stage (temperature, light, soil, water) determines which actors (living things) can perform in that theater. Change the lighting or heating in a theater and the performance changes completely — same with ecosystems."
                ),
                Question(
                    text: "A keystone species is one that:",
                    choices: [
                        "Is the most numerous species in an ecosystem",
                        "Has a disproportionately large effect on its ecosystem relative to its abundance",
                        "Is at the top of the food chain",
                        "Is only found in one specific location"
                    ],
                    correctIndex: 1,
                    explanation: "A keystone species has an outsized impact on its ecosystem; its removal causes major changes to the community structure.",
                    analogy: "A keystone species is like the one person on a team who handles everything behind the scenes. When they're there, everyone's work flows smoothly and you barely notice. When they're gone, suddenly nothing works and the whole team falls apart. Sea otters are a classic example — without them, sea urchins explode in number and devour kelp forests."
                ),
                Question(
                    text: "Mutualism is a relationship in which:",
                    choices: [
                        "One organism benefits and the other is harmed",
                        "One organism benefits and the other is unaffected",
                        "Both organisms benefit",
                        "Both organisms are harmed"
                    ],
                    correctIndex: 2,
                    explanation: "In mutualism, both species benefit from the interaction (e.g., bees and flowers, clownfish and sea anemones).",
                    analogy: "Mutualism is the ultimate business partnership — both partners profit. Bees get nectar (energy) from flowers, and flowers get pollinated (reproduction). Like two businesses that trade services and both come out ahead, mutualism is nature's best deal."
                ),
                Question(
                    text: "The carbon cycle returns carbon from the atmosphere to organisms mainly through:",
                    choices: ["Combustion", "Respiration", "Photosynthesis", "Decomposition"],
                    correctIndex: 2,
                    explanation: "Photosynthesis removes CO₂ from the atmosphere and converts it into organic molecules that enter the food chain.",
                    analogy: "Photosynthesis is the intake door on the carbon cycle's revolving door. Carbon enters the living world through photosynthesis and exits through respiration and decomposition. Remove the intake door (no plants) and carbon just piles up in the atmosphere — which is basically what's happening with climate change."
                ),
                Question(
                    text: "Which factor most directly limits the size of a population?",
                    choices: [
                        "The number of predators only",
                        "The climate of the region only",
                        "The availability of food, water, and space",
                        "The number of mutations in the population"
                    ],
                    correctIndex: 2,
                    explanation: "Limiting factors such as food, water, shelter, and space restrict population growth and determine carrying capacity.",
                    analogy: "Limiting factors are like the smallest pipe in a water system. No matter how big your tank is, water can only flow as fast as the narrowest pipe allows. Populations can only grow as large as the scarcest resource (food, water, or space) allows — the smallest pipe controls the flow."
                ),
                Question(
                    text: "Primary succession differs from secondary succession because primary succession:",
                    choices: [
                        "Occurs in areas where some organisms already exist",
                        "Begins on bare rock with no soil or organisms",
                        "Is faster than secondary succession",
                        "Requires an existing seed bank in the soil"
                    ],
                    correctIndex: 1,
                    explanation: "Primary succession starts from bare, lifeless substrate like rock; secondary succession occurs in areas where a community existed before but was disturbed.",
                    analogy: "Primary succession is like building a city from scratch on an empty desert — no roads, no power lines, nothing. Secondary succession is like rebuilding after a hurricane hit an existing city — the infrastructure is damaged but soil, seeds, and remnants are still there. One starts from zero; the other rebuilds."
                ),
                Question(
                    text: "A food web is more accurate than a food chain because a food web:",
                    choices: [
                        "Shows only the top predators",
                        "Shows the flow of energy only in one direction",
                        "Illustrates all the feeding relationships in an ecosystem",
                        "Only includes producers and primary consumers"
                    ],
                    correctIndex: 2,
                    explanation: "A food web shows the complex, interconnected feeding relationships among many species, while a food chain oversimplifies this to a single linear path.",
                    analogy: "A food chain is like a one-way street; a food web is like a city's entire road network. In reality, a fox doesn't eat only rabbits — it eats mice, birds, and berries too. The web shows all the routes energy can travel, making it a much truer map of how energy moves through an ecosystem."
                ),
                Question(
                    text: "Commensalism is a relationship in which:",
                    choices: [
                        "Both organisms are harmed",
                        "One organism benefits and the other is harmed",
                        "One organism benefits and the other is neither harmed nor helped",
                        "Both organisms benefit equally"
                    ],
                    correctIndex: 2,
                    explanation: "In commensalism one species benefits while the other is unaffected (e.g., barnacles on a whale, birds following large mammals to catch stirred-up insects).",
                    analogy: "Commensalism is like hitchhiking on a stranger's car. You get a free ride to your destination (benefit), and the driver doesn't even know you're there — no extra gas used, no inconvenience. The driver is completely unaffected while you get exactly what you needed."
                )
            ]
        ),
        Topic(
            name: "Human Body Systems",
            icon: "heart.fill",
            color: "red",
            questions: [
                Question(
                    text: "The basic functional unit of the human nervous system is the:",
                    choices: ["Nephron", "Neuron", "Alveolus", "Villus"],
                    correctIndex: 1,
                    explanation: "Neurons are specialized cells that transmit nerve impulses throughout the nervous system.",
                    analogy: "Neurons are like text messages in your body's group chat. One neuron sends a signal to the next, which passes it along — like forwarding a message through a chain. The signal travels from your finger ('Ouch, that's hot!') to your brain ('Pull away!') in milliseconds."
                ),
                Question(
                    text: "Which system is responsible for transporting oxygen and nutrients to cells?",
                    choices: ["Respiratory", "Circulatory", "Digestive", "Excretory"],
                    correctIndex: 1,
                    explanation: "The circulatory system (heart, blood, blood vessels) transports oxygen, nutrients, and waste products.",
                    analogy: "The circulatory system is Amazon's delivery network for your body. The heart is the warehouse, blood vessels are the highways, and blood cells are delivery trucks carrying oxygen and nutrients to every cell and picking up waste on the return trip."
                ),
                Question(
                    text: "Gas exchange in the lungs occurs in the:",
                    choices: ["Bronchi", "Trachea", "Alveoli", "Diaphragm"],
                    correctIndex: 2,
                    explanation: "Alveoli are tiny air sacs in the lungs where oxygen and carbon dioxide are exchanged with the blood.",
                    analogy: "Alveoli are like millions of tiny bubble wrap pockets in your lungs. Each bubble has super-thin walls where oxygen sneaks into your blood and CO₂ sneaks out — like trading snacks through a chain-link fence. The more bubbles, the more surface area for trading."
                ),
                Question(
                    text: "The immune system defends the body against pathogens by producing:",
                    choices: ["Hormones", "Enzymes", "Antibodies", "Bile"],
                    correctIndex: 2,
                    explanation: "White blood cells produce antibodies that specifically target and neutralize foreign antigens.",
                    analogy: "Antibodies are like custom-made keys that only fit one specific lock. When a virus (lock) invades, your immune system quickly manufactures the matching key (antibody) to neutralize it. Your body even keeps the key design on file so next time, it can respond faster."
                ),
                Question(
                    text: "Which organ produces insulin to regulate blood sugar?",
                    choices: ["Liver", "Kidney", "Pancreas", "Stomach"],
                    correctIndex: 2,
                    explanation: "The pancreas produces insulin, which signals cells to absorb glucose and lowers blood sugar levels.",
                    analogy: "The pancreas is like a thermostat for your blood sugar. When sugar gets too high (after eating), it releases insulin — like turning on the AC to cool things down. Insulin tells your cells to absorb the extra sugar, bringing levels back to normal."
                ),
                Question(
                    text: "Homeostasis is best described as:",
                    choices: [
                        "The body growing larger",
                        "Maintaining a stable internal environment",
                        "Fighting disease",
                        "Reproducing offspring"
                    ],
                    correctIndex: 1,
                    explanation: "Homeostasis is the process of maintaining stable internal conditions (temperature, pH, glucose) despite external changes.",
                    analogy: "Homeostasis is like cruise control in a car. Whether you're going uphill or downhill, the system automatically adjusts to keep you at the same speed. Your body does the same — sweating when hot, shivering when cold — constantly adjusting to stay at 98.6°F."
                ),
                Question(
                    text: "Villi in the small intestine increase the rate of absorption by:",
                    choices: [
                        "Producing enzymes",
                        "Increasing surface area",
                        "Producing bile",
                        "Storing nutrients"
                    ],
                    correctIndex: 1,
                    explanation: "Villi are finger-like projections that greatly increase the surface area for nutrient absorption in the small intestine.",
                    analogy: "Villi are like a towel vs. a plastic sheet. Both are the same size when folded, but a towel has millions of tiny loops (surface area) that soak up way more water. Villi give your intestine a 'towel-like' texture so it can absorb maximum nutrients from food."
                ),
                Question(
                    text: "Which gland is known as the 'master gland' of the endocrine system?",
                    choices: ["Thyroid", "Adrenal", "Pituitary", "Pancreas"],
                    correctIndex: 2,
                    explanation: "The pituitary gland controls many other endocrine glands by releasing hormones that regulate their activity.",
                    analogy: "The pituitary gland is like the principal of a school. It doesn't teach every class itself, but it tells each teacher (other glands) what to do and when. It sends out memos (hormones) that control growth, metabolism, and reproduction through the whole body."
                ),
                Question(
                    text: "The kidneys help maintain homeostasis by:",
                    choices: [
                        "Pumping blood",
                        "Filtering waste from the blood",
                        "Digesting food",
                        "Producing red blood cells"
                    ],
                    correctIndex: 1,
                    explanation: "Kidneys filter metabolic waste products from the blood and regulate water and salt balance.",
                    analogy: "Your kidneys are like a water treatment plant. Dirty water (blood with waste) flows in, gets filtered to remove toxins and extra salt, and clean water goes back into the city's supply (bloodstream). The waste gets flushed away as urine."
                ),
                Question(
                    text: "A feedback mechanism that returns the body to normal conditions is called:",
                    choices: ["Positive feedback", "Negative feedback", "No feedback", "Random feedback"],
                    correctIndex: 1,
                    explanation: "Negative feedback reverses a change to bring the body back to its set point (e.g., thermoregulation).",
                    analogy: "Negative feedback is like your home thermostat. When the room gets too hot, the AC kicks on to cool it down. When it gets too cold, the heater turns on. The system always pushes back against the change to keep things in the comfortable zone — that's negative feedback."
                ),
                Question(
                    text: "Which type of blood vessel carries blood away from the heart?",
                    choices: ["Veins", "Capillaries", "Arteries", "Venules"],
                    correctIndex: 2,
                    explanation: "Arteries carry oxygenated blood away from the heart to the body's tissues (except the pulmonary artery, which carries deoxygenated blood to the lungs).",
                    analogy: "Arteries are the highway on-ramps of your circulatory system — they carry high-speed, pressurized blood zooming away from the heart. Veins are the return lanes bringing slower, lower-pressure blood back. Capillaries are the neighborhood streets where deliveries actually happen at the cell level."
                ),
                Question(
                    text: "The function of the lymphatic system includes:",
                    choices: [
                        "Pumping blood through the body",
                        "Producing red blood cells",
                        "Collecting excess tissue fluid and supporting immune defense",
                        "Breaking down proteins in the digestive system"
                    ],
                    correctIndex: 2,
                    explanation: "The lymphatic system collects excess interstitial fluid, returns it to the bloodstream, and plays a key role in immune defense through lymph nodes and white blood cells.",
                    analogy: "The lymphatic system is like a city's stormwater drainage system combined with a security checkpoint. It collects the excess 'runoff' from cells (interstitial fluid), filters it through checkpoints (lymph nodes) that catch pathogens, and returns the clean water to the main supply (bloodstream)."
                ),
                Question(
                    text: "Skeletal muscle differs from smooth muscle because skeletal muscle is:",
                    choices: [
                        "Involuntary and found in organs",
                        "Voluntary and attached to bones",
                        "Involuntary and found in the heart",
                        "Voluntary and found in blood vessel walls"
                    ],
                    correctIndex: 1,
                    explanation: "Skeletal muscle is voluntarily controlled and attaches to bones to produce movement; smooth muscle is involuntary and found in organs like the intestines.",
                    analogy: "Skeletal muscle is like a car's manual gear shift — you decide when to use it. Smooth muscle is like the automatic transmission — it shifts without you thinking about it. Your intestines squeeze food along all day without any conscious effort on your part."
                ),
                Question(
                    text: "Which of the following correctly describes the path of a nerve impulse at a synapse?",
                    choices: [
                        "Electrical signal crosses directly between neurons",
                        "Neurotransmitters are released and bind to receptors on the next neuron",
                        "Blood carries signals between neurons",
                        "Hormones fire the next neuron"
                    ],
                    correctIndex: 1,
                    explanation: "At a synapse, the electrical signal triggers release of chemical neurotransmitters that diffuse across the synaptic cleft and bind to receptors on the next cell.",
                    analogy: "A synapse is like passing a note in class. The sender (presynaptic neuron) can't reach the receiver directly, so they fold up a note (neurotransmitter) and slide it across the gap (synaptic cleft). The receiver reads the note and decides whether to pass the message on."
                ),
                Question(
                    text: "Which digestive enzyme begins the chemical breakdown of carbohydrates in the mouth?",
                    choices: ["Pepsin", "Lipase", "Salivary amylase", "Trypsin"],
                    correctIndex: 2,
                    explanation: "Salivary amylase in saliva begins hydrolyzing starch into simpler sugars while food is still in the mouth.",
                    analogy: "Salivary amylase is like a head start at a relay race — digestion of carbs begins the moment food hits your mouth. By the time the food reaches your stomach, some of the starch is already broken down. That's why if you chew a cracker long enough, it starts tasting sweet — amylase is converting starch to sugar."
                ),
                Question(
                    text: "The role of bile in digestion is to:",
                    choices: [
                        "Break down proteins chemically",
                        "Emulsify (break apart) fat droplets",
                        "Absorb water from food",
                        "Produce glucose from starch"
                    ],
                    correctIndex: 1,
                    explanation: "Bile, produced by the liver and stored in the gallbladder, emulsifies large fat globules into smaller droplets, increasing surface area for lipase action.",
                    analogy: "Bile is like dish soap for fats. Soap breaks up greasy pan drippings into tiny droplets suspended in water — that's exactly what bile does to fat in your small intestine. The tiny droplets give lipase more surface area to attack, speeding up fat digestion."
                ),
                Question(
                    text: "A person with type A blood has which antigens on their red blood cells?",
                    choices: ["B antigens only", "A and B antigens", "No antigens", "A antigens only"],
                    correctIndex: 3,
                    explanation: "Type A blood has A antigens on red blood cells and anti-B antibodies in the plasma.",
                    analogy: "Blood type antigens are like team logos on jerseys. Type A players wear the A logo. Your immune system only accepts jerseys it recognizes. If type B blood (wrong jersey) enters your body, your immune system (security) attacks it as an intruder. This is why blood type matching matters for transfusions."
                ),
                Question(
                    text: "Which structure in the nephron is primarily responsible for filtering blood under pressure?",
                    choices: ["Loop of Henle", "Glomerulus", "Collecting duct", "Distal tubule"],
                    correctIndex: 1,
                    explanation: "The glomerulus is a ball of capillaries where blood is filtered under pressure into the Bowman's capsule, beginning the urine-forming process.",
                    analogy: "The glomerulus is like a high-pressure coffee filter. Blood is squeezed through the tiny capillary walls (filter paper) at high pressure. Water, salts, and small waste molecules pass through, while blood cells and large proteins stay behind — just like coffee grounds staying in the filter."
                ),
                Question(
                    text: "Vaccination prevents disease by:",
                    choices: [
                        "Killing all bacteria in the body",
                        "Introducing a weakened or inactivated pathogen to stimulate memory cell production",
                        "Replacing damaged cells with healthy ones",
                        "Increasing red blood cell count"
                    ],
                    correctIndex: 1,
                    explanation: "Vaccines expose the immune system to an antigen without causing disease, triggering the production of memory B and T cells for a faster future response.",
                    analogy: "A vaccine is like a fire drill for your immune system. The drill isn't a real fire, but it trains everyone to know the alarm, find the exits, and act fast. When the real pathogen shows up, your immune system has already practiced — it responds so quickly the infection never gets out of control."
                ),
                Question(
                    text: "The process by which the body maintains a stable core temperature is an example of:",
                    choices: ["Positive feedback", "Negative feedback", "Active transport", "Osmosis"],
                    correctIndex: 1,
                    explanation: "Thermoregulation uses negative feedback — sensors detect a temperature change, and the body responds to reverse it (shivering to warm up, sweating to cool down).",
                    analogy: "Thermoregulation is the body's cruise control. Set the speed (98.6°F). Go uphill (you get cold)? The engine revs harder (you shiver). Hit a downgrade (you overheat)? The system eases off and adds cooling (you sweat). The response always pushes back against whatever disrupted the target — classic negative feedback."
                )
            ]
        ),
        Topic(
            name: "Photosynthesis & Respiration",
            icon: "sun.max.fill",
            color: "orange",
            questions: [
                Question(
                    text: "The equation for photosynthesis shows that plants use carbon dioxide and water to produce:",
                    choices: [
                        "Oxygen and ATP",
                        "Glucose and oxygen",
                        "Carbon dioxide and water",
                        "Protein and fat"
                    ],
                    correctIndex: 1,
                    explanation: "Photosynthesis: CO₂ + H₂O → C₆H₁₂O₆ + O₂. Plants produce glucose and release oxygen.",
                    analogy: "Photosynthesis is like a solar-powered kitchen. The plant takes in raw ingredients (CO₂ and water), uses sunlight as the stove, and cooks up glucose (food). Oxygen is released as 'steam' from the cooking process — which is lucky for us, because we breathe it."
                ),
                Question(
                    text: "Photosynthesis takes place in which organelle?",
                    choices: ["Mitochondria", "Ribosome", "Chloroplast", "Nucleus"],
                    correctIndex: 2,
                    explanation: "Chloroplasts contain chlorophyll, which captures light energy to drive photosynthesis.",
                    analogy: "Chloroplasts are like solar panels on a house. They capture sunlight and convert it into usable energy (glucose). The green color comes from chlorophyll, the special material inside that absorbs light — just like the dark coating on a solar panel."
                ),
                Question(
                    text: "Cellular respiration releases energy from:",
                    choices: ["Water", "Oxygen", "Glucose", "Carbon dioxide"],
                    correctIndex: 2,
                    explanation: "Cellular respiration breaks down glucose to release ATP energy: C₆H₁₂O₆ + O₂ → CO₂ + H₂O + ATP.",
                    analogy: "Cellular respiration is like burning logs in a fireplace. The wood (glucose) combines with oxygen from the air, and the fire releases heat energy (ATP) that warms your house. The 'smoke' that's produced is CO₂ and water vapor — waste products."
                ),
                Question(
                    text: "Which gas is released as a waste product of cellular respiration?",
                    choices: ["Oxygen", "Nitrogen", "Carbon dioxide", "Hydrogen"],
                    correctIndex: 2,
                    explanation: "Carbon dioxide is a waste product of cellular respiration and is exhaled by animals.",
                    analogy: "Think of CO₂ as your car's exhaust. When you burn gasoline (glucose) in the engine (mitochondria) to power the car (cell), exhaust fumes (CO₂) come out the tailpipe (you exhale). It's the leftover gas your body can't use anymore."
                ),
                Question(
                    text: "The relationship between photosynthesis and respiration is best described as:",
                    choices: [
                        "They are identical processes",
                        "They are opposite and complementary processes",
                        "They occur only in plants",
                        "They are unrelated"
                    ],
                    correctIndex: 1,
                    explanation: "The products of photosynthesis (glucose, O₂) are the reactants of respiration, and vice versa.",
                    analogy: "Photosynthesis and respiration are like a perfect recycling loop between a bakery and a coffee shop. The bakery (plant) makes bread (glucose) and gives off steam (O₂). The coffee shop (animal) burns the bread for energy and sends back flour and water (CO₂, H₂O) for the bakery to use again."
                ),
                Question(
                    text: "Which pigment absorbs light energy for photosynthesis?",
                    choices: ["Hemoglobin", "Chlorophyll", "Melanin", "Keratin"],
                    correctIndex: 1,
                    explanation: "Chlorophyll is the green pigment in chloroplasts that absorbs light energy, primarily red and blue wavelengths.",
                    analogy: "Chlorophyll is like a solar panel's special coating — it's the specific material that actually catches the light. It absorbs red and blue light but bounces green light back, which is why plants look green to us. It's picky about which 'flavors' of light it eats."
                ),
                Question(
                    text: "Anaerobic respiration (fermentation) occurs when there is a lack of:",
                    choices: ["Glucose", "Water", "Oxygen", "Carbon dioxide"],
                    correctIndex: 2,
                    explanation: "Fermentation is anaerobic (without oxygen) respiration that produces less ATP than aerobic respiration.",
                    analogy: "Fermentation is like your phone switching to low-power mode when the battery is dying. Without oxygen (full charge), your cells switch to a backup energy mode that works but produces way less energy. Your muscles feel this as the burning sensation when you sprint."
                ),
                Question(
                    text: "ATP is best described as:",
                    choices: [
                        "A type of protein",
                        "The energy currency of cells",
                        "A nucleic acid",
                        "A carbohydrate"
                    ],
                    correctIndex: 1,
                    explanation: "ATP (adenosine triphosphate) stores and transfers energy for all cellular processes.",
                    analogy: "ATP is like a rechargeable battery. Cells charge it up (add a phosphate group) using energy from food, then pop off that phosphate to release energy wherever it's needed — moving muscles, building proteins, sending nerve signals. Then it gets recharged and used again."
                ),
                Question(
                    text: "Which factor would NOT increase the rate of photosynthesis?",
                    choices: [
                        "Increasing light intensity",
                        "Increasing CO₂ concentration",
                        "Decreasing water availability",
                        "Optimal temperature"
                    ],
                    correctIndex: 2,
                    explanation: "Water is a reactant in photosynthesis. Decreasing water availability would reduce the rate of photosynthesis.",
                    analogy: "It's like baking cookies. You can speed things up by turning up the oven (light) or adding more flour (CO₂). But if you reduce the eggs (water), you can't make as many cookies no matter what else you do — you're missing a key ingredient."
                ),
                Question(
                    text: "Both plant and animal cells carry out:",
                    choices: [
                        "Photosynthesis only",
                        "Cellular respiration only",
                        "Both photosynthesis and respiration",
                        "Neither process"
                    ],
                    correctIndex: 1,
                    explanation: "All living cells perform cellular respiration. Only plant cells with chloroplasts perform photosynthesis.",
                    analogy: "Every building needs electricity (respiration), but only buildings with solar panels (chloroplasts) can make their own. A house without solar panels still uses electricity — it just has to get it from somewhere else. Plants make energy AND use it; animals only use it."
                ),
                Question(
                    text: "The light-dependent reactions of photosynthesis occur in the:",
                    choices: ["Stroma", "Cytoplasm", "Thylakoid membranes", "Mitochondria"],
                    correctIndex: 2,
                    explanation: "The light-dependent reactions take place in the thylakoid membranes of the chloroplast, where light energy splits water and produces ATP and NADPH.",
                    analogy: "The thylakoid membranes are like solar panel arrays stacked inside the chloroplast. Each panel (thylakoid) captures light and converts it to chemical energy (ATP, NADPH). The stacks of panels (grana) maximize energy capture, just like tilting solar panels toward the sun."
                ),
                Question(
                    text: "The Calvin cycle (light-independent reactions) uses ATP and NADPH to:",
                    choices: [
                        "Split water molecules",
                        "Produce oxygen",
                        "Fix CO₂ into glucose",
                        "Release energy by breaking down glucose"
                    ],
                    correctIndex: 2,
                    explanation: "The Calvin cycle uses ATP and NADPH from the light reactions to convert CO₂ into G3P, which is used to build glucose.",
                    analogy: "If light reactions are like charging a battery, the Calvin cycle is using that battery to do actual work. The battery power (ATP and NADPH) runs the machine that grabs CO₂ from the air and assembles it into sugar — like a powered factory that builds food out of thin air."
                ),
                Question(
                    text: "Which step of cellular respiration produces the most ATP?",
                    choices: ["Glycolysis", "The Krebs cycle", "The electron transport chain", "Fermentation"],
                    correctIndex: 2,
                    explanation: "The electron transport chain (oxidative phosphorylation) produces approximately 32–34 ATP per glucose — far more than glycolysis (2 ATP) or the Krebs cycle (2 ATP).",
                    analogy: "The electron transport chain is like a water wheel powering a mill. Electrons (water) fall down a series of protein steps (the wheel), and each step releases energy used to crank out ATP. Glycolysis and the Krebs cycle are like small hand-pumps by comparison — the ETC is the industrial powerhouse."
                ),
                Question(
                    text: "Where does glycolysis take place in the cell?",
                    choices: ["Mitochondrial matrix", "Chloroplast stroma", "Cytoplasm", "Cell nucleus"],
                    correctIndex: 2,
                    explanation: "Glycolysis occurs in the cytoplasm and splits one glucose molecule into two pyruvate molecules, producing a net of 2 ATP.",
                    analogy: "Glycolysis happens in the open kitchen of the cell — the cytoplasm. It's the first step of breaking down glucose, done right out in the open before anything goes into the specialized factory rooms (mitochondria). It's quick, low-tech, and doesn't need oxygen."
                ),
                Question(
                    text: "Lactic acid fermentation occurs in human muscle cells when:",
                    choices: [
                        "There is too much oxygen",
                        "Oxygen levels are sufficient for aerobic respiration",
                        "Oxygen runs short during intense exercise",
                        "Blood glucose is too low"
                    ],
                    correctIndex: 2,
                    explanation: "When oxygen can't keep up with demand during intense exercise, muscles switch to lactic acid fermentation to regenerate NAD⁺ and keep glycolysis running.",
                    analogy: "Lactic acid fermentation is the cell's emergency generator. When the main power (oxygen-based ATP) can't keep up, the emergency generator kicks on. It produces much less power and leaves behind lactic acid (the burning sensation), but it keeps the lights on just long enough to finish the sprint."
                ),
                Question(
                    text: "Which of the following is a reactant (input) of cellular respiration?",
                    choices: ["Carbon dioxide", "Water", "ATP", "Oxygen"],
                    correctIndex: 3,
                    explanation: "Cellular respiration requires glucose and oxygen as reactants: C₆H₁₂O₆ + 6O₂ → 6CO₂ + 6H₂O + ATP.",
                    analogy: "Oxygen in respiration is like the oxidizer in a rocket engine — without it, nothing burns. You can have all the fuel (glucose) in the world, but without oxygen to react with, the engine (cellular respiration) can't run. Oxygen is what makes the energy reaction possible."
                ),
                Question(
                    text: "What happens to the rate of enzyme-controlled reactions in photosynthesis if temperature rises far above the optimum?",
                    choices: [
                        "Reaction rate continues to increase",
                        "Reaction rate stays constant",
                        "Enzymes are denatured and reaction rate drops",
                        "More ATP is produced"
                    ],
                    correctIndex: 2,
                    explanation: "Excess heat denatures enzymes by altering their 3D shape, destroying the active site and halting the reaction.",
                    analogy: "Overheating an enzyme is like melting a plastic key. At the right temperature it fits the lock perfectly. Heat it too much and the plastic warps — it no longer fits and can't open anything. Enzymes work the same way: the right temperature is perfect, too hot and they're permanently ruined."
                ),
                Question(
                    text: "During the Krebs cycle, what are the primary waste products released?",
                    choices: ["Oxygen and ATP", "Glucose and NADH", "Carbon dioxide and NADH", "Water and glucose"],
                    correctIndex: 2,
                    explanation: "The Krebs cycle releases CO₂ as a waste product and produces NADH and FADH₂ that carry electrons to the electron transport chain.",
                    analogy: "The Krebs cycle is like a composting machine that squeezes every last bit of energy from food scraps. It releases CO₂ (like steam from the compost pile) and loads up energy carriers (NADH, FADH₂) — like filling battery packs from the heat of composting — to power the main generator later."
                ),
                Question(
                    text: "Stomata on plant leaves primarily allow:",
                    choices: [
                        "Water to enter the leaf",
                        "Sunlight to reach the chloroplasts",
                        "CO₂ to enter and O₂ to exit during photosynthesis",
                        "Glucose to be released from the leaf"
                    ],
                    correctIndex: 2,
                    explanation: "Stomata are pores on the leaf surface that open to allow CO₂ in (needed for photosynthesis) and O₂ out, while also controlling water loss.",
                    analogy: "Stomata are the breathing holes of a leaf — like tiny nostrils. They open up to inhale CO₂ and exhale O₂ during photosynthesis. But just like breathing in cold dry air can dehydrate you, open stomata also let water vapor escape, which is why plants close them during drought to conserve water."
                ),
                Question(
                    text: "NADH and FADH₂ produced by the Krebs cycle are important because they:",
                    choices: [
                        "Directly produce glucose",
                        "Carry high-energy electrons to the electron transport chain",
                        "Break down pyruvate",
                        "Split water molecules during photosynthesis"
                    ],
                    correctIndex: 1,
                    explanation: "NADH and FADH₂ are electron carriers that deliver high-energy electrons to the electron transport chain, where they drive ATP synthesis via oxidative phosphorylation.",
                    analogy: "NADH and FADH₂ are like charged-up delivery trucks. The Krebs cycle loads them up with high-energy electrons (cargo). They drive to the electron transport chain (the factory) and unload. The factory uses that energy to run the conveyor belt that stamps out ATP. Without the delivery trucks, the factory has nothing to run on."
                )
            ]
        ),
        Topic(
            name: "Reproduction & Development",
            icon: "arrow.triangle.branch",
            color: "pink",
            questions: [
                Question(
                    text: "Sexual reproduction results in offspring that are:",
                    choices: [
                        "Genetically identical to one parent",
                        "Genetically identical to both parents",
                        "Genetically unique",
                        "Clones"
                    ],
                    correctIndex: 2,
                    explanation: "Sexual reproduction combines genetic material from two parents, producing genetically unique offspring.",
                    analogy: "Sexual reproduction is like shuffling two different decks of cards together and dealing a new hand. Each kid gets a random mix of cards from mom and dad, which is why siblings can look so different — they got dealt different hands from the same two decks."
                ),
                Question(
                    text: "Asexual reproduction requires:",
                    choices: ["Two parents", "One parent", "Fertilization", "Meiosis"],
                    correctIndex: 1,
                    explanation: "Asexual reproduction involves only one parent and produces genetically identical offspring.",
                    analogy: "Asexual reproduction is like hitting 'copy-paste' on a document. One parent makes an exact duplicate of itself — no partner needed. It's fast and efficient, but every copy is identical. If one has a weakness, they all do."
                ),
                Question(
                    text: "Human gametes (sperm and egg) contain how many chromosomes?",
                    choices: ["46", "23", "12", "92"],
                    correctIndex: 1,
                    explanation: "Human gametes are haploid with 23 chromosomes. When sperm and egg unite, the zygote has 46 chromosomes.",
                    analogy: "Think of chromosomes like volumes of an encyclopedia set. A normal cell has the full 46-volume set. But sperm and egg each carry only 23 volumes — half the set. When they combine at fertilization, the baby gets the complete 46-volume library."
                ),
                Question(
                    text: "The joining of sperm and egg is called:",
                    choices: ["Mitosis", "Meiosis", "Fertilization", "Budding"],
                    correctIndex: 2,
                    explanation: "Fertilization is the fusion of sperm and egg cells to form a zygote with a complete set of chromosomes.",
                    analogy: "Fertilization is like two puzzle halves clicking together to form a complete picture. The sperm brings half the pieces and the egg brings the other half. Once they snap together, you have a complete puzzle (zygote) with all the instructions to build a new person."
                ),
                Question(
                    text: "Cell differentiation allows a single fertilized egg to develop into:",
                    choices: [
                        "Only one type of cell",
                        "Many different specialized cell types",
                        "A smaller organism",
                        "An exact copy of one parent"
                    ],
                    correctIndex: 1,
                    explanation: "Differentiation is the process by which cells become specialized in structure and function during development.",
                    analogy: "Differentiation is like students in the same freshman class choosing different majors. They all started with the same potential (same DNA), but some became engineers (muscle cells), some became writers (nerve cells), and some became doctors (immune cells). Same starting point, different specializations."
                ),
                Question(
                    text: "Which is an example of asexual reproduction?",
                    choices: [
                        "Pollination in flowers",
                        "Budding in yeast",
                        "Mating in birds",
                        "Spawning in fish"
                    ],
                    correctIndex: 1,
                    explanation: "Budding is a form of asexual reproduction where a new organism grows from a bud on the parent organism.",
                    analogy: "Budding is like a potato growing a new sprout. A little bump forms on the parent, grows bigger, and eventually breaks off as a mini-me clone. No partner involved — just the original organism making a smaller copy of itself that detaches and lives independently."
                ),
                Question(
                    text: "The placenta functions to:",
                    choices: [
                        "Protect the fetus from all infections",
                        "Exchange nutrients, oxygen, and waste between mother and fetus",
                        "Produce sperm cells",
                        "Store the fetus's food"
                    ],
                    correctIndex: 1,
                    explanation: "The placenta allows exchange of materials between maternal and fetal blood without direct mixing.",
                    analogy: "The placenta is like a trading post between two countries (mom and baby). Goods (oxygen, nutrients) pass from mom's side to baby's side, and waste passes back — but the two blood supplies never actually mix. It's a carefully controlled exchange zone."
                ),
                Question(
                    text: "A zygote is formed when:",
                    choices: [
                        "A cell undergoes mitosis",
                        "A sperm fertilizes an egg",
                        "An organism buds",
                        "DNA replicates"
                    ],
                    correctIndex: 1,
                    explanation: "A zygote is the diploid cell formed by the union of two haploid gametes during fertilization.",
                    analogy: "A zygote is like the first draft of a brand-new book. When sperm and egg merge, they create this single cell that contains the complete outline for an entire human being. Every cell in your body — all 37 trillion — came from that one original zygote."
                ),
                Question(
                    text: "Which is an advantage of sexual reproduction over asexual reproduction?",
                    choices: [
                        "It is faster",
                        "It requires less energy",
                        "It produces genetic variation",
                        "It needs only one parent"
                    ],
                    correctIndex: 2,
                    explanation: "Genetic variation from sexual reproduction increases a species' ability to adapt to changing environments.",
                    analogy: "Sexual reproduction is like a team with players who have different skills — some are fast, some are strong, some are smart. If the game changes, someone on the team can adapt. Asexual reproduction is like a team of clones — great at one thing, but if the game changes, they all fail together."
                ),
                Question(
                    text: "During embryonic development, the correct sequence is:",
                    choices: [
                        "Zygote → embryo → fetus",
                        "Fetus → embryo → zygote",
                        "Embryo → zygote → fetus",
                        "Fetus → zygote → embryo"
                    ],
                    correctIndex: 0,
                    explanation: "Development proceeds from zygote (fertilized egg) to embryo (weeks 2-8) to fetus (week 9 to birth).",
                    analogy: "Think of it like building a house: the zygote is the foundation being poured, the embryo is the framing and rough construction (basic structures forming), and the fetus is the finishing phase — adding paint, fixtures, and details until it's move-in ready (birth)."
                ),
                Question(
                    text: "Crossing over during meiosis is important because it:",
                    choices: [
                        "Allows the cell to replicate faster",
                        "Creates new combinations of alleles, increasing genetic variation",
                        "Prevents mutations from occurring",
                        "Ensures chromosomes separate evenly"
                    ],
                    correctIndex: 1,
                    explanation: "During prophase I of meiosis, homologous chromosomes exchange segments (crossing over), creating new allele combinations that increase genetic diversity.",
                    analogy: "Crossing over is like shuffling two decks of cards by swapping whole sections — taking the first half of deck A and trading it with the first half of deck B. You end up with two new mixed decks neither parent started with. This is why children aren't just 50/50 copies of each parent."
                ),
                Question(
                    text: "Identical twins are produced when:",
                    choices: [
                        "Two eggs are fertilized by two different sperm",
                        "One fertilized egg splits into two embryos",
                        "An unfertilized egg divides spontaneously",
                        "Two sperm fertilize the same egg"
                    ],
                    correctIndex: 1,
                    explanation: "Identical (monozygotic) twins result from one zygote splitting early in development, producing two genetically identical embryos.",
                    analogy: "Identical twins are like accidentally printing two copies from the same original file. One zygote gets duplicated early — both copies have the exact same 'source code.' Fraternal twins are like printing from two different files at the same time — similar but not identical."
                ),
                Question(
                    text: "External fertilization is most common in:",
                    choices: [
                        "Mammals",
                        "Reptiles",
                        "Most fish and amphibians",
                        "Birds"
                    ],
                    correctIndex: 2,
                    explanation: "Most fish and amphibians release eggs and sperm into water where fertilization occurs externally, requiring a moist aquatic environment.",
                    analogy: "External fertilization is like a BYOB party where people bring their own ingredients and mix them in a shared bowl. Fish release eggs and sperm into the water (the shared bowl), and fertilization happens by chance. The water is the meeting place — without it, the ingredients never combine."
                ),
                Question(
                    text: "Stem cells are valuable in medicine because they:",
                    choices: [
                        "Can divide uncontrollably like cancer cells",
                        "Are already fully specialized and ready to use",
                        "Can differentiate into many different cell types",
                        "Only exist in embryos"
                    ],
                    correctIndex: 2,
                    explanation: "Stem cells are undifferentiated cells that can self-renew and differentiate into specialized cell types, making them useful for regenerative medicine.",
                    analogy: "Stem cells are like blank LEGO bricks that haven't been assembled yet. Given the right signals, they can become any piece you need — a wheel, a window, a door. If you need replacement heart cells, stem cells can be guided to become exactly that, which is why scientists are excited about their medical potential."
                ),
                Question(
                    text: "What is the main advantage of internal fertilization?",
                    choices: [
                        "It produces more offspring at once",
                        "It requires less energy from parents",
                        "It protects the egg and embryo from environmental dangers",
                        "It allows eggs to develop without any parental care"
                    ],
                    correctIndex: 2,
                    explanation: "Internal fertilization protects eggs and embryos from predation and environmental hazards, increasing survival rates even with fewer offspring produced.",
                    analogy: "Internal fertilization is like building inside a factory vs. outdoors. Outdoor manufacturing (external fertilization) is cheap and high-volume, but weather and thieves destroy much of the product. Indoor manufacturing (internal fertilization) is expensive and low-volume, but almost every product that starts gets finished safely."
                ),
                Question(
                    text: "Metamorphosis in insects is an example of:",
                    choices: [
                        "Asexual reproduction",
                        "A dramatic change in body form during development",
                        "Genetic mutation",
                        "Cell differentiation stopping"
                    ],
                    correctIndex: 1,
                    explanation: "Metamorphosis is a dramatic developmental transformation, such as a caterpillar changing into a butterfly, driven by hormones and gene expression changes.",
                    analogy: "Metamorphosis is like a software update so complete it changes the entire user interface. The caterpillar and butterfly have the same genetic code — it's like the same phone getting a totally different OS. The hardware (DNA) didn't change; the programming (gene expression) just runs completely different code."
                ),
                Question(
                    text: "The correct order of phases in mitosis is:",
                    choices: [
                        "Prophase → Anaphase → Metaphase → Telophase",
                        "Metaphase → Prophase → Anaphase → Telophase",
                        "Prophase → Metaphase → Anaphase → Telophase",
                        "Anaphase → Metaphase → Prophase → Telophase"
                    ],
                    correctIndex: 2,
                    explanation: "Mitosis follows the sequence PMAT: Prophase (chromosomes condense), Metaphase (lineup), Anaphase (separation), Telophase (two nuclei form).",
                    analogy: "PMAT is like a well-organized team relay: Prophase is the runners warming up and getting their batons (chromosomes condense). Metaphase is everyone lining up at the start line. Anaphase is running hard to opposite ends. Telophase is crossing the finish line and the team splitting into two."
                ),
                Question(
                    text: "A clone is an organism that is:",
                    choices: [
                        "Produced by fertilization of two gametes",
                        "Genetically identical to its parent",
                        "Always larger than its parent",
                        "A product of sexual reproduction"
                    ],
                    correctIndex: 1,
                    explanation: "A clone is a genetically identical copy of an organism, produced by asexual reproduction or deliberate laboratory techniques.",
                    analogy: "A clone is like a xerox copy of a document. The copy has exactly the same text as the original — same font, same words, same layout. Dolly the sheep was the world's most famous biological photocopy — genetically identical to the ewe whose cell was used to make her."
                ),
                Question(
                    text: "Which hormone triggers the start of puberty?",
                    choices: ["Insulin", "Adrenaline", "Sex hormones (testosterone/estrogen)", "Oxytocin"],
                    correctIndex: 2,
                    explanation: "The pituitary gland signals the gonads to produce sex hormones (testosterone in males, estrogen in females), which drive the physical changes of puberty.",
                    analogy: "Sex hormones during puberty are like a renovation crew that completely remodels a building. The pituitary sends the order, and testosterone or estrogen are the construction crews that show up and start making major changes — new floors, taller ceilings, different layout. The same blueprint (DNA) just gets executed in a whole new way."
                ),
                Question(
                    text: "During meiosis I, homologous chromosomes separate. During meiosis II:",
                    choices: [
                        "Homologous chromosomes pair up again",
                        "DNA is replicated a second time",
                        "Sister chromatids separate, producing four haploid cells",
                        "The cell returns to being diploid"
                    ],
                    correctIndex: 2,
                    explanation: "Meiosis II separates sister chromatids (like mitosis), producing four genetically unique haploid cells from the two haploid cells after meiosis I.",
                    analogy: "Meiosis is a two-round playoff. Round one (meiosis I) splits the home team from the away team — two groups. Round two (meiosis II) splits each group in half again — four players total. Each player is unique because of the shuffling that happened during round one. The final four are the gametes."
                )
            ]
        ),
        Topic(
            name: "Visual Questions",
            icon: "eye.fill",
            color: "indigo",
            questions: [

                // MARK: Food Web questions
                Question(
                    text: "Based on the food web shown, which organism is the producer?",
                    choices: ["Hawk", "Fox", "Grass", "Rabbit"],
                    correctIndex: 2,
                    explanation: "Grass is the producer — it converts sunlight into food through photosynthesis. All other organisms shown are consumers that depend on producers for energy.",
                    analogy: "The producer in a food web is like the bakery that makes bread from scratch. Everyone else in the chain (rabbit, fox, hawk) is just buying and reselling the bread — none of them actually make food from the sun.",
                    diagramType: .foodWeb
                ),
                Question(
                    text: "According to the food web, which organisms are primary consumers (herbivores)?",
                    choices: ["Fox and Snake", "Hawk only", "Rabbit and Mouse", "Fox and Hawk"],
                    correctIndex: 2,
                    explanation: "Primary consumers eat producers directly. In this food web, Rabbit and Mouse both feed directly on Grass, making them primary consumers (herbivores).",
                    analogy: "Primary consumers are the first link in the food chain after plants — like the first person to buy directly from the farm. Rabbits and mice shop at the 'grass farm' directly, while foxes and hawks buy secondhand from the rabbits and mice.",
                    diagramType: .foodWeb
                ),
                Question(
                    text: "Based on the food web, if the fox population suddenly decreased, which population would most likely increase?",
                    choices: ["Hawk", "Grass", "Snake", "Rabbit"],
                    correctIndex: 3,
                    explanation: "Foxes prey on rabbits. If foxes decrease, rabbits have fewer predators and their population would likely increase — a classic predator-prey relationship.",
                    analogy: "This is like removing the school principal — with less enforcement, students (rabbits) start doing whatever they want and their numbers or behavior expands. Remove a predator and its prey population bounces back.",
                    diagramType: .foodWeb
                ),
                Question(
                    text: "In the food web shown, the hawk occupies which trophic level?",
                    choices: ["First (producer)", "Second (primary consumer)", "Third (secondary consumer)", "Fourth (tertiary consumer)"],
                    correctIndex: 3,
                    explanation: "The hawk sits at the top of this food web, eating foxes and snakes which already ate primary consumers — placing the hawk at the fourth trophic level (tertiary consumer).",
                    analogy: "Trophic levels are like the floors of a food skyscraper. Grass is the ground floor, rabbits are on the 2nd, foxes on the 3rd, and the hawk penthouse is on the 4th floor. The higher you go, the less energy is available.",
                    diagramType: .foodWeb
                ),

                // MARK: Punnett Square questions
                Question(
                    text: "The Punnett square shows a cross between two heterozygous tall plants (Tt × Tt). What percentage of offspring are expected to show the tall phenotype? (T is dominant)",
                    choices: ["25%", "50%", "75%", "100%"],
                    correctIndex: 2,
                    explanation: "The cross Tt × Tt produces TT : Tt : Tt : tt (1:2:1 ratio). Three of the four cells (TT and both Tt) show the dominant tall phenotype, giving 75%.",
                    analogy: "Flip two coins and you need at least one heads (T) to be tall. You can get HH, HT, TH, or TT. Three of those four outcomes have at least one heads — 75% chance. Only tails-tails (tt) gives you the recessive short plant.",
                    diagramType: .punnettSquare
                ),
                Question(
                    text: "In this Tt × Tt Punnett square, what fraction of offspring are expected to be homozygous dominant (TT)?",
                    choices: ["1/4 (25%)", "2/4 (50%)", "3/4 (75%)", "4/4 (100%)"],
                    correctIndex: 0,
                    explanation: "Only one of the four boxes in the Punnett square produces TT — the top-left cell where both parent T alleles combine. That's 1 out of 4, or 25%.",
                    analogy: "TT is like rolling double sixes — it only happens when both parents pass on their dominant allele at the same time. In a Tt × Tt cross, that's just 1 out of 4 chances, like getting two sixes when rolling one die per parent.",
                    diagramType: .punnettSquare
                ),
                Question(
                    text: "Looking at the Punnett square for Tt × Tt, how many genotypically distinct types of offspring are possible?",
                    choices: ["1 (TT only)", "2 (TT and Tt)", "3 (TT, Tt, and tt)", "4 (all different)"],
                    correctIndex: 2,
                    explanation: "The cross produces three distinct genotypes: TT (homozygous dominant), Tt (heterozygous), and tt (homozygous recessive) — in a 1:2:1 ratio.",
                    analogy: "Think of it like mixing two color cans. You can get pure red (TT), pure blue (tt), or a mix (Tt) — three different results from combining two colors two at a time. Even though Tt appears twice in the square, it's still just one genotype.",
                    diagramType: .punnettSquare
                ),
                Question(
                    text: "A student sets up a Tt × Tt cross and gets 80 offspring. Approximately how many would be expected to show the recessive phenotype (short, tt)?",
                    choices: ["10", "20", "40", "60"],
                    correctIndex: 1,
                    explanation: "The Tt × Tt cross produces 25% tt offspring. 25% of 80 = 20 plants expected to show the recessive (short) phenotype.",
                    analogy: "If you flip two fair coins 80 times, you'd expect to get tails-tails about 25% of the time — that's roughly 20 times. In genetics, the Punnett square gives you the same probability: 1 in 4 chance of getting the double-recessive tt.",
                    diagramType: .punnettSquare
                ),

                // MARK: Cladogram questions
                Question(
                    text: "Based on the cladogram, which two organisms share the most recent common ancestor?",
                    choices: ["Fish and Frog", "Lizard and Fish", "Cat and Human", "Frog and Lizard"],
                    correctIndex: 2,
                    explanation: "Cat and Human branch off from ancestor node D — the rightmost (most recent) branching point. The more recent the shared ancestor, the more closely related the organisms.",
                    analogy: "A cladogram is like a family tree. Cat and Human share a grandparent (node D), while Fish and Human only share a great-great-grandparent (node A). The closer the shared ancestor on the tree, the more recently they diverged.",
                    diagramType: .cladogram
                ),
                Question(
                    text: "According to the cladogram, which organism is LEAST closely related to humans?",
                    choices: ["Cat", "Lizard", "Frog", "Fish"],
                    correctIndex: 3,
                    explanation: "Fish branches off from the most ancient common ancestor (node A), meaning it diverged from the human lineage earliest and shares the fewest derived traits with humans.",
                    analogy: "On a cladogram, the organism that branches off at the base of the tree is like the most distant cousin at a family reunion — they share the same original great-great-great-grandparent as everyone else, but diverged so long ago they barely resemble the rest of the family.",
                    diagramType: .cladogram
                ),
                Question(
                    text: "The cladogram shows that lizards, cats, and humans share ancestor C but fish and frogs do not. This means lizards, cats, and humans all share a characteristic that fish and frogs lack. Which trait is most likely?",
                    choices: ["A backbone (vertebral column)", "Amniotic egg (reproduction on land)", "Four limbs", "Warm-blooded metabolism"],
                    correctIndex: 1,
                    explanation: "Lizards, cats, and humans are amniotes — they have amniotic eggs or equivalent structures allowing reproduction away from water. Fish and frogs (amphibians) must return to water to reproduce.",
                    analogy: "Each branching point on a cladogram represents a new evolutionary 'upgrade.' The amniotic egg was a revolution — like inventing a self-contained life-support pod for embryos. Animals that developed it could finally move completely away from water, while fish and frogs stayed dependent on it.",
                    diagramType: .cladogram
                ),

                // MARK: Mitosis Metaphase questions
                Question(
                    text: "The diagram shows a cell in which phase of mitosis?",
                    choices: ["Prophase", "Metaphase", "Anaphase", "Telophase"],
                    correctIndex: 1,
                    explanation: "The diagram shows chromosomes aligned along the cell's equatorial plate (metaphase plate) with spindle fibers attached — the defining feature of metaphase.",
                    analogy: "Metaphase is the 'line-up' phase. Before anyone runs to the ends (anaphase), all the chromosomes stand in a perfectly straight line at center court. The spindle fibers are the referees holding each player in place until the starting whistle blows.",
                    diagramType: .mitosisMetaphase
                ),
                Question(
                    text: "In the cell diagram shown, which structures are pulling the chromosomes toward the equatorial plate?",
                    choices: ["Ribosomes", "Cell membrane", "Spindle fibers", "Nuclear envelope"],
                    correctIndex: 2,
                    explanation: "Spindle fibers (made of microtubules) extend from the cell's poles and attach to the centromeres of chromosomes, aligning them at the metaphase plate.",
                    analogy: "Spindle fibers are like ropes tied to opposite walls of a room, with both ropes attached to the same box. The equal pull from both sides keeps the box perfectly centered in the middle. During metaphase, spindle fibers do the same — equal tension from both poles centers each chromosome.",
                    diagramType: .mitosisMetaphase
                ),
                Question(
                    text: "After the phase shown in the diagram, what is the immediate next event in mitosis?",
                    choices: [
                        "Chromosomes condense and become visible",
                        "The nuclear envelope reforms around each set of chromosomes",
                        "Sister chromatids separate and move to opposite poles",
                        "Cytokinesis splits the cell into two"
                    ],
                    correctIndex: 2,
                    explanation: "After metaphase (shown), the cell enters anaphase, where sister chromatids are pulled apart by spindle fibers and move to opposite poles of the cell.",
                    analogy: "After lining up at the metaphase plate (like players at the starting line), the spindle fibers snap — like a starting gun firing — and each sister chromatid sprints to opposite ends of the cell. Metaphase is the lineup; anaphase is the race.",
                    diagramType: .mitosisMetaphase
                ),

                // MARK: Population Graph questions
                Question(
                    text: "Based on the population growth graph, what does the letter K represent?",
                    choices: [
                        "The initial population size",
                        "The carrying capacity of the environment",
                        "The point of fastest population growth",
                        "The extinction threshold"
                    ],
                    correctIndex: 1,
                    explanation: "K is the carrying capacity — the maximum population size an environment can sustain given its available resources (food, water, shelter).",
                    analogy: "K is the elevator's weight limit. You can keep adding people, but once you hit the limit, the alarm goes off and no more can fit — the population can't grow past what the environment can hold. That's the carrying capacity.",
                    diagramType: .populationGraph
                ),
                Question(
                    text: "At which point on the S-shaped population graph is the population growing most rapidly?",
                    choices: [
                        "At the very beginning when population is small",
                        "At the midpoint of the S-curve (inflection point)",
                        "Just below the carrying capacity (K)",
                        "Growth rate is constant throughout"
                    ],
                    correctIndex: 1,
                    explanation: "The population grows most rapidly at the inflection point — the midpoint of the S-curve — where there are enough individuals to reproduce quickly but resources are still relatively abundant.",
                    analogy: "Population growth is fastest at the midpoint of the S-curve, like a car accelerating on a highway. At the start you're going slow (few individuals), at the end you're stuck in traffic (near K). In the middle — plenty of road, plenty of engine power — you hit peak speed.",
                    diagramType: .populationGraph
                ),
                Question(
                    text: "The early phase of the S-curve in the graph resembles a J-shape. This rapid early growth occurs because:",
                    choices: [
                        "Predators are actively hunting the population",
                        "Resources are essentially unlimited and birth rate far exceeds death rate",
                        "The population has reached its carrying capacity",
                        "The population is experiencing genetic drift"
                    ],
                    correctIndex: 1,
                    explanation: "In the early exponential phase, resources are plentiful relative to population size, so birth rates far exceed death rates and the population grows at its maximum rate.",
                    analogy: "Early exponential growth is like compound interest in a new bank account with unlimited deposits. Each person reproduces and the offspring reproduce — doubling and doubling. There are no resource limits slowing things down yet, so the curve just keeps climbing steeply.",
                    diagramType: .populationGraph
                )
            ]
        )
    ]
}
