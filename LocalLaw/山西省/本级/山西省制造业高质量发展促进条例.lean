import Std

/- 《山西省制造业高质量发展促进条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f848fd6e02686
-/

namespace LocalLaw.«山西省».«本级».«山西省制造业高质量发展促进条例»

/- 原文
第十七条　省人民政府及其有关部门应当建立健全产业技术创新体系，支持制造业企业、高等院校、科研机构创建制造业创新中心、企业技术中心、技术创新中心、工程研究中心、重点实验室、新型研发机构等制造业创新平台，开展重点领域关键共性技术攻关；支持国家重大科技基础设施、国家制造业创新中心、国家实验室、全国重点实验室、国家技术创新中心、国家产业创新中心等重大创新平台在本省落户或者设立分中心。
县级以上人民政府应当建立健全创新成果产业化管理服务机制，支持中试基地建设，承接创新成果转化落地。
-/

/- 第二款县级以上人民政府的产业化措施。县级以上人民政府应建立健全创新成果产业化管理服务机制并支持中试基地建设，以承接成果转化落地 -/
inductive GovernmentLevel where
  | township
  | county
  | prefecture
  | province
  deriving DecidableEq

inductive CommercializationDuty where
  | improveManagementAndServices
  | supportPilotBaseConstruction
  deriving DecidableEq

def commercializationDuties : GovernmentLevel → List CommercializationDuty
  | .township => []
  | .county | .prefecture | .province =>
      [.improveManagementAndServices, .supportPilotBaseConstruction]

theorem countyAndProvincialGovernmentsHaveBothDuties :
    CommercializationDuty.improveManagementAndServices ∈ commercializationDuties .county ∧
    CommercializationDuty.supportPilotBaseConstruction ∈ commercializationDuties .county ∧
    CommercializationDuty.improveManagementAndServices ∈ commercializationDuties .province ∧
    CommercializationDuty.supportPilotBaseConstruction ∈ commercializationDuties .province := by
  decide

example : CommercializationDuty.supportPilotBaseConstruction ∈
    commercializationDuties .prefecture := by decide
example : CommercializationDuty.supportPilotBaseConstruction ∉
    commercializationDuties .township := by decide

/- 原文
第三十二条　对制造业企业依法取得的既有工业用地，改造开发后提高厂房容积率但不改变用途的，不再增缴土地价款；在现有厂区内改建、翻建厂房或者建设地下厂房的，免收城市基础设施配套费；在现有厂区内扩建、新建厂房的，减半征收城市基础设施配套费。
-/

/- 既有工业用地改造的土地价款。制造业企业依法取得的既有工业用地，改造开发后提高厂房容积率且用途不变时，不再增缴土地价款 -/
def qualifiesForNoAdditionalLandPrice
    (manufacturingEnterprise lawfulExistingIndustrialLand redeveloped increasedRatio
      useUnchanged : Bool) : Bool :=
  manufacturingEnterprise && lawfulExistingIndustrialLand && redeveloped &&
    increasedRatio && useUnchanged

theorem changedUseDefeatsLandPriceRelief
    (manufacturingEnterprise lawfulExistingIndustrialLand redeveloped increasedRatio : Bool) :
    qualifiesForNoAdditionalLandPrice manufacturingEnterprise lawfulExistingIndustrialLand
      redeveloped increasedRatio false = false := by
  simp [qualifiesForNoAdditionalLandPrice]

example : qualifiesForNoAdditionalLandPrice true true true true true = true := rfl
example : qualifiesForNoAdditionalLandPrice true true true false true = false := rfl

end LocalLaw.«山西省».«本级».«山西省制造业高质量发展促进条例»
