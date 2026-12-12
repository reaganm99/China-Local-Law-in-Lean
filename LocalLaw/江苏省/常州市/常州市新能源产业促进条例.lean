import Std

/- 《常州市新能源产业促进条例》
常州市人民代表大会 · 索引公布日 2024-04-10，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
-/

namespace LocalLaw.«江苏省».«常州市».«常州市新能源产业促进条例»

/- 原文
第二十七条　本市建立有利于促进新能源领域科技成果转化的激励机制，支持新能源企业与高等学校、职业学校、科研机构相结合，联合实施科技成果转化。
市人民政府及其有关部门应当支持新能源企业与高等学校、职业学校、科研机构等，采取产学研合作方式，共同开展研究开发、成果应用与推广、标准研究与制定等活动。
-/

/- 市级支持产学研合作。考查新能源企业与本款列举合作方共同开展产学研活动的情形，活动涵盖研发、成果应用推广、标准研究制定 -/
inductive ResearchPartner
  | higherEducation
  | vocationalSchool
  | researchInstitution
  | unspecified
  deriving DecidableEq

inductive JointResearchActivity
  | researchAndDevelopment
  | applicationAndPromotion
  | standardsResearchAndDevelopment
  | unspecified
  deriving DecidableEq

def listedCooperation (newEnergyEnterprise industryAcademicResearch : Bool)
    (partner : ResearchPartner) (activity : JointResearchActivity) : Bool :=
  newEnergyEnterprise && industryAcademicResearch &&
    decide (partner ≠ .unspecified) && decide (activity ≠ .unspecified)

theorem vocationalSchoolStandardsCooperation :
    listedCooperation true true .vocationalSchool .standardsResearchAndDevelopment = true := by decide

example : listedCooperation true true .researchInstitution .applicationAndPromotion = true := by decide
example : listedCooperation true false .higherEducation .researchAndDevelopment = false := by decide

/- 原文
第四十三条　鼓励消费者购买、使用新能源汽车，推动公共领域车辆电动化。除应急、抢险、救灾等特殊用途车辆外，党政机关、事业单位、国有企业新增或者更新的公务用车应当使用新能源汽车。
-/

/- 公务用车使用新能源汽车。对列举主体新增或者更新的公务用车适用新能源要求，特殊用途车辆适用例外 -/
inductive OfficialFleetOwner
  | partyOrGovernmentBody
  | publicInstitution
  | stateOwnedEnterprise
  | other
  deriving DecidableEq

def requiresNewEnergyOfficialVehicle (owner : OfficialFleetOwner)
    (officialVehicle addition replacement specialPurpose : Bool) : Bool :=
  decide (owner ≠ .other) && officialVehicle && (addition || replacement) && !specialPurpose

theorem specialPurposeOfficialVehicleExempt (owner : OfficialFleetOwner) :
    requiresNewEnergyOfficialVehicle owner true true false true = false := by
  cases owner <;> decide

example : requiresNewEnergyOfficialVehicle .stateOwnedEnterprise true false true false = true := by decide
example : requiresNewEnergyOfficialVehicle .publicInstitution true false false false = false := by decide

end LocalLaw.«江苏省».«常州市».«常州市新能源产业促进条例»
