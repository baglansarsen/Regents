import SwiftUI

// MARK: - Animal Cell

struct AnimalCellDiagram: View {
    var body: some View {
        Canvas { context, size in
            let w = size.width
            let h = size.height
            let cx = w * 0.5
            let cy = h * 0.48

            // Cell membrane
            let cellRect = CGRect(x: w * 0.08, y: h * 0.08, width: w * 0.84, height: h * 0.78)
            let cellPath = Path(ellipseIn: cellRect)
            context.stroke(cellPath, with: .color(.blue.opacity(0.6)), lineWidth: 3)
            context.fill(cellPath, with: .color(.blue.opacity(0.04)))

            // Cytoplasm dots
            for i in 0..<20 {
                let angle = Double(i) * 0.31 + 0.5
                let r = Double.random(in: 0.15...0.35)
                let dx = cx + cos(angle) * w * r
                let dy = cy + sin(angle) * h * r
                let dot = Path(ellipseIn: CGRect(x: dx, y: dy, width: 3, height: 3))
                context.fill(dot, with: .color(.gray.opacity(0.15)))
            }

            // Nucleus
            let nucRect = CGRect(x: cx - w * 0.14, y: cy - h * 0.12, width: w * 0.28, height: h * 0.22)
            let nucPath = Path(ellipseIn: nucRect)
            context.fill(nucPath, with: .color(.purple.opacity(0.12)))
            context.stroke(nucPath, with: .color(.purple.opacity(0.5)), lineWidth: 2)
            // Nucleolus
            let nolRect = CGRect(x: cx - w * 0.04, y: cy - h * 0.03, width: w * 0.08, height: h * 0.06)
            context.fill(Path(ellipseIn: nolRect), with: .color(.purple.opacity(0.25)))

            // Mitochondria
            drawMitochondrion(context: context, x: w * 0.73, y: h * 0.30, w: w * 0.10, h: h * 0.06)
            drawMitochondrion(context: context, x: w * 0.68, y: h * 0.42, w: w * 0.08, h: h * 0.05)

            // Ribosomes
            for (rx, ry) in [(0.24, 0.58), (0.28, 0.64), (0.32, 0.60), (0.26, 0.54), (0.34, 0.66)] {
                let dot = Path(ellipseIn: CGRect(x: w * rx, y: h * ry, width: 5, height: 5))
                context.fill(dot, with: .color(.brown.opacity(0.5)))
            }

            // Lysosome
            let lysRect = CGRect(x: w * 0.20, y: h * 0.30, width: w * 0.09, height: h * 0.07)
            context.fill(Path(ellipseIn: lysRect), with: .color(.orange.opacity(0.2)))
            context.stroke(Path(ellipseIn: lysRect), with: .color(.orange.opacity(0.5)), lineWidth: 1.5)

            // Golgi body
            for i in 0..<4 {
                let gy = h * 0.60 + Double(i) * h * 0.025
                let gw = w * (0.12 - Double(i) * 0.015)
                let gx = w * 0.69
                var path = Path()
                path.move(to: CGPoint(x: gx, y: gy))
                path.addQuadCurve(to: CGPoint(x: gx + gw, y: gy), control: CGPoint(x: gx + gw * 0.5, y: gy - h * 0.015))
                context.stroke(path, with: .color(.green.opacity(0.5)), lineWidth: 2)
            }

            // ER lines near nucleus
            for i in 0..<3 {
                let ey = cy + h * 0.12 + Double(i) * h * 0.025
                var path = Path()
                path.move(to: CGPoint(x: cx - w * 0.12, y: ey))
                path.addQuadCurve(to: CGPoint(x: cx + w * 0.12, y: ey), control: CGPoint(x: cx, y: ey - h * 0.01))
                context.stroke(path, with: .color(.indigo.opacity(0.25)), lineWidth: 1.5)
            }
        }
        .aspectRatio(1.3, contentMode: .fit)
    }

