import Std

/- 《白银市城市地下综合管廊管理办法》
白银市人民代表大会常务委员会 · 索引公布日 2018-10-15，施行日 2018-10-15
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
-/

namespace LocalLaw.«甘肃省».«白银市».«白银市城市地下综合管廊管理办法»

/- 原文
第三条　本办法所称的管廊，是指在城市地下用于集中敷设电力、有线电视、通信（含监控线路）、燃气、供热、供水、排水、中水、交通信号等公用设施管线的构筑物及其附属设施。附属设施包括用于维护管廊正常运行的排水、通风、照明、电气、通信、消防、安全监测系统等设施。
-/

/- 管廊定义。选取城市地下、集中敷设公用设施管线两个构筑物特征。 -/
def isUtilityTunnelStructure (underground centralPublicUtilityLines : Bool) : Bool :=
  underground && centralPublicUtilityLines

theorem isUtilityTunnelStructureSpec (central : Bool) : isUtilityTunnelStructure false central = false := rfl

example : isUtilityTunnelStructure true true = true := by decide
example : isUtilityTunnelStructure true false = false := by decide

/- 原文
第七条　管廊的建设资金采取政府投资和多渠道融资相结合的模式筹措。
-/

/- 建设资金筹措。资金筹措模式结合政府投资与多渠道融资。 -/
def combinedFinancing (governmentInvestment multipleFinancingChannels : Bool) : Bool :=
  governmentInvestment && multipleFinancingChannels

theorem combinedFinancingSpec (government : Bool) : combinedFinancing government false = false := by cases government <;> rfl

example : combinedFinancing true true = true := by decide
example : combinedFinancing true false = false := by decide

/- 原文
第十一条　管廊建设单位应当按照建设程序办理管廊建设工程的相关手续，在设计方案评审时应当通知管线单位参加。
管廊建设需穿（跨）越或者利用城市道路、人防设施、河道以及堤防设施，或者涉及消防安全、军事用地、文物古迹和树木保护等，建设单位应当依法办理相关手续。
-/

/- 设计方案评审通知。进入设计方案评审时，管廊建设单位须通知管线单位参加。 -/
def pipelineUnitNoticeMissing (designReview pipelineUnitNotified : Bool) : Bool :=
  designReview && !pipelineUnitNotified

theorem pipelineUnitNoticeRequiredSpec (notified : Bool) :
    pipelineUnitNoticeMissing true notified = !notified := rfl

example : pipelineUnitNoticeMissing true false = true := by decide
example : pipelineUnitNoticeMissing true true = false := by decide
example : pipelineUnitNoticeMissing false false = false := by decide

/- 原文
第十六条　建设行政管理部门按照管廊专项规划的要求，对于地下已建设管廊的城市道路，不得批准任何单位挖掘道路、敷设管线，以下情形除外：
（一）根据国家标准或者规范无法纳入管廊的管线；
（二）管廊与外部用户的连接管线；
（三）管廊已经满载；
（四）经市、县（区）人民政府批准的其他不得入廊的情形。
-/

/- 城市道路开挖审批。已建管廊道路的开挖敷设审批受四项法定例外约束。 -/
def roadExcavationApprovalBarred (tunnelExists technicallyExcluded userConnection atCapacity governmentApprovedExclusion : Bool) : Bool :=
  tunnelExists && !(technicallyExcluded || userConnection || atCapacity || governmentApprovedExclusion)

theorem roadExcavationApprovalBarredSpec (technical connection approved : Bool) : roadExcavationApprovalBarred true technical connection true approved = false := by cases technical <;> cases connection <;> rfl

example : roadExcavationApprovalBarred true false false false false = true := by decide
example : roadExcavationApprovalBarred true false false true false = false := by decide

/- 原文
第二十七条　在管廊安全保护区内，从事下列可能危害管廊安全活动的，应当事先向建设行政管理部门和公安交警管理部门提出书面报告，并提供施工安全保护方案，经同级人民政府批准后方可实施：
（一）因工程施工需要挖掘城市道路的；
（二）建设与管廊设施无关的建筑物、构筑物的；
（三）挪移管廊、移动管廊安全警示标识、接驳入廊管线的；
（四）其他可能危害管廊安全的活动。
-/

/- 区内无关建筑物施工的事前程序。对保护区内建设与管廊设施无关的建筑，选取报建设部门、报公安交警部门、提交方案及同级政府事先批准的条件。 -/
def unrelatedConstructionProcedureMet (constructionDepartmentReport trafficDepartmentReport protectionPlan governmentApproval : Bool) : Bool :=
  constructionDepartmentReport && trafficDepartmentReport && protectionPlan && governmentApproval

theorem unrelatedConstructionProcedureMetSpec (construction traffic plan : Bool) : unrelatedConstructionProcedureMet construction traffic plan false = false := by cases construction <;> cases traffic <;> cases plan <;> rfl

example : unrelatedConstructionProcedureMet true true true true = true := by decide
example : unrelatedConstructionProcedureMet true true true false = false := by decide

end LocalLaw.«甘肃省».«白银市».«白银市城市地下综合管廊管理办法»
