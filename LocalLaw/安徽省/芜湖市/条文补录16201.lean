import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第五条（节选）　城市管理部门负责查处影响城市市容和环境卫生的养犬行为、收留犬只等工作。
分句明示机构与承办事项
-/
def check_4442d830991b_5 : Rule :=
  ⟨"城市管理部门", "负责查处影响城市市容和环境卫生的养犬行为、收留犬只等工作", .responsible⟩
theorem rule_4442d830991b_5 (e : Evidence) :
    review check_4442d830991b_5 e = finding check_4442d830991b_5.role true ↔ e.sameCase = true ∧
    e.identity check_4442d830991b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4442d830991b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4442d830991b_5.office check_4442d830991b_5.remit = .yes :=
  seen_iff check_4442d830991b_5 e
example : tests check_4442d830991b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
