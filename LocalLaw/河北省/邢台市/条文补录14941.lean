import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第六十九条（节选）　市人民代表大会常务委员会根据实际需要，选择县级以下国家机关、企业事业单位、街道办事处、村（居）民委员会、社会组织等作为基层立法联系点，依托高等院校和研究机构建立立法研究基地，深入听取基层群众、专家学者和有关方面对地方性法规草案和地方立法工作的意见。
明示公共机构与工作事项核对
-/
def check_fa1053320658_69 : Rule :=
  ⟨"市人民代表大会常务委员会", "根据实际需要，选择县级以下国家机关、企业事业单位、街道办事处、村（居）民委员会、社会组织等作为基层立法联系点，依托高等院校和研究机构建立立法研究基地，深入听取基层群众、专家学者和有关方面对地方性法规草案和地方立法工作的意见", .responsible⟩
theorem rule_fa1053320658_69 (e : Evidence) :
    review check_fa1053320658_69 e = finding check_fa1053320658_69.role true ↔ e.sameCase = true ∧
    e.identity check_fa1053320658_69.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fa1053320658_69.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fa1053320658_69.office check_fa1053320658_69.remit = .yes :=
  seen_iff check_fa1053320658_69 e
example : tests check_fa1053320658_69 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