    private func drawMitochondrion(context: GraphicsContext, x: Double, y: Double, w: Double, h: Double) {
        let rect = CGRect(x: x, y: y, width: w, height: h)
        context.fill(Path(ellipseIn: rect), with: .color(.red.opacity(0.12)))
        context.stroke(Path(ellipseIn: rect), with: .color(.red.opacity(0.4)), lineWidth: 1.5)
        // Inner folds
        for i in 1..<4 {
            let fx = x + Double(i) * w * 0.22
            var fold = Path()
            fold.move(to: CGPoint(x: fx, y: y + h * 0.2))
            fold.addLine(to: CGPoint(x: fx, y: y + h * 0.8))
            context.stroke(fold, with: .color(.red.opacity(0.2)), lineWidth: 1)
        }
    }
}

// MARK: - Energy Pyramid

struct EnergyPyramidDiagram: View {
    var body: some View {
        Canvas { context, size in
            let w = size.width
            let h = size.height
            let levels = 4
            let colors: [Color] = [.green, .yellow, .orange, .red]
            let levelNames = ["Producers", "Primary\nConsumers", "Secondary\nConsumers", "Tertiary\nConsumers"]

            for i in 0..<levels {
                let frac = Double(i) / Double(levels)
                let nextFrac = Double(i + 1) / Double(levels)
                let topInset = w * 0.12 * nextFrac
                let botInset = w * 0.12 * frac
                let yTop = h * (0.12 + frac * 0.76)
                let yBot = h * (0.12 + nextFrac * 0.76)

                let leftTop = w * 0.5 - (w * 0.42 - topInset)
                let rightTop = w * 0.5 + (w * 0.42 - topInset)
                let leftBot = w * 0.5 - (w * 0.42 - botInset)
                let rightBot = w * 0.5 + (w * 0.42 - botInset)

                var path = Path()
                path.move(to: CGPoint(x: leftBot, y: yTop))
                path.addLine(to: CGPoint(x: rightBot, y: yTop))
                path.addLine(to: CGPoint(x: rightTop, y: yBot))
                path.addLine(to: CGPoint(x: leftTop, y: yBot))
                path.closeSubpath()

                let levelIndex = levels - 1 - i
                context.fill(path, with: .color(colors[levelIndex].opacity(0.2)))
                context.stroke(path, with: .color(colors[levelIndex].opacity(0.6)), lineWidth: 1.5)

                let midY = (yTop + yBot) / 2
                context.draw(
                    Text(levelNames[levelIndex]).font(.caption2).foregroundColor(colors[levelIndex]),
                    at: CGPoint(x: w * 0.5, y: midY)
                )
            }

            // Energy arrow
            var arrow = Path()
            arrow.move(to: CGPoint(x: w * 0.06, y: h * 0.85))
            arrow.addLine(to: CGPoint(x: w * 0.06, y: h * 0.15))
            arrow.addLine(to: CGPoint(x: w * 0.03, y: h * 0.20))
            arrow.move(to: CGPoint(x: w * 0.06, y: h * 0.15))
            arrow.addLine(to: CGPoint(x: w * 0.09, y: h * 0.20))
            context.stroke(arrow, with: .color(.gray.opacity(0.5)), lineWidth: 1.5)
            context.draw(
                Text("Energy").font(.caption2).foregroundColor(.gray),
                at: CGPoint(x: w * 0.06, y: h * 0.93)
            )
        }
        .aspectRatio(1.2, contentMode: .fit)
    }
}

// MARK: - Feedback Loop

struct FeedbackLoopDiagram: View {
    var body: some View {
        Canvas { context, size in
            let w = size.width
            let h = size.height

            let boxes: [(String, Double, Double)] = [
                ("Stimulus", 0.50, 0.10),
                ("Receptor", 0.85, 0.35),
                ("Control Center", 0.85, 0.65),
                ("Effector", 0.50, 0.85),
                ("Response", 0.15, 0.55),
            ]

            let boxW = w * 0.22
            let boxH = h * 0.12

            // Arrows between boxes
            let arrowPairs: [(Int, Int)] = [(0, 1), (1, 2), (2, 3), (3, 4), (4, 0)]
            for (from, to) in arrowPairs {
                let (_, fx, fy) = boxes[from]
                let (_, tx, ty) = boxes[to]
                drawArrow(context: context,
                          from: CGPoint(x: w * fx, y: h * fy),
                          to: CGPoint(x: w * tx, y: h * ty),
                          boxW: boxW, boxH: boxH)
            }

            // Draw boxes
            for (label, rx, ry) in boxes {
                let rect = CGRect(x: w * rx - boxW / 2, y: h * ry - boxH / 2, width: boxW, height: boxH)
                let rr = Path(roundedRect: rect, cornerRadius: 6)
                context.fill(rr, with: .color(.blue.opacity(0.06)))
                context.stroke(rr, with: .color(.blue.opacity(0.4)), lineWidth: 1.5)
                context.draw(
                    Text(label).font(.caption2).foregroundColor(.primary),
                    at: CGPoint(x: w * rx, y: h * ry)
                )
            }

            // Negative feedback label
            context.draw(
                Text("Negative Feedback").font(.caption.bold()).foregroundColor(.secondary),
                at: CGPoint(x: w * 0.50, y: h * 0.50)
            )
        }
        .aspectRatio(1.2, contentMode: .fit)
    }

