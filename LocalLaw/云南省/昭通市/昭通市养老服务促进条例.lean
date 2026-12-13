import Std

/- 《昭通市养老服务促进条例》
昭通市人民代表大会常务委员会 · 索引公布日 2026-04-03，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
-/

namespace LocalLaw.«云南省».«昭通市».«昭通市养老服务促进条例»

/- 原文
第十五条　养老服务设施应当符合相关公共设施建设标准和设计规范，符合无障碍设施建设、环境保护、消防安全、卫生防疫、抗震设防等要求。
-/

/- 养老服务设施的建设标准、设计规范、无障碍和环境保护要求。纳入模型的四项要求应同时满足。 -/
def facilityRequirements (constructionStandard designCode accessibility environmentalProtection : Bool) : Bool :=
  constructionStandard && designCode && accessibility && environmentalProtection

theorem facilityComplianceRequiresAccessibility
    (constructionStandard designCode accessibility environmentalProtection : Bool)
    (complies : facilityRequirements constructionStandard designCode accessibility environmentalProtection = true) :
    accessibility = true := by
  cases accessibility <;> simp_all [facilityRequirements]

example : facilityRequirements true true true true = true := by decide
example : facilityRequirements true true false true = false := by decide

end LocalLaw.«云南省».«昭通市».«昭通市养老服务促进条例»
