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