    private func drawArrow(context: GraphicsContext, from: CGPoint, to: CGPoint, boxW: Double, boxH: Double) {
        let dx = to.x - from.x
        let dy = to.y - from.y
        let dist = sqrt(dx * dx + dy * dy)
        guard dist > 0 else { return }
        let ux = dx / dist
        let uy = dy / dist
        let offset = min(boxW, boxH) * 0.6
        let start = CGPoint(x: from.x + ux * offset, y: from.y + uy * offset)
        let end = CGPoint(x: to.x - ux * offset, y: to.y - uy * offset)

        var line = Path()
        line.move(to: start)
        line.addLine(to: end)
        context.stroke(line, with: .color(.gray.opacity(0.5)), lineWidth: 1.5)

        let arrowLen: Double = 8
        let arrowAngle = 0.4
        var head = Path()
        head.move(to: end)
        head.addLine(to: CGPoint(x: end.x - arrowLen * cos(atan2(uy, ux) - arrowAngle),
                                  y: end.y - arrowLen * sin(atan2(uy, ux) - arrowAngle)))
        head.move(to: end)
        head.addLine(to: CGPoint(x: end.x - arrowLen * cos(atan2(uy, ux) + arrowAngle),
                                  y: end.y - arrowLen * sin(atan2(uy, ux) + arrowAngle)))
        context.stroke(head, with: .color(.gray.opacity(0.5)), lineWidth: 1.5)
    }
}

// MARK: - Food Chain

struct FoodChainDiagram: View {
    var body: some View {
        Canvas { context, size in
            let w = size.width
            let h = size.height

            let items: [(String, String, Double)] = [
                ("☀️", "Sun", 0.08),
                ("🌿", "Plant", 0.26),
                ("🦗", "Grasshopper", 0.44),
                ("🐸", "Frog", 0.62),
                ("🍄", "Fungi", 0.85),
            ]

            // Arrows
            for i in 0..<(items.count - 2) {
                let fromX = w * items[i].2 + w * 0.04
                let toX = w * items[i + 1].2 - w * 0.04
                var arrow = Path()
                arrow.move(to: CGPoint(x: fromX, y: h * 0.48))
                arrow.addLine(to: CGPoint(x: toX, y: h * 0.48))
                arrow.addLine(to: CGPoint(x: toX - 6, y: h * 0.48 - 4))
                arrow.move(to: CGPoint(x: toX, y: h * 0.48))
                arrow.addLine(to: CGPoint(x: toX - 6, y: h * 0.48 + 4))
                context.stroke(arrow, with: .color(.gray.opacity(0.4)), lineWidth: 1.5)
            }

            // Decomposer arrow (from frog down then to fungi)
            let frogX = w * 0.62
            let fungiX = w * 0.85
            var dArrow = Path()
            dArrow.move(to: CGPoint(x: frogX, y: h * 0.56))
            dArrow.addQuadCurve(
                to: CGPoint(x: fungiX, y: h * 0.56),
                control: CGPoint(x: (frogX + fungiX) / 2, y: h * 0.72)
            )
            context.stroke(dArrow, with: .color(.gray.opacity(0.3)), lineWidth: 1)

            // Labels
            for (emoji, name, rx) in items {
                context.draw(
                    Text(emoji).font(.title),
                    at: CGPoint(x: w * rx, y: h * 0.38)
                )
                context.draw(
                    Text(name).font(.caption2).foregroundColor(.secondary),
                    at: CGPoint(x: w * rx, y: h * 0.60)
                )
            }
        }
        .aspectRatio(2.2, contentMode: .fit)
    }
}

