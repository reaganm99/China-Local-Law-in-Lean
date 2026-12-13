import Std

/- 《重庆市实施《中华人民共和国渔业法》办法》
重庆市人民代表大会常务委员会 · 索引公布日 2024-05-30，施行日 2024-05-30
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
-/

namespace LocalLaw.«重庆市».«本级».«重庆市实施《中华人民共和国渔业法》办法»

/- 原文
第二十九条　在渔业水域或与其相邻的区域，进行爆破、勘探、施工作业、销毁爆炸物等，对渔业资源有影响的，作业单位应当采取相应措施，防止或者减少对渔业资源的损害，造成渔业资源损失的，应当赔偿。
因卫生防疫和驱除病虫害等需向渔业水域投放药物的，实施单位应当采取措施，防止或者减少对渔业资源的损害。
-/

/- 保护渔业资源与赔偿。水域或邻近区域相关作业如影响渔业资源，须防止减损，造成损失须赔偿；卫生防疫或除害等投放活动同样须采取保护措施。仅建模义务触发。 -/
def fisheryWorkObligations (inOrNearFishery qualifyingWork affectsResources causesLoss : Bool) :
    Bool × Bool :=
  (inOrNearFishery && qualifyingWork && affectsResources,
   inOrNearFishery && qualifyingWork && affectsResources && causesLoss)
def fisheryTreatmentMitigationRequired (fisheryWaters qualifyingHealthOrPestTreatment : Bool) : Bool :=
  fisheryWaters && qualifyingHealthOrPestTreatment
theorem fisheryResourceProtectionAndCompensation :
    fisheryWorkObligations true true true true = (true, true) := by rfl
example : fisheryWorkObligations true true true false = (true, false) := by decide
example : fisheryWorkObligations false true true true = (false, false) := by decide
example : fisheryTreatmentMitigationRequired true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市实施《中华人民共和国渔业法》办法»
