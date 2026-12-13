import Std

/- 《无锡市大运河梁溪河滨水公共空间条例》
无锡市人民代表大会常务委员会 · 索引公布日 2023-01-31，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市大运河梁溪河滨水公共空间条例»

/- 原文
第八条　市人民政府、两河沿岸区人民政府、园区管理机构应当建立与滨水公共空间规划、建设、开放、保护和管理工作相适应的经费保障机制。
-/

/- 经费保障。市人民政府、两河沿岸区人民政府、园区管理机构分别建立与五项工作相适应的经费保障机制 -/
def fundingCoverage (planning construction opening protection management : Bool) : Bool :=
  planning && construction && opening && protection && management

theorem openingFundingRequired (planning construction protection management : Bool) :
    fundingCoverage planning construction false protection management = false := by
  simp [fundingCoverage]

example : fundingCoverage true true true true true = true := by decide
example : fundingCoverage true true false true true = false := by decide

/- 原文
第三十六条　市人民政府、两河沿岸区人民政府应当对滨水公共空间专项规划的实施情况进行监督检查，向本级人民代表大会常务委员会报告滨水公共空间规划、建设、开放、保护和管理情况。
-/

/- 专项规划监督和报告。市和沿岸区政府应当检查专项规划实施情况，并向本级人大常委会报告五项工作情况 -/
def governmentOversight (inspected reportedToSameLevelCommittee
    planning construction opening protection management : Bool) : Bool :=
  inspected && reportedToSameLevelCommittee && planning && construction && opening &&
    protection && management

theorem sameLevelReportRequired (planning construction opening protection management : Bool) :
    governmentOversight true false planning construction opening protection management = false := by
  simp [governmentOversight]

example : governmentOversight true true true true true true true = true := by decide
example : governmentOversight false true true true true true true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市大运河梁溪河滨水公共空间条例»


/- 《无锡市大运河梁溪河滨水公共空间条例》
无锡市人民代表大会常务委员会 · 索引公布日 2023-01-31，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市大运河梁溪河滨水公共空间条例».Extra29

/- 原文
第二十九条　滨水公共空间应当全时段对社会公众开放，因重大活动、大客流、生产生活、教学科研或者自然灾害、事故灾难、公共卫生等突发事件需要临时封闭的除外。
滨水公共空间客流实施动态监测、报告、预警和社会发布等制度，必要时采取限流、分流、禁行等应急措施。
-/

/- 滨水开放与临时封闭。全时开放，所列原因需要临时封闭时除外；动态监测报告预警发布，必要时可采取应急措施。 -/
def waterfrontClosureCompliance (needsTemporaryClosureForListedReason allHoursOpen : Bool) : Bool :=
  needsTemporaryClosureForListedReason || allHoursOpen
def waterfrontCrowdGovernance (monitor report warning publicRelease emergencyMeasuresWhenNecessary : Bool) : Bool :=
  monitor && report && warning && publicRelease && emergencyMeasuresWhenNecessary
theorem waterfrontOpeningDefault (allHoursOpen : Bool) :
    waterfrontClosureCompliance false allHoursOpen = true ↔ allHoursOpen = true := by rfl
example : waterfrontClosureCompliance true false = true := by decide
example : waterfrontClosureCompliance false false = false := by decide
example : waterfrontCrowdGovernance true true true false true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市大运河梁溪河滨水公共空间条例».Extra29