// MARK: - Digestive System

struct DigestiveSystemDiagram: View {
    var body: some View {
        Canvas { context, size in
            let w = size.width
            let h = size.height
            let cx = w * 0.48

            // Body outline
            let bodyRect = CGRect(x: w * 0.20, y: h * 0.02, width: w * 0.60, height: h * 0.96)
            let bodyPath = Path(roundedRect: bodyRect, cornerRadius: w * 0.15)
            context.fill(bodyPath, with: .color(.gray.opacity(0.03)))
            context.stroke(bodyPath, with: .color(.gray.opacity(0.15)), lineWidth: 1)

            // Mouth
            let mouthRect = CGRect(x: cx - w * 0.06, y: h * 0.05, width: w * 0.12, height: h * 0.05)
            context.fill(Path(ellipseIn: mouthRect), with: .color(.pink.opacity(0.15)))
            context.stroke(Path(ellipseIn: mouthRect), with: .color(.pink.opacity(0.5)), lineWidth: 1.5)

            // Esophagus
            var esoph = Path()
            esoph.move(to: CGPoint(x: cx, y: h * 0.10))
            esoph.addLine(to: CGPoint(x: cx, y: h * 0.30))
            context.stroke(esoph, with: .color(.orange.opacity(0.4)), lineWidth: 4)

            // Stomach
            var stomach = Path()
            stomach.move(to: CGPoint(x: cx, y: h * 0.30))
            stomach.addQuadCurve(to: CGPoint(x: cx - w * 0.08, y: h * 0.48),
                                  control: CGPoint(x: cx + w * 0.12, y: h * 0.35))
            stomach.addQuadCurve(to: CGPoint(x: cx, y: h * 0.50),
                                  control: CGPoint(x: cx - w * 0.12, y: h * 0.52))
            context.stroke(stomach, with: .color(.red.opacity(0.5)), lineWidth: 3)
            // Fill stomach area
            let stomachFill = CGRect(x: cx - w * 0.10, y: h * 0.33, width: w * 0.20, height: h * 0.16)
            context.fill(Path(ellipseIn: stomachFill), with: .color(.red.opacity(0.06)))

            // Small intestine (squiggles)
            var si = Path()
            si.move(to: CGPoint(x: cx, y: h * 0.50))
            for i in 0..<6 {
                let yy = h * 0.52 + Double(i) * h * 0.03
                let xOff = (i % 2 == 0) ? w * 0.08 : -w * 0.08
                si.addQuadCurve(to: CGPoint(x: cx + xOff, y: yy + h * 0.015),
                                control: CGPoint(x: cx + xOff * 0.5, y: yy))
            }
            context.stroke(si, with: .color(.orange.opacity(0.5)), lineWidth: 3)

            // Large intestine
            var li = Path()
            li.move(to: CGPoint(x: cx + w * 0.08, y: h * 0.68))
            li.addLine(to: CGPoint(x: cx + w * 0.16, y: h * 0.68))
            li.addLine(to: CGPoint(x: cx + w * 0.16, y: h * 0.82))
            li.addLine(to: CGPoint(x: cx - w * 0.10, y: h * 0.82))
            li.addLine(to: CGPoint(x: cx - w * 0.10, y: h * 0.88))
            context.stroke(li, with: .color(.brown.opacity(0.4)), lineWidth: 4)
        }
        .aspectRatio(0.7, contentMode: .fit)
    }
}

// MARK: - Food Web

