import Std

/- 《内蒙古自治区促进边境地区高质量发展条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区促进边境地区高质量发展条例»

/- 原文
第五条　促进边境地区高质量发展，应当坚持政府主导、社会参与、自我发展，实行统筹兼顾与突出重点相结合、生态文明建设与经济发展相结合、基础设施建设与产业发展相结合、民族团结与边疆稳定相结合、政策扶持与社会多元投入相结合、多方帮扶与自力更生相结合。
-/

/- 发展政策的三项统筹原则。仅建模生态文明建设与经济发展、政策扶持与社会多元投入、多方帮扶与自力更生的三项结合 -/
def selectedPolicyPairings (ecologyAndEconomy supportAndInvestment aidAndSelfDevelopment : Bool) : Bool :=
  ecologyAndEconomy && supportAndInvestment && aidAndSelfDevelopment

theorem missingSelfDevelopmentPairFails (ecologyAndEconomy supportAndInvestment : Bool) :
    selectedPolicyPairings ecologyAndEconomy supportAndInvestment false = false := by
  simp [selectedPolicyPairings]

example : selectedPolicyPairings true true true = true := by decide
example : selectedPolicyPairings true false true = false := by decide

/- 原文
第二十一条　自治区人民政府及其有关部门应当统筹边境地区基础设施建设，将边境地区符合条件的基础设施建设项目优先纳入相关规划和计划；实施边境节点村镇基础设施提档升级工程，支持边境地区水电路讯一体化建设，实现抵边嘎查村、边防哨所、边境派出所和抵边警务室饮用水、电力、通信、广电普遍覆盖。
-/

/- 相关规划和计划的项目优先纳入。仅建模边境地区符合条件的基础设施建设项目的优先纳入条件 -/
def qualifiesForPlanningPriority (inRegion infrastructureProject eligible : Bool) : Bool :=
  inRegion && infrastructureProject && eligible

theorem eligibleRegionalInfrastructureQualifies (inRegion : Bool) :
    qualifiesForPlanningPriority inRegion true true = inRegion := by
  simp [qualifiesForPlanningPriority]

example : qualifiesForPlanningPriority true true true = true := by decide
example : qualifiesForPlanningPriority true true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区促进边境地区高质量发展条例»
