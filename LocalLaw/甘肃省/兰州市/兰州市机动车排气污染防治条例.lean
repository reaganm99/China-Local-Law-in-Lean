import Std

/- 《兰州市机动车排气污染防治条例》
兰州市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市机动车排气污染防治条例»

/- 原文
第十八条　公安机关交通管理部门对未经定期排放检验或者经检验不符合本市执行排放标准的机动车，不予办理注册或者转入登记。
新购置的列入国家环保达标车型目录的轻型汽油车在注册登记时，免予排放检验。
-/

/- 机动车注册、转入登记的排放检验及注册免检条件。适用排放检验的机动车未经定期检验或检验未达本市标准，公安机关交通管理部门不予注册或转入登记。新购且列入国家环保达标车型目录的轻型汽油车在注册时免予排放检验。 -/
inductive RegistrationKind where
  | initial
  | transfer

inductive EmissionsInspection where
  | missing
  | belowCityStandard
  | meetsCityStandard

def registrationInspectionExempt (kind : RegistrationKind)
    (newlyPurchased inNationalCatalog lightGasolineVehicle : Bool) : Bool :=
  match kind with
  | .initial => newlyPurchased && inNationalCatalog && lightGasolineVehicle
  | .transfer => false

def refuseForEmissions (kind : RegistrationKind) (inspection : EmissionsInspection)
    (newlyPurchased inNationalCatalog lightGasolineVehicle : Bool) : Bool :=
  match inspection with
  | .belowCityStandard => true
  | .meetsCityStandard => false
  | .missing => !(registrationInspectionExempt kind newlyPurchased inNationalCatalog lightGasolineVehicle)

theorem qualifyingVehicleTransferStillRequiresInspection :
    refuseForEmissions .transfer .missing true true true = true := by decide

example : refuseForEmissions .initial .missing true true true = false := by decide
example : refuseForEmissions .initial .missing true false true = true := by decide
example : refuseForEmissions .transfer .belowCityStandard false false false = true := by decide
example : refuseForEmissions .transfer .meetsCityStandard false false false = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市机动车排气污染防治条例»
