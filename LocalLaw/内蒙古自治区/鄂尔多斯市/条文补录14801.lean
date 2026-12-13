import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第五十条（节选）　市、旗区人民政府应当根据本地区经济社会发展状况和老年人特殊需求，不断完善优待政策，逐步提高优待水平。
机构身份与应办事项记录
-/
def check_9f28d338bd12_50 : Rule :=
  ⟨"市、旗区人民政府", "根据本地区经济社会发展状况和老年人特殊需求，不断完善优待政策，逐步提高优待水平", .duty⟩
theorem rule_9f28d338bd12_50 (e : Evidence) :
    review check_9f28d338bd12_50 e = finding check_9f28d338bd12_50.role true ↔ e.sameCase = true ∧
    e.identity check_9f28d338bd12_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9f28d338bd12_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9f28d338bd12_50.office check_9f28d338bd12_50.remit = .yes :=
  seen_iff check_9f28d338bd12_50 e
example : tests check_9f28d338bd12_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
