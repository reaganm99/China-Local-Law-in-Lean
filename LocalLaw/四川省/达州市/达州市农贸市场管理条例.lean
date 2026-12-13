import Std

/- 《达州市农贸市场管理条例》
达州市人民代表大会常务委员会 · 索引公布日 2023-07-26，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
-/

namespace LocalLaw.«四川省».«达州市».«达州市农贸市场管理条例»

/- 原文
第五条　发挥党建引领作用，建立健全以基层党组织为核心，村（居）民委员会、市场开办者、市场经营者等共同参与的协调运行机制，形成农贸市场治理合力。
-/

/- 农贸市场协调运行机制。基层党组织为核心，村（居）民委员会与开办者、经营者共同参与。 -/
def marketCoordination (partyCore committee organizer operator : Bool) : Bool :=
  partyCore && committee && organizer && operator
theorem coordination_without_committee (p o r : Bool) :
    marketCoordination p false o r = false := by
  cases p <;> rfl
example : marketCoordination true true true true = true := rfl
example : marketCoordination true false true true = false := rfl

/- 原文
第十条　市、县级人民政府编制国土空间规划时应当为农贸市场预留空间，在实施新城区建设和城市更新时，应当将农贸市场作为公共服务设施一并规划建设。
-/

/- 规划建设义务适用环节。编制国土空间规划应预留农贸市场空间，新城区建设与城市更新均应将市场作为公共服务设施一并规划建设。 -/
inductive MarketPlanningStage where
  | territorialPlan | newDistrict | urbanRenewal | other

def marketPlanningDuties : MarketPlanningStage → Bool × Bool
  | .territorialPlan => (true, false)
  | .newDistrict | .urbanRenewal => (false, true)
  | .other => (false, false)
theorem renewal_requires_market_facility :
    (marketPlanningDuties .urbanRenewal).2 = true := rfl
example : marketPlanningDuties .territorialPlan = (true, false) := rfl
example : marketPlanningDuties .other = (false, false) := rfl

end LocalLaw.«四川省».«达州市».«达州市农贸市场管理条例»
