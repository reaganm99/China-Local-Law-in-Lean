import Std

/- 《聊城市大气污染防治条例》
聊城市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市大气污染防治条例»

/- 原文
第二十二条　淘汰、拆除燃煤小锅炉、小型燃煤炉窑以及其他不能达到特别排放限值的燃用高污染燃料设施。
直接燃用煤、重油、渣油锅炉以及直接燃用生物质的锅炉，应当严格执行国家和省有关规定。
-/

/- 第一款。燃煤小锅炉、小型燃煤炉窑及未达到特别排放限值的其他高污染燃料设施纳入淘汰拆除。 -/
def removalRequired (smallCoalBoiler smallCoalFurnace highPollutionFuel meetsSpecialLimit : Bool) : Bool :=
  smallCoalBoiler || smallCoalFurnace || (highPollutionFuel && !meetsSpecialLimit)

theorem otherFacilityRemoval (highPollutionFuel meetsSpecialLimit : Bool) :
    removalRequired false false highPollutionFuel meetsSpecialLimit = true ↔
      highPollutionFuel = true ∧ meetsSpecialLimit = false := by
  cases highPollutionFuel <;> cases meetsSpecialLimit <;> decide

example : removalRequired true false true true = true := by decide
example : removalRequired false false true false = true := by decide
example : removalRequired false false true true = false := by decide

/- 原文
第二十三条　洗浴、理发、餐饮等服务行业、食品加工点和单位食堂应当使用清洁低碳能源作为燃料，不得使用煤炭、重油、渣油或者直接燃用生物质作为燃料。
-/

/- 第二十三条。服务行业、食品加工点和单位食堂使用清洁低碳能源，排除列明的禁用燃料。 -/
def fuelMeetsArticle (covered cleanLowCarbon coal heavyOil residualOil directBiomass : Bool) : Bool :=
  !covered || (cleanLowCarbon && !(coal || heavyOil || residualOil || directBiomass))

theorem coveredFuelRequirements (clean coal heavy residual biomass : Bool) :
    fuelMeetsArticle true clean coal heavy residual biomass = true ↔
      clean = true ∧ (coal || heavy || residual || biomass) = false := by
  cases clean <;> cases coal <;> cases heavy <;> cases residual <;> cases biomass <;> decide

example : fuelMeetsArticle true true false false false false = true := by decide
example : fuelMeetsArticle true false false false false true = false := by decide

end LocalLaw.«山东省».«聊城市».«聊城市大气污染防治条例»


/- 《聊城市大气污染防治条例》
聊城市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市大气污染防治条例».Extra61

/- 原文
第六十一条　市、县（市、区）人民政府和负有大气污染防治监督管理职责的部门、机构在大气污染防治工作中滥用职权、玩忽职守、徇私舞弊，对负有责任的领导人员和直接责任人员，依法给予处分。
-/

/- 大气污染防治工作中的问责。市、县级人民政府及依法负有监督管理职责的部门、机构发生所列行为时，对负有责任的领导人员和直接责任人员依法处分。 -/
inductive AirPollutionBody where
  | cityGovernment | countyLevelGovernment | supervisoryDepartmentOrAgency | other

inductive OfficialConduct where
  | abuseOfPower | neglectOfDuty | favoritism | other

inductive PersonnelResponsibility where
  | responsibleLeader | directlyResponsible | other

def requiresDiscipline (body : AirPollutionBody) (inAirPollutionWork : Bool)
    (conduct : OfficialConduct) (person : PersonnelResponsibility) : Bool :=
  let coveredBody := match body with
    | .cityGovernment | .countyLevelGovernment | .supervisoryDepartmentOrAgency => true
    | .other => false
  let misconduct := match conduct with
    | .abuseOfPower | .neglectOfDuty | .favoritism => true
    | .other => false
  let responsible := match person with
    | .responsibleLeader | .directlyResponsible => true
    | .other => false
  inAirPollutionWork && coveredBody && misconduct && responsible

theorem coveredMisconductTriggersDiscipline (body : AirPollutionBody)
    (conduct : OfficialConduct) (person : PersonnelResponsibility)
    (covered : ∀ b, body = b → b ≠ .other)
    (misconduct : ∀ c, conduct = c → c ≠ .other)
    (responsible : ∀ p, person = p → p ≠ .other) :
    requiresDiscipline body true conduct person = true := by
  have hb := covered body rfl
  have hc := misconduct conduct rfl
  have hp := responsible person rfl
  cases body <;> cases conduct <;> cases person <;> first | rfl | contradiction

example : requiresDiscipline .countyLevelGovernment true .neglectOfDuty .directlyResponsible = true := by decide
example : requiresDiscipline .cityGovernment true .abuseOfPower .other = false := by decide
example : requiresDiscipline .supervisoryDepartmentOrAgency false .favoritism .responsibleLeader = false := by decide

end LocalLaw.«山东省».«聊城市».«聊城市大气污染防治条例».Extra61
