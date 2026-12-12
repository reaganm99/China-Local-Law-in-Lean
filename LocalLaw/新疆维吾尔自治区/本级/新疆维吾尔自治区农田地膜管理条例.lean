import Std

/- 《新疆维吾尔自治区农田地膜管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-07-29
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区农田地膜管理条例»

/- 原文
第十条　农田地膜销售者应当查验农田地膜产品的包装、标签、质量检验合格证，建立销售台账，如实记录销售的农田地膜的名称、规格、数量、生产者、生产日期和供货人名称及其联系方式、进货日期等内容。销售台账应当至少保存两年。
-/

/- 销售者查验与台账。销售者查验包装、标签及合格证，建立如实记录的台账并至少保存两年。 -/
def salesCompliant (packaging label certificate truthfulLedger : Bool) (years : Nat) : Prop :=
  packaging = true ∧ label = true ∧ certificate = true ∧ truthfulLedger = true ∧ 2 ≤ years

theorem salesRetentionMin {p l c r : Bool} {years : Nat}
    (h : salesCompliant p l c r years) : 2 ≤ years :=
  h.2.2.2.2

example : salesCompliant true true true true 2 := by unfold salesCompliant; decide
example : ¬ salesCompliant true true true true 1 := by unfold salesCompliant; decide
example : ¬ salesCompliant true false true true 3 := by unfold salesCompliant; decide

/- 原文
第十九条　任何单位和个人都有权举报违反本条例规定的行为。受理部门应当按照规定受理举报，及时调查处理，并予以答复。对已核实的违法行为，受理部门应当按照规定对举报者给予奖励。
-/

/- 已核实违法行为的举报奖励。受理部门按照规定对举报已核实违法行为的举报者给予奖励。 -/
def reportRewardDue (reportedViolation verifiedViolation : Bool) : Prop :=
  reportedViolation = true ∧ verifiedViolation = true

theorem rewardRequiresVerification {reported verified : Bool}
    (h : reportRewardDue reported verified) : verified = true :=
  h.2

example : reportRewardDue true true := by unfold reportRewardDue; decide
example : ¬ reportRewardDue true false := by unfold reportRewardDue; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区农田地膜管理条例»
