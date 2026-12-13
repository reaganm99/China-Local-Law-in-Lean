import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第六条（节选）　乡镇人民政府、街道办事处负责组织、指导本辖区业主大会成立和业主委员会换届工作，监督业主大会和业主委员会依法履行职责，调解处理物业管理纠纷。
机构身份与职责记录
-/
def check_72c390d7a7aa_6 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "组织、指导本辖区业主大会成立和业主委员会换届工作，监督业主大会和业主委员会依法履行职责，调解处理物业管理纠纷", .responsible⟩
theorem rule_72c390d7a7aa_6 (e : Evidence) :
    review check_72c390d7a7aa_6 e = finding check_72c390d7a7aa_6.role true ↔ e.sameCase = true ∧
    e.identity check_72c390d7a7aa_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_72c390d7a7aa_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_72c390d7a7aa_6.office check_72c390d7a7aa_6.remit = .yes :=
  seen_iff check_72c390d7a7aa_6 e
example : tests check_72c390d7a7aa_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
