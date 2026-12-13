import Std

/- 《上饶市矿区生态修复与利用条例》
上饶市人民代表大会常务委员会 · 索引公布日 2025-08-15，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
-/

namespace LocalLaw.«江西省».«上饶市».«上饶市矿区生态修复与利用条例»

/- 原文
第十二条　在符合国土空间规划前提下，鼓励对生态修复后的矿区进行综合利用，因地制宜建设矿山公园、地质博物馆、植物园、湿地公园、休闲农业、观光绿道、体育场所等多元化主题项目，推动矿区生态修复与文化、旅游、体育、康养等产业融合发展。
-/

/- 修复后的矿区综合利用。在符合国土空间规划的前提下，鼓励对生态修复后的矿区进行综合利用 -/
def encouragedComprehensiveUse (ecologicallyRestored conformsToSpatialPlan : Bool) : Bool :=
  ecologicallyRestored && conformsToSpatialPlan

theorem encouragedUseRequiresRestorationAndPlanConformity
    (ecologicallyRestored conformsToSpatialPlan : Bool)
    (h : encouragedComprehensiveUse ecologicallyRestored conformsToSpatialPlan = true) :
    ecologicallyRestored = true ∧ conformsToSpatialPlan = true := by
  simpa [encouragedComprehensiveUse] using h

example : encouragedComprehensiveUse true true = true := by decide
example : encouragedComprehensiveUse true false = false := by decide

end LocalLaw.«江西省».«上饶市».«上饶市矿区生态修复与利用条例»
