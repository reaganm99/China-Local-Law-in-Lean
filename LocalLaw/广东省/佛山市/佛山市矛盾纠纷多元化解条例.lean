import Std

/- 《佛山市矛盾纠纷多元化解条例》
佛山市人民代表大会常务委员会 · 索引公布日 2024-04-07，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
-/

namespace LocalLaw.«广东省».«佛山市».«佛山市矛盾纠纷多元化解条例»

/- 原文
第四条　市、区平安建设组织协调机构在同级党委领导下负责统一部署、组织协调、指导监督辖区内的矛盾纠纷多元化解工作，引导社会力量参与矛盾纠纷多元化解工作，督促相关部门落实矛盾纠纷化解职责。
平安建设组织协调机构应当推动相关信息系统的对接，实现矛盾纠纷数据的整合；依托社会治安综合治理中心，整合调解力量资源，建立健全矛盾纠纷多元化解工作机制，强化一站式多元化解矛盾纠纷功能，逐步推进矛盾纠纷分级分类分办工作，完善矛盾纠纷受理、派单、办理、答复、督办、办结、回访、评价等环节的工作流程，实现矛盾纠纷处置的闭环运行。
-/

/- 第二款闭环工作流程。完善受理、派单、办理、答复、督办、办结、回访、评价等环节。 -/
def resolutionWorkflowComplete (received assigned handled replied supervised closed revisited evaluated : Bool) : Bool := received && assigned && handled && replied && supervised && closed && revisited && evaluated
theorem resolutionWorkflowCompleteCases : resolutionWorkflowComplete true true true true true true true true = true ∧ resolutionWorkflowComplete true true true true true true false true = false := by decide
example : resolutionWorkflowComplete true true true true true true true true = true := by decide
example : resolutionWorkflowComplete true true true true true true false true = false := by decide

/- 原文
第八条　各级人民政府及相关部门、街道办事处应当依法建立健全矛盾纠纷排查预警机制，开展矛盾纠纷常态化排查，及时发现矛盾纠纷线索，科学研判预警矛盾纠纷风险隐患，做到矛盾纠纷早发现、早分析、早预防、早处置。
各级人民政府及相关部门、街道办事处应当将矛盾纠纷排查预警化解纳入网格化管理，组织相关部门、基层群众性自治组织、调解组织、网格员、信息员、村（居）工作者、村（居）法律顾问、志愿者等开展矛盾纠纷预防、排查和化解工作，重点排查婚姻家庭、邻里关系、房产物业、人身损害、民事合同、民间借贷、资源权属、医疗卫生、治安管理、城市管理等领域的矛盾纠纷，做到提前预防、及时化解。
-/

/- 第一款排查预警。有关主体建立排查预警机制，开展常态化排查并研判预警风险。 -/
def routineDisputeRiskWork (mechanism routineChecks riskAssessmentAndWarning : Bool) : Bool := mechanism && routineChecks && riskAssessmentAndWarning
theorem routineDisputeRiskWorkCases : routineDisputeRiskWork true true true = true ∧ routineDisputeRiskWork true false true = false := by decide
example : routineDisputeRiskWork true true true = true := by decide
example : routineDisputeRiskWork true false true = false := by decide

end LocalLaw.«广东省».«佛山市».«佛山市矛盾纠纷多元化解条例»
