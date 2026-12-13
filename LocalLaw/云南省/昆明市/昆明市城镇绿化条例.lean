import Std

/- 《昆明市城镇绿化条例》
昆明市人民代表大会常务委员会 · 索引公布日 2026-09-30，施行日 2026-09-30
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市城镇绿化条例»

/- 原文
第八条　每年的一月和六月为植树月。
-/

/- 植树月。每年一月和六月为植树月。 -/
def isTreePlantingMonth (month : Nat) : Bool := (month == 1) || (month == 6)
theorem januaryAndJuneArePlantingMonths :
    isTreePlantingMonth 1 = true ∧ isTreePlantingMonth 6 = true := ⟨rfl, rfl⟩
example : isTreePlantingMonth 6 = true := rfl
example : isTreePlantingMonth 7 = false := rfl

/- 原文
第二十条　鼓励、扶持单位和个人发展苗木产业，以满足城镇绿化建设的需要。
-/

/- 苗木产业发展。以满足城镇绿化建设需要为目的，鼓励和扶持单位和个人发展苗木产业。 -/
inductive GreeningActor where
  | organization | individual
def encouragedForUrbanGreening (actor : GreeningActor) (developsNurseryIndustry : Bool) : Bool :=
  match actor with
  | .organization | .individual => developsNurseryIndustry
theorem individualNurseryDevelopmentIsSupported :
    encouragedForUrbanGreening .individual true = true := rfl
example : encouragedForUrbanGreening .organization true = true := rfl
example : encouragedForUrbanGreening .organization false = false := rfl

end LocalLaw.«云南省».«昆明市».«昆明市城镇绿化条例»
