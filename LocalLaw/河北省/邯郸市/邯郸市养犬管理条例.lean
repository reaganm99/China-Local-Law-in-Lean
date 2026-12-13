import Std

/- 《邯郸市养犬管理条例》
邯郸市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281d0d145e46
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市养犬管理条例»

/- 原文
第十一条　重点管理区的居民符合下列条件的，每户可以饲养一只符合规定的犬只：
（一）本市常住人口或一年以上的暂住人口；
（二）有固定居所且独户居住的；
（三）具有完全民事行为能力。
-/

/- 重点管理区居民每户饲养一只犬的资格。重点管理区居民须为本市常住人口或居住已满一年的暂住人口，有固定居所且独户居住，具有完全民事行为能力，拟饲养犬只符合规定 -/
def mayKeepOneDog (keyArea permanentResident temporaryResident fixedHome separateHousehold
    fullCivilCapacity compliantDog : Bool) (temporaryYears : Nat) : Prop :=
  keyArea = true ∧ (permanentResident = true ∨ (temporaryResident = true ∧ 1 ≤ temporaryYears)) ∧
    fixedHome = true ∧ separateHousehold = true ∧ fullCivilCapacity = true ∧ compliantDog = true

theorem temporaryResidentOneYearThreshold (years : Nat) :
    mayKeepOneDog true false true true true true true years ↔ 1 ≤ years := by
  simp [mayKeepOneDog]

example : mayKeepOneDog true false true true true true true 1 := by unfold mayKeepOneDog; decide
example : ¬ mayKeepOneDog true false true true true true true 0 := by unfold mayKeepOneDog; decide
example : ¬ mayKeepOneDog true true false true false true true 0 := by unfold mayKeepOneDog; decide

/- 原文
第三十一条　除本条例第二十九条、第三十条规定的犬只禁入区域外，任何单位和个人可以决定其经营或者管理的场所禁止携带犬只进入。
-/

/- 单位和个人决定其场所是否禁止携犬进入的权限。除第二十九、三十条的犬只禁入区域外，单位和个人可以决定禁止携带犬只进入其经营或管理的场所 -/
def maySetVenueDogBan (alreadyInStatutoryBanArea operatesVenue managesVenue : Bool) : Prop :=
  alreadyInStatutoryBanArea = false ∧ (operatesVenue = true ∨ managesVenue = true)

theorem operatorOrManagerMaySetBan (operates manages : Bool) :
    maySetVenueDogBan false operates manages ↔ operates = true ∨ manages = true := by
  simp [maySetVenueDogBan]

example : maySetVenueDogBan false false true := by unfold maySetVenueDogBan; decide
example : ¬ maySetVenueDogBan false false false := by unfold maySetVenueDogBan; decide
example : ¬ maySetVenueDogBan true true false := by unfold maySetVenueDogBan; decide

end LocalLaw.«河北省».«邯郸市».«邯郸市养犬管理条例»
