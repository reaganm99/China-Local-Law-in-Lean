import Std

/- 《新疆维吾尔自治区信息化促进条例》
新疆维吾尔自治区人民代表大会常务委员会 · 施行日 2009-12-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区信息化促进条例»

/- 原文
第四条　县级以上人民政府应当加强信息化工作的领导，重视信息化促进工作，将信息化发展规划纳入本行政区域国民经济和社会发展规划，建立信息化工作领导协调机制，安排信息化专项资金，采取措施推动信息技术开发和应用，鼓励信息化人才的培养和引进，开展信息化知识的宣传、普及与教育，推进信息化进程。 
-/

/- 县级以上人民政府的规划、协调、经费和教育义务。核对规划纳入、协调机制、专项资金及知识宣传普及教育 -/
def article4AdministrativeMeasures (planIncluded coordinationEstablished specialFunds education : Bool) : Bool :=
  planIncluded && coordinationEstablished && specialFunds && education

theorem article4_missingSpecialFunds (planIncluded coordinationEstablished education : Bool) :
    article4AdministrativeMeasures planIncluded coordinationEstablished false education = false := by
  simp [article4AdministrativeMeasures]

example : article4AdministrativeMeasures true true true true = true := by decide
example : article4AdministrativeMeasures true true false true = false := by decide

/- 原文
第八条　县级以上人民政府信息化主管部门应当根据上一级信息化发展规划、本行政区域国民经济和社会发展规划，会同有关部门编制本行政区域信息化发展规划，报本级人民政府批准后实施。
编制信息化发展规划，应当通过公示、听证等方式广泛征求社会各方面意见。
-/

/- 地方信息化发展规划的编制和批准。以上一级规划及本地经济社会发展规划为依据，会同有关部门编制，广泛征求各方面意见，经本级政府批准后实施 -/
def article8PlanReady (upperPlan localDevelopmentPlan jointlyPrepared publicConsultation approved : Bool) : Bool :=
  upperPlan && localDevelopmentPlan && jointlyPrepared && publicConsultation && approved

theorem article8_requiresApproval (upperPlan localDevelopmentPlan jointlyPrepared publicConsultation : Bool) :
    article8PlanReady upperPlan localDevelopmentPlan jointlyPrepared publicConsultation false = false := by
  simp [article8PlanReady]

example : article8PlanReady true true true true true = true := by decide
example : article8PlanReady true true true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区信息化促进条例»
