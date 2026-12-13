import Std

/- 《柳州市天然水域垂钓管理规定》
柳州市人民代表大会常务委员会 · 索引公布日 2022-12-14，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440
-/

namespace LocalLaw.«广西壮族自治区».«柳州市».«柳州市天然水域垂钓管理规定»

/- 原文
第七条　禁止垂钓国家、自治区重点保护水生野生动物。
垂钓应当主动避让小于最低可钓标准的幼体及禁钓品种，对误钓的应当立即放回原水体，外来入侵物种除外。垂钓区域内渔业资源的保护品种、最低可钓标准按照国家、自治区有关规定执行。
-/

/- 误钓后放回原水体义务。误钓低于最低可钓标准的幼体或禁钓品种时，应立即放回原水体，外来入侵物种适用本款例外。 -/
def immediateReturnToOriginalWaterRequired
    (accidentallyCaught undersizedJuvenile prohibitedSpecies invasiveAlienSpecies : Bool) : Bool :=
  accidentallyCaught && (undersizedJuvenile || prohibitedSpecies) && !invasiveAlienSpecies

theorem invasiveSpeciesExceptedFromReleaseDuty :
    immediateReturnToOriginalWaterRequired true false true true = false := rfl

example : immediateReturnToOriginalWaterRequired true true false false = true := rfl
example : immediateReturnToOriginalWaterRequired true false false false = false := rfl

/- 原文
第十四条　柳江河道白露大桥起至红花水电站大坝止的主河道及其范围内的市区支流河道的水域，由市城市管理综合执法主管部门进行处罚；其他水域，由渔业行政主管部门进行处罚。
-/

/- 按水域划分处罚机关。白露大桥至红花水电站大坝之间的柳江主河道及该范围内的市区支流由市城市管理综合执法主管部门处罚，其余水域由渔业行政主管部门处罚。 -/
inductive LiuzhouWaterArea where
  | specifiedMainReach | urbanTributaryWithinReach | other

inductive FishingPenaltyAuthority where
  | municipalUrbanManagementEnforcement | fisheriesAdministration

def fishingPenaltyAuthority : LiuzhouWaterArea → FishingPenaltyAuthority
  | .specifiedMainReach | .urbanTributaryWithinReach => .municipalUrbanManagementEnforcement
  | .other => .fisheriesAdministration

theorem urbanTributaryEnforcementAuthority :
    fishingPenaltyAuthority .urbanTributaryWithinReach = .municipalUrbanManagementEnforcement := rfl

example : fishingPenaltyAuthority .specifiedMainReach = .municipalUrbanManagementEnforcement := rfl
example : fishingPenaltyAuthority .other = .fisheriesAdministration := rfl

end LocalLaw.«广西壮族自治区».«柳州市».«柳州市天然水域垂钓管理规定»
