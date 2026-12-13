import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第四条（节选）　市城市绿化行政主管部门负责本市城市绿化工作。
机构身份与职责记录
-/
def check_118ab32d3244_4 : Rule :=
  ⟨"市城市绿化行政主管部门", "本市城市绿化工作", .responsible⟩
theorem rule_118ab32d3244_4 (e : Evidence) :
    review check_118ab32d3244_4 e = finding check_118ab32d3244_4.role true ↔ e.sameCase = true ∧
    e.identity check_118ab32d3244_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_118ab32d3244_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_118ab32d3244_4.office check_118ab32d3244_4.remit = .yes :=
  seen_iff check_118ab32d3244_4 e
example : tests check_118ab32d3244_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
