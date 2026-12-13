import Std

/- 《内蒙古自治区民营经济发展促进条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区民营经济发展促进条例»

/- 原文
第十七条　旗县级以上人民政府支持民营经济组织在战略性新兴产业、未来产业等领域投资和创业，重点支持初创期、高成长性、支柱性的新技术、新产业、新业态、新模式民营经济组织的发展，并为其提供产业政策、创业服务、管理咨询、风险防范等方面的公共服务。
-/

/- 列举领域的投资与创业支持。仅模型化旗县级以上人民政府支持民营经济组织在战略性新兴产业、未来产业进行投资或创业的情形。 -/
def receivesListedIndustrySupport (countyOrAbove privateOrganization strategicIndustry futureIndustry investment startup : Bool) : Bool :=
  countyOrAbove && privateOrganization && (strategicIndustry || futureIndustry) &&
    (investment || startup)

theorem futureIndustryStartupQualifiesForSupport (strategicIndustry investment : Bool) :
    receivesListedIndustrySupport true true strategicIndustry true investment true = true := by
  simp [receivesListedIndustrySupport]

example : receivesListedIndustrySupport true true true false true false = true := by decide
example : receivesListedIndustrySupport true true true true false false = false := by decide

/- 原文
第五十条　国家机关及其工作人员依法开展调查或者要求协助调查，应当避免或者尽量减少对正常生产经营活动产生影响。实施限制人身自由的强制措施，应当严格依照法定权限、条件和程序进行。
-/

/- 调查和要求协助调查对正常生产经营活动的影响。适用首句的影响控制义务时，避免影响与尽量减少影响均为条文列举的履行方式。 -/
def satisfiesInvestigationImpactRule (stateActor lawful investigation requestsAssistance avoidsImpact minimizesImpact : Bool) : Bool :=
  !(stateActor && lawful && (investigation || requestsAssistance)) ||
    avoidsImpact || minimizesImpact

theorem minimizationSatisfiesImpactRule (requestsAssistance : Bool) :
    satisfiesInvestigationImpactRule true true true requestsAssistance false true = true := by
  decide +revert

example : satisfiesInvestigationImpactRule true true false true true false = true := by decide
example : satisfiesInvestigationImpactRule true true false true false false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区民营经济发展促进条例»
