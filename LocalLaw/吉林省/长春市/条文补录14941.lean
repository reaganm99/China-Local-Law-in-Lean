import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第七条（节选）　街道办事处实行主任负责制，街道办事处主任、副主任由县（市）区人民政府任命。
明示公共机构与工作事项核对
-/
def check_f05c7bb461dc_7 : Rule :=
  ⟨"街道办事处", "实行主任负责制，街道办事处主任、副主任由县（市）区人民政府任命", .responsible⟩
theorem rule_f05c7bb461dc_7 (e : Evidence) :
    review check_f05c7bb461dc_7 e = finding check_f05c7bb461dc_7.role true ↔ e.sameCase = true ∧
    e.identity check_f05c7bb461dc_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f05c7bb461dc_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f05c7bb461dc_7.office check_f05c7bb461dc_7.remit = .yes :=
  seen_iff check_f05c7bb461dc_7 e
example : tests check_f05c7bb461dc_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
