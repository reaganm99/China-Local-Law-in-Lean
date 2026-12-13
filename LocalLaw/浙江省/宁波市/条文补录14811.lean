import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第六条（节选）　市和区县（市）人民政府及其水行政主管部门、乡（镇）人民政府、街道办事处可以组织志愿者或者聘请社会监督员参与河道保护宣传教育、监督等活动。
机构身份与可选事项记录
-/
def check_4b613b7f200e_6 : Rule :=
  ⟨"市和区县（市）人民政府及其水行政主管部门、乡（镇）人民政府、街道办事处", "组织志愿者或者聘请社会监督员参与河道保护宣传教育、监督等活动", .permission⟩
theorem rule_4b613b7f200e_6 (e : Evidence) :
    review check_4b613b7f200e_6 e = finding check_4b613b7f200e_6.role true ↔ e.sameCase = true ∧
    e.identity check_4b613b7f200e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4b613b7f200e_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4b613b7f200e_6.office check_4b613b7f200e_6.remit = .yes :=
  seen_iff check_4b613b7f200e_6 e
example : tests check_4b613b7f200e_6 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
