import Std

/- 《珠海市地下管线管理条例》
珠海市人民代表大会常务委员会 · 索引公布日 2009-05-12
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市地下管线管理条例»

/- 原文
第二条　本市行政区域内地下管线的规划、建设、维护和信息档案等管理活动，适用本条例，但海域的地下管线除外。
-/

/- 条例适用范围。本市行政区域内的地下管线管理适用条例，海域地下管线除外 -/
def localNonMarinePipelineCoveredRule (inCity isMarine isPipelineManagement : Bool) : Bool :=
  inCity && !isMarine && isPipelineManagement
theorem localNonMarinePipelineCovered : localNonMarinePipelineCoveredRule true false true = true := by decide
example : localNonMarinePipelineCoveredRule true false true = true := by decide
example : localNonMarinePipelineCoveredRule true true true = false := by decide

/- 原文
第三条　本条例所称地下管线，是指建设于地下的给水、排水、燃气、燃油、热力、电力、通信、照明、工业、有线电视、公共监控视频等的管线及其附属设施。
-/

/- 给水管线及附属设施。地下给水管线及其相关附属设施属于条文所列的地下管线范畴 -/
def undergroundWaterLineIncludedRule (isUndergroundWaterLine isAccessoryToSuchLine : Bool) : Bool :=
  isUndergroundWaterLine || isAccessoryToSuchLine
theorem undergroundWaterLineIncluded : undergroundWaterLineIncludedRule false true = true := by decide
example : undergroundWaterLineIncludedRule false true = true := by decide
example : undergroundWaterLineIncludedRule false false = false := by decide

/- 原文
第二十一条　地下管线工程的勘察、测绘、设计、施工和监理单位，应当具有相应的资质等级。
地下管线工程勘察、测绘、设计单位应当按照国家与地方的技术规范要求进行地下管线的勘察、测绘、设计，并参与地下管线工程验收工作。
地下管线工程施工单位应当严格按照经审查通过的施工图、批准的时间以及有关技术规范和操作规程进行施工，设置管线标志，并提供合格的管线竣工图。
地下管线工程监理单位应当对地下管线隐蔽工程进行监理，并做好管位的监理记录。
-/

/- 勘察、测绘、设计单位的验收参与。承担勘察、测绘或设计工作的单位应当参与验收 -/
def surveyOrDesignMustJoinAcceptanceRule (surveys maps designs : Bool) : Bool :=
  surveys || maps || designs
theorem surveyOrDesignMustJoinAcceptance : surveyOrDesignMustJoinAcceptanceRule false true false = true := by decide
example : surveyOrDesignMustJoinAcceptanceRule false true false = true := by decide
example : surveyOrDesignMustJoinAcceptanceRule false false false = false := by decide

/- 原文
第二十五条　地下管线工程需临时使用土地或者拆迁房屋的，管线建设单位应当按照法律、法规的有关规定办理审批手续。涉及绿化、消防、军用设施、轨道交通、测量标志、航道、河道、桥梁、文物等方面的，管线建设单位应当征求相关管理部门的意见或者按照有关规定办理审批手续。
-/

/- 临时用地和房屋拆迁审批。需要临时用地或拆迁房屋的，由管线建设单位办理审批 -/
def temporaryLandOrDemolitionNeedsApprovalRule (temporaryLand demolishesHousing : Bool) : Bool :=
  temporaryLand || demolishesHousing
theorem temporaryLandOrDemolitionNeedsApproval : temporaryLandOrDemolitionNeedsApprovalRule false true = true := by decide
example : temporaryLandOrDemolitionNeedsApprovalRule false true = true := by decide
example : temporaryLandOrDemolitionNeedsApprovalRule false false = false := by decide

/- 原文
第三十三条　地下管线发生故障需要挖掘道路进行紧急抢修的，管线产权、管理单位可先行施工，做好记录，同时向市市政主管部门或者公路管理机构和公安机关交通管理部门报告，并在二十四小时内补办批准手续。如遇节假日，补办手续可顺延至下一个工作日。
-/

/- 紧急抢修后补办批准手续的期限。通常二十四小时内补办，遇节假日可顺延至下一个工作日 -/
def holidayAllowsNextWorkdayApprovalRule (hoursElapsed : Nat) (holiday byNextWorkday : Bool) : Bool :=
  decide (hoursElapsed ≤ 24) || (holiday && byNextWorkday)
theorem holidayAllowsNextWorkdayApproval : holidayAllowsNextWorkdayApprovalRule 30 true true = true := by decide
example : holidayAllowsNextWorkdayApprovalRule 30 true true = true := by decide
example : holidayAllowsNextWorkdayApprovalRule 30 false true = false := by decide

end LocalLaw.«广东省».«珠海市».«珠海市地下管线管理条例»
