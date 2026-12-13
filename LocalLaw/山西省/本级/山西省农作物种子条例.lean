import Std

/- 《山西省农作物种子条例》
山西省人民代表大会常务委员会 · 索引公布日 2025-09-24，施行日 2025-09-24
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
-/

namespace LocalLaw.«山西省».«本级».«山西省农作物种子条例»

/- 原文
第十七条　省级审定未通过的主要农作物品种，申请人有异议的，可以向省农作物品种审定委员会申请复审。
-/

/- 主要农作物品种的省级审定复审。申请人对未通过的省级审定有异议时，可以向省农作物品种审定委员会申请复审 -/
def mayRequestReview (passed objection : Bool) : Bool :=
  !passed && objection

theorem reviewAvailable : mayRequestReview false true = true := by decide

example : mayRequestReview true true = false := by decide
example : mayRequestReview false false = false := by decide

/- 原文
第二十九条　农作物种子使用者因种子质量问题与种子生产经营者发生争议的，可以与种子生产经营者协商解决，也可以依法向当地人民政府农业农村主管部门投诉、举报、申请调解，或者通过诉讼途径解决。
-/

/- 农作物种子质量争议。种子使用者因质量与生产经营者发生争议时，可以协商、依法向当地农业农村主管部门投诉举报或申请调解，或者诉讼 -/
inductive DisputeRoute where
  | negotiation | complaint | report | mediation | litigation

def routeAvailable (qualityIssue disputeWithOperator : Bool) : DisputeRoute → Bool
  | .negotiation | .complaint | .report | .mediation | .litigation =>
    qualityIssue && disputeWithOperator

theorem allQualityDisputeRoutes (route : DisputeRoute) :
    routeAvailable true true route = true := by
  cases route <;> decide

example : routeAvailable true true .mediation = true := by decide
example : routeAvailable true false .litigation = false := by decide
example : routeAvailable false true .complaint = false := by decide

end LocalLaw.«山西省».«本级».«山西省农作物种子条例»
