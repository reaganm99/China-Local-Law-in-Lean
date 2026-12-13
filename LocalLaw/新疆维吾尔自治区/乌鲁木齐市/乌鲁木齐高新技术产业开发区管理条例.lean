import Std

/- 《乌鲁木齐高新技术产业开发区管理条例》
乌鲁木齐市人民代表大会常务委员会 · 索引公布日 2020-11-18，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐高新技术产业开发区管理条例»

/- 原文
第二条　经国务院批准设立的乌鲁木齐高新技术产业开发区（以下简称高新区）的建设、开发、管理适用于本条例。
-/

/- 适用范围。国务院批准设立的高新区的建设、开发和管理纳入条例范围。 -/
def coveredActivity (stateCouncilApproved : Bool) (activity : Nat) : Bool :=
  stateCouncilApproved && decide (activity < 3)

theorem approvedHighTechZoneActivitiesCovered  : coveredActivity true 0 = true ∧ coveredActivity true 1 = true ∧ coveredActivity true 2 = true := by
  exact ⟨rfl, rfl, rfl⟩

example : coveredActivity true 2 = true := by decide
example : coveredActivity true 3 = false := by decide

/- 原文
第十三条　高新区管委会应发挥协调职能，重点支持新一代信息技术、新材料、现代服务业、大健康等产业的发展，构建产业体系。
-/

/- 产业支持。高新区管委会发挥协调职能，重点支持列举的产业并构建产业体系。 -/
inductive NamedpriorityItem where
  | informationTechnology
  | newMaterials
  | modernServices
  | healthIndustry
  | unspecified

def namedPriority : NamedpriorityItem → Bool
  | .informationTechnology => true
  | .newMaterials => true
  | .modernServices => true
  | .healthIndustry => true
  | .unspecified => false

theorem informationTechnologyPriority  : namedPriority .informationTechnology = true := by
  rfl

example : namedPriority .healthIndustry = true := by decide
example : namedPriority .unspecified = false := by decide

/- 原文
第十四条　高新区管委会建立资源共享激励机制，支持大型科学仪器设备、科技文献、科技数据、实验室等科技资源开放共享，引导各类科技资源面向社会提供服务。
-/

/- 科技资源共享。高新区管委会建立资源共享激励机制，支持列举的科技资源开放并引导各类科技资源面向社会服务。 -/
inductive NamedresourceItem where
  | largeInstruments
  | scientificLiterature
  | scientificData
  | laboratories
  | unspecified

def namedResource : NamedresourceItem → Bool
  | .largeInstruments => true
  | .scientificLiterature => true
  | .scientificData => true
  | .laboratories => true
  | .unspecified => false

theorem largeScientificInstrumentsListed  : namedResource .largeInstruments = true := by
  rfl

example : namedResource .laboratories = true := by decide
example : namedResource .unspecified = false := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐高新技术产业开发区管理条例»
