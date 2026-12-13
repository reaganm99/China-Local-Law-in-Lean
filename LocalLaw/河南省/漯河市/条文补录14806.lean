import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第二十六条（节选）　市、县人民政府城乡规划主管部门应当依据批准的规划和重点地区城市设计，提出规划条件及附图，作为国有土地使用权出让合同的组成部分。
机构身份与应办事项记录
-/
def check_a828623c4362_26 : Rule :=
  ⟨"市、县人民政府城乡规划主管部门", "依据批准的规划和重点地区城市设计，提出规划条件及附图，作为国有土地使用权出让合同的组成部分", .duty⟩
theorem rule_a828623c4362_26 (e : Evidence) :
    review check_a828623c4362_26 e = finding check_a828623c4362_26.role true ↔ e.sameCase = true ∧
    e.identity check_a828623c4362_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a828623c4362_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a828623c4362_26.office check_a828623c4362_26.remit = .yes :=
  seen_iff check_a828623c4362_26 e
example : tests check_a828623c4362_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第五十条（节选）　市、县人民政府应当向本级人民代表大会常务委员会报告城乡规划的实施情况，并接受监督。
机构身份与应办事项记录
-/
def check_a828623c4362_50 : Rule :=
  ⟨"市、县人民政府", "向本级人民代表大会常务委员会报告城乡规划的实施情况，并接受监督", .duty⟩
theorem rule_a828623c4362_50 (e : Evidence) :
    review check_a828623c4362_50 e = finding check_a828623c4362_50.role true ↔ e.sameCase = true ∧
    e.identity check_a828623c4362_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a828623c4362_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a828623c4362_50.office check_a828623c4362_50.remit = .yes :=
  seen_iff check_a828623c4362_50 e
example : tests check_a828623c4362_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
