import Std

/- 《浙江省哲学社会科学工作促进条例》
浙江省人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
-/

namespace LocalLaw.«浙江省».«本级».«浙江省哲学社会科学工作促进条例»

/- 原文
第六条　省、设区的市哲学社会科学工作领导机构负责统一指导和协调本行政区域内哲学社会科学工作，其下设的工作机构（以下称哲学社会科学工作机构）承担日常工作。哲学社会科学工作机构设在同级社会科学界联合会。
县（市、区）根据本地实际建立健全哲学社会科学工作协调机制，加强哲学社会科学工作力量，统筹推进本行政区域内哲学社会科学工作。
-/

/- 哲学社会科学工作机构设置。省和设区的市的领导机构统一指导协调，下设工作机构承担日常工作并设在同级社科联。县级建立健全协调机制、加强工作力量并统筹推进。 -/
inductive WorkLevel where
  | province | districtCity | county

def workArrangement (level : WorkLevel)
    (leadershipCoordinates officeHandlesDaily officeInFederation
      coordinationMechanism staffStrengthened countyOverallWork : Bool) : Prop :=
  match level with
  | .county =>
      coordinationMechanism = true ∧ staffStrengthened = true ∧ countyOverallWork = true
  | .province | .districtCity =>
      leadershipCoordinates = true ∧ officeHandlesDaily = true ∧ officeInFederation = true

theorem cityMustLocateOfficeInFederation (coordinates daily location mechanism staff overall : Bool)
    (h : workArrangement .districtCity coordinates daily location mechanism staff overall) :
    location = true := h.2.2

example : workArrangement .county false false false true true true := by
  unfold workArrangement
  decide
example : ¬ workArrangement .districtCity true true false true true true := by
  unfold workArrangement
  decide

/- 原文
第十四条　省哲学社会科学工作机构应当完善新型智库发展的具体政策措施，支持高等学校、科学研究机构、国家机关研究机构、企业建设专业特色智库，鼓励有条件的哲学社会科学类社会组织成为社会智库，优化智库结构布局，建立健全智库组织形式和管理方式，推动智库发挥咨政建言、理论创新、舆论引导、社会服务、对外交流等功能。
-/

/- 省级工作机构的新型智库支持和鼓励对象。高校、科研机构、国家机关研究机构、企业属于专业特色智库建设支持对象，符合条件的哲学社会科学类社会组织属于社会智库鼓励对象。 -/
inductive ThinkTankApplicant where
  | university | researchInstitute | stateAgencyResearchInstitute | enterprise
  | socialScienceOrganization

inductive ThinkTankMeasure where
  | supportSpecialized | encourageSocial

def thinkTankMeasureApplies (applicant : ThinkTankApplicant)
    (measure : ThinkTankMeasure) (eligible : Bool) : Prop :=
  match applicant, measure with
  | .university, .supportSpecialized | .researchInstitute, .supportSpecialized
  | .stateAgencyResearchInstitute, .supportSpecialized | .enterprise, .supportSpecialized =>
      True
  | .socialScienceOrganization, .encourageSocial => eligible = true
  | _, _ => False

theorem encouragedSocialOrganizationMeetsConditions (eligible : Bool)
    (h : thinkTankMeasureApplies .socialScienceOrganization .encourageSocial eligible) :
    eligible = true := h

example : thinkTankMeasureApplies .enterprise .supportSpecialized false := by
  unfold thinkTankMeasureApplies
  decide
example : ¬ thinkTankMeasureApplies .socialScienceOrganization .encourageSocial false := by
  unfold thinkTankMeasureApplies
  decide

end LocalLaw.«浙江省».«本级».«浙江省哲学社会科学工作促进条例»
