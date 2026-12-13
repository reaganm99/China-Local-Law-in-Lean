import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第五条（节选）　县级以上渔业行政主管部门主管本行政区域内渔业资源的保护工作。
机构身份与职责记录
-/
def check_44a28eeead2a_5 : Rule :=
  ⟨"县级以上渔业行政主管部门", "本行政区域内渔业资源的保护工作", .responsible⟩
theorem rule_44a28eeead2a_5 (e : Evidence) :
    review check_44a28eeead2a_5 e = finding check_44a28eeead2a_5.role true ↔ e.sameCase = true ∧
    e.identity check_44a28eeead2a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_44a28eeead2a_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_44a28eeead2a_5.office check_44a28eeead2a_5.remit = .yes :=
  seen_iff check_44a28eeead2a_5 e
example : tests check_44a28eeead2a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
