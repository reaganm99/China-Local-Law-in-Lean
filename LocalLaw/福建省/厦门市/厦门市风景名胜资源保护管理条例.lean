import Std

/- 《厦门市风景名胜资源保护管理条例》
厦门市人民代表大会常务委员会 · 索引公布日 2018-10-15，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市风景名胜资源保护管理条例»

/- 原文
第二十五条　风景名胜资源保护范围内的景物除按照规定禁止拍摄的以外，任何单位和个人不得圈占景物，向自行拍摄的游客收费。
-/

/- 圈占景物向自行拍摄游客收费。保护范围内的景物未被规定禁止拍摄时，单位和个人不得圈占景物向自行拍摄游客收费 -/
def EnclosureChargeProhibited
    (inProtectedArea photographyProhibited touristTakesOwnPhoto : Bool) : Prop :=
  inProtectedArea = true ∧ photographyProhibited = false ∧
    touristTakesOwnPhoto = true

theorem chargingBanDependsOnPhotographyRestriction
    (inProtectedArea photographyProhibited touristTakesOwnPhoto : Bool)
    (within : inProtectedArea = true) (ownPhoto : touristTakesOwnPhoto = true) :
    EnclosureChargeProhibited inProtectedArea photographyProhibited
      touristTakesOwnPhoto ↔ photographyProhibited = false := by
  constructor
  · intro prohibited
    exact prohibited.2.1
  · intro allowed
    exact ⟨within, allowed, ownPhoto⟩

example : EnclosureChargeProhibited true false true := by
  unfold EnclosureChargeProhibited
  decide

example : ¬ EnclosureChargeProhibited true true true := by
  unfold EnclosureChargeProhibited
  decide

end LocalLaw.«福建省».«厦门市».«厦门市风景名胜资源保护管理条例»


/- 《厦门市风景名胜资源保护管理条例》
厦门市人民代表大会常务委员会 · 索引公布日 2018-10-15，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市风景名胜资源保护管理条例».Extra24

/- 原文
第二十四条　风景名胜资源保护范围内部队的非军事设施的新建、改建和扩建，按照本条例执行。
-/

/- 风景资源条例适用范围。在资源保护范围内，部队非军事设施新建、改建、扩建均依本条例。 -/
inductive FacilityProject where
  | newConstruction | renovation | extension | other
  deriving DecidableEq
def protectedScenicFacilityRulesApply (withinProtectedArea militaryOwned nonMilitaryFacility : Bool)
    (project : FacilityProject) : Bool :=
  withinProtectedArea && militaryOwned && nonMilitaryFacility && (project != .other)
theorem nonMilitaryFacilityRenovationIff (withinProtectedArea militaryOwned nonMilitaryFacility : Bool) :
    protectedScenicFacilityRulesApply withinProtectedArea militaryOwned nonMilitaryFacility .renovation = true ↔
    withinProtectedArea = true ∧ militaryOwned = true ∧ nonMilitaryFacility = true := by
  simp [protectedScenicFacilityRulesApply, Bool.and_eq_true, and_assoc]
example : protectedScenicFacilityRulesApply true true true .extension = true := by decide
example : protectedScenicFacilityRulesApply true true false .extension = false := by decide

end LocalLaw.«福建省».«厦门市».«厦门市风景名胜资源保护管理条例».Extra24
