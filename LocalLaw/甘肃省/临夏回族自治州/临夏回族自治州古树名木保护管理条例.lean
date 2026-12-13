import Std

/- 《临夏回族自治州古树名木保护管理条例》
临夏回族自治州人民代表大会常务委员会 · 索引公布日 2021-07-09，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
-/

namespace LocalLaw.«甘肃省».«临夏回族自治州».«临夏回族自治州古树名木保护管理条例»

/- 原文
第十七条　古树名木认定公布后，应当划定保护范围。古树名木保护范围，由县（市）古树名木行政主管部门按照下列规定划定：
（一）古树：一级古树和名木，保护范围不小于树冠垂直投影外五米；二级古树，保护范围不小于树冠垂直投影外三米；三级古树和后续资源，保护范围不小于树冠垂直投影外两米。
（二）在城市建成区和其他特殊区域内的古树名木，保护范围根据实际情况划定。
-/

/- 古树名木认定公布后的保护范围划定。通常按类别设树冠垂直投影外最低距离，城市建成区或其他特殊区域依实际情况划定。 -/
inductive ProtectionClass where
  | firstOrFamous
  | second
  | thirdOrReserve

def protectionMargin (category : ProtectionClass) (special : Bool) (meters : Nat)
    (fitsLocalConditions : Prop) : Prop :=
  if special then fitsLocalConditions
  else
    match category with
    | .firstOrFamous => 5 ≤ meters
    | .second => 3 ≤ meters
    | .thirdOrReserve => 2 ≤ meters

theorem standard_first_class_requires_five (meters : Nat)
    (h : protectionMargin .firstOrFamous false meters True) : 5 ≤ meters :=
  h

example : protectionMargin .second false 3 False := by simp [protectionMargin]
example : ¬ protectionMargin .firstOrFamous false 4 True := by simp [protectionMargin]
example : protectionMargin .firstOrFamous true 4 True := by simp [protectionMargin]

/- 原文
第二十八条　违反本条例第十六条规定的，由县（市）古树名木行政主管部门责令停止违法行为，限期恢复原状，并处以每个标牌或者保护设施一百元以上五百元以下罚款；造成损失的，依法赔偿。
-/

/- 擅自移动、破坏古树名木标牌或保护设施的按件罚款。违反第十六条时并处每个标牌或者保护设施一百元以上、五百元以下罚款。 -/
def signFine (violatesArticle16 : Bool) (yuanPerItem : Nat) : Prop :=
  violatesArticle16 = true ∧ 100 ≤ yuanPerItem ∧ yuanPerItem ≤ 500

theorem signFine_at_most_five_hundred (violation : Bool) (yuanPerItem : Nat)
    (h : signFine violation yuanPerItem) : yuanPerItem ≤ 500 :=
  h.2.2

example : signFine true 100 := by
  unfold signFine
  decide
example : signFine true 500 := by
  unfold signFine
  decide
example : ¬ signFine true 501 := by
  unfold signFine
  decide
example : ¬ signFine false 100 := by
  unfold signFine
  decide

end LocalLaw.«甘肃省».«临夏回族自治州».«临夏回族自治州古树名木保护管理条例»


/- 《临夏回族自治州古树名木保护管理条例》
临夏回族自治州人民代表大会常务委员会 · 索引公布日 2021-07-09，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
-/

namespace LocalLaw.«甘肃省».«临夏回族自治州».«临夏回族自治州古树名木保护管理条例».Extra23

/- 原文
第二十三条　古树名木经济果树，在同级古树名木行政主管部门技术人员指导下采摘果实种子。
-/

/- 经济果树采摘的主管部门指导。古树名木中的经济果树采摘果实或种子，应经同级主管部门技术人员指导 -/
def heritageFruitHarvestSupervision (heritageEconomicFruitTree harvestingFruit harvestingSeed sameLevelAuthorityGuidance : Bool) : Bool :=
  heritageEconomicFruitTree && (harvestingFruit || harvestingSeed) && sameLevelAuthorityGuidance

theorem heritageFruitHarvestSupervisionBoundary :
    heritageFruitHarvestSupervision true true true true = true ∧ heritageFruitHarvestSupervision true true true false = false := by decide

example : heritageFruitHarvestSupervision true true true true = true := by decide
example : heritageFruitHarvestSupervision true true true false = false := by decide

end LocalLaw.«甘肃省».«临夏回族自治州».«临夏回族自治州古树名木保护管理条例».Extra23
