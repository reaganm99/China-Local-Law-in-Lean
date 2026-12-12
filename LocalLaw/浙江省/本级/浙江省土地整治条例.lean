import Std

/- 《浙江省土地整治条例》
浙江省人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2018-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
-/

namespace LocalLaw.«浙江省».«本级».«浙江省土地整治条例»

/- 原文
第十一条　禁止在下列区域内进行宜耕后备土地资源开发：
（一）二十五度以上的陡坡地；
（二）饮用水水源一级保护区和农村饮用水水源保护范围；
（三）自然保护区；
（四）重点生态功能区、生态环境敏感区和脆弱区；
（五）法律、法规、规章禁止的其他区域。
-/

/- 宜耕后备土地资源开发的禁止区域。坡度达到二十五度的陡坡地，或者属于本条所列任一其他区域，均禁止开发。坡度以非负整数角秒表示。 -/
def developmentBarred (slopeArcseconds : Nat)
    (drinkingWaterProtection natureReserve listedEcologicalZone otherProhibitedZone : Bool) :
    Bool :=
  decide (25 * 3600 ≤ slopeArcseconds) || drinkingWaterProtection || natureReserve ||
    listedEcologicalZone || otherProhibitedZone

theorem slopeAtThresholdBarsDevelopment
    (water reserve ecological other : Bool) :
    developmentBarred (25 * 3600) water reserve ecological other = true := by
  rfl

example : developmentBarred 89999 true false false false = true := by decide
example : developmentBarred 89999 false false false false = false := by decide

/- 原文
第二十七条　土地整治后形成的符合法律、法规规定条件的优质耕地应当划入基本农田储备区。
土地整治后新增耕地面积纳入补充耕地的指标管理，用于建设项目占用耕地的占补平衡。国家规定不得用于耕地占补平衡的，从其规定。
农用地整理和宜耕后备土地资源开发形成的新增耕地面积，不得折抵为建设用地指标。
-/

/- 土地整治形成的新增耕地用于占补平衡。新增耕地面积用于建设项目占用耕地的占补平衡，国家规定不得用于占补平衡的除外。 -/
def eligibleForBalanceUse (newCultivatedLandFromConsolidation nationallyProhibited : Bool) :
    Bool :=
  newCultivatedLandFromConsolidation && !nationallyProhibited

theorem nationalExceptionBarsBalanceUse (newLand : Bool) :
    eligibleForBalanceUse newLand true = false := by
  cases newLand <;> rfl

example : eligibleForBalanceUse true false = true := by decide
example : eligibleForBalanceUse true true = false := by decide
example : eligibleForBalanceUse false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省土地整治条例»