struct FoodWebDiagram: View {
    var body: some View {
        Canvas { context, size in
            let w = size.width
            let h = size.height

            // Trophic levels (bottom = producer, top = tertiary)
            // Level 1: Grass  (cx, 0.85)
            // Level 2: Rabbit (0.28, 0.60), Mouse (0.72, 0.60)
            // Level 3: Fox    (0.28, 0.35), Snake (0.72, 0.35)
            // Level 4: Hawk   (0.50, 0.10)

            let nodes: [(String, String, Double, Double, Color)] = [
                ("🌿", "Grass\n(Producer)", 0.50, 0.88, .green),
                ("🐇", "Rabbit", 0.25, 0.63, .yellow),
                ("🐭", "Mouse",  0.75, 0.63, .yellow),
                ("🦊", "Fox",    0.25, 0.37, .orange),
                ("🐍", "Snake",  0.75, 0.37, .orange),
                ("🦅", "Hawk",   0.50, 0.10, .red),
            ]

            // Arrows (from index → to index): energy flows upward
            let arrows: [(Int, Int)] = [
                (0, 1), (0, 2),       // Grass → Rabbit, Mouse
                (1, 3), (1, 5),       // Rabbit → Fox, Hawk
                (2, 4), (2, 5),       // Mouse → Snake, Hawk
                (3, 5),               // Fox → Hawk
                (4, 5),               // Snake → Hawk
            ]

            let arrowColor = Color.gray.opacity(0.45)
            let arrowLen: Double = 7
            let arrowAngle = 0.42

            for (fromIdx, toIdx) in arrows {
                let (_, _, fx, fy, _) = nodes[fromIdx]
                let (_, _, tx, ty, _) = nodes[toIdx]
                let x0 = w * fx, y0 = h * fy
                let x1 = w * tx, y1 = h * ty
                let dx = x1 - x0, dy = y1 - y0
                let dist = sqrt(dx*dx + dy*dy)
                guard dist > 0 else { continue }
                let ux = dx/dist, uy = dy/dist
                let start = CGPoint(x: x0 + ux * 18, y: y0 + uy * 18)
                let end   = CGPoint(x: x1 - ux * 18, y: y1 - uy * 18)
                var line = Path()
                line.move(to: start)
                line.addLine(to: end)
                context.stroke(line, with: .color(arrowColor), lineWidth: 1.5)
                let angle = atan2(uy, ux)
                var head = Path()
                head.move(to: end)
                head.addLine(to: CGPoint(x: end.x - arrowLen * cos(angle - arrowAngle),
                                        y: end.y - arrowLen * sin(angle - arrowAngle)))
                head.move(to: end)
                head.addLine(to: CGPoint(x: end.x - arrowLen * cos(angle + arrowAngle),
                                        y: end.y - arrowLen * sin(angle + arrowAngle)))
                context.stroke(head, with: .color(arrowColor), lineWidth: 1.5)
            }

            for (emoji, label, rx, ry, color) in nodes {
                let cx = w * rx, cy = h * ry
                let bg = Path(ellipseIn: CGRect(x: cx - 18, y: cy - 16, width: 36, height: 32))
                context.fill(bg, with: .color(color.opacity(0.12)))
                context.stroke(bg, with: .color(color.opacity(0.4)), lineWidth: 1.2)
                context.draw(Text(emoji).font(.system(size: 16)), at: CGPoint(x: cx, y: cy - 3))
                let lines = label.split(separator: "\n")
                for (i, line) in lines.enumerated() {
                    context.draw(
                        Text(line).font(.system(size: 8)).foregroundColor(.secondary),
                        at: CGPoint(x: cx, y: cy + 14 + Double(i) * 10)
                    )
                }
            }
        }
        .aspectRatio(1.1, contentMode: .fit)
    }
}

// MARK: - Punnett Square (Tt × Tt)

