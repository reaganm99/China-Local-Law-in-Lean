import Std

/-
《北京市献血条例》 · 2021年11月26日通过，2022年2月1日起施行
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
-/

namespace LocalLaw.«北京市».«献血»

/- 原文
第二十三条　单位应当为献血者参加献血提供便利条件，并可以根据实际情况给予适当补贴、奖励。
-/

-- 限于单位为献血者参加献血提供便利的义务。补贴、奖励的适当性由调用方判断。
@[reducible]
def convenienceDutyMet (providedConvenience _gaveSubsidyOrReward : Bool) : Prop :=
  providedConvenience = true

theorem subsidyOrRewardDoesNotReplaceConvenience (providedConvenience : Bool) :
    convenienceDutyMet providedConvenience true ↔ providedConvenience = true := by
  rfl

example : convenienceDutyMet true false := by decide
example : convenienceDutyMet true true := by decide
example : ¬ convenienceDutyMet false true := by decide

/- 原文
第二十九条　市、区献血工作机构应当根据同级人民政府制定的献血工作年度计划，制定本行政区域的具体实施方案，明确献血动员组织等工作的时间进度安排和支持措施。
-/

-- 限于市、区献血工作机构已经制定的本行政区域实施方案。
@[reducible]
def implementationPlanMeetsArticle (basedOnSameLevelPlan specifiesSchedule specifiesSupport : Bool) :
    Prop :=
  basedOnSameLevelPlan = true ∧ specifiesSchedule = true ∧ specifiesSupport = true

theorem implementationPlanRequiresScheduleAndSupport (schedule support : Bool) :
    implementationPlanMeetsArticle true schedule support ↔ schedule = true ∧ support = true := by
  simp [implementationPlanMeetsArticle]

example : implementationPlanMeetsArticle true true true := by decide
example : ¬ implementationPlanMeetsArticle true true false := by decide
example : ¬ implementationPlanMeetsArticle true false true := by decide
example : ¬ implementationPlanMeetsArticle false true true := by decide

/- 原文
第三十条　国家机关、企事业单位、社会团体应当明确负责献血动员组织工作的部门或者人员，每年至少开展一次献血动员组织活动。
-/

-- 对国家机关、企事业单位、社会团体，按单个年度判断。
@[reducible]
def annualMobilizationMeetsArticle (departmentAssigned personAssigned : Bool) (events : Nat) :
    Prop :=
  (departmentAssigned = true ∨ personAssigned = true) ∧ 1 ≤ events

theorem annualMobilizationNeedsResponsiblePartyAndActivity
    {departmentAssigned personAssigned : Bool} {events : Nat}
    (h : annualMobilizationMeetsArticle departmentAssigned personAssigned events) :
    (departmentAssigned = true ∨ personAssigned = true) ∧ 0 < events := by
  exact ⟨h.1, h.2⟩

example : annualMobilizationMeetsArticle true false 1 := by decide
example : annualMobilizationMeetsArticle false true 1 := by decide
example : ¬ annualMobilizationMeetsArticle true true 0 := by decide
example : ¬ annualMobilizationMeetsArticle false false 1 := by decide

end LocalLaw.«北京市».«献血»


/- 《北京市献血条例》
北京市人民代表大会常务委员会 · 索引公布日 2021-11-26，施行日 2022-02-01
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
-/

namespace LocalLaw.«北京市».«本级».«北京市献血条例».Extra12

/- 原文
第十二条　本市将献血工作列入精神文明建设内容，通过精神文明创建活动等方式推动献血工作开展。
-/

/- 献血纳入精神文明建设。本市将献血工作纳入精神文明建设并以创建活动等推动 -/
def bloodDonationPublicCivicProgram (municipalProgram bloodDonationPromotion integratedIntoCivicDevelopment : Bool) : Bool :=
  municipalProgram && bloodDonationPromotion && integratedIntoCivicDevelopment

theorem bloodDonationPublicCivicProgramBoundary :
    bloodDonationPublicCivicProgram true true true = true ∧ bloodDonationPublicCivicProgram true true false = false := by decide

example : bloodDonationPublicCivicProgram true true true = true := by decide
example : bloodDonationPublicCivicProgram true true false = false := by decide

