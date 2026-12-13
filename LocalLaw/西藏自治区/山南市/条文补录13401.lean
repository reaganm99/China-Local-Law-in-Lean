import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第二十一条（节选）　市、县（区）人民政府及相关主管部门应当深入推进人居环境整治、“厕所革命”和牲畜圈舍改造工程，打造干净整洁、环境优美的城镇、乡村。
机构身份与应办事项记录
-/
def check_7e072be06668_21 : Rule :=
  ⟨"市、县（区）人民政府及相关主管部门", "深入推进人居环境整治、“厕所革命”和牲畜圈舍改造工程，打造干净整洁、环境优美的城镇、乡村", .duty⟩
theorem rule_7e072be06668_21 (e : Evidence) :
    review check_7e072be06668_21 e = finding check_7e072be06668_21.role true ↔ e.sameCase = true ∧
    e.identity check_7e072be06668_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7e072be06668_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7e072be06668_21.office check_7e072be06668_21.remit = .yes :=
  seen_iff check_7e072be06668_21 e
example : tests check_7e072be06668_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
