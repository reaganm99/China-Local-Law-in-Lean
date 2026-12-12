import Std

/- 《新疆维吾尔自治区矿产资源管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-11-29，施行日 2024-11-29
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区矿产资源管理条例»

/- 原文
第十七条　探矿权人有下列情况之一的，应当向自治区地质矿产主管部门办理变更勘查登记手续：
（一）变更勘查工作范围的；
（二）变更勘查工作对象的；
（三）变更勘查工作阶段的；
（四）转让探矿权或者变更探矿权人名称的。
-/

/- 探矿权变更登记。勘查工作范围、对象、阶段变更，或者转让探矿权、变更探矿权人名称，均触发向自治区地质矿产主管部门办理变更登记的义务。 -/
def explorationChangeRegistration
    (rangeChanged objectChanged stageChanged transferred holderNameChanged : Bool) : Bool :=
  rangeChanged || objectChanged || stageChanged || transferred || holderNameChanged

theorem nameChangeRequiresRegistration (stageChanged : Bool) :
    explorationChangeRegistration false false stageChanged false true = true := by
  cases stageChanged <;> rfl

example : explorationChangeRegistration false false false true false = true := rfl
example : explorationChangeRegistration false false false false false = false := rfl

/- 原文
第四十五条　有下列行为之一的，没收违法所得，并处违法所得50%以下罚款；无违法所得的，处5万元以下罚款。已取得探矿权、采矿权的，吊销勘查许可证、采矿许可证：
（一）买卖、出租或者以其他形式转让矿产资源的；
（二）将探矿权、采矿权倒卖牟利的。
-/

/- 矿产资源违法交易的罚款上限。对条文所列的违法交易行为，有违法所得时罚款不超过所得的百分之五十，无违法所得时不超过五万元。本模型以元为单位，仅表示罚款上限。 -/
def mineralTransactionFineWithinCap (illegalIncome fine : Nat) : Prop :=
  if illegalIncome = 0 then fine ≤ 50000 else 2 * fine ≤ illegalIncome

theorem fineAboveHalfExcluded {illegalIncome fine : Nat}
    (hasIncome : illegalIncome ≠ 0) (aboveHalf : illegalIncome < 2 * fine) :
    ¬ mineralTransactionFineWithinCap illegalIncome fine := by
  simp [mineralTransactionFineWithinCap, hasIncome, Nat.not_le.mpr aboveHalf]

example : mineralTransactionFineWithinCap 0 50000 := by
  unfold mineralTransactionFineWithinCap
  decide

example : ¬ mineralTransactionFineWithinCap 700 351 := by
  unfold mineralTransactionFineWithinCap
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区矿产资源管理条例»