struct PunnettSquareDiagram: View {
    var body: some View {
        Canvas { context, size in
            let w = size.width
            let h = size.height
            let left   = w * 0.22
            let top    = h * 0.22
            let cellW  = (w - left - w * 0.08) / 2
            let cellH  = (h - top - h * 0.08) / 2

            // Grid lines
            for col in 0...2 {
                var v = Path()
                v.move(to: CGPoint(x: left + Double(col) * cellW, y: top))
                v.addLine(to: CGPoint(x: left + Double(col) * cellW, y: top + 2 * cellH))
                context.stroke(v, with: .color(.primary.opacity(0.5)), lineWidth: 1.5)
            }
            for row in 0...2 {
                var h2 = Path()
                h2.move(to: CGPoint(x: left, y: top + Double(row) * cellH))
                h2.addLine(to: CGPoint(x: left + 2 * cellW, y: top + Double(row) * cellH))
                context.stroke(h2, with: .color(.primary.opacity(0.5)), lineWidth: 1.5)
            }

            // Parent allele headers
            let parentAlleles = [("T", left + cellW * 0.5), ("t", left + cellW * 1.5)]
            for (allele, x) in parentAlleles {
                context.draw(Text(allele).font(.headline.bold()).foregroundColor(.blue),
                             at: CGPoint(x: x, y: top - h * 0.10))
            }
            let sideAlleles = [("T", top + cellH * 0.5), ("t", top + cellH * 1.5)]
            for (allele, y) in sideAlleles {
                context.draw(Text(allele).font(.headline.bold()).foregroundColor(.blue),
                             at: CGPoint(x: left - w * 0.10, y: y))
            }

            // Cell contents: TT, Tt / Tt, tt
            let cells: [(Int, Int, String, Color)] = [
                (0, 0, "TT", .green), (1, 0, "Tt", .green),
                (0, 1, "Tt", .green), (1, 1, "tt", .red),
            ]
            for (col, row, label, color) in cells {
                let cx = left + (Double(col) + 0.5) * cellW
                let cy = top  + (Double(row) + 0.5) * cellH
                let bg = Path(roundedRect: CGRect(x: cx - cellW*0.38, y: cy - cellH*0.34,
                                                   width: cellW*0.76, height: cellH*0.68),
                              cornerRadius: 4)
                context.fill(bg, with: .color(color.opacity(0.12)))
                context.draw(Text(label).font(.system(size: 15, weight: .semibold)).foregroundColor(color),
                             at: CGPoint(x: cx, y: cy))
            }

            // Legend
            context.draw(Text("■ Dominant phenotype").font(.system(size: 9)).foregroundColor(.green),
                         at: CGPoint(x: w * 0.42, y: h * 0.92))
            context.draw(Text("■ Recessive phenotype").font(.system(size: 9)).foregroundColor(.red),
                         at: CGPoint(x: w * 0.42, y: h * 0.97))
        }
        .aspectRatio(1.0, contentMode: .fit)
    }
}

// MARK: - Cladogram

struct CladogramDiagram: View {
    var body: some View {
        Canvas { context, size in
            let w = size.width
            let h = size.height

            // Organisms (top to bottom on right side)
            let organisms: [(String, Double)] = [
                ("Fish",   0.12),
                ("Frog",   0.30),
                ("Lizard", 0.50),
                ("Cat",    0.68),
                ("Human",  0.86),
            ]

            // Ancestor nodes (x position = how recent, y = midpoint of clade)
            // Ancestor 1 (oldest): Fish + rest, x=0.25, y between Fish and Human
            // Ancestor 2: Frog + rest, x=0.40
            // Ancestor 3: Lizard + rest, x=0.55
            // Ancestor 4 (most recent): Cat + Human, x=0.70
            let ancestors: [(Double, Double, Double, String)] = [
                (0.18, 0.12, 0.86, "A"),  // root — connects all
                (0.33, 0.30, 0.86, "B"),  // Frog + Lizard + Cat + Human
                (0.48, 0.50, 0.86, "C"),  // Lizard + Cat + Human
                (0.63, 0.68, 0.86, "D"),  // Cat + Human
            ]

            let lineColor = Color.indigo.opacity(0.65)

            // Draw horizontal lines to each organism
            for (name, ry) in organisms {
                let tipX = w * 0.88
                let cy = h * ry
                var line = Path()
                if name == "Fish" {
                    line.move(to: CGPoint(x: w * ancestors[0].0, y: cy))
                } else if name == "Frog" {
                    line.move(to: CGPoint(x: w * ancestors[1].0, y: cy))
                } else if name == "Lizard" {
                    line.move(to: CGPoint(x: w * ancestors[2].0, y: cy))
                } else {
                    line.move(to: CGPoint(x: w * ancestors[3].0, y: cy))
                }
                line.addLine(to: CGPoint(x: tipX, y: cy))
                context.stroke(line, with: .color(lineColor), lineWidth: 2)

                context.draw(
                    Text(name).font(.system(size: 11, weight: .medium)).foregroundColor(.primary),
                    at: CGPoint(x: tipX + w * 0.06, y: cy)
                )
            }

            // Draw vertical connector lines and ancestor dots
            for (i, (ax, y1, y2, label)) in ancestors.enumerated() {
                let x = w * ax
                var vert = Path()
                vert.move(to: CGPoint(x: x, y: h * y1))
                vert.addLine(to: CGPoint(x: x, y: h * y2))
                context.stroke(vert, with: .color(lineColor), lineWidth: 2)

                // Horizontal stem to next ancestor (except root)
                if i > 0 {
                    let prevX = w * ancestors[i-1].0
                    let midY = h * y1
                    var stem = Path()
                    stem.move(to: CGPoint(x: prevX, y: midY))
                    stem.addLine(to: CGPoint(x: x, y: midY))
                    context.stroke(stem, with: .color(lineColor), lineWidth: 2)
                }

                // Node dot
                let dot = Path(ellipseIn: CGRect(x: x - 5, y: h * y1 - 5, width: 10, height: 10))
                context.fill(dot, with: .color(.indigo))
                context.draw(
                    Text(label).font(.system(size: 8, weight: .bold)).foregroundColor(.white),
                    at: CGPoint(x: x, y: h * y1)
                )
            }
        }
        .aspectRatio(1.4, contentMode: .fit)
    }
}

