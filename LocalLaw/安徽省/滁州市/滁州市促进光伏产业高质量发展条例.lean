import Std

/- 《滁州市促进光伏产业高质量发展条例》
滁州市人民代表大会常务委员会 · 索引公布日 2024-12-02，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
-/

namespace LocalLaw.«安徽省».«滁州市».«滁州市促进光伏产业高质量发展条例»

/- 原文
第十一条　协同推进“先进光伏+新型储能”产业集群建设，推动新型储能关键技术突破，促进储能产业发展。
-/

/- 先进光伏和新型储能产业发展。同时检查产业集群协同建设、推动关键技术突破和促进储能产业发展的安排。 -/
def storageActions (clusterCoordination technologyDevelopment industryPromotion : Bool) : Bool :=
  clusterCoordination && technologyDevelopment && industryPromotion

theorem missingStorageResearch (clusterCoordination industryPromotion : Bool) :
    storageActions clusterCoordination false industryPromotion = false := by
  simp [storageActions]

example : storageActions true true true = true := by decide
example : storageActions true true false = false := by decide

/- 原文
第十六条　科技部门会同发展和改革、工业和信息化等部门支持光伏领域研发中心、创新中心等研发平台建设，推动关键材料、检测装备和高端制造等应用研究与开发。
-/

/- 光伏领域研发平台与应用研究。检查科技部门是否会同有关部门支持研发平台建设，并推动条文所列方向的应用研究与开发。 -/
def researchActions (coordination platformSupport materials testingEquipment advancedManufacturing : Bool) : Bool :=
  coordination && platformSupport && materials && testingEquipment && advancedManufacturing

theorem requiresDepartmentCoordination (platformSupport materials testingEquipment advancedManufacturing : Bool) :
    researchActions false platformSupport materials testingEquipment advancedManufacturing = false := by
  simp [researchActions]

example : researchActions true true true true true = true := by decide
example : researchActions true true true false true = false := by decide

end LocalLaw.«安徽省».«滁州市».«滁州市促进光伏产业高质量发展条例»
