import Std

/- 《徐州市节约用水条例》
徐州市人民代表大会常务委员会 · 索引公布日 2020-12-09，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市节约用水条例»

/- 原文
第二十五条　现制现售饮用水经营单位、使用净化水设备并产生尾水的单位，应当安装尾水回收设施，对尾水进行利用，不得直接排入污水管网。
-/

/- 尾水回收与利用。对现制现售饮用水经营单位和使用净化水设备且产生尾水的单位，检查设施、利用和禁止直排三项要求。 -/
def tailwaterRuleApplies (onSiteWaterSeller usesPurifier generatesTailwater : Bool) : Bool :=
  onSiteWaterSeller || (usesPurifier && generatesTailwater)

def satisfiesTailwaterRule (onSiteWaterSeller usesPurifier generatesTailwater
    installedRecovery reusesTailwater directlyDischargesToSewer : Bool) : Bool :=
  !tailwaterRuleApplies onSiteWaterSeller usesPurifier generatesTailwater ||
    (installedRecovery && reusesTailwater && !directlyDischargesToSewer)

theorem directSewerDischargeViolatesTailwaterRule
    (seller purifier tailwater : Bool)
    (covered : tailwaterRuleApplies seller purifier tailwater = true) :
    satisfiesTailwaterRule seller purifier tailwater true true true = false := by
  simp [satisfiesTailwaterRule, covered]

example : satisfiesTailwaterRule true false false true true false = true := by decide
example : satisfiesTailwaterRule false true true true false false = false := by decide
example : satisfiesTailwaterRule false true false false false true = true := by decide

/- 原文
第三十四条　再生水应当纳入水资源统一配置。水行政主管部门应当根据本条例，对有条件使用再生水的，在下达用水计划时，优先配置再生水。对无正当理由未使用或者使用量未达到要求的计划用水户，应当核减其下一年度常规水源的用水计划。
-/

/- 次年常规水源用水计划核减。检查是否为计划用水户、是否有正当理由，以及是否未使用再生水或使用量未达到要求。 -/
def mustReduceNextConventionalWaterPlan
    (plannedUser justified usedReclaimedWater metUsageRequirement : Bool) : Bool :=
  plannedUser && !justified && (!usedReclaimedWater || !metUsageRequirement)

theorem insufficientReuseStillRequiresReduction :
    mustReduceNextConventionalWaterPlan true false true false = true := by decide

example : mustReduceNextConventionalWaterPlan true false false false = true := by decide
example : mustReduceNextConventionalWaterPlan true true true false = false := by decide
example : mustReduceNextConventionalWaterPlan false false false false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市节约用水条例»
