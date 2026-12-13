import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第二十条（节选）　港口主管部门依据有关的法律、法规，对港口企业的生产安全实施监督。
明示公共机构与工作事项核对
-/
def check_4ad8bd349c7e_20 : Rule :=
  ⟨"港口主管部门", "依据有关的法律、法规，对港口企业的生产安全实施监督", .responsible⟩
theorem rule_4ad8bd349c7e_20 (e : Evidence) :
    review check_4ad8bd349c7e_20 e = finding check_4ad8bd349c7e_20.role true ↔ e.sameCase = true ∧
    e.identity check_4ad8bd349c7e_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ad8bd349c7e_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ad8bd349c7e_20.office check_4ad8bd349c7e_20.remit = .yes :=
  seen_iff check_4ad8bd349c7e_20 e
example : tests check_4ad8bd349c7e_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
