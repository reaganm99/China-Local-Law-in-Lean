import Std

/- 《哈尔滨市爱国卫生条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2021-04-22，施行日 2021-05-25
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市爱国卫生条例»

/- 原文
第四十条　报纸、广播、电视、网络等媒体在传染病疫情防控期间，应当按照统一部署，准确、客观报道疫情防控工作，宣传相关法律法规和政策措施，普及科学防护知识。
-/

/- 疫情期间媒体报道宣传义务。条列媒体在防控期间按统一部署准确客观报道，宣传法律政策及科学防护知识 -/
def outbreakMediaReportingResponsibility (listedMedia outbreakControlPeriod coordinatedDeployment accurateAndObjective publicLegalPolicyEducation : Bool) : Bool :=
  listedMedia && outbreakControlPeriod && coordinatedDeployment && accurateAndObjective && publicLegalPolicyEducation

theorem outbreakMediaReportingResponsibilityBoundary :
    outbreakMediaReportingResponsibility true true true true true = true ∧ outbreakMediaReportingResponsibility true true true true false = false := by decide

example : outbreakMediaReportingResponsibility true true true true true = true := by decide
example : outbreakMediaReportingResponsibility true true true true false = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市爱国卫生条例»
