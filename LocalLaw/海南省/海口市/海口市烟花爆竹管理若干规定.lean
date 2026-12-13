import Std

/- 《海口市烟花爆竹管理若干规定》
海口市人民代表大会常务委员会 · 索引公布日 2020-10-14，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688821c1f14f3
-/

namespace LocalLaw.«海南省».«海口市».«海口市烟花爆竹管理若干规定»

/- 原文
第一条　为了加强烟花爆竹管理，保护和改善生态环境，保障公共安全和公民人身、财产安全，根据《中华人民共和国大气污染防治法》、国务院《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本规定。
-/

/- 立法目的。兼顾生态环境保护改善和公共及人身财产安全 -/
def hasEnvironmentalAndSafetyPurposes (environment publicSafety personalPropertySafety : Bool) : Bool :=
  environment && publicSafety && personalPropertySafety

theorem hasEnvironmentalAndSafetyPurposesExamples : hasEnvironmentalAndSafetyPurposes true true true = true ∧ hasEnvironmentalAndSafetyPurposes true false true = false := by decide

example : hasEnvironmentalAndSafetyPurposes true true true = true := by decide
example : hasEnvironmentalAndSafetyPurposes true false true = false := by decide

/- 原文
第四条　镇人民政府、街道办事处应当将烟花爆竹管理纳入社会治理工作，加强组织协调和指导监督。
居（村）民委员会、物业服务企业应当配合做好烟花爆竹管理的相关工作。
-/

/- 属地工作职责。镇政府、街道办事处承担纳入治理、组织协调和指导监督职责 -/
def townOrSubdistrictDuty (townGovernment subdistrictOffice : Bool) : Bool :=
  townGovernment || subdistrictOffice

theorem townOrSubdistrictDutyExamples : townOrSubdistrictDuty false true = true ∧ townOrSubdistrictDuty false false = false := by decide

example : townOrSubdistrictDuty false true = true := by decide
example : townOrSubdistrictDuty false false = false := by decide

/- 原文
第六条　本市下列区域禁止燃放烟花爆竹：
（一）绕城高速公路、212省道以北与海口市东、西行政界线围合的区域；
（二）由市人民政府划定并向社会公布的其他区域。
禁止燃放烟花爆竹的区域范围应当依法合理逐步扩大至本市行政区域。
市人民政府可以根据重污染天气预警情况，在本市行政区域范围内采取全面禁止燃放烟花爆竹的应急措施。
-/

/- 其他区域划定程序。市政府划定其他区域并向社会公布 -/
def additionalAreaDulyDesignated (municipalDesignation publicAnnouncement : Bool) : Bool :=
  municipalDesignation && publicAnnouncement

theorem additionalAreaDulyDesignatedExamples : additionalAreaDulyDesignated true true = true ∧ additionalAreaDulyDesignated true false = false := by decide

example : additionalAreaDulyDesignated true true = true := by decide
example : additionalAreaDulyDesignated true false = false := by decide

/- 原文
第七条　本规定第六条规定区域以外的下列地点，禁止燃放烟花爆竹：
（一）国家机关、档案馆、图书馆、博物馆、文化馆、体育馆以及文物保护单位所在地；
（二）幼儿园、学校、科研机构；
（三）医疗机构、养老机构；
（四）商业广场、集贸市场、文化娱乐场所；
（五）车站、码头、机场等交通枢纽以及铁路线路安全保护区内；
（六）输变电设施安全保护区内；
（七）加油站、液化石油气站等易燃易爆物品生产、储存单位；
（八）山林、风景名胜区等重点防火区；
（九）法律、法规规定以及市人民政府划定并公布的其他地点。
前款规定地点的产权人或者管理人应当依法明确该地点的禁止燃放范围并做好管理工作，在出入口或者显著位置设置警示标识。
-/

/- 警示标识位置。警示标识可以设置在出入口或显著位置 -/
def warningSignPlacement (entrance prominentLocation : Bool) : Bool :=
  entrance || prominentLocation

theorem warningSignPlacementExamples : warningSignPlacement false true = true ∧ warningSignPlacement false false = false := by decide

example : warningSignPlacement false true = true := by decide
example : warningSignPlacement false false = false := by decide

/- 原文
第八条　本规定第六条、第七条规定的禁止燃放烟花爆竹区域和地点以外的其他区域，除农历除夕、正月初一的全天以及其他每日的六时至二十二时外，其他时间禁止燃放烟花爆竹。
市人民政府可以根据法律、法规规定，结合实际情况调整前款规定的禁止燃放烟花爆竹时间，并向社会公布。
-/

