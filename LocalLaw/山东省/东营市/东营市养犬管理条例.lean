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


/- 《东营市养犬管理条例》
东营市人民代表大会常务委员会 · 索引公布日 2017-10-11，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
-/

namespace LocalLaw.«山东省».«东营市».«东营市养犬管理条例».Extra16

/- 原文
第十六条　养犬登记证每年签注一次。养犬人继续养犬的，应当在养犬登记证注明的登记有效期届满前十五日内，携带犬只及其有效的免疫证明，到公安机关或者其委托的其他行政机关办理签注手续。
-/

/- 全条，涵盖年度签注频次及续养签注的适用对象、办理期间、携带事项和办理机关。养犬登记证每年签注一次。继续养犬的养犬人须在登记有效期届满前十五日内，携带犬只及有效免疫证明，到公安机关或其委托的其他行政机关办理签注。以距证载届满日的整日差表示办理日期。 -/
def annualEndorsementCompliant (endorsementsInYear : Nat) : Prop :=
  endorsementsInYear = 1

theorem one_endorsement_satisfies_annual_frequency :
    annualEndorsementCompliant 1 := rfl

example : annualEndorsementCompliant 1 := rfl

example : ¬ annualEndorsementCompliant 0 := by
  unfold annualEndorsementCompliant
  decide

example : ¬ annualEndorsementCompliant 2 := by
  unfold annualEndorsementCompliant
  decide

inductive EndorsementOffice where
  | publicSecurity
  | entrustedAdministrative
  | other
  deriving DecidableEq

def endorsementRequirements (continuesKeepingDog : Bool)
    (daysUntilExpiry : Int) (bringsDog bringsValidImmunizationProof : Bool)
    (office : EndorsementOffice) : Prop :=
  continuesKeepingDog = true ∧ 1 ≤ daysUntilExpiry ∧ daysUntilExpiry ≤ 15 ∧
    bringsDog = true ∧ bringsValidImmunizationProof = true ∧
    (office = .publicSecurity ∨ office = .entrustedAdministrative)

theorem endorsementRequirements_iff
    (daysUntilExpiry : Int) (bringsDog bringsValidImmunizationProof : Bool)
    (office : EndorsementOffice) :
    endorsementRequirements true daysUntilExpiry bringsDog bringsValidImmunizationProof office ↔
      1 ≤ daysUntilExpiry ∧ daysUntilExpiry ≤ 15 ∧
        bringsDog = true ∧ bringsValidImmunizationProof = true ∧
        (office = .publicSecurity ∨ office = .entrustedAdministrative) := by
  simp [endorsementRequirements]

example : endorsementRequirements true 15 true true .entrustedAdministrative := by
  unfold endorsementRequirements
  decide

example : endorsementRequirements true 1 true true .publicSecurity := by
  unfold endorsementRequirements
  decide

example : ¬ endorsementRequirements true 16 true true .publicSecurity := by
  unfold endorsementRequirements
  decide

example : ¬ endorsementRequirements true 0 true true .publicSecurity := by
  unfold endorsementRequirements
  decide

example : ¬ endorsementRequirements true 15 true false .publicSecurity := by
  unfold endorsementRequirements
  decide

example : ¬ endorsementRequirements true 15 true true .other := by
  unfold endorsementRequirements
  decide

end LocalLaw.«山东省».«东营市».«东营市养犬管理条例».Extra16
