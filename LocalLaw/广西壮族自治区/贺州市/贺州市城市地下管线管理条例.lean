import Std

/- 《贺州市城市地下管线管理条例》
贺州市人民代表大会常务委员会 · 索引公布日 2023-10-08，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
-/

namespace LocalLaw.«广西壮族自治区».«贺州市».«贺州市城市地下管线管理条例»

/- 原文
第二条　本条例适用于本市城市规划区内地下管线的规划、建设、运行维护以及档案信息管理等活动。
企事业单位、居民住宅区等用地红线范围内自用的生产生活地下管线，国防工业、军事和铁路专用地下管线的管理，依照有关法律、法规执行。
-/

/- 适用范围。城市规划区内的有关地下管线管理活动原则上适用本条例，自用及依法另管的专用管线除外 -/
def pipelineRegulationApplies (inPlanningArea listedActivity privateUseInsidePlot specialPurpose : Bool) : Bool :=
  inPlanningArea && listedActivity && !privateUseInsidePlot && !specialPurpose

theorem privatePlotPipelineOutsideGeneralScope (area activity special : Bool) : pipelineRegulationApplies area activity true special = false := by
  simp [pipelineRegulationApplies]

example : pipelineRegulationApplies true true false false = true := by decide
example : pipelineRegulationApplies true true true false = false := by decide

/- 原文
第三条　本条例所称地下管线，是指建设于城市地下的供水、排水、燃气、热力、电力、通信、交通信号、广播电视、公共视频监控、工业等管线及其附属设施，包括用于集中敷设地下管线的综合管廊。
-/

/- 术语范围。城市地下的列举管线、附属设施和用于集中敷设的综合管廊纳入地下管线定义 -/
def isUrbanUndergroundPipeline (urbanUnderground listedLine accessory corridorForConsolidatedLaying : Bool) : Bool :=
  urbanUnderground && (listedLine || accessory || corridorForConsolidatedLaying)

theorem consolidatedCorridorCountsAsPipeline (line accessory : Bool) : isUrbanUndergroundPipeline true line accessory true = true := by
  simp [isUrbanUndergroundPipeline]

example : isUrbanUndergroundPipeline true false true false = true := by decide
example : isUrbanUndergroundPipeline true false false false = false := by decide

/- 原文
第三十一条　管线单位负责所属地下管线的运行维护，履行以下职责：
（一）按照有关规定和标准设置安全技术防范设施，定期进行地下管线运行状态评估，严格执行安全技术规程；
（二）对地下管线进行日常巡查和定期维护，做好巡查和维护记录，发现地下管线及其附属设施破损、老化、缺失的，应当及时修复或者更新，消除安全隐患；
（三）对地下管线安全风险较大的区段和场所进行重点监测监控；
（四）按照应急预案要求，定期开展应急演练；发生管线事故后，按照预案组织实施抢修，并向地下管线行业主管部门和其他有关部门报告；
（五）法律、法规规定的其他职责。
地下管线工程项目移交完成之前，除另有约定外，由地下管线工程建设单位负责维护管理。
-/

/- 移交前维护管理。工程移交完成前由建设单位负责维护管理，有另行约定时适用约定 -/
def constructionUnitMaintainsBeforeHandover (handoverComplete alternativeAgreement : Bool) : Bool :=
  !handoverComplete && !alternativeAgreement

theorem maintenanceDefaultsToConstructionUnit  : constructionUnitMaintainsBeforeHandover false false = true := by
  decide

example : constructionUnitMaintainsBeforeHandover false false = true := by decide
example : constructionUnitMaintainsBeforeHandover false true = false := by decide

end LocalLaw.«广西壮族自治区».«贺州市».«贺州市城市地下管线管理条例»
