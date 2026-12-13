import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第十六条（节选）　市和区、县（市）人民政府可以采取企业综合经济效益排序等方式，对大气重污染企业实行大气污染物排放总量差别化控制，或者实施差别化水价、气价等措施。
机构身份与可选事项记录
-/
def check_94a8a79196ed_16 : Rule :=
  ⟨"市和区、县（市）人民政府", "采取企业综合经济效益排序等方式，对大气重污染企业实行大气污染物排放总量差别化控制，或者实施差别化水价、气价等措施", .permission⟩
theorem rule_94a8a79196ed_16 (e : Evidence) :
    review check_94a8a79196ed_16 e = finding check_94a8a79196ed_16.role true ↔ e.sameCase = true ∧
    e.identity check_94a8a79196ed_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_94a8a79196ed_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_94a8a79196ed_16.office check_94a8a79196ed_16.remit = .yes :=
  seen_iff check_94a8a79196ed_16 e
example : tests check_94a8a79196ed_16 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
