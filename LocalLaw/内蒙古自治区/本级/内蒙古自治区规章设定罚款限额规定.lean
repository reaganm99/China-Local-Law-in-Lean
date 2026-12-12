import Std

/- 《内蒙古自治区规章设定罚款限额规定》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10cb77f9e
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区规章设定罚款限额规定»

/- 原文
第二条　自治区人民政府、设区的市人民政府制定的规章，对违反行政管理秩序的行为设定罚款的，适用本规定。
-/

/- 第二条规定的适用入口。自治区人民政府或者设区的市人民政府制定的规章对违反行政管理秩序的行为设定罚款时，满足本条适用入口。第四条另规定排除情形。 -/
inductive RuleMaker where
  | autonomousRegion | districtCity | other
  deriving DecidableEq

def entersScope (maker : RuleMaker) (setsFineForOrderViolation : Bool) : Bool :=
  decide (maker = .autonomousRegion ∨ maker = .districtCity) && setsFineForOrderViolation

theorem districtCityRuleEntersScope : entersScope .districtCity true = true := by decide

example : entersScope .autonomousRegion true = true := by decide
example : entersScope .districtCity false = false := by decide
example : entersScope .other true = false := by decide

/- 原文
第三条　尚未制定法律、法规，因行政管理迫切需要依法先以政府规章设定罚款的，设定的罚款数额最高不得超过10万元，且不得超过法律、法规对相似违法行为的罚款数额；涉及公民生命健康安全、金融安全、生态环境保护、历史文化保护、有限自然资源开发利用、矿山企业安全生产且有危害后果的，设定的罚款数额最高不得超过20万元。
-/

/- 第三条设定罚款的数额上限。以尚未制定适用法律、法规且因行政管理迫切需要依法先以政府规章设定罚款为前提。一般情形受十万元和已确认相似行为罚款额双重约束。列举领域且有危害后果时，本模型只校验二十万元的绝对上限。金额按整元计。 -/
inductive ListedField where
  | lifeAndHealth | financialSafety | ecologicalProtection | historicalCulture
  | limitedNaturalResources | miningProductionSafety

def absoluteFineCap (listedField : Option ListedField) (harmOccurred : Bool) : Nat :=
  if listedField.isSome && harmOccurred then 200000 else 100000

def withinOrdinaryFineBounds (amount : Nat) (comparableLimit : Option Nat) : Bool :=
  decide (amount ≤ absoluteFineCap none false) &&
    (comparableLimit.map (fun limit => decide (amount ≤ limit))).getD true

theorem ordinaryFineFailsLowerComparableLimit (amount limit : Nat) (h : limit < amount) :
    withinOrdinaryFineBounds amount (some limit) = false := by
  simp [withinOrdinaryFineBounds, Nat.not_le.mpr h]

example : withinOrdinaryFineBounds 100000 (some 100000) = true := by decide
example : withinOrdinaryFineBounds 100000 (some 99999) = false := by decide
example : withinOrdinaryFineBounds 100001 none = false := by decide
example : absoluteFineCap (some .ecologicalProtection) true = 200000 := by decide
example : absoluteFineCap (some .ecologicalProtection) false = 100000 := by decide
example : absoluteFineCap none true = 100000 := by decide

/- 原文
第四条　法律、法规已经设定了罚款，规章需要在其范围内作具体规定的，不适用本规定。
-/

/- 第四条既有上位罚款的适用排除。法律、法规已经设定罚款时，规章在其范围内作具体规定的情形排除适用本规定。 -/
def appliesAfterExistingFineException
    (maker : RuleMaker) (setsFineForOrderViolation existingFine detailsWithinExistingScope : Bool) :
    Bool :=
  entersScope maker setsFineForOrderViolation && !(existingFine && detailsWithinExistingScope)

theorem existingFineExcludesOtherwiseInScope (maker : RuleMaker) (setsFine : Bool) :
    appliesAfterExistingFineException maker setsFine true true = false := by
  simp [appliesAfterExistingFineException]

example : appliesAfterExistingFineException .autonomousRegion true true true = false := by decide
example : appliesAfterExistingFineException .districtCity true false false = true := by decide
example : appliesAfterExistingFineException .other true false false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区规章设定罚款限额规定»
