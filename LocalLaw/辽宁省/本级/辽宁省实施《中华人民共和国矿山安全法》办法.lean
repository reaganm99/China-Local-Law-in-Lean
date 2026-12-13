import Std

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128681fac26d3
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国矿山安全法》办法»

/- 原文
第四条　省、市、县（含县级市、区，下同）人民政府劳动行政主管部门对本行政区域内的矿山安全工作实施统一监督。
县级以上人民政府管理矿山企业的主管部门对矿山安全工作进行管理。
-/

/- 第一款。省、市、县的劳动行政主管部门对本行政区域实施统一监督。 -/
inductive OversightLevel where
  | province | city | county | other

def unifiedOversightAssigned (level : OversightLevel)
    (laborAdministration withinTerritory : Bool) : Bool :=
  match level with
  | .province | .city | .county => laborAdministration && withinTerritory
  | .other => false

theorem unifiedOversightWithinTerritory (level : OversightLevel)
    (laborAdministration withinTerritory : Bool) :
    unifiedOversightAssigned level laborAdministration withinTerritory = true →
      laborAdministration = true ∧ withinTerritory = true := by
  cases level <;> cases laborAdministration <;> cases withinTerritory <;>
    simp [unifiedOversightAssigned]

example : unifiedOversightAssigned .city true true = true := rfl
example : unifiedOversightAssigned .county true false = false := rfl
example : unifiedOversightAssigned .other true true = false := rfl

/- 原文
第五十五条　罚款处罚由劳动行政主管部门按照分级监督的权限执行。罚款必须使用财政部门统一印制的罚款票据。罚款全额上缴同级财政。
-/

/- 全条。罚款由有相应分级监督权限的劳动行政主管部门执行，使用财政部门统一印制的票据，全额上缴同级财政。 -/
def fineAdministrationRequirements
    (laborAdministration withinAuthority fiscalReceipt sameLevel : Bool)
    (fineAmount remittedAmount : Nat) : Bool :=
  laborAdministration && withinAuthority && fiscalReceipt && sameLevel &&
    decide (remittedAmount = fineAmount)

theorem fineRemittanceRequiresFullAmount (sameLevel : Bool)
    (fineAmount remittedAmount : Nat) :
    fineAdministrationRequirements true true true sameLevel fineAmount remittedAmount =
      true ↔ sameLevel = true ∧ remittedAmount = fineAmount := by
  simp [fineAdministrationRequirements]

example : fineAdministrationRequirements true true true true 100 100 = true := rfl
example : fineAdministrationRequirements true true true true 100 50 = false := rfl
example : fineAdministrationRequirements true true true false 100 100 = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国矿山安全法》办法»
