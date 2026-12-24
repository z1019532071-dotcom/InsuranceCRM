import SwiftUI

struct ProductView: View {
    @EnvironmentObject var store: CRMStore
    @Environment(\.dismiss) var dismiss
    let customerID: UUID
    @State var name = ""
    @State var premium = ""
    @State var effectDate: Date?
    @State var remark = ""

    var body: some View {
        NavigationStack {
            Form {
                TextField("产品名称", text: $name)
                TextField("保费", text: $premium)
                DatePicker("生效日期", selection: $effectDate ?? Date(), displayedComponents: .date)
                    .onChange(of: effectDate ?? Date()) { effectDate = $0 }
                TextField("备注", text: $remark)
            }
            .navigationTitle("新增保单")
            .toolbar {
                Button("保存") {
                    let p = ProductRecord(
                        id: UUID(),
                        customerID: customerID,
                        productName: name,
                        premium: premium,
                        effectDate: effectDate,
                        remark: remark
                    )
                    store.products.append(p)
                    store.saveAll()
                    dismiss()
                }
            }
        }
    }
}