// MARK: - Mitosis Metaphase

struct MitosisMetaphaseDiagram: View {
    var body: some View {
        Canvas { context, size in
            let w = size.width
            let h = size.height
            let cx = w * 0.5
            let cy = h * 0.5

            // Cell outline
            let cellRect = CGRect(x: w * 0.08, y: h * 0.10, width: w * 0.84, height: h * 0.80)
            let cellPath = Path(ellipseIn: cellRect)
            context.fill(cellPath, with: .color(.blue.opacity(0.04)))
            context.stroke(cellPath, with: .color(.blue.opacity(0.5)), lineWidth: 2.5)

            // Metaphase plate (equator line)
            var plate = Path()
            plate.move(to: CGPoint(x: cx, y: h * 0.14))
            plate.addLine(to: CGPoint(x: cx, y: h * 0.86))
            context.stroke(plate, with: .color(.gray.opacity(0.3)), style: StrokeStyle(lineWidth: 1, dash: [4, 3]))

            // Spindle pole indicators
            context.draw(Text("Pole").font(.system(size: 9)).foregroundColor(.secondary),
                         at: CGPoint(x: w * 0.12, y: cy))
            context.draw(Text("Pole").font(.system(size: 9)).foregroundColor(.secondary),
                         at: CGPoint(x: w * 0.88, y: cy))

            // Chromosomes at the metaphase plate (as X shapes)
            let chromColors: [Color] = [.purple, .red, .teal, .orange]
            let chromYs: [Double] = [0.30, 0.43, 0.57, 0.70]

            for (i, ry) in chromYs.enumerated() {
                let chromCy = h * ry
                let color = chromColors[i]
                // Draw X chromosome shape
                let aw: Double = 14, ah: Double = 10
                // Left arm
                drawChromatid(context: context, cx: cx - aw * 0.55, cy: chromCy, aw: aw, ah: ah, color: color)
                // Right arm
                drawChromatid(context: context, cx: cx + aw * 0.55, cy: chromCy, aw: aw, ah: ah, color: color)
                // Centromere dot
                let cent = Path(ellipseIn: CGRect(x: cx - 4, y: chromCy - 4, width: 8, height: 8))
                context.fill(cent, with: .color(color.opacity(0.8)))

                // Spindle fibers from poles to centromere
                for poleX in [w * 0.18, w * 0.82] {
                    var fiber = Path()
                    fiber.move(to: CGPoint(x: poleX, y: cy))
                    fiber.addLine(to: CGPoint(x: cx, y: chromCy))
                    context.stroke(fiber, with: .color(.gray.opacity(0.25)), lineWidth: 1)
                }
            }

            // Label
            context.draw(
                Text("Metaphase — chromosomes aligned at the equator")
                    .font(.system(size: 9)).foregroundColor(.secondary),
                at: CGPoint(x: cx, y: h * 0.94)
            )
        }
        .aspectRatio(1.5, contentMode: .fit)
    }

    private func drawChromatid(context: GraphicsContext, cx: Double, cy: Double, aw: Double, ah: Double, color: Color) {
        let rect = CGRect(x: cx - aw * 0.5, y: cy - ah * 0.5, width: aw, height: ah)
        context.fill(Path(ellipseIn: rect), with: .color(color.opacity(0.7)))
        context.stroke(Path(ellipseIn: rect), with: .color(color), lineWidth: 1)
    }
}

