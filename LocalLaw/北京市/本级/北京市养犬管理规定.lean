import Std

/-
《北京市养犬管理规定》 · 2003年9月5日通过
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
-/

namespace LocalLaw.«北京市».«养犬管理»

/- 原文 · 第九条
第九条
本市实行养犬登记、年检制度。未经登记和年检，任何单位、个人不得养犬。
-/

def satisfiesRegistrationAndInspection (registered inspectionCompleted : Prop) : Prop :=
  registered ∧ inspectionCompleted

theorem registeredKeepingRequiresInspection
    (registered inspectionCompleted : Prop) (hasRegistration : registered) :
    satisfiesRegistrationAndInspection registered inspectionCompleted ↔ inspectionCompleted := by
  simp [satisfiesRegistrationAndInspection, hasRegistration]

example : satisfiesRegistrationAndInspection True True := ⟨trivial, trivial⟩
example : ¬ satisfiesRegistrationAndInspection True False := fun requirements => requirements.2

/- 原文 · 第十一条
第十一条 个人养犬，应当具备下列条件：

（一）有合法身份证明：

（二）有完全民事行为能力；

（三）有固定住所且独户居住；

（四）住所在禁止养犬区域以外。
-/

def meetsIndividualKeepingConditions
    (lawfulId fullCivilCapacity fixedResidence separateHousehold outsideProhibitedArea : Prop) :
    Prop :=
  lawfulId ∧ fullCivilCapacity ∧ fixedResidence ∧ separateHousehold ∧ outsideProhibitedArea

theorem fixedResidenceRequiresSeparateHousehold
    (lawfulId fullCivilCapacity fixedResidence outsideProhibitedArea separateHousehold : Prop)
    (hasId : lawfulId) (hasCapacity : fullCivilCapacity) (hasResidence : fixedResidence)
    (outside : outsideProhibitedArea) :
    meetsIndividualKeepingConditions
      lawfulId fullCivilCapacity fixedResidence separateHousehold outsideProhibitedArea ↔
        separateHousehold := by
  simp [meetsIndividualKeepingConditions, hasId, hasCapacity, hasResidence, outside]

example : meetsIndividualKeepingConditions True True True True True := by
  simp [meetsIndividualKeepingConditions]

example : ¬ meetsIndividualKeepingConditions True True True False True := by
  simp [meetsIndividualKeepingConditions]

/- 原文 · 第十五条
第十五条
养犬人丢失养犬登记证的，应当自丢失之日起15日内，到原登记机关申请补发。
-/

/-- 日次是按法定期限起算规则确定的正整数。给定已丢失养犬登记证。 -/
def validReplacementApplication (day : Nat) (atOriginalAuthority : Prop) : Prop :=
  1 ≤ day ∧ day ≤ 15 ∧ atOriginalAuthority

theorem replacementDaysAtOriginalAuthority (day : Nat) (atOriginalAuthority : Prop)
    (correctAuthority : atOriginalAuthority) :
    validReplacementApplication day atOriginalAuthority ↔ 1 ≤ day ∧ day ≤ 15 := by
  simp [validReplacementApplication, correctAuthority]

example : validReplacementApplication 15 True := by simp [validReplacementApplication]
example : ¬ validReplacementApplication 16 True := by simp [validReplacementApplication]
example : ¬ validReplacementApplication 15 False := by simp [validReplacementApplication]

/- 原文 · 第十六条
第十六条
犬死亡或者失踪的，养犬人应当到登记机关办理注销手续。未办理注销手续的，不得再养犬。

养犬人因故确需放弃所饲养犬的，应当将犬送交犬类留检所，并到公安机关办理注销手续。
-/

/-- 只判断第一款因死亡或失踪且未注销而触发的再养犬限制。 -/
def furtherKeepingBarred (dogDied dogMissing cancellationCompleted : Prop) : Prop :=
  (dogDied ∨ dogMissing) ∧ ¬ cancellationCompleted

theorem missingDogBarsFurtherKeepingUntilCancellation
    (dogDied dogMissing cancellationCompleted : Prop) (missing : dogMissing) :
    furtherKeepingBarred dogDied dogMissing cancellationCompleted ↔ ¬ cancellationCompleted := by
  simp [furtherKeepingBarred, missing]

example : furtherKeepingBarred False True False := by simp [furtherKeepingBarred]
example : furtherKeepingBarred True False False := by simp [furtherKeepingBarred]
example : ¬ furtherKeepingBarred True False True := by simp [furtherKeepingBarred]

/- 原文 · 第三十三条
第三十三条
市公安机关设立犬类留检所，负责收容处理养犬人放弃饲养的犬、被没收的犬以及无主犬。

公安机关设立的犬类留检所收容的犬，自收容之日起7日内可以被认领、领养；对无人认领、领养的，由公安机关负责处理；对病死犬，应当进行无害化处理。
-/

/-- 只判断第二款的收容范围和认领或领养期限。日次按法定起算规则确定。 -/
def claimOrAdoptionWithinShelterWindow (publicSecurityShelterIntake : Prop) (day : Nat) : Prop :=
  publicSecurityShelterIntake ∧ 1 ≤ day ∧ day ≤ 7

theorem shelterClaimOrAdoptionDeadline (publicSecurityShelterIntake : Prop)
    (admitted : publicSecurityShelterIntake) :
    claimOrAdoptionWithinShelterWindow publicSecurityShelterIntake 7 ∧
      ∀ day > 7, ¬ claimOrAdoptionWithinShelterWindow publicSecurityShelterIntake day := by
  constructor
  · exact ⟨admitted, by decide, by decide⟩
  · intro day late withinWindow
    exact Nat.not_lt_of_ge withinWindow.2.2 late

example : claimOrAdoptionWithinShelterWindow True 7 := by
  simp [claimOrAdoptionWithinShelterWindow]

example : ¬ claimOrAdoptionWithinShelterWindow True 8 := by
  simp [claimOrAdoptionWithinShelterWindow]

end LocalLaw.«北京市».«养犬管理»
