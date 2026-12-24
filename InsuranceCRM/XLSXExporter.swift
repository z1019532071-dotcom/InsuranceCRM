import Foundation
import ZIPFoundation

enum ExportHelper {
    static func csvCustomers(_ list: [Customer]) -> String {
        var s = "有无买过益联保,地址,姓名,电话,年龄,性别,身份证,备注\n"
        for c in list {
            let row = [
                c.hasYiLianBao ? "是" : "否",
                c.address,
                c.name,
                c.phone,
                c.age.map { "\($0)" } ?? "",
                c.gender,
                c.idCard,
                c.remark
            ].joined(separator: ",")
            s += row + "\n"
        }
        return s
    }
}
