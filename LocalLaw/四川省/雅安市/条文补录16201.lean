import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《雅安市自然灾害应急避险若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff
原文节选
第九条（节选）　市、县（区）人民政府按照应急预案，对自然灾害威胁区域，作出应急避险决定、命令或者采取应急避险措施。
分句明示机构与承办事项
-/
def check_fadea460627b_9 : Rule :=
  ⟨"市、县（区）人民政府", "按照应急预案，对自然灾害威胁区域，作出应急避险决定、命令或者采取应急避险措施", .responsible⟩
theorem rule_fadea460627b_9 (e : Evidence) :
    review check_fadea460627b_9 e = finding check_fadea460627b_9.role true ↔ e.sameCase = true ∧
    e.identity check_fadea460627b_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fadea460627b_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fadea460627b_9.office check_fadea460627b_9.remit = .yes :=
  seen_iff check_fadea460627b_9 e
example : tests check_fadea460627b_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
