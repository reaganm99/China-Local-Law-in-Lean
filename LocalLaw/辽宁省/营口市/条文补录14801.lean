import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第五条（节选）　人力资源和社会保障主管部门负责指导养老服务机构落实劳动合同、薪酬、社会保险相关法律、法规及政策，对养老服务机构的劳动用工进行监督检查。
机构身份与职责记录
-/
def check_55da72512b7b_5 : Rule :=
  ⟨"人力资源和社会保障主管部门", "指导养老服务机构落实劳动合同、薪酬、社会保险相关法律、法规及政策，对养老服务机构的劳动用工进行监督检查", .responsible⟩
theorem rule_55da72512b7b_5 (e : Evidence) :
    review check_55da72512b7b_5 e = finding check_55da72512b7b_5.role true ↔ e.sameCase = true ∧
    e.identity check_55da72512b7b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_55da72512b7b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_55da72512b7b_5.office check_55da72512b7b_5.remit = .yes :=
  seen_iff check_55da72512b7b_5 e
example : tests check_55da72512b7b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