/- 原文
第十三条　本市加强与天津市、河北省献血工作合作，推动实现有关信息互通共享，加强在宣传招募、科研培训、血液质量管理等方面共享经验、统一标准、深化合作。
-/

/- 与天津河北的献血工作合作。本市与天津市河北省在献血事务共享信息标准及行政经验 -/
def regionalBloodDonationCooperation (coveredRegionalPartner bloodDonationAdministration exchangesInformationExperience standardsCooperation : Bool) : Bool :=
  coveredRegionalPartner && bloodDonationAdministration && exchangesInformationExperience && standardsCooperation

theorem regionalBloodDonationCooperationBoundary :
    regionalBloodDonationCooperation true true true true = true ∧ regionalBloodDonationCooperation true true true false = false := by decide

example : regionalBloodDonationCooperation true true true true = true := by decide
example : regionalBloodDonationCooperation true true true false = false := by decide

/- 原文
第二十一条　在保证急危重症患者临床用血的前提下，对在本市献血的个人及其配偶、直系亲属，医疗机构按照市卫生健康部门的有关规定优先安排临床用血。
-/

/- 献血人及家属临床用血优先。本市献血者、配偶或直系亲属在保证急危重患者用血及符合市规则前提下优先 -/
def localBloodDonorPriority (donatedInBeijing donor spouse directRelative urgentPatientsSupplied localHealthDepartmentRulesMet : Bool) : Bool :=
  donatedInBeijing && (donor || spouse || directRelative) && urgentPatientsSupplied && localHealthDepartmentRulesMet

theorem localBloodDonorPriorityBoundary :
    localBloodDonorPriority true true true true true true = true ∧ localBloodDonorPriority true true true true true false = false := by decide

example : localBloodDonorPriority true true true true true true = true := by decide
example : localBloodDonorPriority true true true true true false = false := by decide

/- 原文
第二十六条　医疗卫生机构、医学行业组织等应当发挥专业优势，普及献血及用血科学知识，开展预防和控制经血液途径传播疾病教育，宣传献血法律法规和本市献血政策。
-/

/- 专业机构的教育宣传职责。医疗卫生机构及医学行业组织等普及献血用血知识并宣传法律政策 -/
def publicBloodDonationEducation (medicalInstitutionOrIndustryOrganization bloodDonationEducation promotesLegalAndPolicyKnowledge : Bool) : Bool :=
  medicalInstitutionOrIndustryOrganization && bloodDonationEducation && promotesLegalAndPolicyKnowledge

theorem publicBloodDonationEducationBoundary :
    publicBloodDonationEducation true true true = true ∧ publicBloodDonationEducation true true false = false := by decide

example : publicBloodDonationEducation true true true = true := by decide
example : publicBloodDonationEducation true true false = false := by decide

/- 原文
第三十七条　血站采集血液，应当遵守下列规定：
（一）告知献血者自愿献血的原则，以及采血的种类、数量、采血流程、注意事项等；
（二）按照国务院卫生健康部门制定的献血者健康检查标准为献血者免费进行必要的健康检查；对身体状况不符合献血条件的献血者，向其说明情况，不得采血；
（三）采血应当由具有采血资格的医务人员进行，并严格执行有关操作规程和制度；
（四）对献血者个人信息予以保密；
（五）国家和本市的其他有关规定。
对献血人数较多的团体献血单位，血站应当提供上门采血服务。
-/

/- 告知、免费检查和个人信息保护。血站开展献血服务须告知法定事项、提供免费必要健康检查并保密 -/
def bloodDonorAdministrativeProtections (bloodStation informsDonor requiredHealthCheckFree protectsPersonalInformation : Bool) : Bool :=
  bloodStation && informsDonor && requiredHealthCheckFree && protectsPersonalInformation

theorem bloodDonorAdministrativeProtectionsBoundary :
    bloodDonorAdministrativeProtections true true true true = true ∧ bloodDonorAdministrativeProtections true true true false = false := by decide

example : bloodDonorAdministrativeProtections true true true true = true := by decide
example : bloodDonorAdministrativeProtections true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市献血条例».Extra12
