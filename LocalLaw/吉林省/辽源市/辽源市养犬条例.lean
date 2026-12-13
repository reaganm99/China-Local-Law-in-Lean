import Std

/- 《辽源市养犬条例》
辽源市人民代表大会常务委员会 · 索引公布日 2019-08-12，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市养犬条例»

/- 原文
第十八条　犬只繁殖幼犬的，养犬人应当自幼犬出生之日起三个月内，将超过限养数量的犬只转让他人或者送交犬只留检场所。
-/

/- 幼犬出生后的超限处置。有超限犬只时，自幼犬出生起三个月内转让或者送交。 -/
def excessPuppiesPlaced (birthOccurred excess : Bool) (months : Nat)
    (transferred delivered : Bool) : Prop :=
  birthOccurred = true ∧ excess = true ∧ months ≤ 3 ∧
    (transferred = true ∨ delivered = true)
theorem excessPuppiesPlacedIff (months : Nat) (transferred delivered : Bool) :
    excessPuppiesPlaced true true months transferred delivered ↔
      (months ≤ 3 ∧ transferred = true) ∨ (months ≤ 3 ∧ delivered = true) := by
  simp [excessPuppiesPlaced, and_or_left]
example : excessPuppiesPlaced true true 3 false true := by
  unfold excessPuppiesPlaced
  decide
example : ¬ excessPuppiesPlaced true true 4 true false := by
  unfold excessPuppiesPlaced
  decide

/- 原文
第三十二条　违反本条例规定，养犬超过限定数量的，由公安机关责令限期改正；逾期未改正的，没收超过限定数量的犬只。
-/

/- 养犬超限的分阶段处置。公安机关先责令限期改正，逾期未改正才没收超限犬只。 -/
def excessDogConfiscation (exceeds ordered expired corrected : Bool) : Prop :=
  exceeds = true ∧ ordered = true ∧ expired = true ∧ corrected = false
theorem excessDogConfiscationIff (expired corrected : Bool) :
    excessDogConfiscation true true expired corrected ↔
      expired = true ∧ corrected = false := by
  simp [excessDogConfiscation]
example : excessDogConfiscation true true true false := by
  unfold excessDogConfiscation
  decide
example : ¬ excessDogConfiscation true true true true := by
  unfold excessDogConfiscation
  decide

end LocalLaw.«吉林省».«辽源市».«辽源市养犬条例»


/- 《辽源市养犬条例》
辽源市人民代表大会常务委员会 · 索引公布日 2019-08-12，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市养犬条例».Extra11

/- 原文
第十一条　犬只定期接受疫病免疫，养犬人应当领取犬只免疫证明。
-/

/- 第二分句，免疫证明领取。养犬人应领取犬只免疫证明。 -/
inductive CertificateActor where
  | dogKeeper | otherPerson

def mustCollectDogCertificate : CertificateActor → Bool
  | .dogKeeper => true
  | .otherPerson => false

theorem dogKeeperMustCollectCertificate :
    mustCollectDogCertificate .dogKeeper = true := rfl

example : mustCollectDogCertificate .dogKeeper = true := rfl
example : mustCollectDogCertificate .otherPerson = false := rfl

/- 原文
第四十条　逾期未领回的走失犬只和被扣押的犬只，由犬只留检场所按照无主犬处理。
走失犬只和被扣押犬只在犬只留检场所期间产生的必需费用由走失犬只和被扣押犬只的养犬人承担。
-/

/- 逾期未领回犬只的处理与留检必需费用。逾期未领回的走失或扣押犬只，由犬只留检场所按无主犬处理。留检期间产生的必需费用由该犬的养犬人承担。 -/
inductive DogHoldingStatus where
  | lost | impounded | other

inductive DogHandlingActor where
  | holdingFacility

def coveredHeldDog : DogHoldingStatus → Bool
  | .lost | .impounded => true
  | .other => false

def ownerlessDogHandler (status : DogHoldingStatus) (unclaimedPastDeadline : Bool) :
    Option DogHandlingActor :=
  if coveredHeldDog status && unclaimedPastDeadline then some .holdingFacility else none

def keeperBearsHoldingCost (status : DogHoldingStatus)
    (incurredDuringHolding necessary : Bool) : Bool :=
  coveredHeldDog status && incurredDuringHolding && necessary

theorem unclaimedEligibleDogHandledByHoldingFacility (status : DogHoldingStatus)
    (h : coveredHeldDog status = true) :
    ownerlessDogHandler status true = some .holdingFacility := by
  simp [ownerlessDogHandler, h]

example : ownerlessDogHandler .impounded true = some .holdingFacility := rfl
example : ownerlessDogHandler .lost false = none := rfl
example : keeperBearsHoldingCost .lost true true = true := rfl
example : keeperBearsHoldingCost .impounded true false = false := rfl
example : keeperBearsHoldingCost .lost false true = false := rfl

end LocalLaw.«吉林省».«辽源市».«辽源市养犬条例».Extra11
