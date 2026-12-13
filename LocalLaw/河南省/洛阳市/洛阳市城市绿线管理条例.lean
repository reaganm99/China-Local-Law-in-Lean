import Std

/- 《洛阳市城市绿线管理条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2018-04-16，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市城市绿线管理条例»

/- 原文
第四条　下列区域应当划定城市绿线：
（一）公园绿地、防护绿地、生产绿地、附属绿地；
（二）洛河、瀍河、涧河、伊河等生态廊道；
（三）邙山、周山、万安山等区域；
（四）郑西高铁、陇海铁路、焦柳铁路、310国道、二广高速、西南环高速等交通干道两侧的防护隔离区域；
（五）龙门风景名胜区、大遗址保护区、水源保护区等区域；
（六）其他对城市生态环境质量、居民休闲生活有直接影响的区域。
-/

/- 应当划定城市绿线的区域。前五项依条文列举的区域类型处理，第六项按对城市生态环境质量及居民休闲生活的直接影响处理。 -/
inductive GreenLineArea where
  | parkGreenSpace | protectionGreenSpace | productionGreenSpace | attachedGreenSpace
  | ecologicalCorridor | specifiedMountainArea | arterialTrafficBuffer | specifiedProtectedArea
  | other (directEffectOnEcology directEffectOnRecreation : Bool)
def requiresGreenLine : GreenLineArea → Bool
  | .parkGreenSpace | .protectionGreenSpace | .productionGreenSpace | .attachedGreenSpace
  | .ecologicalCorridor | .specifiedMountainArea | .arterialTrafficBuffer
  | .specifiedProtectedArea => true
  | .other ecology recreation => ecology && recreation
theorem attachedGreenSpaceRequiresGreenLine :
    requiresGreenLine .attachedGreenSpace = true := by decide
example : requiresGreenLine (.other true true) = true := by decide
example : requiresGreenLine (.other true false) = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市城市绿线管理条例»
