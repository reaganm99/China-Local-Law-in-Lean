import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第六条（节选）　民政、财政、司法行政、生态环境、应急管理、城市管理等有关部门按照各自职责，做好相关物业监督管理工作。
明示公共机构与工作事项核对
-/
def check_4ff48313a194_6 : Rule :=
  ⟨"民政、财政、司法行政、生态环境、应急管理、城市管理等有关部门", "按照各自职责，做好相关物业监督管理工作", .responsible⟩
theorem rule_4ff48313a194_6 (e : Evidence) :
    review check_4ff48313a194_6 e = finding check_4ff48313a194_6.role true ↔ e.sameCase = true ∧
    e.identity check_4ff48313a194_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ff48313a194_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ff48313a194_6.office check_4ff48313a194_6.remit = .yes :=
  seen_iff check_4ff48313a194_6 e
example : tests check_4ff48313a194_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第六条（节选）　县级以上人民政府公安机关负责辅警的招聘、使用和管理工作。
明示公共机构与工作事项核对
-/
def check_9287342dd5f6_6 : Rule :=
  ⟨"县级以上人民政府公安机关", "负责辅警的招聘、使用和管理工作", .responsible⟩
theorem rule_9287342dd5f6_6 (e : Evidence) :
    review check_9287342dd5f6_6 e = finding check_9287342dd5f6_6.role true ↔ e.sameCase = true ∧
    e.identity check_9287342dd5f6_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9287342dd5f6_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9287342dd5f6_6.office check_9287342dd5f6_6.remit = .yes :=
  seen_iff check_9287342dd5f6_6 e
example : tests check_9287342dd5f6_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
