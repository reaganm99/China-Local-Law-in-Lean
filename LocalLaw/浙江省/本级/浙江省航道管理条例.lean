import Std

/- 《浙江省航道管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
-/

namespace LocalLaw.«浙江省».«本级».«浙江省航道管理条例»

/- 原文
第十条　与航道通航条件有关的涉航建筑物（包括拦、跨（穿）、临航道建筑物）不符合航道规划等级的通航标准和技术规范的，县级以上人民政府应当按照航道规划明确改建或者重建的具体计划，并组织实施或者监督建筑物权属单位改建或者重建。
桥梁等跨航道建筑物新建投入使用，替代原有不符合通航要求的建筑物功能后，原有建筑物应当及时拆除，拆除经费列入新建项目预算。
-/

/- 第十条两款的改建重建和拆除条件。涉航建筑物与通航条件相关且不符合规划等级要求时，县级以上人民政府应明确改建或重建计划并组织实施或监督权属单位实施。新建跨航道建筑物投入使用并替代原有不合规建筑物功能后，原建筑物须及时拆除，拆除经费须列入新建项目预算。 -/
def requiresRebuildingPlan (affectsNavigation meetsPlannedGrade : Bool) : Bool :=
  affectsNavigation && !meetsPlannedGrade

def requiresRemovalAndBudget
    (newCrossingInUse replacesOldFunction oldMeetsNavigation : Bool) : Bool :=
  newCrossingInUse && replacesOldFunction && !oldMeetsNavigation

theorem removalAndBudgetIff (inUse replaced compliant : Bool) :
    requiresRemovalAndBudget inUse replaced compliant = true ↔
      inUse = true ∧ replaced = true ∧ compliant = false := by
  cases inUse <;> cases replaced <;> cases compliant <;>
    decide

example : requiresRebuildingPlan true false = true := by decide
example : requiresRemovalAndBudget true true false = true := by decide
example : requiresRemovalAndBudget true false false = false := by decide

/- 原文
第十三条　内河航道规划已明确提升航道等级，并且等级提升需要拓宽航道的，县级以上人民政府应当组织交通运输、自然资源、水行政等部门对航道需要拓宽的区域，根据规划等级的通航标准和技术规范要求划定航道建筑控制区的范围。
在航道建筑控制区内，除必要的水工程、环境监测等设施外，不得规划、建设永久性建筑物（含构筑物）或者其他设施。
-/

/- 第十三条控制区划定及建设限制。规划明确提升内河航道等级且需拓宽时，县级以上人民政府应组织有关部门按规划等级标准规范划定控制区。区内规划或建设永久性建筑物及其他设施时，排除必要的水工程、环境监测等设施。 -/
def mustDelineateControlZone (plannedInlandUpgrade needsWidening : Bool) : Bool :=
  plannedInlandUpgrade && needsWidening

def prohibitedInControlZone
    (inside planningOrBuilding coveredStructureOrFacility necessaryFacility : Bool) : Bool :=
  inside && planningOrBuilding && coveredStructureOrFacility && !necessaryFacility

theorem necessaryFacilityExcluded (inside work covered : Bool) :
    prohibitedInControlZone inside work covered true = false := by
  simp [prohibitedInControlZone]

example : mustDelineateControlZone true false = false := by decide
example : prohibitedInControlZone true true true false = true := by decide
example : prohibitedInControlZone false true true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省航道管理条例»
