import Std

/- 《宁波市地理信息资源管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2018-06-15，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301653220fc92014a
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市地理信息资源管理条例»

/- 原文
第八条　有关部门和单位应当按照地理信息资源目录，根据规定的职责分工，结合本级人民政府信息化发展规划和其他有关规划以及年度计划，编制地理信息数据年度采集计划，经征求本级政务信息资源主管部门和测绘地理信息主管部门意见后，向本级人民政府报告。法律、法规另有规定的，依照其规定执行。
市和区县（市）人民政府应当加强对地理信息数据年度采集计划中采集项目的统筹管理，避免重复采集。
-/

/- 第一款年度采集计划的报告程序。通常程序要求报告前征求本级政务信息资源主管部门和测绘地理信息主管部门意见，法律法规另有规定时适用其规定 -/
def regularPlanConsultationComplete (alternativeRule informationAuthorityConsulted surveyingAuthorityConsulted : Bool) : Bool :=
  !alternativeRule && informationAuthorityConsulted && surveyingAuthorityConsulted

theorem bothAuthoritiesConsulted (information surveying : Bool) :
    regularPlanConsultationComplete false information surveying = true ↔
      information = true ∧ surveying = true := by
  cases information <;> cases surveying <;> decide

example : regularPlanConsultationComplete false true true = true := by decide
example : regularPlanConsultationComplete false true false = false := by decide
example : regularPlanConsultationComplete true true true = false := by decide

/- 原文
第二十二条　市和区县（市)人民政府以及有关部门和单位应当及时组织对地理信息资源开发利用、公共服务、产业促进绩效状况等进行全面评估或者委托第三方评估，征求社会公众意见，并根据评估结果完善地理信息资源服务机制，调整优化产业发展重点、政策和措施。
-/

/- 评估路径、公众意见及后续调整。及时组织全面评估或委托第三方评估，并征求公众意见，按照评估结果完善服务机制及调整优化产业发展重点、政策和措施 -/
def evaluationProcessComplete
    (timelyFullEvaluation timelyThirdPartyEvaluation publicInput serviceUpdated industryAdjusted : Bool) : Bool :=
  (timelyFullEvaluation || timelyThirdPartyEvaluation) && publicInput && serviceUpdated && industryAdjusted

theorem thirdPartyStillRequiresPublicInput (ownEvaluation service industry : Bool) :
    evaluationProcessComplete ownEvaluation true false service industry = false := by
  decide +revert

example : evaluationProcessComplete false true true true true = true := by decide
example : evaluationProcessComplete true false true true false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市地理信息资源管理条例»
