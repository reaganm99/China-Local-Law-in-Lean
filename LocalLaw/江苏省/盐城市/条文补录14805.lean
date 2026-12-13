import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第十九条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全惠企政策直达机制，发挥“盐企通”、“一企来办”平台作用，归集发布、精准推送全市各类惠企政策，集中受理政策兑现申报事项。
机构身份与应办事项记录
-/
def check_6933ba02e798_19 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", "建立健全惠企政策直达机制，发挥“盐企通”、“一企来办”平台作用，归集发布、精准推送全市各类惠企政策，集中受理政策兑现申报事项", .duty⟩
theorem rule_6933ba02e798_19 (e : Evidence) :
    review check_6933ba02e798_19 e = finding check_6933ba02e798_19.role true ↔ e.sameCase = true ∧
    e.identity check_6933ba02e798_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6933ba02e798_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6933ba02e798_19.office check_6933ba02e798_19.remit = .yes :=
  seen_iff check_6933ba02e798_19 e
example : tests check_6933ba02e798_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
