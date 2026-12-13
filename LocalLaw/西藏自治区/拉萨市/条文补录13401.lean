import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第十条（节选）　市人民代表大会常务委员会应当在市人民代表大会举行的一个月前，将开会日期和建议会议讨论的主要事项通知代表。
机构身份与应办事项记录
-/
def check_ebd26707a46a_10 : Rule :=
  ⟨"市人民代表大会常务委员会", "在市人民代表大会举行的一个月前，将开会日期和建议会议讨论的主要事项通知代表", .duty⟩
theorem rule_ebd26707a46a_10 (e : Evidence) :
    review check_ebd26707a46a_10 e = finding check_ebd26707a46a_10.role true ↔ e.sameCase = true ∧
    e.identity check_ebd26707a46a_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ebd26707a46a_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ebd26707a46a_10.office check_ebd26707a46a_10.remit = .yes :=
  seen_iff check_ebd26707a46a_10 e
example : tests check_ebd26707a46a_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第四条（节选）　市、县（区）精神文明建设指导机构负责指导、协调、监督、检查文明行为促进工作，组织开展宣传、表彰、奖励以及其他文明行为促进工作。
机构身份与职责记录
-/
def check_4f8c9b50beff_4 : Rule :=
  ⟨"市、县（区）精神文明建设指导机构", "指导、协调、监督、检查文明行为促进工作，组织开展宣传、表彰、奖励以及其他文明行为促进工作", .responsible⟩
theorem rule_4f8c9b50beff_4 (e : Evidence) :
    review check_4f8c9b50beff_4 e = finding check_4f8c9b50beff_4.role true ↔ e.sameCase = true ∧
    e.identity check_4f8c9b50beff_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4f8c9b50beff_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4f8c9b50beff_4.office check_4f8c9b50beff_4.remit = .yes :=
  seen_iff check_4f8c9b50beff_4 e
example : tests check_4f8c9b50beff_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