/- 市政府调整时间程序。结合实际依法调整后应向社会公布 -/
def timeAdjustmentProceduralConditions (lawful localCircumstancesConsidered announced : Bool) : Bool :=
  lawful && localCircumstancesConsidered && announced

theorem timeAdjustmentProceduralConditionsExamples : timeAdjustmentProceduralConditions true true true = true ∧ timeAdjustmentProceduralConditions true true false = false := by decide

example : timeAdjustmentProceduralConditions true true true = true := by decide
example : timeAdjustmentProceduralConditions true true false = false := by decide

/- 原文
第十条　在重大公共庆典活动和其他节日期间，需要举办焰火晚会或者其他大型焰火燃放活动的，主办单位应当向公安部门提出申请，经批准后在指定时间、地点燃放。
-/

/- 主办单位申请程序。主办单位向公安部门申请并取得批准 -/
def organizerApprovalProcedure (appliedToPublicSecurity approved : Bool) : Bool :=
  appliedToPublicSecurity && approved

theorem organizerApprovalProcedureExamples : organizerApprovalProcedure true true = true ∧ organizerApprovalProcedure true false = false := by decide

example : organizerApprovalProcedure true true = true := by decide
example : organizerApprovalProcedure true false = false := by decide

/- 原文
第十一条　在本市经营烟花爆竹应当依法向应急管理行政主管部门申请取得烟花爆竹经营许可，并严格按照确定的经营场所、烟花爆竹种类和限制存放量经营，不得采购和销售非法生产、经营的烟花爆竹。
应急管理行政主管部门依法变更或者撤回已经生效的烟花爆竹经营许可，造成公民、法人或者其他组织财产损失的，应当依法给予补偿。
-/

/- 许可证变更或撤回补偿。主管部门依法变更或者撤回生效许可并造成财产损失的，应依法补偿 -/
def compensationTriggered (effectivePermit lawfulChange lawfulWithdrawal propertyLoss : Bool) : Bool :=
  effectivePermit && (lawfulChange || lawfulWithdrawal) && propertyLoss

theorem compensationTriggeredExamples : compensationTriggered true false true true = true ∧ compensationTriggered true false true false = false := by decide

example : compensationTriggered true false true true = true := by decide
example : compensationTriggered true false true false = false := by decide

/- 原文
第十二条　在本规定第六条、第七条规定的禁止燃放烟花爆竹区域和地点，不得销售烟花爆竹。
本市烟花爆竹经营场所的设置，由市人民政府及其相关部门结合实际情况依法决定。
-/

/- 经营场所设置决定。由市政府及其相关部门结合实际依法决定 -/
def salesSiteDecisionProcedure (competentMunicipalDecision localCircumstancesConsidered lawful : Bool) : Bool :=
  competentMunicipalDecision && localCircumstancesConsidered && lawful

theorem salesSiteDecisionProcedureExamples : salesSiteDecisionProcedure true true true = true ∧ salesSiteDecisionProcedure false true true = false := by decide

example : salesSiteDecisionProcedure true true true = true := by decide
example : salesSiteDecisionProcedure false true true = false := by decide

/- 原文
第十四条　禁止携带烟花爆竹搭乘公共交通工具。
禁止邮寄烟花爆竹，禁止在托运的行李、包裹、邮件中夹带烟花爆竹。
-/

/- 公共运输禁止行为。随身携带乘公共交通、邮寄或在托运物中夹带均在禁止之列 -/
def transportProhibitionApplies (carriedOnPublicTransit mailed includedInConsignment : Bool) : Bool :=
  carriedOnPublicTransit || mailed || includedInConsignment

theorem transportProhibitionAppliesExamples : transportProhibitionApplies false false true = true ∧ transportProhibitionApplies false false false = false := by decide

example : transportProhibitionApplies false false true = true := by decide
example : transportProhibitionApplies false false false = false := by decide

/- 原文
第十五条　任何单位和个人对违反本规定的行为有权进行劝阻，并可以通过12345市民服务热线或者直接向公安等有关部门投诉和举报。有关部门应当及时处理，对投诉人或者举报人的信息予以保密，并可以视情形给予适当奖励。
-/

/- 投诉举报渠道。可以通过市民服务热线或直接向公安等有关部门投诉举报 -/
def hasComplaintRoute (viaHotline viaCompetentAuthority : Bool) : Bool :=
  viaHotline || viaCompetentAuthority

theorem hasComplaintRouteExamples : hasComplaintRoute true false = true ∧ hasComplaintRoute false false = false := by decide

example : hasComplaintRoute true false = true := by decide
example : hasComplaintRoute false false = false := by decide

end LocalLaw.«海南省».«海口市».«海口市烟花爆竹管理若干规定»
