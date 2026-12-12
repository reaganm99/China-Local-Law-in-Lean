import Std

/- 《德宏傣族景颇族自治州乡村绿化条例》
德宏傣族景颇族自治州人民代表大会常务委员会 · 索引公布日 2023-09-28，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
-/

namespace LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州乡村绿化条例»

/- 原文
第八条　自治州、县（市）林业和草原主管部门应当按照国土空间总体规划的要求，会同有关部门编制乡村绿化规划。
规划报批前应当将规划草案予以公示，并采取论证会、听证会或者其他形式征求有关部门、公众和专家的意见。
规划报同级人民政府批准后组织实施。经批准的规划应当向社会公布。
经批准的规划不得擅自修改。因保护与建设确需修改的，应当按照批准权限和程序办理。
-/

/- 乡村绿化规划报批前的程序。拟报批的规划草案须公示，并征求有关部门、公众和专家的意见，征求形式可为论证会、听证会或其他形式。 -/
def greenPlanReview (published hearing deliberation other departments publicInput experts : Bool) : Bool :=
  published && (hearing || deliberation || other) && departments && publicInput && experts

theorem hearingSatisfiesGreenPlanReview (deliberation other : Bool) :
    greenPlanReview true true deliberation other true true true = true := by
  rfl

example : greenPlanReview true false true false true true true = true := by decide
example : greenPlanReview true true false false true false true = false := by decide

/- 原文
第十四条　绿化建设应当先进行绿化设计，按照绿化方案设计内容和绿化技术规程实施，实行规范化种植、精细化管理。
乡村范围内的建设工程项目的配套绿化工程绿化设计方案，应当经县（市）林业和草原主管部门会同自然资源、住房和城乡建设主管部门审查备案。
新建、扩建、改建的建设工程项目，其配套的绿化工程应当与主体工程同步规划、同步设计、同步验收。
-/

/- 新建、扩建、改建项目的配套绿化工程。配套绿化工程与主体工程须分别做到同步规划、同步设计、同步验收。 -/
def greenCoordination (planning design acceptance : Bool) : Bool :=
  planning && design && acceptance

theorem missingAcceptanceFailsGreenCoordination (planning design : Bool) :
    greenCoordination planning design false = false := by
  cases planning <;> cases design <;> rfl

example : greenCoordination true true true = true := by decide
example : greenCoordination true false true = false := by decide

end LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州乡村绿化条例»
