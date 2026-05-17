import Foundation

struct PowerWord: Identifiable {
    let id = UUID()
    let term: String
    let definition: String
    let icon: String
}

struct FlashcardData {
    static let powerWords: [PowerWord] = [
        PowerWord(term: "Homeostasis", definition: "The maintenance of a stable internal environment in an organism despite changes in external conditions.", icon: "arrow.triangle.2.circlepath"),
        PowerWord(term: "Mitochondria", definition: "The organelle that produces ATP through cellular respiration — the powerhouse of the cell.", icon: "bolt.fill"),
        PowerWord(term: "Photosynthesis", definition: "The process by which plants convert CO₂ and H₂O into glucose and O₂ using sunlight.", icon: "sun.max.fill"),
        PowerWord(term: "DNA", definition: "Deoxyribonucleic acid — the double-helix molecule that carries an organism's genetic instructions.", icon: "DNA"),
        PowerWord(term: "Mitosis", definition: "Cell division that produces two identical daughter cells for growth and repair.", icon: "circle.grid.2x2"),
        PowerWord(term: "Meiosis", definition: "Cell division that produces four haploid gametes (sex cells) with half the chromosomes.", icon: "circle.grid.2x1"),
        PowerWord(term: "Natural Selection", definition: "Organisms with favorable traits survive and reproduce more, driving evolution over generations.", icon: "leaf.arrow.triangle.circlepath"),
        PowerWord(term: "Enzyme", definition: "A protein that speeds up (catalyzes) chemical reactions without being consumed.", icon: "gearshape.2"),
        PowerWord(term: "Osmosis", definition: "The diffusion of water across a selectively permeable membrane from high to low water concentration.", icon: "drop.fill"),
        PowerWord(term: "Mutation", definition: "A change in the DNA base sequence that may alter the protein produced and affect the organism.", icon: "wand.and.stars"),
        PowerWord(term: "Antibody", definition: "A protein produced by white blood cells that targets and neutralizes specific foreign antigens.", icon: "shield.fill"),
        PowerWord(term: "Ecosystem", definition: "All the living (biotic) and nonliving (abiotic) factors interacting in a given area.", icon: "globe.americas"),
        PowerWord(term: "Gene", definition: "A segment of DNA on a chromosome that codes for a specific protein or trait.", icon: "point.3.filled.connected.trianglepath.dotted"),
        PowerWord(term: "Chloroplast", definition: "The organelle in plant cells that contains chlorophyll and carries out photosynthesis.", icon: "leaf.fill"),
        PowerWord(term: "ATP", definition: "Adenosine triphosphate — the molecule that stores and transfers energy for all cell processes.", icon: "battery.100.bolt"),
        PowerWord(term: "Carrying Capacity", definition: "The maximum population size an environment can sustain indefinitely with available resources.", icon: "chart.line.uptrend.xyaxis"),
        PowerWord(term: "Genotype", definition: "The genetic makeup of an organism (e.g., Bb) — the combination of alleles it carries.", icon: "textformat.abc"),
        PowerWord(term: "Phenotype", definition: "The observable physical traits of an organism (e.g., brown eyes) resulting from its genotype.", icon: "eye.fill"),
        PowerWord(term: "Ribosome", definition: "The organelle that reads mRNA and assembles amino acids into proteins (protein synthesis).", icon: "circle.hexagongrid"),
        PowerWord(term: "Stimulus", definition: "Any change in the environment that causes an organism to react or respond.", icon: "exclamationmark.triangle"),
    ]
}
