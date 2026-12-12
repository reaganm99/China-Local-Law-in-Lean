import Std

/- 《宁波市征收集体所有土地房屋补偿条例》
宁波市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市征收集体所有土地房屋补偿条例»

/- 原文
第三十条　被补偿人的可安置面积依照本条例第二十四条认定的征地房屋补偿信息确定，但每户可安置面积最高不超过建筑面积二百五十平方米的高限安置标准。
区（县、市）人民政府按照每户可安置人口人均建筑面积不少于四十平方米确定低限安置标准。每户可安置人口被征地住宅用房人均建筑面积低于低限安置标准的，按照低限安置标准确定可安置面积，可以不受高限安置标准限制。
-/

/- 第三十条低限例外。按家庭人均建筑面积判断是否适用低限，例外分支允许突破二百五十平方米 -/
def settlementArea (recognized people localMinimum : Nat) : Nat :=
  if recognized < people * localMinimum then people * localMinimum
  else min recognized 250

theorem areaBelowMinimum (recognized people localMinimum : Nat)
    (h : recognized < people * localMinimum) :
    settlementArea recognized people localMinimum = people * localMinimum := by
  simp [settlementArea, h]

example : settlementArea 280 8 40 = 320 := by decide
example : settlementArea 280 2 40 = 250 := by decide

/- 原文
第四十五条　住宅用房被补偿人选择货币补偿方式的，应当根据临时安置费标准，给予其六个月的临时安置费补助；选择提供安置房、迁建安置方式并自行安排过渡的，除给予本条例第三十七条规定的临时安置费外，应当再分别给予其六个月、十二个月的临时安置费补助。
-/

/- 第四十五条补助月数。按住宅补偿方式和自行过渡情况确定补助月数 -/
inductive ResidentialCompensation where
  | money | replacementHousing | relocation

def subsidyMonths (method : ResidentialCompensation) (selfArranged : Bool) : Option Nat :=
  match method, selfArranged with
  | .money, _ => some 6
  | .replacementHousing, true => some 6
  | .relocation, true => some 12
  | _, false => none

theorem relocationAddsSixMonths :
    subsidyMonths .relocation true =
      (subsidyMonths .replacementHousing true).map (· + 6) := by rfl

example : subsidyMonths .money false = some 6 := by decide
example : subsidyMonths .relocation false = none := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市征收集体所有土地房屋补偿条例»
