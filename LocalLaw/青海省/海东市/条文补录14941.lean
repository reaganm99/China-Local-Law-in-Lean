import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第十四条（节选）　市、县（区）人民政府对农作物种质资源繁殖、利用提供政策、项目、资金支持，保障农作物种质资源繁殖、利用科研用地和其他基础设施建设，推动农作物种质资源的研究和创新，强化与科研机构、高等院校和种质资源研发企业等的合作，推动农作物新种质资源的创新和利用。
明示公共机构与工作事项核对
-/
def check_edde271e7cee_14 : Rule :=
  ⟨"市、县（区）人民政府", "对农作物种质资源繁殖、利用提供政策、项目、资金支持，保障农作物种质资源繁殖、利用科研用地和其他基础设施建设，推动农作物种质资源的研究和创新，强化与科研机构、高等院校和种质资源研发企业等的合作，推动农作物新种质资源的创新和利用", .responsible⟩
theorem rule_edde271e7cee_14 (e : Evidence) :
    review check_edde271e7cee_14 e = finding check_edde271e7cee_14.role true ↔ e.sameCase = true ∧
    e.identity check_edde271e7cee_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_edde271e7cee_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_edde271e7cee_14.office check_edde271e7cee_14.remit = .yes :=
  seen_iff check_edde271e7cee_14 e
example : tests check_edde271e7cee_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
