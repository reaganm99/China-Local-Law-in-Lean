import Std

/- 《济南市名泉保护条例》
济南市人民代表大会常务委员会 · 索引公布日 2026-07-24，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
-/

namespace LocalLaw.«山东省».«济南市».«济南市名泉保护条例»

/- 原文
第八条　名泉保护总体规划的主要内容包括：泉水补给区、泉水补给区内的直接补给区、重点渗漏带、汇集出露区以及泉水补给区和汇集出露区内的山体、河流水系的保护范围，直接补给区内的禁止建设区和限制建设区，泉水资源评价，泉水区域环境影响评价，名泉保护目标和措施。
-/

/- 全文。总体规划列示保护范围及建设分区、资源评价、环境影响评价和目标措施。 -/
def springPlanCompleteness8 (protectedRanges constructionZones resourceEvaluation environmentalEvaluation goals measures : Bool) : Bool := protectedRanges && constructionZones && resourceEvaluation && environmentalEvaluation && goals && measures
theorem springPlanCompleteness8Positive : springPlanCompleteness8 true true true true true true = true := rfl
example : springPlanCompleteness8 true true true true true true = true := rfl
example : springPlanCompleteness8 true true false true true true = false := rfl

end LocalLaw.«山东省».«济南市».«济南市名泉保护条例»
