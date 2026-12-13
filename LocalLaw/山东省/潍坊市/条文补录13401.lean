import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第二十条（节选）　市、沿海县级市人民政府及有关部门负责海岸带保护专项规划的组织实施，保障规划落实。
机构身份与职责记录
-/
def check_52b38420a9d9_20 : Rule :=
  ⟨"市、沿海县级市人民政府及有关部门", "海岸带保护专项规划的组织实施，保障规划落实", .responsible⟩
theorem rule_52b38420a9d9_20 (e : Evidence) :
    review check_52b38420a9d9_20 e = finding check_52b38420a9d9_20.role true ↔ e.sameCase = true ∧
    e.identity check_52b38420a9d9_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_52b38420a9d9_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_52b38420a9d9_20.office check_52b38420a9d9_20.remit = .yes :=
  seen_iff check_52b38420a9d9_20 e
example : tests check_52b38420a9d9_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
