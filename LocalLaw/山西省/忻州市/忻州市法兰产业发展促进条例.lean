import Std

/- 《忻州市法兰产业发展促进条例》
忻州市人民代表大会常务委员会 · 索引公布日 2025-04-01，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市法兰产业发展促进条例»

/- 原文
第七条　法兰产业发展规划应当坚持项目导向，突出龙头企业带动，加强产业链上下游配套，推动培育具有核心竞争力的企业集团。
-/

/- 规划要求。规划应兼顾项目导向、龙头企业带动、上下游配套和企业集团培育 -/
def meetsPlanningDirections (projectLed leadEnterprise supplyChain competitiveGroups : Bool) : Bool :=
  projectLed && leadEnterprise && supplyChain && competitiveGroups

theorem planning_fails_without_supply_chain (groups : Bool) :
    meetsPlanningDirections true true false groups = false := by
  cases groups <;> decide

example : meetsPlanningDirections true true true true = true := by decide
example : meetsPlanningDirections false true true true = false := by decide

/- 原文
第十九条　市、相关县（市、区）人民政府及有关部门支持科技重大专项项目的实施，对以企业为主体实施的法兰产业研发项目，按照规定给予支持。
-/

/- 企业主体研发项目。符合规定的、以企业为实施主体的法兰产业研发项目属于该款支持范围 -/
def withinEnterpriseResearchSupport (flangeResearch enterpriseLed meetsApplicableRules : Bool) :
    Bool :=
  flangeResearch && enterpriseLed && meetsApplicableRules

theorem research_route_requires_enterprise (research meetsRules : Bool) :
    withinEnterpriseResearchSupport research false meetsRules = false := by
  cases research <;> cases meetsRules <;> decide

example : withinEnterpriseResearchSupport true true true = true := by decide
example : withinEnterpriseResearchSupport true true false = false := by decide

end LocalLaw.«山西省».«忻州市».«忻州市法兰产业发展促进条例»
