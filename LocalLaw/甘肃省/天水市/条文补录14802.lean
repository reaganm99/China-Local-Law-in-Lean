import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第十二条（节选）　市、县（区）人民政府文化和旅游主管部门负责伏羲文化的调查认定、记录建档和编制保护名录等工作，并建立数据库。
机构身份与职责记录
-/
def check_ca3df2e419b8_12 : Rule :=
  ⟨"市、县（区）人民政府文化和旅游主管部门", "伏羲文化的调查认定、记录建档和编制保护名录等工作，并建立数据库", .responsible⟩
theorem rule_ca3df2e419b8_12 (e : Evidence) :
    review check_ca3df2e419b8_12 e = finding check_ca3df2e419b8_12.role true ↔ e.sameCase = true ∧
    e.identity check_ca3df2e419b8_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ca3df2e419b8_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ca3df2e419b8_12.office check_ca3df2e419b8_12.remit = .yes :=
  seen_iff check_ca3df2e419b8_12 e
example : tests check_ca3df2e419b8_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
