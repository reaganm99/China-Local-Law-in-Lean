import Std

/- 《陇南市武都城区南北两山绿化条例》
陇南市人民代表大会常务委员会 · 索引公布日 2026-04-01，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
-/

namespace LocalLaw.«甘肃省».«陇南市».«陇南市武都城区南北两山绿化条例»

/- 原文
第四条　市、武都区人民政府应当加强对南北两山绿化工作的领导，将南北两山绿化作为生态文明建设的重要组成部分，纳入国民经济和社会发展规划，所需经费纳入本级财政预算。
市人民政府负责南北两山绿化的统筹协调、政策保障和监督管理等工作，研究解决绿化工作中的重大事项。
武都区人民政府是南北两山绿化工作的责任主体，负责南北两山绿化的规划、建设、保护、利用和管理工作。
相关乡（镇）人民政府、街道办事处组织实施南北两山范围内本辖区的植树造林、抚育管护、日常巡查、火情病虫害监测报告、绿化设施维护等工作，指导村（居）民委员会参与绿化工作。
-/

/- 规划与经费。市、武都区人民政府应把两山绿化纳入国民经济和社会发展规划，经费纳入本级财政预算。 -/
def satisfiesPlanningAndBudget (includedInDevelopmentPlan fundedInOwnBudget : Bool) : Bool :=
  includedInDevelopmentPlan && fundedInOwnBudget

theorem satisfiesPlanningAndBudgetRule (includedInDevelopmentPlan fundedInOwnBudget : Bool) :
    satisfiesPlanningAndBudget includedInDevelopmentPlan fundedInOwnBudget = (includedInDevelopmentPlan && fundedInOwnBudget) := by
  rfl

example : satisfiesPlanningAndBudget true true = true := by decide
example : satisfiesPlanningAndBudget false false = false := by decide

/- 原文
第十条　南北两山裸坡裸坎裸岩裸沟应当纳入重点生态修复工程，编制专项治理规划，采取工程措施和生物措施相结合的方式综合治理，提升水土保持能力。
（一）裸坡治理应当采取修筑集水小平台、改良栽植土壤、选用抗旱耐贫瘠的深根系乡土乔灌木本或者藤本植物进行生态修复；
（二）裸坎治理应当优先采用藤本植物进行垂直绿化，可参照裸坡的土壤改良与植被恢复方法实施；
（三）裸岩治理应当采用喷播，铺设蜂巢式纤维网种草及栽植藤本植物，或者浆砌片石骨架、水泥骨架、挡土墙、边坡等加固边坡后回填营养基质种草栽苗进行覆绿；
（四）裸沟治理应当依据沟道形态与规模，采取打堰筑坎修筑水泥坝等方式稳固沟体、集水分流，选用乡土深根、速生、抗旱、耐阴湿树种栽植。
-/

/- 重点生态修复工程范围。裸坡、裸坎、裸岩、裸沟应纳入重点生态修复工程并编制专项治理规划。 -/
def requiresRestorationPlanning (withinTwoHills bareSlope bareScarp bareRock bareGully : Bool) : Bool :=
  withinTwoHills && (bareSlope || bareScarp || bareRock || bareGully)

theorem requiresRestorationPlanningRule (withinTwoHills bareSlope bareScarp bareRock bareGully : Bool) :
    requiresRestorationPlanning withinTwoHills bareSlope bareScarp bareRock bareGully = (withinTwoHills && (bareSlope || bareScarp || bareRock || bareGully)) := by
  rfl

example : requiresRestorationPlanning true false false false true = true := by decide
example : requiresRestorationPlanning false false false false false = false := by decide

/- 原文
第十五条　南北两山绿化范围内应当建立林业有害生物常态化监测预警机制，加强检疫审查，防止外来有害生物入侵。推行联防联治，林地经营管护单位或者承包人应当根据预警信息和相关部门要求，采取有效措施对经营管护范围内的林地进行防治；跨区域、危害严重的林业有害生物，由市、武都区人民政府组织统一防治。
-/

/- 市、区统一组织防治的条件。跨区域且危害严重的林业有害生物，由市、武都区人民政府组织统一防治。 -/
def requiresJointGovernmentResponse (forestryPest crossRegional severeHarm : Bool) : Bool :=
  forestryPest && crossRegional && severeHarm

theorem requiresJointGovernmentResponseRule (forestryPest crossRegional severeHarm : Bool) :
    requiresJointGovernmentResponse forestryPest crossRegional severeHarm = (forestryPest && crossRegional && severeHarm) := by
  rfl

example : requiresJointGovernmentResponse true true true = true := by decide
example : requiresJointGovernmentResponse false false false = false := by decide

end LocalLaw.«甘肃省».«陇南市».«陇南市武都城区南北两山绿化条例»
