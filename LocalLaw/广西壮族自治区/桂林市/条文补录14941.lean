import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第七条（节选）　有关社会团体、学校、基层群众性自治组织采取多种方式，宣传喀斯特景观资源保护法律法规和可持续利用相关科普知识，增强全社会的喀斯特景观资源可持续利用意识，营造保护喀斯特景观资源的良好氛围。
明示公共机构与工作事项核对
-/
def check_1b515a7a18f3_7 : Rule :=
  ⟨"有关社会团体、学校、基层群众性自治组织", "采取多种方式，宣传喀斯特景观资源保护法律法规和可持续利用相关科普知识，增强全社会的喀斯特景观资源可持续利用意识，营造保护喀斯特景观资源的良好氛围", .responsible⟩
theorem rule_1b515a7a18f3_7 (e : Evidence) :
    review check_1b515a7a18f3_7 e = finding check_1b515a7a18f3_7.role true ↔ e.sameCase = true ∧
    e.identity check_1b515a7a18f3_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1b515a7a18f3_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1b515a7a18f3_7.office check_1b515a7a18f3_7.remit = .yes :=
  seen_iff check_1b515a7a18f3_7 e
example : tests check_1b515a7a18f3_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
