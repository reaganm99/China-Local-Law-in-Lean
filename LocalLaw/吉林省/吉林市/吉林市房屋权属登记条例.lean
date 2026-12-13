import Std

/- 《吉林市房屋权属登记条例》
吉林市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127c3684e0447
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市房屋权属登记条例»

/- 原文
第四十四条　人民法院预查封法律规定范围内、尚未进行权属登记的房屋，登记机关应当办理预查封登记。
人民法院办理房屋预查封登记，除法律文书外，还应当依法向登记机关提供准确的预查封房屋的有关资料。
-/

/- 房屋预查封登记。人民法院预查封法定范围内、尚未登记权属的房屋，登记机关应办理预查封登记。 -/
def advanceSeizureRegistrationRequired (courtAdvanceSeized inLegalScope registered : Bool) :
    Bool :=
  courtAdvanceSeized && inLegalScope && !registered

theorem existingTitleExcludesAdvanceSeizureRegistration (courtAdvanceSeized inLegalScope : Bool) :
    advanceSeizureRegistrationRequired courtAdvanceSeized inLegalScope true = false := by
  simp [advanceSeizureRegistrationRequired]

example : advanceSeizureRegistrationRequired true true false = true := rfl
example : advanceSeizureRegistrationRequired true true true = false := rfl

end LocalLaw.«吉林省».«吉林市».«吉林市房屋权属登记条例»
