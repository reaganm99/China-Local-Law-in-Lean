import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第十一条（节选）　市人民代表大会及其常务委员会负责对立法工作的组织协调，发挥在立法工作中的主导作用。
机构身份与职责记录
-/
def check_293e5007a7be_11 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "对立法工作的组织协调，发挥在立法工作中的主导作用", .responsible⟩
theorem rule_293e5007a7be_11 (e : Evidence) :
    review check_293e5007a7be_11 e = finding check_293e5007a7be_11.role true ↔ e.sameCase = true ∧
    e.identity check_293e5007a7be_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_293e5007a7be_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_293e5007a7be_11.office check_293e5007a7be_11.remit = .yes :=
  seen_iff check_293e5007a7be_11 e
example : tests check_293e5007a7be_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
