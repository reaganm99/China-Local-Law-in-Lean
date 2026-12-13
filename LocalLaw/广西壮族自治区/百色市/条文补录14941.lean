import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第十八条（节选）　市、县（市、区）人民政府文化和旅游主管部门对受众较为广泛、活态传承基础较好的非物质文化遗产代表性项目，通过认定代表性传承人、培养后继人才、建设传承基地、扶持基地运营，组织开展研讨、宣传、展示、展演、交流活动等方式，实行传承性保护。
明示公共机构与工作事项核对
-/
def check_7c6bd195432b_18 : Rule :=
  ⟨"市、县（市、区）人民政府文化和旅游主管部门", "对受众较为广泛、活态传承基础较好的非物质文化遗产代表性项目，通过认定代表性传承人、培养后继人才、建设传承基地、扶持基地运营，组织开展研讨、宣传、展示、展演、交流活动等方式，实行传承性保护", .responsible⟩
theorem rule_7c6bd195432b_18 (e : Evidence) :
    review check_7c6bd195432b_18 e = finding check_7c6bd195432b_18.role true ↔ e.sameCase = true ∧
    e.identity check_7c6bd195432b_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7c6bd195432b_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7c6bd195432b_18.office check_7c6bd195432b_18.remit = .yes :=
  seen_iff check_7c6bd195432b_18 e
example : tests check_7c6bd195432b_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
