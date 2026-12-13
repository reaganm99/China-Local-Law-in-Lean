import Std

/- 《崇左市白头叶猴栖息地保护条例》
崇左市人民代表大会常务委员会 · 索引公布日 2021-08-10，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
-/

namespace LocalLaw.«广西壮族自治区».«崇左市».«崇左市白头叶猴栖息地保护条例»

/- 原文
第十九条　禁止在白头叶猴栖息地范围内的坡积裙开荒垦植，已开荒垦植的，应当逐步退出，恢复原有植被。
-/

/- 栖息地坡积裙既有开荒垦植处置。处于栖息地范围内的坡积裙已经开荒垦植时，应逐步退出并恢复原有植被。 -/
def meetsRestorationDuty (inHabitat onColluvialApron alreadyCultivated phasedExit vegetationRestored : Bool) : Bool :=
  !(inHabitat && onColluvialApron && alreadyCultivated) ||
    (phasedExit && vegetationRestored)

theorem withdrawalAloneIsInsufficient :
    meetsRestorationDuty true true true true false = false := by decide

example : meetsRestorationDuty true true true true true = true := by decide
example : meetsRestorationDuty true true true false true = false := by decide

/- 原文
第三十条　本条例下列用语的含义：
（一）坡积裙，是指在白头叶猴栖息的喀斯特石山斜坡下部和坡麓因面流作用堆积并围绕坡地边缘分布形成的裙边状地貌，是白头叶猴重要的活动区域。
（二）生态廊道，是指连通白头叶猴栖息地并为了白头叶猴迁移、扩散、基因交流等需要而划定或者建造的通道。
（三）夜宿地，是指白头叶猴夜间休息的场所。
-/

/- 坡积裙的地貌条件。按喀斯特石山坡下部或坡麓位置、面流堆积及沿坡地边缘形成裙边状地貌识别。 -/
def isColluvialApron (atHabitatKarstSlopeBase fromSheetFlow skirtAlongEdge : Bool) : Bool :=
  atHabitatKarstSlopeBase && fromSheetFlow && skirtAlongEdge

theorem sheetFlowDepositionIsRequired (atSlopeBase skirtAlongEdge : Bool) :
    isColluvialApron atSlopeBase false skirtAlongEdge = false := by
  simp [isColluvialApron]

example : isColluvialApron true true true = true := by decide
example : isColluvialApron true true false = false := by decide

end LocalLaw.«广西壮族自治区».«崇左市».«崇左市白头叶猴栖息地保护条例»
