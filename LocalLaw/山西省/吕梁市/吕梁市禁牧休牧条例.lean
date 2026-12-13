import Std

/- 《吕梁市禁牧休牧条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2022-01-20，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市禁牧休牧条例»

/- 原文
第八条　本市在下列区域实行禁牧：
（一）新造林地、未成林地、幼林地、特种用途林地和封山育林区；
（二）严重退化、沙化、盐碱化、水土流失以及生态脆弱区的林地和草地；
（三）自然保护区；
（四）法律、法规规定禁牧的其他区域。
-/

/- 第二项林草地和第三项自然保护区。自然保护区实行禁牧。第二项以林地或草地及所列情形为条件 -/
def grazingBanUnderItemsTwoOrThree
    (forestOrGrass severelyDegraded desertified salinized eroded
      ecologicallyFragile natureReserve : Bool) : Bool :=
  (forestOrGrass &&
    (severelyDegraded || desertified || salinized || eroded || ecologicallyFragile)) ||
    natureReserve

theorem degradedWoodOrGrassCovered (desertified salinized eroded fragile reserve : Bool) :
    grazingBanUnderItemsTwoOrThree true true desertified salinized eroded fragile reserve = true := by
  simp [grazingBanUnderItemsTwoOrThree]

example : grazingBanUnderItemsTwoOrThree true false false false false true false = true := by decide
example : grazingBanUnderItemsTwoOrThree false false true false false false false = false := by decide

/- 原文
第二十条　违反本条例规定，在实行禁牧休牧的区域和期限内放牧的，由市、县（市、区）人民政府林草主管部门责令停止放牧，给予警告，并对牲畜所有者处以每个羊单位十元罚款。
-/

/- 牲畜所有者罚款金额。违规放牧发生在实行禁牧休牧的区域和期限内，罚款按每个羊单位十元计算 -/
def grazingOwnerFineInYuan (inApplicableRegion inApplicablePeriod grazed : Bool)
    (sheepUnits : Nat) : Option Nat :=
  if inApplicableRegion && inApplicablePeriod && grazed then some (10 * sheepUnits)
  else none

theorem oneMoreSheepUnitAddsTen (units : Nat) :
    grazingOwnerFineInYuan true true true (units + 1) =
      (grazingOwnerFineInYuan true true true units).map (· + 10) := by
  simp [grazingOwnerFineInYuan, Nat.mul_add]

example : grazingOwnerFineInYuan true true true 7 = some 70 := by decide
example : grazingOwnerFineInYuan true false true 7 = none := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市禁牧休牧条例»
