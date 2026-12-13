import Std

/- 《商丘市中心城区河道保护管理条例》
商丘市人民代表大会常务委员会 · 索引公布日 2023-06-27，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
-/

namespace LocalLaw.«河南省».«商丘市».«商丘市中心城区河道保护管理条例»

/- 原文
第五条　城区河道管理实行河（湖）长制，落实城区河道保护管理属地责任，分级分段负责城区内河道的水资源保护、水域岸线管理、水污染防治、水环境治理和水生态修复等工作。
-/

/- 城区河道属地分工。城区河道在河湖长制下落实属地责任，分级分段承担所列保护治理工作。 -/
def urbanRiverWork (riverChief territorial byLevel bySegment waterResources shoreline pollution environment ecology : Bool) : Bool :=
  riverChief && territorial && byLevel && bySegment && waterResources &&
    shoreline && pollution && environment && ecology

theorem segmentResponsibilityRequired (water shore pollution environment ecology : Bool) :
    urbanRiverWork true true true false water shore pollution environment ecology = false := rfl

example : urbanRiverWork true true true true true true true true true = true := rfl
example : urbanRiverWork true false true true true true true true true = false := rfl

end LocalLaw.«河南省».«商丘市».«商丘市中心城区河道保护管理条例»
