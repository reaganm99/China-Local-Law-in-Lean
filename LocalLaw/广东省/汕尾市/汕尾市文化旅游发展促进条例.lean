import Std

/- 《汕尾市文化旅游发展促进条例》
汕尾市人民代表大会常务委员会 · 索引公布日 2023-11-28，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
-/

namespace LocalLaw.«广东省».«汕尾市».«汕尾市文化旅游发展促进条例»

/- 原文
第八条　积极培育和扶持文化旅游行业组织，加强行业自律，充分发挥服务、引导、协调和监督作用，激发行业活力，维护行业合法权益和公平竞争秩序，促进文化旅游行业健康发展。
-/

/- 行业组织的作用。服务、引导、协调与监督属于明示的行业组织作用。 -/
inductive IndustryFunction where
  | service | guidance | coordination | oversight | licensing
  deriving DecidableEq

def isListedIndustryFunction (role : IndustryFunction) : Bool :=
  match role with
  | .service | .guidance | .coordination | .oversight => true
  | .licensing => false

theorem industryFunctionsIncludeCoordinationAndOversight :
    isListedIndustryFunction .coordination = true ∧
    isListedIndustryFunction .oversight = true := by decide

example : isListedIndustryFunction .service = true := by decide
example : isListedIndustryFunction .licensing = false := by decide

/- 原文
第三十条　车站、高铁站、码头、景区、酒店等旅游者相对集中的场所应当为旅游者提供文化旅游咨询、停车、通信网络、公共厕所、无障碍通行、母婴照护、医疗救护、行李寄存等优质公共服务。
-/

/- 旅游者相对集中场所的咨询和无障碍服务。列举场所在旅游者相对集中时应提供文化旅游咨询和无障碍通行服务。 -/
inductive Venue where
  | station | highSpeedRailStation | wharf | scenicArea | hotel | other

def selectedServicesRequired (venue : Venue) (touristsConcentrated : Bool) : Bool :=
  touristsConcentrated &&
    match venue with
    | .station | .highSpeedRailStation | .wharf | .scenicArea | .hotel => true
    | .other => false

theorem busyWharfMustProvideSelectedServices :
    selectedServicesRequired .wharf true = true := by decide

example : selectedServicesRequired .hotel true = true := by decide
example : selectedServicesRequired .hotel false = false := by decide

/- 原文
第四十四条　红海湾经济开发区管委会、华侨管理区管委会按照规定的职责做好文化旅游发展工作。
-/

/- 两管理机构的文化旅游发展职责。红海湾经济开发区和华侨管理区的管委会按照规定的职责做好文化旅游发展工作。 -/
inductive Committee where
  | redBayEconomicDevelopment | overseasChineseAdministration | other

def article44Duty (committee : Committee) (withinAssignedDuties : Bool) : Bool :=
  withinAssignedDuties &&
    match committee with
    | .redBayEconomicDevelopment | .overseasChineseAdministration => true
    | .other => false

theorem bothNamedCommitteesActWithinAssignedDuties :
    article44Duty .redBayEconomicDevelopment true = true ∧
    article44Duty .overseasChineseAdministration true = true := by decide

example : article44Duty .overseasChineseAdministration true = true := by decide
example : article44Duty .redBayEconomicDevelopment false = false := by decide

end LocalLaw.«广东省».«汕尾市».«汕尾市文化旅游发展促进条例»
