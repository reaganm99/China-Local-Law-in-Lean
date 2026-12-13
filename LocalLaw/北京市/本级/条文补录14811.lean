import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第六十五条（节选）　有关政府部门应当确定本行业或者本领域实行“双随机、一公开”监管的范围，健全随机抽查系统，完善相关细则，确保公平监管。
机构身份与应办事项记录
-/
def check_00d0640f5c72_65 : Rule :=
  ⟨"有关政府部门", "确定本行业或者本领域实行“双随机、一公开”监管的范围，健全随机抽查系统，完善相关细则，确保公平监管", .duty⟩
theorem rule_00d0640f5c72_65 (e : Evidence) :
    review check_00d0640f5c72_65 e = finding check_00d0640f5c72_65.role true ↔ e.sameCase = true ∧
    e.identity check_00d0640f5c72_65.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_00d0640f5c72_65.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_00d0640f5c72_65.office check_00d0640f5c72_65.remit = .yes :=
  seen_iff check_00d0640f5c72_65 e
example : tests check_00d0640f5c72_65 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
