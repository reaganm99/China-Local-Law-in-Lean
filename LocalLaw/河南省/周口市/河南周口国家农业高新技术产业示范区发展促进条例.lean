import Std

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
周口市人民代表大会常务委员会 · 索引公布日 2023-12-28，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
-/

namespace LocalLaw.«河南省».«周口市».«河南周口国家农业高新技术产业示范区发展促进条例»

/- 原文
第十六条　农高区应当根据国土空间规划，结合功能定位，坚持农地农用，创新土地管理和供应方式，加强土地用途管制，节约集约使用土地。
-/

/- 土地使用的规划、定位和用途。核对农高区土地使用是否符合国土空间规划和功能定位，并核对农地用途、用途管制和节约集约要求。 -/
def landUseConditions (followsPlan fitsFunction agriculturalLand agriculturalUse
    respectsUseControls efficientUse : Bool) : Bool :=
  followsPlan && fitsFunction && (!agriculturalLand || agriculturalUse) &&
    respectsUseControls && efficientUse

theorem divertedAgriculturalLandFails :
    landUseConditions true true true false true true = false := rfl

example : landUseConditions true true true true true true = true := rfl
example : landUseConditions true true true false true true = false := rfl
example : landUseConditions true true false false true true = true := rfl
example : landUseConditions false true true true true true = false := rfl

/- 原文
第四十四条　农高区实施和深化行政审批改革，创新管理服务方式，优化审批流程，完善联审联批、绿色通道、全程代办等服务措施，加强事中事后监管。
-/

/- 审批服务措施与监管。区内审批改革应涵盖联合审查审批、绿色通道、全程代办，并加强事中和事后监管。 -/
def approvalMeasuresCovered (jointReview greenChannel fullAgency duringOversight
    followUpOversight : Bool) : Bool :=
  jointReview && greenChannel && fullAgency && duringOversight && followUpOversight

theorem approvalReformNeedsFollowUp :
    approvalMeasuresCovered true true true true false = false := rfl

example : approvalMeasuresCovered true true true true true = true := rfl
example : approvalMeasuresCovered true true true true false = false := rfl
example : approvalMeasuresCovered true true false true true = false := rfl

end LocalLaw.«河南省».«周口市».«河南周口国家农业高新技术产业示范区发展促进条例»


/- 《河南周口国家农业高新技术产业示范区发展促进条例》
周口市人民代表大会常务委员会 · 索引公布日 2023-12-28，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
-/

namespace LocalLaw.«河南省».«周口市».«河南周口国家农业高新技术产业示范区发展促进条例».Extra31

/- 原文
第三十一条　鼓励农高区内的企业联合高等院校、科研机构开展科技研发、人才联合培养等协同创新活动，建立企业技术中心、国家重点实验室、行业创新中心等研发机构，形成以企业为主体、市场为导向的产学研用结合的技术创新体系。
-/

/- 农高区企业的协同创新。列举农高区内企业联合高校或科研机构开展的研发与人才联合培养，以及列名研发机构和技术创新体系目标。 -/
inductive Partner where
  | university | researchInstitution | other
inductive Innovation where
  | research | jointTraining | other
inductive ResearchBody where
  | enterpriseTechnologyCenter | nationalKeyLaboratory | industryInnovationCenter | other

def listedCollaboration (enterpriseInZone : Bool) : Partner → Innovation → Bool
  | .other, _ => false
  | _, .other => false
  | _, _ => enterpriseInZone

def listedResearchBody (enterpriseInZone : Bool) : ResearchBody → Bool
  | .enterpriseTechnologyCenter | .nationalKeyLaboratory | .industryInnovationCenter =>
    enterpriseInZone
  | .other => false

def innovationSystemTarget (enterpriseLed marketOriented integratesIndustryAcademiaResearchUse : Bool) : Bool :=
  enterpriseLed && marketOriented && integratesIndustryAcademiaResearchUse

theorem universityTrainingEncouraged :
    listedCollaboration true .university .jointTraining = true := rfl

example : listedResearchBody true .industryInnovationCenter = true := rfl
example : listedCollaboration false .researchInstitution .research = false := rfl
example : innovationSystemTarget true true false = false := rfl

/- 原文
第四十三条　鼓励社会化服务组织为农高区提供病虫害统防统治、农业机械专业作业、农业废弃物回收处理等服务，加强社会化服务组织与公益性农业技术推广机构的合作衔接，提高农高区社会化服务水平。
-/

/- 农高区社会化服务（节选）。适用主体为社会化服务组织，节选建模面向农高区的农业机械专业作业、农业废弃物回收处理，以及与公益性农业技术推广机构的合作衔接。 -/
inductive Service where
  | professionalMachineryOperations | agriculturalWasteRecoveryAndTreatment | other

def listedService (socializedServiceOrganization servesZone : Bool) : Service → Bool
  | .professionalMachineryOperations | .agriculturalWasteRecoveryAndTreatment =>
    socializedServiceOrganization && servesZone
  | .other => false

def listedCooperation (socializedServiceOrganization publicInterestAgriculturalExtension : Bool) : Bool :=
  socializedServiceOrganization && publicInterestAgriculturalExtension

theorem listedServicesEncouragedInZone :
    listedService true true .professionalMachineryOperations = true ∧
    listedService true true .agriculturalWasteRecoveryAndTreatment = true := ⟨rfl, rfl⟩

example : listedCooperation true true = true := rfl
example : listedService true false .professionalMachineryOperations = false := rfl

end LocalLaw.«河南省».«周口市».«河南周口国家农业高新技术产业示范区发展促进条例».Extra31
