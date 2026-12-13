import Std

/- 《山西省知识产权保护工作条例》
山西省人民代表大会常务委员会 · 索引公布日 2021-05-28，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
-/

namespace LocalLaw.«山西省».«本级».«山西省知识产权保护工作条例»

/- 原文
第二十六条　企业、高等学校、科研机构以及其他从事科研活动的单位和个人应当执行知识产权管理国家标准，提高知识产权创造、运用、保护能力，依法维护自身合法权益。
企业、高等学校、科研机构以及其他从事创新、创造和创作活动的单位应当依法完善知识产权收益分配制度，保障职务发明创造、职务育种、职务作品等相关人员的合法权益。
-/

/- 知识产权管理标准和收益分配。依主体类别和活动分别认定执行国家标准、完善收益分配制度的义务 -/
inductive ResearchActor where
  | enterprise | university | researchInstitute | otherOrganization | individual

def followsManagementStandard (actor : ResearchActor) (conductsResearch : Bool) : Bool :=
  match actor with
  | .enterprise | .university | .researchInstitute => true
  | .otherOrganization | .individual => conductsResearch

def improvesRevenueDistribution (actor : ResearchActor) (conductsCreativeActivity : Bool) : Bool :=
  match actor with
  | .enterprise | .university | .researchInstitute => true
  | .otherOrganization => conductsCreativeActivity
  | .individual => false

theorem researchIndividualAndInnovatingUnitDuties :
    followsManagementStandard .individual true = true ∧
    improvesRevenueDistribution .individual true = false ∧
    followsManagementStandard .otherOrganization true = true ∧
    improvesRevenueDistribution .otherOrganization true = true := by decide

example : followsManagementStandard .university false = true ∧
    improvesRevenueDistribution .university false = true := by decide
example : followsManagementStandard .individual false = false ∧
    improvesRevenueDistribution .otherOrganization false = false := by decide

/- 原文
第四十一条　技术调查官有下列行为之一的，应当予以解聘，并从专家库中除名；给当事人造成损失的，依法承担民事责任：
（一）泄露在知识产权案件调查过程中知悉的保密信息；
（二）提供失实的技术认定意见；
（三）其他妨碍案件公正处理的行为。
-/

/- 技术调查官的解聘、除名与民事责任。任一列明行为触发解聘和专家库除名；造成当事人损失时另依法承担民事责任 -/
structure InvestigationConduct where
  disclosedProtectedInformation : Bool
  gaveInaccurateTechnicalOpinion : Bool
  otherwiseObstructedFairHandling : Bool

structure InvestigationConsequences where
  dismissal : Bool
  expertRegisterRemoval : Bool
  statutoryCivilLiability : Bool
  deriving DecidableEq

def investigationConsequences (conduct : InvestigationConduct)
    (causedPartyLoss : Bool) : InvestigationConsequences :=
  let enumeratedConduct := conduct.disclosedProtectedInformation ||
    conduct.gaveInaccurateTechnicalOpinion || conduct.otherwiseObstructedFairHandling
  ⟨enumeratedConduct, enumeratedConduct, enumeratedConduct && causedPartyLoss⟩

theorem allConsequencesWhenEnumeratedConductCausesLoss
    (conduct : InvestigationConduct)
    (h : (conduct.disclosedProtectedInformation || conduct.gaveInaccurateTechnicalOpinion ||
      conduct.otherwiseObstructedFairHandling) = true) :
    investigationConsequences conduct true = ⟨true, true, true⟩ := by
  simp [investigationConsequences, h]

example : investigationConsequences ⟨false, true, false⟩ false = ⟨true, true, false⟩ := by decide
example : investigationConsequences ⟨false, false, false⟩ true = ⟨false, false, false⟩ := by decide

end LocalLaw.«山西省».«本级».«山西省知识产权保护工作条例»
