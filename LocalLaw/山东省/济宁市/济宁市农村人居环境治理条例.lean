import Std

/- 《济宁市农村人居环境治理条例》
济宁市人民代表大会常务委员会 · 索引公布日 2022-01-26，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市农村人居环境治理条例»

/- 原文
第四条　农村人居环境治理实行党委领导、政府主导、部门联动、村民主体、社会参与的体制，坚持因地制宜、规划先行、分类指导、示范引领、建管并重、制度保障的原则。
-/

/- 治理原则。农村人居环境治理原则包括规划先行和建管并重。 -/
def planningAndManagement (planningFirst constructionAndManagement : Bool) : Bool :=
  planningFirst && constructionAndManagement

theorem planningAndManagement_condition (a b : Bool) : planningAndManagement a b = true ↔ a = true ∧ b = true := by cases a <;> cases b <;> decide

example : planningAndManagement true true = true := by decide
example : planningAndManagement true false = false := by decide

/- 原文
第二十六条　村民以及其他向农村生活污水治理设施排放污水的单位和个人，负责户内排放设施的建设和维护。
-/

/- 户内排放设施。村民和其他排向农村生活污水治理设施的单位、个人承担建设和维护责任。 -/
def indoorFacilityDuty (villager dischargesIntoFacility : Bool) : Bool :=
  villager || dischargesIntoFacility

theorem indoorFacilityDuty_condition (discharges : Bool) : indoorFacilityDuty true discharges = true := rfl

example : indoorFacilityDuty false true = true := by decide
example : indoorFacilityDuty false false = false := by decide

end LocalLaw.«山东省».«济宁市».«济宁市农村人居环境治理条例»
