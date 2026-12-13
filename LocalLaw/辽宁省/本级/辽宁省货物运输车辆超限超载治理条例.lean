import Std

/- 《辽宁省货物运输车辆超限超载治理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-05-27
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省货物运输车辆超限超载治理条例»

/- 原文
第四条　省、市、县（含县级市、区，下同）人民政府交通运输主管部门及其公路管理机构和道路运输管理机构、公安机关交通管理部门，应当按照职责分工负责本行政区域内货运车辆超限超载治理工作。
工业和信息化、市场监督管理、财政、发展改革等有关行政管理部门，应当按照各自职责做好货运车辆超限超载治理的相关工作。
乡（镇）人民政府应当支持和配合有关行政管理部门开展货运车辆超限超载治理工作。
-/

/- 第三款。乡镇人民政府应支持和配合有关行政管理部门开展货运车辆超限超载治理工作。 -/
inductive LocalGovernmentLevel where
  | township
  | county
  | city
  | province
  deriving DecidableEq

inductive LocalAssistance where
  | support
  | cooperation

def localAssistanceRequired (level : LocalGovernmentLevel) (relevantWork : Prop) :
    LocalAssistance → Prop
  | .support => level = .township ∧ relevantWork
  | .cooperation => level = .township ∧ relevantWork

theorem townshipSupportAndCooperation (relevantWork : Prop) (underway : relevantWork) :
    localAssistanceRequired .township relevantWork .support ∧
    localAssistanceRequired .township relevantWork .cooperation :=
  ⟨⟨rfl, underway⟩, ⟨rfl, underway⟩⟩

example : localAssistanceRequired .township True .support := ⟨rfl, trivial⟩
example : ¬ localAssistanceRequired .county True .cooperation := fun duty => by cases duty.1

/- 原文
第二十六条　公路管理机构和公安机关交通管理部门发现货运车辆超限超载的，除依法予以卸载、处罚外，应当将货运车辆违法装载信息抄告车籍所在地道路运输管理机构。
道路运输管理机构应当收集和整理货运车辆违法装载信息，将货运车辆超限超载违法行为纳入货运经营者质量信誉考核和驾驶人诚信考核范围，并将考核结果向社会公开。
-/

/- 第一款抄告程序。指定机构发现货运车辆超限超载后，应将违法装载信息抄告车籍所在地道路运输管理机构。 -/
inductive DiscoveringAgency where
  | highwayAdministration
  | trafficPolice
  | other
  deriving DecidableEq

def unlawfulLoadNoticeDestination (agency : DiscoveringAgency) (violationFound : Bool)
    (registrationJurisdiction : Nat) : Option Nat :=
  if violationFound && (agency != .other) then some registrationJurisdiction else none

theorem notificationFollowsVehicleRegistration (agency : DiscoveringAgency)
    (registrationJurisdiction : Nat)
    (authorized : agency = .highwayAdministration ∨ agency = .trafficPolice) :
    unlawfulLoadNoticeDestination agency true registrationJurisdiction =
      some registrationJurisdiction := by
  rcases authorized with rfl | rfl <;> rfl

example : unlawfulLoadNoticeDestination .trafficPolice true 2 = some 2 := by decide
example : unlawfulLoadNoticeDestination .highwayAdministration false 1 = none := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省货物运输车辆超限超载治理条例»
