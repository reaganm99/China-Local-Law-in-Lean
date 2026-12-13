import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第四条（节选）　畜牧兽医、公安、工商、卫生等有关行政管理部门按照职责分工，协助做好养犬管理工作。
明示公共机构与工作事项核对
-/
def check_34e6d804f432_4 : Rule :=
  ⟨"畜牧兽医、公安、工商、卫生等有关行政管理部门", "按照职责分工，协助做好养犬管理工作", .responsible⟩
theorem rule_34e6d804f432_4 (e : Evidence) :
    review check_34e6d804f432_4 e = finding check_34e6d804f432_4.role true ↔ e.sameCase = true ∧
    e.identity check_34e6d804f432_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34e6d804f432_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34e6d804f432_4.office check_34e6d804f432_4.remit = .yes :=
  seen_iff check_34e6d804f432_4 e
example : tests check_34e6d804f432_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
