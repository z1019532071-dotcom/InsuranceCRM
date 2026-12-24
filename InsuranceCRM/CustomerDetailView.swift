import SwiftUI

struct CustomerDetailView: View {
    @EnvironmentObject var store: CRMStore
    @Environment(\.dismiss) var dismiss
    let customer: Customer
    @State var edit = false
    @State var showFollow = false
    @State var showProduct = false

    var followList: [FollowUp] {
        store.followUps.filter { $0.customerID == customer.id }
    }
    var prodList: [ProductRecord] {
        store.products.filter { $0.customerID == customer.id }
    }

    var body: some View {
        NavigationStack {
            List {
                Section("信息") {
                    Text("姓名：\(customer.name)")
                    Text("电话：\(customer.phone)")
                    Text("等级：\(customer.level)")
                    Text("状态：\(customer.status)")
                    Text("益联保：\(customer.hasYiLianBao ? "已买" : "未买")")
                    Text("备注：\(customer.remark)")
                }
                Section("跟进记录") {
                    ForEach(followList) { f in
                        VStack(alignment: .leading) {
                            Text(f.content)
                            if let d = f.remindDate {
                                Text("提醒：\(d.formatted())").font(.caption)
                            }
                        }
                    }
                    Button("新增跟进") { showFollow = true }
                }
                Section("保单产品") {
                    ForEach(prodList) { p in
                        Text("\(p.productName)，保费：\(p.premium)")
                    }
                    Button("新增保单") { showProduct = true }
                }
            }
            .navigationTitle("客户详情")
            .toolbar {
                Button("编辑") { edit = true }
            }
            .sheet(isPresented: $edit) { CustomerEditView(customer: customer) }
            .sheet(isPresented: $showFollow) { FollowUpView(customerID: customer.id) }
            .sheet(isPresented: $showProduct) { ProductView(customerID: customer.id) }
        }
    }
}
