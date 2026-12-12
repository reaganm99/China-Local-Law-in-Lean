import Std

/- 《新疆维吾尔自治区口岸经济发展促进条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区口岸经济发展促进条例»

/- 原文
第八条　自治区人民政府应当综合考虑区位特点、资源禀赋、产业基础和交通优势等因素，对全区口岸经济发展实施分类指导和规划，推动口岸优势互补、分工协作、错位发展，促进口岸经济与腹地城市经济社会协调联动发展。
-/

/- 自治区口岸经济发展指导和规划的考虑因素。以四项布尔输入表示条文明示的考虑因素，其他因素留在模型范围外。 -/
def planningFactors (location endowment industry transport : Bool) : Bool :=
  location && endowment && industry && transport

theorem missingEndowmentFails (location industry transport : Bool) :
    planningFactors location false industry transport = false := by
  cases location <;> rfl

example : planningFactors true true true true = true := rfl
example : planningFactors true true false true = false := rfl

/- 原文
第九条　自治区人民政府发展改革、口岸主管部门应当会同有关部门分别编制自治区口岸发展有关规划；口岸所在地的州、市（地）人民政府（行政公署）根据需要组织编制本行政区域口岸发展有关规划。
口岸发展有关规划应当与国土空间规划以及产业发展、生态环境、水资源等规划相衔接，并按照规定程序经批准后实施。
-/

/- 口岸发展有关规划实施前的程序。将规划衔接和依程序批准作为两个独立的前置条件。 -/
def planImplementationConditions (aligned approved : Bool) : Bool :=
  aligned && approved

theorem approvalRequiredForImplementation (aligned : Bool) :
    planImplementationConditions aligned false = false := by
  cases aligned <;> rfl

example : planImplementationConditions true true = true := rfl
example : planImplementationConditions false true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区口岸经济发展促进条例»
