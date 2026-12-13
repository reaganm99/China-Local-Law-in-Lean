import Std

/- 《山西省促进科技成果转化条例》
山西省人民代表大会常务委员会 · 索引公布日 2019-11-29，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
-/

namespace LocalLaw.«山西省».«本级».«山西省促进科技成果转化条例»

/- 原文
第二十七条　省人民政府可以通过奖励、补助等方式，支持科技成果转化：
（一）省内企业、研究开发机构、高等院校通过省科技成果转化公共交易服务平台转让科技成果，并在省内转化的，给予技术输出方补助；
（二）省内企业通过省科技成果转化公共交易服务平台受让省外先进技术成果，并在省内转化、产业化的，给予该企业补助；
（三）省内研究开发机构、高等院校以科技成果作价投资设立企业，开展后续试验、开发应用的，可以给予该企业奖励。
-/

/- 第二项省内企业受让补助。交易须经省科技成果转化公共交易服务平台，标的须为省外先进技术成果，且在省内转化、产业化 -/
def incomingSubsidyEligible
    (localEnterprise viaPlatform advancedExternalAcquisition localConversion localIndustrialization : Bool) :
    Prop :=
  localEnterprise = true ∧ viaPlatform = true ∧ advancedExternalAcquisition = true ∧
    localConversion = true ∧ localIndustrialization = true

theorem incomingSubsidyRequiresPlatformAndIndustrialization
    {localEnterprise viaPlatform advancedExternalAcquisition localConversion localIndustrialization : Bool}
    (h : incomingSubsidyEligible localEnterprise viaPlatform advancedExternalAcquisition
      localConversion localIndustrialization) :
    viaPlatform = true ∧ localIndustrialization = true :=
  ⟨h.2.1, h.2.2.2.2⟩

example : incomingSubsidyEligible true true true true true := by
  unfold incomingSubsidyEligible
  decide

example : ¬ incomingSubsidyEligible true true true true false := by
  unfold incomingSubsidyEligible
  decide

/- 原文
第三十七条　利用财政资金设立的研究开发机构、高等院校未按照本条例规定对完成职务科技成果转化做出重要贡献的人员给予奖励和报酬的，由其主管部门责令限期改正；逾期未改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 奖励报酬缺失后的整改与处分。对财政设立的研究开发机构、高校未依法向重要贡献人员发放奖励和报酬的，主管部门责令限期改正，逾期未改正则依法处分直接责任人员 -/
inductive RewardInstitution where
  | researchInstitute
  | higherEducation
  | other

def rewardCorrectionRequired (institution : RewardInstitution)
    (publiclyEstablished requiredRewardOrRemunerationMissing : Bool) : Bool :=
  match institution with
  | .researchInstitute | .higherEducation =>
      publiclyEstablished && requiredRewardOrRemunerationMissing
  | .other => false

def responsiblePersonnelDisciplineRequired (institution : RewardInstitution)
    (publiclyEstablished requiredRewardOrRemunerationMissing deadlineMissed : Bool) : Bool :=
  rewardCorrectionRequired institution publiclyEstablished requiredRewardOrRemunerationMissing &&
    deadlineMissed

theorem disciplineImpliesCorrectionGrounds {institution : RewardInstitution}
    {publiclyEstablished requiredRewardOrRemunerationMissing deadlineMissed : Bool}
    (h : responsiblePersonnelDisciplineRequired institution publiclyEstablished
      requiredRewardOrRemunerationMissing deadlineMissed = true) :
    rewardCorrectionRequired institution publiclyEstablished requiredRewardOrRemunerationMissing = true := by
  exact (Bool.and_eq_true_iff.mp h).1

example : responsiblePersonnelDisciplineRequired .higherEducation true true true = true := by decide
example : responsiblePersonnelDisciplineRequired .researchInstitute true true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省促进科技成果转化条例»
