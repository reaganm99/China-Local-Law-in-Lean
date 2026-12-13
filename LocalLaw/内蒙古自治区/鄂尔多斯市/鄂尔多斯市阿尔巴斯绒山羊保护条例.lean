import Std

/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2024-04-10，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市阿尔巴斯绒山羊保护条例»

/- 原文
第四条　市、有关旗区人民政府应当将阿尔巴斯绒山羊遗传资源保护和产业发展纳入本级国民经济和社会发展规划，所需经费列入本级财政预算，用于养殖基础设施建设、良种和优质羊绒补贴、品种选育、实验研究、品牌创建、市场培育等遗传资源保护、利用和产业发展。
-/

/- 市及有关旗区政府的规划与预算义务。本级规划纳入与本级预算列支均须满足 -/
def planningBudgetComplete (includedInPlan fundsInBudget : Bool) : Bool :=
  includedInPlan && fundsInBudget

theorem planningBudgetIncludesFunds (includedInPlan fundsInBudget : Bool)
    (h : planningBudgetComplete includedInPlan fundsInBudget = true) :
    fundsInBudget = true := by
  cases includedInPlan <;> cases fundsInBudget <;> simp_all [planningBudgetComplete]

example : planningBudgetComplete true true = true := by decide
example : planningBudgetComplete true false = false := by decide

/- 原文
第十条　市、有关旗区人民政府应当支持符合要求的单位和个人，依法申报国家级阿尔巴斯绒山羊遗传资源保种场、保护区和基因库。国家级保种场、保护区和基因库的管理按照国家有关规定执行。
-/

/- 首句的行政申报支持义务。符合要求且依法申报规定类别的单位或个人纳入支持范围 -/
def applicationSupportRequired
    (eligible lawfulApplication coveredCategory : Bool) : Bool :=
  eligible && lawfulApplication && coveredCategory

theorem ineligibleApplicantOutsideSupportDuty (lawfulApplication coveredCategory : Bool) :
    applicationSupportRequired false lawfulApplication coveredCategory = false := by
  rfl

example : applicationSupportRequired true true true = true := by decide
example : applicationSupportRequired true true false = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市阿尔巴斯绒山羊保护条例»


/- 《鄂尔多斯市阿尔巴斯绒山羊保护条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2024-04-10，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f609315e05128
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市阿尔巴斯绒山羊保护条例».Extra3

/- 原文
第三条　阿尔巴斯绒山羊遗传资源保护和产业发展应当坚持党委领导、政府主导、多元参与、保护优先、高效利用、科技支撑、绿色发展的原则，实现经济效益、社会效益和生态效益的统一。
-/

/- 治理主体原则。本条关于党委领导、政府主导和多元参与的原则共同适用。 -/
def followsResourceGovernance (partyLeadership governmentDirection diverseParticipation : Bool) : Bool :=
  partyLeadership && governmentDirection && diverseParticipation

theorem followsResourceGovernance_requires_partyLeadership (governmentDirection diverseParticipation : Bool) : followsResourceGovernance false governmentDirection diverseParticipation = false := by
  rfl

example : followsResourceGovernance true true true = true := by decide
example : followsResourceGovernance false true true = false := by decide

/- 原文
第六条　市、有关旗区人民政府对在阿尔巴斯绒山羊遗传资源保护、利用中做出显著成绩的单位和个人，按照有关规定给予表彰和奖励。
-/

/- 表彰奖励。市及有关旗区人民政府按有关规定对保护或利用中成绩显著的单位和个人给予表彰和奖励。 -/
def qualifiesForRecognition (responsibleGovernment eligibleEntity protectsOrUtilizes notableAchievement meetsRules : Bool) : Bool :=
  responsibleGovernment && eligibleEntity && protectsOrUtilizes && notableAchievement && meetsRules

theorem qualifiesForRecognition_requires_responsibleGovernment (eligibleEntity protectsOrUtilizes notableAchievement meetsRules : Bool) : qualifiesForRecognition false eligibleEntity protectsOrUtilizes notableAchievement meetsRules = false := by
  rfl

example : qualifiesForRecognition true true true true true = true := by decide
example : qualifiesForRecognition true true true false true = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市阿尔巴斯绒山羊保护条例».Extra3
