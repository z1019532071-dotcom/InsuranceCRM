import SwiftUI

struct FollowUpView: View {
    @EnvironmentObject var store: CRMStore
    @Environment(\.dismiss) var dismiss
    let customerID: UUID
    @State var content = ""
    @State var remindDate: Date?

    var body: some View {
        NavigationStack {
            Form {
                TextField("跟进内容", text: $content)
                DatePicker("回访提醒时间", selection: $remindDate ?? Date(), displayedComponents: .dateAndTime)
                    .onChange(of: remindDate ?? Date()) { remindDate = $0 }
            }
            .navigationTitle("新增跟进")
            .toolbar {
                Button("保存") {
                    let f = FollowUp(
                        id: UUID(),
                        customerID: customerID,
                        content: content,
                        remindDate: remindDate,
                        createTime: Date()
                    )
                    store.followUps.append(f)
                    store.saveAll()
                    dismiss()
                }
            }
        }
    }
}
