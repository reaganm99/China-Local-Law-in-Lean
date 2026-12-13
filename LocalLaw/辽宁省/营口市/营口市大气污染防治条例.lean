import Std

/- 《营口市大气污染防治条例》
营口市人民代表大会常务委员会 · 索引公布日 2020-04-10，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市大气污染防治条例»

/- 原文
第二十七条　市和县（市）区人民政府应当推广使用洁净型煤、优质煤炭，逐步实现农村地区洁净型煤配送网点建设全覆盖，严禁销售、使用不符合环保标准的煤炭，制定散煤清洁替代专项补贴方案，确保补贴资金到位，并监督补贴资金的使用。
-/

/- 不符合环保标准煤炭的销售与使用。对不符合环保标准的煤炭，销售、使用均被禁止。 -/
def coalBanApplies (compliant sells uses : Bool) : Bool :=
  !compliant && (sells || uses)

theorem eitherActionTriggersCoalBan (sells uses : Bool)
    (h : sells = true ∨ uses = true) :
    coalBanApplies false sells uses = true := by
  simpa [coalBanApplies] using h

example : coalBanApplies false false true = true := by decide
example : coalBanApplies false true false = true := by decide
example : coalBanApplies true true true = false := by decide

/- 原文
第四十六条　县（市）区人民政府应当按照省人民政府划定的禁止露天焚烧的区域和时段，制定秸秆、落叶综合利用和禁止露天焚烧方案，组织建立秸秆、落叶收集、贮存、运输和综合利用服务体系，采取财政补贴等措施，支持农村集体经济组织、农民专业合作社经济组织、企业等进行秸秆、落叶收集、贮存、运输，推进秸秆、落叶肥料化、能源化、饲料化、食用菌基料化和工业原料化等综合利用。
-/

/- 县级政府方案和服务体系。县（市）区政府应依据省政府划定的区域和时段制定方案，并组织建立相关服务体系。 -/
def countyPlanningSteps (matchesArea matchesPeriod organizesServices : Bool) : Bool :=
  matchesArea && matchesPeriod && organizesServices

theorem countyPlanRequiresProvincialBoundaries (area period services : Bool)
    (h : countyPlanningSteps area period services = true) :
    (area = true ∧ period = true) ∧ services = true := by
  simpa [countyPlanningSteps] using h

example : countyPlanningSteps true true true = true := by decide
example : countyPlanningSteps true false true = false := by decide
example : countyPlanningSteps true true false = false := by decide

end LocalLaw.«辽宁省».«营口市».«营口市大气污染防治条例»
