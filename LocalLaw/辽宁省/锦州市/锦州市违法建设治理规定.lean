import Std

/- 《锦州市违法建设治理规定》
锦州市人民代表大会常务委员会 · 索引公布日 2021-10-14，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36578a3635a7
-/

namespace LocalLaw.«辽宁省».«锦州市».«锦州市违法建设治理规定»

/- 原文
第六条　对城镇规划区内未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设，无法采取改正措施消除对规划实施的影响，能够拆除的，查处机关应当责令限期拆除。
-/

/- 城镇规划区内违法建设的限期拆除决定。在城镇规划区内，无建设工程规划许可证或未按该许可证规定建设，且无法采取改正措施消除对规划实施的影响、能够拆除的，查处机关应责令限期拆除。 -/
def mustOrderTimedDemolition (inUrbanPlanningArea hasPermit compliesWithPermit
    correctionCanRemovePlanningImpact canDemolish : Bool) : Bool :=
  inUrbanPlanningArea && (!hasPermit || !compliesWithPermit) &&
    !correctionCanRemovePlanningImpact && canDemolish

theorem noncompliantPermittedConstructionDemolitionOrder
    (inUrbanPlanningArea correctionCanRemovePlanningImpact canDemolish : Bool) :
    mustOrderTimedDemolition inUrbanPlanningArea true false
      correctionCanRemovePlanningImpact canDemolish =
      (inUrbanPlanningArea && !correctionCanRemovePlanningImpact && canDemolish) := by
  simp [mustOrderTimedDemolition]

example : mustOrderTimedDemolition true false true false true = true := by decide
example : mustOrderTimedDemolition true true false false true = true := by decide
example : mustOrderTimedDemolition true true false true true = false := by decide
example : mustOrderTimedDemolition true true false false false = false := by decide

end LocalLaw.«辽宁省».«锦州市».«锦州市违法建设治理规定»
