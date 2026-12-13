import Std

/- 《北海市农贸市场管理条例》
北海市人民代表大会常务委员会 · 索引公布日 2021-10-13，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
-/

namespace LocalLaw.«广西壮族自治区».«北海市».«北海市农贸市场管理条例»

/- 原文
第五条　市场监督管理部门是农贸市场的主管部门，负责农贸市场的综合监督管理。
商务部门负责组织编制农贸市场专项规划，指导农贸市场网点规划布局。
农业农村部门负责对农贸市场的动物防疫条件进行审查和监督管理。
卫生健康部门负责对农贸市场爱国卫生、病媒生物预防控制工作实施监督管理。
公安、自然资源、环境卫生、住房城乡建设、行政审批、消防救援、综合执法等有关部门在各自的职责范围内，对农贸市场实施监督管理。
-/

/- 商务部门的农贸市场规划职责。组织编制专项规划并指导网点规划布局 -/
def commercePlanningDuties (specialPlan layoutGuidance : Bool) : Bool :=
  specialPlan && layoutGuidance

theorem planningWithoutLayoutGuidance : commercePlanningDuties true false = false := rfl

example : commercePlanningDuties true true = true := rfl
example : commercePlanningDuties false true = false := rfl

/- 原文
第九条　农贸市场建设与管理规范应当对下列事项作出规定：
（一）农贸市场的建设标准，包括食品检测、应急通道、道路、停车场、公共厕所、垃圾分类收集、污水处理、水电、监控等设备设施建设要求；
（二）农贸市场的不同功能区域设施标准；
（三）农贸市场的具体管理制度、管理机构和专职管理人员要求；
（四）法律、法规规定的其他事项。
-/

/- 建设与管理规范的功能区及管理要求。规范应包括各功能区设施标准和管理制度、机构、专职人员要求 -/
def marketManagementStandards (zoneFacilities rules organization fullTimeStaff : Bool) : Bool :=
  zoneFacilities && rules && organization && fullTimeStaff

theorem personnelRequirementsNecessary : marketManagementStandards true true true false = false := rfl

example : marketManagementStandards true true true true = true := rfl
example : marketManagementStandards true false true true = false := rfl

/- 原文
第十一条　本条例实施前已建成的不符合本市、县农贸市场建设与管理规范要求的农贸市场，市、县（区）人民政府应当采取有效措施组织、督促市场开办者进行升级改造。
-/

/- 既有不合规农贸市场升级改造。条例实施前已建成且不符合当地规范时，属地政府应组织并督促开办者升级改造 -/
def marketUpgradeRequired (builtBefore conforms : Bool) : Bool :=
  builtBefore && !conforms

def marketUpgradeGovernmentDuties (organize urge : Bool) : Bool := organize && urge

theorem compliantLegacyMarketNoUpgradeTrigger :
    marketUpgradeRequired true true = false := rfl

example : marketUpgradeRequired true false && marketUpgradeGovernmentDuties true true = true := rfl
example : marketUpgradeRequired false false = false := rfl

end LocalLaw.«广西壮族自治区».«北海市».«北海市农贸市场管理条例»


/- 《北海市农贸市场管理条例》
北海市人民代表大会常务委员会 · 索引公布日 2021-10-13，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
-/

namespace LocalLaw.«广西壮族自治区».«北海市».«北海市农贸市场管理条例».Extra18

/- 原文
第十八条　市场开办者应当按照相关防疫要求，履行防疫职责：
（一）活禽经营应当具备相关动物防疫条件，实行存放区、宰杀区、售卖区分区域管理；
（二）做好防疫消毒和病媒生物防控工作，指定人员负责病媒生物预防控制工作，完善和落实防范、消除病媒生物的制度和措施；
（三）发生重大新发突发传染病、动植物疫情时，应当依照有关法律、法规和应急预案的规定采取控制措施，并配合有关部门开展流行病学调查、环境卫生消杀等工作；
（四）法律、法规规定的其他义务。
-/

/- 第三项，限市场开办者的配合义务。重大新发突发传染病或动植物疫情发生时，市场开办者负有配合有关部门开展相关工作的义务。 -/
def cooperationRequired (marketOrganizer majorEmergingOutbreak animalOrPlantOutbreak : Bool) : Bool :=
  marketOrganizer && (majorEmergingOutbreak || animalOrPlantOutbreak)

theorem cooperationRequiredDuringAnimalOrPlantOutbreak (majorEmergingOutbreak : Bool) :
    cooperationRequired true majorEmergingOutbreak true = true := by
  cases majorEmergingOutbreak <;> decide

example : cooperationRequired true true false = true := by decide
example : cooperationRequired true false false = false := by decide
example : cooperationRequired false false true = false := by decide

/- 原文
第十九条　市场开办者应当按照下列要求，履行公共安全职责：
（一）建立安全生产与消防安全制度，配备消防和应急救援人员，定期组织安全培训和消防演练。定期对消防设施、器材进行维护，保持疏散通道和消防通道畅通；
（二）定期进行安全事故隐患排查治理，及时制止场内危害公共安全的行为；
（三）法律、法规规定的其他义务。
-/

/- 第一项，限制度及人员配置责任。市场开办者须建立安全生产制度和消防安全制度，并配置消防和应急救援人员。 -/
def meetsInstitutionalDuties
    (productionSafetySystem fireSafetySystem firePersonnel emergencyPersonnel : Bool) : Bool :=
  productionSafetySystem && fireSafetySystem && firePersonnel && emergencyPersonnel

theorem emergencyPersonnelStillRequired (productionSafetySystem fireSafetySystem : Bool) :
    meetsInstitutionalDuties productionSafetySystem fireSafetySystem true false = false := by
  cases productionSafetySystem <;> cases fireSafetySystem <;> decide

example : meetsInstitutionalDuties true true true true = true := by decide
example : meetsInstitutionalDuties true false true true = false := by decide

end LocalLaw.«广西壮族自治区».«北海市».«北海市农贸市场管理条例».Extra18
