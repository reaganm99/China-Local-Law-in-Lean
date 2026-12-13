import Std

/- 《上饶市道路交通安全条例》
上饶市人民代表大会常务委员会 · 索引公布日 2021-10-18，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
-/

namespace LocalLaw.«江西省».«上饶市».«上饶市道路交通安全条例»

/- 原文
第九条　电动自行车、残疾人机动轮椅车经公安机关交通管理部门登记后，方可上道路行驶。不符合国家、省规定的电动自行车、残疾人机动轮椅车不予登记且不得上道路行驶。
-/

/- 电动自行车和残疾人机动轮椅车。在所列两类车辆范围内，不符合国家或省规定的，不予登记且不得上道路行驶；符合规定的车辆也须先登记 -/
def registrationStandardsMet (meetsNational meetsProvincial : Bool) : Bool :=
  meetsNational && meetsProvincial

def roadUseRequirementsMet (meetsNational meetsProvincial registered : Bool) : Bool :=
  registrationStandardsMet meetsNational meetsProvincial && registered

theorem noncomplianceBlocksRegistrationAndRoadUse (national provincial registered : Bool)
    (fails : national = false ∨ provincial = false) :
    registrationStandardsMet national provincial = false ∧
      roadUseRequirementsMet national provincial registered = false := by
  rcases fails with h | h <;> simp [roadUseRequirementsMet, registrationStandardsMet, h]

example : roadUseRequirementsMet true true true = true := by decide
example : roadUseRequirementsMet true true false = false := by decide

/- 原文
第五十一条　公安机关交通管理部门依法拖移、扣留的车辆，不得收取拖移、停放保管费用，拖移、保管单位也不得向当事人收取费用。未在规定期限内接受处理，或者处理后不及时提取车辆的，逾期产生的车辆停放保管费用由当事人承担。
-/

/- 依法拖移或扣留后的逾期停放保管。未在期限内接受处理或处理后未及时提取的，当事人承担逾期产生的停放保管费用 -/
def storageChargeUnderOverdueException
    (lateAcceptance latePickup : Bool) (overdueStorageCost : Nat) : Nat :=
  if lateAcceptance || latePickup then overdueStorageCost else 0

theorem timelyCaseHasNoOverdueStorageCharge (cost : Nat) :
    storageChargeUnderOverdueException false false cost = 0 := rfl

example : storageChargeUnderOverdueException true false 180 = 180 := by decide
example : storageChargeUnderOverdueException false false 180 = 0 := by decide

end LocalLaw.«江西省».«上饶市».«上饶市道路交通安全条例»
