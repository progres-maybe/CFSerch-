import SwiftUI

struct PrinterGridView: View {
    let printers: [Printer]
    
    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
    ]
    
    var body: some View {
        LazyVGrid(columns: columns, spacing: 20) {
            ForEach(printers) { printer in
                PrinterCardView(printer: printer)
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 10)
    }
}
