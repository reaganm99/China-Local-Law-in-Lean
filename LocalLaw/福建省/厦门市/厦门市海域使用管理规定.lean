import Std

/- 《厦门市海域使用管理规定》
厦门市人民代表大会常务委员会 · 索引公布日 2018-10-15，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市海域使用管理规定»

/- 原文
第十二条　使用某一固定海域从事排他性开发利用活动三个月以下的，须向市海洋行政主管部门办理临时用海登记。
季节性鱼苗捕捞须向市渔业行政主管部门办理申请批准手续。
-/

/- 临时用海登记及季节性鱼苗捕捞审批。固定海域排他性开发利用在三个月以下须向市海洋行政主管部门登记，季节性鱼苗捕捞须向市渔业行政主管部门申请批准 -/
inductive MarineProcedure where
  | municipalMarineRegistration
  | municipalFisheryApproval

def temporaryMarineRegistration (fixedArea exclusiveDevelopment : Bool) (months : Nat) :
    Option MarineProcedure :=
  if fixedArea && exclusiveDevelopment && decide (months ≤ 3) then
    some .municipalMarineRegistration
  else none

def seasonalFryApproval (seasonalFryFishing : Bool) : Option MarineProcedure :=
  if seasonalFryFishing then some .municipalFisheryApproval else none

theorem overThreeMonthsOutsideTemporaryRegistration :
    temporaryMarineRegistration true true 4 = none := rfl

example : temporaryMarineRegistration true true 3 = some .municipalMarineRegistration := rfl
example : temporaryMarineRegistration false true 1 = none := rfl
example : seasonalFryApproval true = some .municipalFisheryApproval := rfl
example : seasonalFryApproval false = none := rfl

/- 原文
第十九条　海域使用金全额上缴市财政，用于海域开发建设、保护和管理。
-/

/- 海域使用金上缴和用途。海域使用金全额上缴市财政，用于海域开发建设、保护和管理 -/
inductive MarineFeeUse where
  | development
  | conservation
  | management
  | other
  deriving DecidableEq

def meetsMarineFeeRule (collected remitted : Nat) (toMunicipalTreasury : Bool)
    (purpose : MarineFeeUse) : Bool :=
  decide (collected = remitted) && toMunicipalTreasury && decide (purpose ≠ .other)

theorem protectionUseRequiresFullRemittance (collected remitted : Nat) :
    meetsMarineFeeRule collected remitted true .conservation = decide (collected = remitted) := by
  unfold meetsMarineFeeRule
  cases decide (collected = remitted) <;> rfl

example : meetsMarineFeeRule 100 100 true .management = true := rfl
example : meetsMarineFeeRule 100 99 true .development = false := rfl
example : meetsMarineFeeRule 100 100 true .other = false := rfl

end LocalLaw.«福建省».«厦门市».«厦门市海域使用管理规定»
