import Std

/- 《东营市养犬管理条例》
东营市人民代表大会常务委员会 · 索引公布日 2017-10-11，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
-/

namespace LocalLaw.«山东省».«东营市».«东营市养犬管理条例»

/- 原文
第二十三条　携带外来犬只进入重点管理区的，应当遵守重点管理区的养犬规定，自进入之日起停留十五日以上的，应当办理临时养犬登记。 
-/

/- 临时养犬登记。外来犬只进入重点管理区并自进入日起停留十五日以上，须办理临时登记 -/
def temporaryDogRegistrationRequired (broughtInFromOutside keyManagementArea : Bool)
    (daysSinceEntry : Nat) : Prop :=
  broughtInFromOutside = true ∧ keyManagementArea = true ∧ 15 ≤ daysSinceEntry

theorem temporaryDogRegistrationAtFifteenDays (daysSinceEntry : Nat)
    (hDays : 15 ≤ daysSinceEntry) :
    temporaryDogRegistrationRequired true true daysSinceEntry :=
  ⟨rfl, rfl, hDays⟩

example : temporaryDogRegistrationRequired true true 15 :=
  temporaryDogRegistrationAtFifteenDays 15 (by decide)

example : ¬ temporaryDogRegistrationRequired true true 14 := by
  unfold temporaryDogRegistrationRequired
  decide

example : ¬ temporaryDogRegistrationRequired true false 20 := by
  unfold temporaryDogRegistrationRequired
  decide

/- 原文
第三十七条　养犬人因违反本条例规定被没收犬只的，由登记机关注销其养犬登记证，并在一年内不得申请办理养犬登记证。
-/

/- 没收后的证件注销和申办限制。因违反本条例而被没收犬只的，登记机关注销证件，养犬人在一年内不得申办 -/
def dogPermitCancellationRequired (confiscatedForOrdinanceViolation : Bool) : Prop :=
  confiscatedForOrdinanceViolation = true

def dogPermitApplicationBarred (confiscatedForOrdinanceViolation : Bool)
    (withinOneYearAfterConfiscation : Bool) : Prop :=
  dogPermitCancellationRequired confiscatedForOrdinanceViolation ∧
    withinOneYearAfterConfiscation = true

theorem confiscationTriggersCancellationAndFirstYearBar
    (confiscatedForOrdinanceViolation withinOneYearAfterConfiscation : Bool)
    (hConfiscation : confiscatedForOrdinanceViolation = true)
    (hWithinYear : withinOneYearAfterConfiscation = true) :
    dogPermitCancellationRequired confiscatedForOrdinanceViolation ∧
      dogPermitApplicationBarred confiscatedForOrdinanceViolation
        withinOneYearAfterConfiscation :=
  ⟨hConfiscation, ⟨hConfiscation, hWithinYear⟩⟩

example : dogPermitApplicationBarred true true := by
  unfold dogPermitApplicationBarred dogPermitCancellationRequired
  decide

example : ¬ dogPermitApplicationBarred true false := by
  unfold dogPermitApplicationBarred dogPermitCancellationRequired
  decide

end LocalLaw.«山东省».«东营市».«东营市养犬管理条例»
