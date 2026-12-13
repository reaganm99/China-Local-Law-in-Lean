import Std

/- 《重庆市道路交通安全条例》
重庆市人民代表大会常务委员会 · 索引公布日 2009-03-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
-/

namespace LocalLaw.«重庆市».«本级».«重庆市道路交通安全条例»

/- 原文
第二十一条　滑轮车、手推车等机具不实行登记，只能在允许其通行的道路上行驶。
-/

/- 通行与登记。滑轮车、手推车等不实行登记，并限于允许通行的道路。 -/
def unregisteredDeviceRoadUse (coveredDevice noRegistrationApplied roadAllowsThisDevice : Bool) : Bool :=
  !(coveredDevice) || (noRegistrationApplied && roadAllowsThisDevice)
theorem unregisteredDeviceRoadUseRequired (noRegistrationApplied roadAllowsThisDevice : Bool) :
    unregisteredDeviceRoadUse true noRegistrationApplied roadAllowsThisDevice = true ↔ noRegistrationApplied = true ∧ roadAllowsThisDevice = true := by
  simp [unregisteredDeviceRoadUse, Bool.and_eq_true]
example : unregisteredDeviceRoadUse true true true = true := by decide
example : unregisteredDeviceRoadUse true false true = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市道路交通安全条例»
