import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第十三条（节选）　县（市、区）人民政府应当统筹安排财政资金，按照“谁保护、谁受益”的原则，综合考虑耕地保护面积、耕地质量状况、粮食播种面积和产量等因素，对承担耕地保护和合理利用任务的农村集体经济组织和耕地使用者给予奖励或者补助。
机构身份与应办事项记录
-/
def check_c8a1bde6f8be_13 : Rule :=
  ⟨"县（市、区）人民政府", "统筹安排财政资金，按照“谁保护、谁受益”的原则，综合考虑耕地保护面积、耕地质量状况、粮食播种面积和产量等因素，对承担耕地保护和合理利用任务的农村集体经济组织和耕地使用者给予奖励或者补助", .duty⟩
theorem rule_c8a1bde6f8be_13 (e : Evidence) :
    review check_c8a1bde6f8be_13 e = finding check_c8a1bde6f8be_13.role true ↔ e.sameCase = true ∧
    e.identity check_c8a1bde6f8be_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c8a1bde6f8be_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c8a1bde6f8be_13.office check_c8a1bde6f8be_13.remit = .yes :=
  seen_iff check_c8a1bde6f8be_13 e
example : tests check_c8a1bde6f8be_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