// MARK: - Population Growth Graph

struct PopulationGraphDiagram: View {
    var body: some View {
        Canvas { context, size in
            let w = size.width
            let h = size.height
            let left = w * 0.14
            let bottom = h * 0.84
            let right = w * 0.92
            let top = h * 0.10
            let graphH = bottom - top
            let graphW = right - left
            let kY = top + graphH * 0.08   // carrying capacity Y

            // Axes
            var axes = Path()
            axes.move(to: CGPoint(x: left, y: top))
            axes.addLine(to: CGPoint(x: left, y: bottom))
            axes.addLine(to: CGPoint(x: right, y: bottom))
            context.stroke(axes, with: .color(.primary.opacity(0.6)), lineWidth: 2)

            // Axis labels
            context.draw(Text("Time →").font(.system(size: 10)).foregroundColor(.secondary),
                         at: CGPoint(x: (left + right) / 2, y: bottom + h * 0.08))
            context.draw(Text("Population\nSize").font(.system(size: 9)).foregroundColor(.secondary),
                         at: CGPoint(x: left - w * 0.07, y: (top + bottom) / 2))

            // K dashed line
            var kLine = Path()
            kLine.move(to: CGPoint(x: left, y: kY))
            kLine.addLine(to: CGPoint(x: right, y: kY))
            context.stroke(kLine, with: .color(.blue.opacity(0.4)),
                           style: StrokeStyle(lineWidth: 1.5, dash: [6, 4]))
            context.draw(Text("K").font(.system(size: 11, weight: .bold)).foregroundColor(.blue),
                         at: CGPoint(x: right + w * 0.03, y: kY))

            // S-curve (logistic growth)
            var curve = Path()
            let steps = 80
            var pts: [CGPoint] = []
            for i in 0...steps {
                let t = Double(i) / Double(steps)
                let x = left + t * graphW
                // Logistic: P(t) = K / (1 + e^(-r*(t-t0)))
                let r = 8.0
                let t0 = 0.4
                let norm = 1.0 / (1.0 + exp(-r * (t - t0)))
                let y = bottom - norm * (bottom - kY)
                pts.append(CGPoint(x: x, y: y))
            }
            curve.move(to: pts[0])
            for pt in pts.dropFirst() { curve.addLine(to: pt) }
            context.stroke(curve, with: .color(.green.opacity(0.8)), lineWidth: 2.5)

            // Inflection point dot
            let inflX = left + 0.4 * graphW
            let inflY = bottom - 0.5 * (bottom - kY)
            let dot = Path(ellipseIn: CGRect(x: inflX - 5, y: inflY - 5, width: 10, height: 10))
            context.fill(dot, with: .color(.orange))
            context.draw(Text("Fastest\ngrowth").font(.system(size: 8)).foregroundColor(.orange),
                         at: CGPoint(x: inflX + w * 0.08, y: inflY))

            // Phase labels
            context.draw(Text("Exponential\nphase").font(.system(size: 8)).foregroundColor(.green.opacity(0.8)),
                         at: CGPoint(x: left + graphW * 0.25, y: bottom - graphH * 0.20))
            context.draw(Text("Leveling\noff").font(.system(size: 8)).foregroundColor(.blue.opacity(0.8)),
                         at: CGPoint(x: left + graphW * 0.75, y: kY + graphH * 0.10))
        }
        .aspectRatio(1.5, contentMode: .fit)
    }
}

// MARK: - Diagram Selector

struct DiagramView: View {
    let type: DiagramType

    var body: some View {
        switch type {
        case .animalCell:       AnimalCellDiagram()
        case .energyPyramid:    EnergyPyramidDiagram()
        case .feedbackLoop:     FeedbackLoopDiagram()
        case .foodChain:        FoodChainDiagram()
        case .digestiveSystem:  DigestiveSystemDiagram()
        case .foodWeb:          FoodWebDiagram()
        case .punnettSquare:    PunnettSquareDiagram()
        case .cladogram:        CladogramDiagram()
        case .mitosisMetaphase: MitosisMetaphaseDiagram()
        case .populationGraph:  PopulationGraphDiagram()
        }
    }
}
