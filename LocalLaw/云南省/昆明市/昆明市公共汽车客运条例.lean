import Std

/- 《昆明市公共汽车客运条例》
昆明市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127d7e4df16dd
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市公共汽车客运条例»

/- 原文
第四十七条　公共汽车客运驾驶员违反本条例规定，拒载乘客、中途甩客、滞站揽客或者到站不停的，处以100元以上500元以下罚款：
-/

/- 全文。公交驾驶员实施拒载、甩客、滞站揽客或到站不停，罚100至500元。 -/
def busFineAuthorized47 (busDriver refusal abandons delayedSolicitation skipsStop : Bool) (amount : Nat) : Bool :=
  busDriver && (refusal || abandons || delayedSolicitation || skipsStop) &&
    decide (100 ≤ amount ∧ amount ≤ 500)
theorem busFineBoundary47 : busFineAuthorized47 true false false false true 100 = true := by decide
example : busFineAuthorized47 true true false false false 500 = true := by decide
example : busFineAuthorized47 true true false false false 501 = false := by decide

end LocalLaw.«云南省».«昆明市».«昆明市公共汽车客运条例»
