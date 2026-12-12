import Std

/- 《黄南藏族自治州草原保护条例》
黄南藏族自治州人民代表大会常务委员会 · 索引公布日 2020-07-01，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
-/

namespace LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州草原保护条例»

/- 原文
第三条　自治州、县（自治县）人民政府组织编制草原保护、建设、利用规划时，应当根据国家和省草原保护规划，划定重点保护区、一般保护区，规定差别化保护标准和措施，向社会公布后组织实施，并建立地方财政投入、补偿和建设机制，保障草原生态保护工作所需经费。
-/

/- 草原规划的公布后实施及经费保障。草原保护、建设、利用规划应公布后实施，并建立地方财政投入、补偿和建设机制以保障所需经费。 -/
def article3PlanningRequirements (implemented priorPublication fiscalInvestment compensation construction fundsSecured : Bool) : Bool :=
  (!implemented || priorPublication) && (fiscalInvestment && compensation && construction && fundsSecured)

theorem implementation_requires_prior_publication (a b c d : Bool) :
    article3PlanningRequirements true false a b c d = false := by
  simp [article3PlanningRequirements]

example : article3PlanningRequirements true true true true true true = true := by decide
example : article3PlanningRequirements true true true true true false = false := by decide

/- 原文
第十九条　组织举办旅游、民族运动会、物资交流会、宗教法会等活动临时占用草原的，主办方应当按照规定程序报批，并采取草原植被保护措施，集中收集处理废弃物，防止污染草原生态环境。
-/

/- 活动临时占用草原的主办方义务。临时占用草原举办活动时，主办方应按规定程序报批，采取植被保护措施并集中收集处理废弃物。 -/
def article19EventRequirements (temporaryOccupation submittedForApproval protectsVegetation handlesWaste : Bool) : Bool :=
  !temporaryOccupation || (submittedForApproval && protectsVegetation && handlesWaste)

theorem temporary_event_requires_waste_handling (submitted protects : Bool) :
    article19EventRequirements true submitted protects false = false := by
  simp [article19EventRequirements]

example : article19EventRequirements true true true true = true := by decide
example : article19EventRequirements true false true true = false := by decide

end LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州草原保护条例»
