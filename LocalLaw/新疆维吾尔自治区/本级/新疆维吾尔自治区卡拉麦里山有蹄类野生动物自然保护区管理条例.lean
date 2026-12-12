import Std

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-07-29
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例»

/- 原文
第十一条　卡山自然保护区管理机构应当在综合科学考察和专项调查的基础上，根据需要组织编制卡山自然保护区相关规划，明确保护和管理的目标任务、保护对象、管理要求、保护措施等事项，并对原有居民生产生活活动等作出安排，报自治区人民政府林业草原主管部门批准后依法公开并实施。
组织编制卡山自然保护区相关规划，应当征求自治区有关部门、卡山自然保护区所在地人民政府（行政公署）以及社会公众的意见，并进行深入论证。
-/

/- 第一款，规划公开和实施的批准前提。保护区相关规划经自治区人民政府林业草原主管部门批准后依法公开并实施。 -/
def planReleaseProcedure (forestryGrasslandApproved lawfulPublication implementation : Bool) : Bool :=
  forestryGrasslandApproved && lawfulPublication && implementation

theorem planReleaseRequiresApproval (publication implementation : Bool) :
    planReleaseProcedure false publication implementation = false := rfl

example : planReleaseProcedure true true true = true := by decide
example : planReleaseProcedure true false true = false := by decide

/- 原文
第十二条　经批准的卡山自然保护区相关规划应当严格执行，任何单位和个人不得擅自变更；确需变更的，应当按照原批准程序报批。
-/

/- 已批准的保护区相关规划变更。确需变更的规划应按照原批准程序报批。 -/
def approvedPlanChangeProcedure (necessary submittedUnderOriginalProcedure : Bool) : Bool :=
  necessary && submittedUnderOriginalProcedure

theorem necessaryChangeRequiresOriginalProcedure :
    approvedPlanChangeProcedure true false = false := rfl

example : approvedPlanChangeProcedure true true = true := by decide
example : approvedPlanChangeProcedure false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例»
