import Std

/- 《新乡市河道保护管理条例》
新乡市人民代表大会常务委员会 · 索引公布日 2022-11-15，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
-/

namespace LocalLaw.«河南省».«新乡市».«新乡市河道保护管理条例»

/- 原文
第十三条　河道保护与管理规划应当包括河道现状分析，水域岸线空间管控、防洪、供水、生态环境保护、水资源消耗总量和强度的总体要求，保护和治理目标、任务和措施以及责任主体，允许或者限制、禁止开发利用的项目等内容。
-/

/- 河道保护与管理规划。规划应载明现状分析、各项总体要求、保护治理安排和开发利用分类项目。 -/
structure RiverPlanContents where
  currentConditions : Bool
  shorelineSpatialControls : Bool
  floodControl : Bool
  waterSupply : Bool
  ecologicalProtection : Bool
  totalWaterConsumption : Bool
  waterConsumptionIntensity : Bool
  protectionGoals : Bool
  tasks : Bool
  measures : Bool
  responsibleParties : Bool
  developmentProjectClassifications : Bool

def completeRiverPlan (plan : RiverPlanContents) : Bool :=
  plan.currentConditions && plan.shorelineSpatialControls && plan.floodControl &&
    plan.waterSupply && plan.ecologicalProtection && plan.totalWaterConsumption &&
    plan.waterConsumptionIntensity && plan.protectionGoals && plan.tasks &&
    plan.measures && plan.responsibleParties && plan.developmentProjectClassifications

theorem riverPlanRequiresConsumptionIntensity (plan : RiverPlanContents)
    (h : plan.waterConsumptionIntensity = false) :
    completeRiverPlan plan = false := by
  simp [completeRiverPlan, h]

example : completeRiverPlan
    ⟨true, true, true, true, true, true, true, true, true, true, true, true⟩ = true := by decide
example : completeRiverPlan
    ⟨true, true, true, true, true, true, true, true, true, false, true, true⟩ = false := by decide

/- 原文
第十九条　在堤防安全保护区内，禁止打井、钻探、爆破、挖筑鱼塘、采石、取土及其他危害堤防安全的活动。
-/

/- 堤防安全保护区的活动禁止。保护区内禁止本条列明的活动及其他危害堤防安全的活动。 -/
inductive LeveeActivity where
  | wellDigging
  | drilling
  | blasting
  | fishPondExcavation
  | stoneQuarrying
  | earthRemoval
  | other (endangersLeveeSafety : Bool)

def prohibitedLeveeActivity (insideProtectionZone : Bool) (activity : LeveeActivity) : Bool :=
  insideProtectionZone && match activity with
    | .other endangers => endangers
    | _ => true

theorem harmfulOtherActivityProhibited :
    prohibitedLeveeActivity true (.other true) = true := by decide

example : prohibitedLeveeActivity true .wellDigging = true := by decide
example : prohibitedLeveeActivity false .wellDigging = false := by decide
example : prohibitedLeveeActivity true (.other false) = false := by decide

end LocalLaw.«河南省».«新乡市».«新乡市河道保护管理条例»
