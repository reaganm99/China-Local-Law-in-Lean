import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《沈阳市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
原文节选
第十八条（节选）　市和区、县（市）妇女联合会应当协助需要帮助的经济困难的妇女依法获得法律援助和司法救助。
机构身份与应办事项记录
-/
def check_6c9e04c59817_18 : Rule :=
  ⟨"市和区、县（市）妇女联合会", "协助需要帮助的经济困难的妇女依法获得法律援助和司法救助", .duty⟩
theorem rule_6c9e04c59817_18 (e : Evidence) :
    review check_6c9e04c59817_18 e = finding check_6c9e04c59817_18.role true ↔ e.sameCase = true ∧
    e.identity check_6c9e04c59817_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c9e04c59817_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c9e04c59817_18.office check_6c9e04c59817_18.remit = .yes :=
  seen_iff check_6c9e04c59817_18 e
example : tests check_6c9e04c59817_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
