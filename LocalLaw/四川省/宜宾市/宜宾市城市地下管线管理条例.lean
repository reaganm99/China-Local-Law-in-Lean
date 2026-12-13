import Std

/- 《宜宾市城市地下管线管理条例》
宜宾市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
-/

namespace LocalLaw.«四川省».«宜宾市».«宜宾市城市地下管线管理条例»

/- 原文
第二条　宜宾市行政区域内城市规划区地下管线的规划、建设、运行维护、档案信息管理等活动，适用本条例。
本条例所称地下管线，是指建设于城市地下的供水、排水、燃气、电力、热力、照明、通信、广播电视、交通信号、工业等地下管线及其附属设施，以及用于集中敷设上述管线的地下综合管廊及其相关设施。
国防工业、军事管理区及铁路、公路等专属范围内的地下管线按照国家有关法律、法规管理。
-/

/- 适用范围。本市行政区域内城市规划区的地下管线相关活动适用本条例，专属范围适用国家规定。 -/
def governsPipeline (inCity inPlanningArea pipelineActivity exclusiveArea : Bool) : Bool :=
  inCity && inPlanningArea && pipelineActivity && !exclusiveArea

theorem exclusiveAreaExcluded (city planning activity : Bool) :
    governsPipeline city planning activity true = false := by
  cases city <;> cases planning <;> cases activity <;> rfl

example : governsPipeline true true true false = true := rfl
example : governsPipeline true false true false = false := rfl

/- 原文
第十八条　地下管线工程施工前，建设单位应当依法向地下管线所在地县级以上人民政府住房城乡建设主管部门申请办理建设施工许可手续，同时将施工地段既有地下管线的安全保护措施报送备案。与建筑物、构筑物、道路、桥梁以及地下空间等主体工程同步建设的地下管线工程，应当与主体工程一并办理建设施工许可手续。
地下管线建设影响交通安全、生态环境保护、文物保护和绿化、消防、人民防空、军用设施、测量标志、航道、河道、公路及轨道交通等设施的，应当征求相关管理部门意见或者依法办理审批手续。
-/

/- 施工许可。施工前申请施工许可并备案保护措施；同步建设须与主体工程一并办理许可；影响所列事项须征求意见或依法审批。 -/
def pipelinePermitReady (applied filed synchronous joint affects consulted approved : Bool) : Bool :=
  applied && filed && (!synchronous || joint) && (!affects || consulted || approved)

theorem jointPermitRequired (affects consulted approved : Bool) :
    pipelinePermitReady true true true false affects consulted approved = false := rfl

example : pipelinePermitReady true true true true true false true = true := rfl
example : pipelinePermitReady true true false false true false false = false := rfl

/- 原文
第二十七条　地下管线产权、管理单位负责所属地下管线及配套设施的运行安全和维护管理，履行以下职责：
（一）按照有关规定和标准设置安全技术防范设施，定期评估地下管线运行状态，严格执行安全管理制度和安全技术规程；
（二）开展日常巡查、定期排查和维护，做好记录，并及时消除安全隐患；
（三）建立地下管线安全监测、预警机制，并对输送有毒有害、易燃易爆等物质以及其他可能产生危险情形的地下管线进行重点监测监控；
（四）定期开展应急演练；
（五）地下管线发生故障和事故，应当按照应急预案进行抢修并向有关部门报告；
（六）建立地下管线信息档案制度，及时更新信息，配合做好地下管线专项普查工作；
（七）法律、法规规定的其他职责。
-/

/- 信息档案职责。地下管线产权、管理单位建立信息档案制度，及时更新信息并配合专项普查。 -/
def archiveDutyMet (archiveSystem timelyUpdates censusCooperation : Bool) : Bool :=
  archiveSystem && timelyUpdates && censusCooperation

theorem archiveNeedsUpdates (system cooperation : Bool) :
    archiveDutyMet system false cooperation = false := by
  cases system <;> rfl

example : archiveDutyMet true true true = true := rfl
example : archiveDutyMet true true false = false := rfl

/- 原文
第二十八条　县级以上人民政府住房城乡建设主管部门会同规划、生态环境、公安、消防等相关单位制定地下管线安全、生态环境保护应急处置综合预案。地下管线行业主管部门负责制定地下管线行业应急预案。地下管线产权、管理单位负责制定本单位应急预案。
-/

/- 预案编制分工。综合预案由住建主管部门会同相关单位编制，行业和单位预案分别由行业主管部门和产权、管理单位编制。 -/
def planDutiesMet (housingJointPlan industryPlan operatorPlan : Bool) : Bool :=
  housingJointPlan && industryPlan && operatorPlan

theorem comprehensivePlanRequired (industry operator : Bool) :
    planDutiesMet false industry operator = false := rfl

example : planDutiesMet true true true = true := rfl
example : planDutiesMet true false true = false := rfl

end LocalLaw.«四川省».«宜宾市».«宜宾市城市地下管线管理条例»
