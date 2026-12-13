import Std

/- 《兰州市爱国卫生条例》
兰州市人民代表大会常务委员会 · 索引公布日 2021-12-02，施行日 2021-12-02
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市爱国卫生条例»

/- 原文
第十二条　市、县（区）爱卫会下设办公室（以下简称爱卫办），具体承担同级爱卫会的日常工作，负责爱国卫生工作的监督管理和本条例的组织实施。
-/

/- 爱卫办的设立和职责。市、县（区）爱卫会下设办公室，负责同级爱卫会日常工作、爱国卫生监督管理和条例组织实施 -/
inductive CommitteeLevel where
  | city | countyOrDistrict

inductive OfficeFunction where
  | dailyCommitteeWork (sameLevel : Bool)
  | superviseAndManage | organizeImplementation

def officeHandles (_level : CommitteeLevel) : OfficeFunction → Bool
  | .dailyCommitteeWork sameLevel => sameLevel
  | .superviseAndManage | .organizeImplementation => true

theorem patrioticHealthOfficeFunctions (level : CommitteeLevel) :
    officeHandles level (.dailyCommitteeWork true) = true ∧
    officeHandles level .superviseAndManage = true ∧
    officeHandles level .organizeImplementation = true := by
  exact ⟨rfl, rfl, rfl⟩

example : officeHandles .city .organizeImplementation = true := by decide
example : officeHandles .countyOrDistrict (.dailyCommitteeWork false) = false := by decide

/- 原文
第四十四条　单位和个人有权制止、举报违反本条例的行为，市、县（区）爱卫办应当及时受理并为举报人保密。
-/

/- 制止、举报及受理保密。单位和个人有权制止和举报违反条例的行为，市、县（区）爱卫办应及时受理并为举报人保密 -/
def mayStopOrReport (organizationOrIndividual violatesRegulation : Bool) : Bool :=
  organizationOrIndividual && violatesRegulation

def meetsReportHandlingDuties (acceptedPromptly reporterKeptConfidential : Bool) : Bool :=
  acceptedPromptly && reporterKeptConfidential

theorem reportingRightsAndOfficeDuties :
    mayStopOrReport true true = true ∧
    (∀ timely confidential, meetsReportHandlingDuties timely confidential = true ↔
      timely = true ∧ confidential = true) := by
  constructor
  · decide
  · intro timely confidential
    cases timely <;> cases confidential <;> decide

example : mayStopOrReport true true = true := by decide
example : mayStopOrReport true false = false := by decide
example : meetsReportHandlingDuties true false = false := by decide

/- 原文
第四十九条　本条例中的有关爱国卫生工作和社会管理创新专业术语的含义：
病媒生物：是指能够将病原体由人或者其他动物传播给人的蚊、蝇、蟑螂、鼠以及其他致病生物。
网格化管理：是指依托统一的城市管理以及数字化的平台，将城市管理辖区按照一定的标准划分成为单元网格的社会管理形式。
"门前三包"是指临路（街）所有的单位、门店、住户将担负的市容环境责任三包。主要任务包括："一包"门前市容整洁，无乱设摊点、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为；"二包"门前环境卫生整洁，无裸露垃圾、粪便、污水，无污迹，无渣土，无蚊蝇孳生地；"三包"门前责任区内的设施、设备和绿地整洁等。
-/

/- 网格化管理与门前三包。网格化管理依托统一城市管理和数字化平台，按标准划分管理辖区。临路街单位、门店和住户承担门前市容、环境卫生及设施设备绿地整洁责任 -/
def isGridManagement (unifiedUrbanManagement digitalPlatform dividedByStandards : Bool) : Bool :=
  unifiedUrbanManagement && digitalPlatform && dividedByStandards

def hasFrontageDuties (unitShopOrResident abutsStreet : Bool) : Bool :=
  unitShopOrResident && abutsStreet

def meetsFrontageDuties (orderlyStreetscape cleanEnvironment tidyFacilitiesEquipmentAndGreenery : Bool) : Bool :=
  orderlyStreetscape && cleanEnvironment && tidyFacilitiesEquipmentAndGreenery

theorem gridManagementAndFrontageDuties :
    isGridManagement true true true = true ∧
    hasFrontageDuties true true = true ∧
    meetsFrontageDuties true true true = true := by
  exact ⟨rfl, rfl, rfl⟩

example : hasFrontageDuties true true = true := by decide
example : isGridManagement true false true = false := by decide
example : meetsFrontageDuties true true false = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市爱国卫生条例»
