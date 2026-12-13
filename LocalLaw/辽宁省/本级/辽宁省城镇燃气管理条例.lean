import Std

/- 《辽宁省城镇燃气管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2026-01-25，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省城镇燃气管理条例»

/- 原文
第四条　省、市、县人民政府住房城乡建设主管部门或者政府确定的燃气主管部门（以下统称燃气管理部门）负责本行政区域内燃气管理工作。
发展改革、教育、科技、公安、自然资源、交通运输、水利、商务、应急管理、市场监管等有关部门和消防救援机构，按照各自职责，依法做好燃气相关工作。
-/

/- 第一款中的属地主管部门职责。省市县住房城乡建设主管部门或者政府确定的燃气主管部门负责本行政区域燃气管理 -/
inductive GasAdministrativeLevel where
  | province | city | county | other
  deriving DecidableEq

inductive GasOfficeCategory where
  | housingAndUrbanDevelopment | governmentDesignatedGasAuthority | other
  deriving DecidableEq

def hasTerritorialGasManagementDuty
    (level : GasAdministrativeLevel) (office : GasOfficeCategory) (withinJurisdiction : Bool) : Bool :=
  withinJurisdiction &&
    (decide (level ≠ .other) && decide (office ≠ .other))

theorem gasAuthorityRequiresLocalJurisdiction (level : GasAdministrativeLevel)
    (office : GasOfficeCategory) :
    hasTerritorialGasManagementDuty level office false = false := rfl

example : hasTerritorialGasManagementDuty .county .governmentDesignatedGasAuthority true = true := by decide
example : hasTerritorialGasManagementDuty .other .housingAndUrbanDevelopment true = false := by decide

/- 原文
第二十九条　市、县人民政府应当依法规范瓶装燃气市场经营秩序，促进瓶装燃气市场规模化、专业化发展；组织燃气管理部门以及交通运输、公安等有关部门建立瓶装燃气配送服务相关制度，加强瓶装燃气送气服务人员、车辆的管理，送气车辆应当设有明显标识。
-/

/- 市县政府的市场和配送制度职责。市县政府应依法规范瓶装燃气市场经营秩序，推动规模化专业化发展并组织有关部门建立配送服务制度 -/
inductive BottledGasGovernment where
  | province | city | county | other

inductive BottledGasAdministrativeDuty where
  | regulateMarket | fosterScaleAndProfessionalization | organizeDeliveryServiceRules
  deriving DecidableEq

def bottledGasAdministrativeDuties : BottledGasGovernment → List BottledGasAdministrativeDuty
  | .city | .county => [.regulateMarket, .fosterScaleAndProfessionalization, .organizeDeliveryServiceRules]
  | .province | .other => []

theorem countyBottledGasMarketAndDeliveryDuties :
    BottledGasAdministrativeDuty.regulateMarket ∈ bottledGasAdministrativeDuties .county ∧
    BottledGasAdministrativeDuty.organizeDeliveryServiceRules ∈ bottledGasAdministrativeDuties .county := by
  decide

example : BottledGasAdministrativeDuty.fosterScaleAndProfessionalization ∈
    bottledGasAdministrativeDuties .city := by decide
example : BottledGasAdministrativeDuty.organizeDeliveryServiceRules ∉
    bottledGasAdministrativeDuties .province := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省城镇燃气管理条例»
