import Std

/-
《北京市永定河保护条例》 · 2025年11月28日通过，2026年1月1日起施行
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
-/

namespace LocalLaw.«北京市».«永定河保护»

/- 原文
第五条　市、有关区人民政府负责统筹协调永定河保护工作，将永定河保护工作纳入国民经济和社会发展规划，所需费用列入本级财政预算，推进本行政区域内永定河保护工作。

永定河流域实行河湖长制，分级分段落实永定河保护责任。
-/

-- 本模型只覆盖市、有关区人民政府纳入规划和列入预算的义务。
@[reducible]
def planningAndBudgetComply (includedInDevelopmentPlan includedInOwnBudget : Bool) : Prop :=
  includedInDevelopmentPlan = true ∧ includedInOwnBudget = true

theorem budgetRequiredDespitePlanning (includedInOwnBudget : Bool) :
    planningAndBudgetComply true includedInOwnBudget ↔ includedInOwnBudget = true := by
  simp [planningAndBudgetComply]

example : planningAndBudgetComply true true := by decide
example : ¬ planningAndBudgetComply true false := by decide
example : ¬ planningAndBudgetComply false true := by decide

/- 原文
第十五条　市生态环境部门会同有关部门编制全市生态环境分区管控方案，应当按照生态保护红线、环境质量底线、资源利用上线的要求，划定永定河流域范围内的生态环境管控单元，明确各管控单元的生态环境准入清单。

在流域内开展的各类开发建设活动，应当符合生态保护红线、环境质量底线、资源利用上线和生态环境准入清单的管控要求。
-/

-- 本模型只覆盖流域内开发建设活动的准入要求。
@[reducible]
def developmentComplies (redline qualityFloor resourceCeiling accessList : Bool) : Prop :=
  redline = true ∧ qualityFloor = true ∧ resourceCeiling = true ∧ accessList = true

theorem accessListRequired (accessList : Bool) :
    developmentComplies true true true accessList ↔ accessList = true := by
  simp [developmentComplies]

example : developmentComplies true true true true := by decide
example : ¬ developmentComplies true true true false := by decide
example : ¬ developmentComplies true false true true := by decide

end LocalLaw.«北京市».«永定河保护»


/- 《北京市永定河保护条例》
北京市人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
-/

namespace LocalLaw.«北京市».«本级».«北京市永定河保护条例».Extra62

/- 原文
第六十二条　本市在国家有关部门和海河流域管理机构的统筹指导下，与永定河流域上下游地区在生态环境、自然资源、水文水资源、水土保持、气象、自然灾害等方面加强联合监测和信息共享。
-/

/- 永定河跨区监测与信息共享。在国家和海河流域机构统筹下与上下游地区开展条列领域联合监测和信息共享 -/
def yongdingRegionalMonitoringCooperation (nationalAndBasinGuidance upstreamOrDownstreamPartner listedMonitoringField jointMonitoring informationSharing : Bool) : Bool :=
  nationalAndBasinGuidance && upstreamOrDownstreamPartner && listedMonitoringField && jointMonitoring && informationSharing

theorem yongdingRegionalMonitoringCooperationBoundary :
    yongdingRegionalMonitoringCooperation true true true true true = true ∧ yongdingRegionalMonitoringCooperation true true true true false = false := by decide

example : yongdingRegionalMonitoringCooperation true true true true true = true := by decide
example : yongdingRegionalMonitoringCooperation true true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市永定河保护条例».Extra62
