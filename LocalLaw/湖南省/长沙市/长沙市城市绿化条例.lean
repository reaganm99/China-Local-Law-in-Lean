import Std

/- 《长沙市城市绿化条例》
长沙市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-08-09
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市城市绿化条例»

/- 原文
第一条　为了促进城市绿化事业的发展，改善生态环境，建设宜居城市，根据国务院《城市绿化条例》和有关法律、法规的规定，结合本市实际，制定本条例。 
-/

/- 立法目的。取发展城市绿化事业与改善生态环境两个目的。 -/
def greeningPurposes (promoteGreening improveEcology : Bool) : Bool :=
  promoteGreening && improveEcology

theorem greeningPurposes_rule (promoteGreening improveEcology : Bool) (ha : promoteGreening = true) (hb : improveEcology = true) : greeningPurposes promoteGreening improveEcology = true := by
  simp [greeningPurposes, *]

example : greeningPurposes true true = true := by decide
example : greeningPurposes true false = false := by decide

/- 原文
第二条　长沙市城市规划区内的城市绿化适用本条例。
本条例所称城市绿化，是指植树、种草、栽花、育苗以及园林绿地的规划、建设、保护和管理。
-/

/- 地域与事项。适用于长沙城市规划区内的城市绿化。 -/
def coveredUrbanGreening (inChangshaPlanningArea isUrbanGreening : Bool) : Bool :=
  inChangshaPlanningArea && isUrbanGreening

theorem coveredUrbanGreening_rule (inChangshaPlanningArea isUrbanGreening : Bool) (ha : inChangshaPlanningArea = true) (hb : isUrbanGreening = true) : coveredUrbanGreening inChangshaPlanningArea isUrbanGreening = true := by
  simp [coveredUrbanGreening, *]

example : coveredUrbanGreening true true = true := by decide
example : coveredUrbanGreening true false = false := by decide

/- 原文
第十六条　城市绿地建设资金，按照下列渠道筹措：
（一）市、区县（市）人民政府的财政性资金；
（二）社会组织和个人的投资；
（三）开发建设单位纳入综合开发计划的建设资金；
（四）其他渠道。
-/

/- 资金渠道。财政性资金或社会组织和个人的投资属于规定渠道。 -/
def listedGreeningFunding (publicFiscalFunding socialInvestment : Bool) : Bool :=
  publicFiscalFunding || socialInvestment

theorem listedGreeningFunding_rule (socialInvestment : Bool) : listedGreeningFunding true socialInvestment = true := by
  simp [listedGreeningFunding, *]

example : listedGreeningFunding true false = true := by decide
example : listedGreeningFunding false false = false := by decide

/- 原文
第三十九条　无移栽价值的树木，可以向城市绿化行政主管部门申请砍伐。但是，城市规划区内依法由林业、铁路、公路等主管部门管理的林木需要采伐的，应当向相应主管部门申请采伐。
-/

/- 采伐申请。规划区内依法由其他主管部门管理的林木需要采伐时，向对应部门申请。 -/
def applyToSectorAgency (regulatedBySectorAgency fellingNeeded : Bool) : Bool :=
  regulatedBySectorAgency && fellingNeeded

theorem applyToSectorAgency_rule (regulatedBySectorAgency fellingNeeded : Bool) (ha : regulatedBySectorAgency = true) (hb : fellingNeeded = true) : applyToSectorAgency regulatedBySectorAgency fellingNeeded = true := by
  simp [applyToSectorAgency, *]

example : applyToSectorAgency true true = true := by decide
example : applyToSectorAgency true false = false := by decide

/- 原文
第四十九条　本条例规定的行政处罚，按照城市管理相对集中行政处罚权规定，由相关综合执法部门行使的，从其规定。
-/

/- 执法主体。相对集中行政处罚权的规定将处罚权交相关综合执法部门时，从其规定。 -/
def comprehensiveEnforcement (ordinancePenalty assignedByConcentrationRules : Bool) : Bool :=
  ordinancePenalty && assignedByConcentrationRules

theorem comprehensiveEnforcement_rule (ordinancePenalty assignedByConcentrationRules : Bool) (ha : ordinancePenalty = true) (hb : assignedByConcentrationRules = true) : comprehensiveEnforcement ordinancePenalty assignedByConcentrationRules = true := by
  simp [comprehensiveEnforcement, *]

example : comprehensiveEnforcement true true = true := by decide
example : comprehensiveEnforcement true false = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市城市绿化条例»
