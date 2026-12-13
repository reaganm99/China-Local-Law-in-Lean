import Std

/- 《洛阳市科学技术进步条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2019-08-19，施行日 2019-08-19
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市科学技术进步条例»

/- 原文
第十一条　鼓励和支持企业与科研机构、高等院校开展各种形式的创新合作，共同建设企业技术研发中心、重点实验室等创新平台，联合开展应用技术、基础前沿技术研究和人才培养，共同承担各类重大科研项目，共同研发重大装备和新产品。
-/

/- 创新合作主体和列举事项。鼓励和支持企业与科研机构、高等院校开展创新合作。模型列出创新平台、研究、人才培养、科研项目和产品装备研发事项 -/
inductive TrainingPartner where
  | researchInstitution
  | higherEducationInstitution
  | other
  deriving DecidableEq

def coveredJointTraining (enterpriseParticipates : Bool) (partner : TrainingPartner) : Bool :=
  enterpriseParticipates && (decide (partner = .researchInstitution) ||
    decide (partner = .higherEducationInstitution))

theorem jointTraining_supported (partner : TrainingPartner)
    (listed : partner = .researchInstitution ∨ partner = .higherEducationInstitution) :
    coveredJointTraining true partner = true := by
  rcases listed with h | h <;> subst partner <;> decide

example : coveredJointTraining true .higherEducationInstitution = true := by decide
example : coveredJointTraining false .researchInstitution = false := by decide
example : coveredJointTraining true .other = false := by decide

inductive InnovationActivity where
  | innovationPlatform
  | appliedResearch
  | frontierBasicResearch
  | talentTraining
  | majorResearchProject
  | majorEquipmentDevelopment
  | newProductDevelopment
  | other
  deriving DecidableEq

def explicitlyListedCooperation
    (enterpriseParticipates : Bool) (partner : TrainingPartner) (activity : InnovationActivity) : Bool :=
  coveredJointTraining enterpriseParticipates partner && decide (activity ≠ .other)

theorem training_isListedCooperation (enterpriseParticipates : Bool) (partner : TrainingPartner) :
    explicitlyListedCooperation enterpriseParticipates partner .talentTraining =
      coveredJointTraining enterpriseParticipates partner := by
  simp [explicitlyListedCooperation]

example : explicitlyListedCooperation true .researchInstitution .innovationPlatform = true := by decide
example : explicitlyListedCooperation true .researchInstitution .other = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市科学技术进步条例»
