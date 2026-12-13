import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第六条（节选）　市市政设施行政主管部门负责本市市政设施的管理工作，组织实施本条例。
机构身份与职责记录
-/
def check_2d08586e9de8_6 : Rule :=
  ⟨"市市政设施行政主管部门", "本市市政设施的管理工作，组织实施本条例", .responsible⟩
theorem rule_2d08586e9de8_6 (e : Evidence) :
    review check_2d08586e9de8_6 e = finding check_2d08586e9de8_6.role true ↔ e.sameCase = true ∧
    e.identity check_2d08586e9de8_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2d08586e9de8_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2d08586e9de8_6.office check_2d08586e9de8_6.remit = .yes :=
  seen_iff check_2d08586e9de8_6 e
example : tests check_2d08586e9de8_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
