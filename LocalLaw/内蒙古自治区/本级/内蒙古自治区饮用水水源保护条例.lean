import Std

/- 《内蒙古自治区饮用水水源保护条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-09-19，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区饮用水水源保护条例»

/- 原文
第十条　自治区落实饮用水水源保护区制度。饮用水水源保护区分为一级保护区和二级保护区；必要时，可以在饮用水水源保护区外围划定一定区域作为准保护区。
饮用水水源保护区，是指为了保护集中供水的地表水水源和地下水水源安全而划定的予以特殊保护、防止污染和破坏的水域以及相关陆域。
-/

/- 准保护区划定。将是否必要及拟划区域是否在保护区外围作为划定条件。 -/
def mayDesignateQuasiZone (necessary outside : Bool) : Bool :=
  necessary && outside

theorem noQuasiZoneInside (necessary : Bool) :
    mayDesignateQuasiZone necessary false = false := by
  cases necessary <;> rfl

example : mayDesignateQuasiZone true true = true := by decide
example : mayDesignateQuasiZone false true = false := by decide

/- 原文
第二十三条　旗县级以上人民政府应当加强饮用水应急水源或者备用水源的建设与保护，发生水源污染等事件导致饮用水供应中断时，应当及时启用饮用水应急水源或者备用水源，保障城乡居民饮用水供应。
饮用水应急水源或者备用水源管理单位应当维护供水设施，发生突发事件时，保障饮用水应急水源或者备用水源正常启用。
-/

/- 饮用水供应中断的应急启用。旗县级以上人民政府在水源污染等事件造成饮用水供应中断时及时启用应急或备用水源。 -/
def activationRequired (countyOrAbove eventCausedInterruption supplyInterrupted : Bool) : Bool :=
  countyOrAbove && eventCausedInterruption && supplyInterrupted

theorem noActivationTriggerWithoutInterruption (countyOrAbove eventCausedInterruption : Bool) :
    activationRequired countyOrAbove eventCausedInterruption false = false := by
  cases countyOrAbove <;> cases eventCausedInterruption <;> rfl

example : activationRequired true true true = true := by decide
example : activationRequired true false true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区饮用水水源保护条例»
