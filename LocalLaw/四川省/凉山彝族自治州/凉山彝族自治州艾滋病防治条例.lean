import Std

/- 《凉山彝族自治州艾滋病防治条例》
凉山彝族自治州人民代表大会 · 索引公布日 2020-08-09，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3
-/

namespace LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州艾滋病防治条例»

/- 原文
第一条　为了预防、控制艾滋病的传播与流行，保障公民身心健康，依据《中华人民共和国传染病防治法》、国务院《艾滋病防治条例》等有关法律、法规，结合凉山彝族自治州（以下简称自治州）实际，制定本条例。
-/

/- 立法目的。立法旨在预防、控制传播与流行，保障公民身心健康。 -/
def publicHealthLegislativeObjectives (preventAndControlSpread: Bool) (protectPublicHealth: Bool) : Prop :=
  (preventAndControlSpread = true) ∧ (protectPublicHealth = true)

theorem publicHealthLegislativeObjectivesRequiresConsequence (preventAndControlSpread: Bool) (protectPublicHealth: Bool)
    (h : publicHealthLegislativeObjectives preventAndControlSpread protectPublicHealth) : protectPublicHealth = true :=
  h.2

example : publicHealthLegislativeObjectives true true := by unfold publicHealthLegislativeObjectives; decide
example : ¬ publicHealthLegislativeObjectives true false := by unfold publicHealthLegislativeObjectives; decide

/- 原文
第三条　艾滋病防治坚持预防为主、防治结合、依法防治、科学防治的原则。采取宣传教育、预防母婴传播、预防性传播、抗病毒治疗、行为干预、禁毒戒毒、关怀救助和社会力量参与等措施，实行综合防治。
-/

/- 基本原则。防治坚持预防为主、防治结合，坚持依法及科学防治。 -/
def preventionAndEvidence (preventionLedAndIntegrated: Bool) (lawfulAndScientific: Bool) : Prop :=
  (preventionLedAndIntegrated = true) ∧ (lawfulAndScientific = true)

theorem preventionAndEvidenceRequiresConsequence (preventionLedAndIntegrated: Bool) (lawfulAndScientific: Bool)
    (h : preventionAndEvidence preventionLedAndIntegrated lawfulAndScientific) : lawfulAndScientific = true :=
  h.2

example : preventionAndEvidence true true := by unfold preventionAndEvidence; decide
example : ¬ preventionAndEvidence true false := by unfold preventionAndEvidence; decide

/- 原文
第六条　自治州、县（市）人民政府及有关部门鼓励、支持、引导群众团体、企事业单位、社会组织和个人开展艾滋病防治活动，促进社会力量参与艾滋病防治工作。
-/

/- 社会力量参与。州、县（市）政府及部门鼓励支持社会力量开展相关活动，引导社会力量参与防治工作。 -/
def communityParticipationSupport (encourageAndSupport: Bool) (guideParticipation: Bool) : Prop :=
  (encourageAndSupport = true) ∧ (guideParticipation = true)

theorem communityParticipationSupportRequiresConsequence (encourageAndSupport: Bool) (guideParticipation: Bool)
    (h : communityParticipationSupport encourageAndSupport guideParticipation) : guideParticipation = true :=
  h.2

example : communityParticipationSupport true true := by unfold communityParticipationSupport; decide
example : ¬ communityParticipationSupport true false := by unfold communityParticipationSupport; decide

/- 原文
第八条　自治州、县（市）、乡（镇）人民政府应当组织开展艾滋病防治法律、法规、政策和知识，以及不歧视艾滋病病毒感染者、艾滋病病人及其家属等宣传教育。根据不同地区、不同人群的特点，开展形式多样、通俗易懂、贴近群众生活的艾滋病防治宣传教育活动，移风易俗，倡导健康文明的生活方式。
-/

/- 政府宣传教育。开展法律政策、知识及反歧视宣传，按地区和人群特点采用易懂且贴近生活的形式。 -/
def accessiblePublicEducation (includeLawKnowledgeAndNondiscrimination: Bool) (tailorAccessibleMessaging: Bool) : Prop :=
  (includeLawKnowledgeAndNondiscrimination = true) ∧ (tailorAccessibleMessaging = true)

theorem accessiblePublicEducationRequiresConsequence (includeLawKnowledgeAndNondiscrimination: Bool) (tailorAccessibleMessaging: Bool)
    (h : accessiblePublicEducation includeLawKnowledgeAndNondiscrimination tailorAccessibleMessaging) : tailorAccessibleMessaging = true :=
  h.2

example : accessiblePublicEducation true true := by unfold accessiblePublicEducation; decide
example : ¬ accessiblePublicEducation true false := by unfold accessiblePublicEducation; decide

/- 原文
第十条　自治州、县（市）在干部培训、新招录公务员和企事业单位工作人员入职培训中，将艾滋病防治法律、法规、政策及知识等纳入教学计划和考试内容。
-/

/- 干部培训和新录用人员入职培训。纳入防治相关法律、法规、政策和知识教学，纳入相应考试。 -/
def staffTrainingAndExams (includedInSyllabus: Bool) (includedInExam: Bool) : Prop :=
  (includedInSyllabus = true) ∧ (includedInExam = true)

theorem staffTrainingAndExamsRequiresConsequence (includedInSyllabus: Bool) (includedInExam: Bool)
    (h : staffTrainingAndExams includedInSyllabus includedInExam) : includedInExam = true :=
  h.2

example : staffTrainingAndExams true true := by unfold staffTrainingAndExams; decide
example : ¬ staffTrainingAndExams true false := by unfold staffTrainingAndExams; decide

/- 原文
第十三条　自治州、县（市）卫生健康部门为有关部门、组织和个人开展艾滋病防治宣传教育提供专业技术指导和支持。
医疗卫生机构通过设置宣传栏、摆放宣传资料、提供咨询服务等方式对就诊者进行艾滋病防治宣传教育。
-/

/- 宣传教育组织工作。卫生健康部门提供专业指导和支持，医疗卫生机构向就诊者宣传教育。 -/
def publicEducationSupport (departmentGuidance: Bool) (institutionEducation: Bool) : Prop :=
  (departmentGuidance = true) ∧ (institutionEducation = true)

theorem publicEducationSupportRequiresConsequence (departmentGuidance: Bool) (institutionEducation: Bool)
    (h : publicEducationSupport departmentGuidance institutionEducation) : institutionEducation = true :=
  h.2

example : publicEducationSupport true true := by unfold publicEducationSupport; decide
example : ¬ publicEducationSupport true false := by unfold publicEducationSupport; decide

/- 原文
第十五条　实行艾滋病自愿咨询和自愿检测制度。
自治州、县（市）人民政府卫生健康主管部门指定医疗卫生机构为群众和就诊病人提供艾滋病咨询和艾滋病检测服务。
将艾滋病检测纳入重点公共场所服务人员的健康体检项目。
各级疾病预防控制中心设立自愿咨询检测门诊，提供免费的艾滋病咨询检测服务。
医疗卫生机构在开展艾滋病检测工作中，应当核实、登记检测对象的真实身份信息。
未经本人或者其监护人同意，任何单位或者个人不得公开或者向与艾滋病防治无关的机构和人员泄露艾滋病病毒感染者、艾滋病病人及其家属的具体身份信息。
-/

/- 特定个人身份信息保密。未经本人或监护人同意，不得公开身份信息，也不得向与防治无关的机构或个人泄露。 -/
def identityDisclosureProtection (consent: Bool) (published: Bool) (disclosedToUnrelated: Bool) : Prop :=
  (consent = false → published = false) ∧ (consent = false → disclosedToUnrelated = false)

theorem identityDisclosureProtectionRequiresConsequence (consent: Bool) (published: Bool) (disclosedToUnrelated: Bool)
    (h : identityDisclosureProtection consent published disclosedToUnrelated) : consent = false → disclosedToUnrelated = false :=
  h.2

example : identityDisclosureProtection false false false := by unfold identityDisclosureProtection; decide
example : ¬ identityDisclosureProtection false false true := by unfold identityDisclosureProtection; decide

/- 原文
第十八条　医疗卫生机构实行首诊医生负责制，对检测发现的艾滋病病毒感染者和艾滋病病人，负责疫情信息登记、报告，提供相应的治疗或者转诊服务。
-/

/- 首诊责任中的信息管理。首诊医生负责对检测发现人员进行疫情信息登记，并依职责报告。 -/
def firstDiagnosisAccountability (registerCaseInformation: Bool) (reportCaseInformation: Bool) : Prop :=
  (registerCaseInformation = true) ∧ (reportCaseInformation = true)

theorem firstDiagnosisAccountabilityRequiresConsequence (registerCaseInformation: Bool) (reportCaseInformation: Bool)
    (h : firstDiagnosisAccountability registerCaseInformation reportCaseInformation) : reportCaseInformation = true :=
  h.2

example : firstDiagnosisAccountability true true := by unfold firstDiagnosisAccountability; decide
example : ¬ firstDiagnosisAccountability true false := by unfold firstDiagnosisAccountability; decide

/- 原文
第十九条　对确诊的艾滋病病毒感染者和艾滋病病人，医疗卫生机构的工作人员应当及时将其感染或者发病的事实告知本人，并进行医学指导;本人为无行为能力人或者限制行为能力人的，应当告知其监护人。
艾滋病病毒感染者和艾滋病病人在得知阳性结果后应当一个月内将感染状况告知配偶或者与其有性关系者，或者委托疾病预防控制机构代为告知其配偶或者与其有性关系者;艾滋病病毒感染者和艾滋病病人不告知或者不委托告知的，疾病预防控制机构有权告知其配偶或者与其有性关系者，并提供医学指导。
-/

/- 告知确诊事实的对象。医疗卫生机构人员及时告知本人；无行为能力或限制行为能力时告知监护人。 -/
def noticeToPatientOrGuardian (reducedCapacity: Bool) (informedPatient: Bool) (informedGuardian: Bool) : Prop :=
  (reducedCapacity = false → informedPatient = true) ∧ (reducedCapacity = true → informedGuardian = true)

theorem noticeToPatientOrGuardianRequiresConsequence (reducedCapacity: Bool) (informedPatient: Bool) (informedGuardian: Bool)
    (h : noticeToPatientOrGuardian reducedCapacity informedPatient informedGuardian) : reducedCapacity = true → informedGuardian = true :=
  h.2

example : noticeToPatientOrGuardian true false true := by unfold noticeToPatientOrGuardian; decide
example : ¬ noticeToPatientOrGuardian true false false := by unfold noticeToPatientOrGuardian; decide

/- 原文
第二十二条　自治州、县（市）建立卫生健康、公安、教育体育、民政、乡镇人民政府信息共享工作机制，定期互通疫情、救助、治疗、教育等工作信息。艾滋病病毒感染者和艾滋病病人信息使用单位要指定信息管理责任人，承担保密责任。
村（居）民委员会艾滋病防治人员在本村（居）内协助开展艾滋病病毒感染者和艾滋病病人医学随访、抗病毒治疗、行为干预和关怀救助工作。对工作过程中知悉的感染者信息，承担保密责任。
-/

/- 共享信息的使用单位。使用单位指定信息管理责任人，承担保密责任。 -/
def informationManagementDuties (appointManager: Bool) (protectConfidentiality: Bool) : Prop :=
  (appointManager = true) ∧ (protectConfidentiality = true)

theorem informationManagementDutiesRequiresConsequence (appointManager: Bool) (protectConfidentiality: Bool)
    (h : informationManagementDuties appointManager protectConfidentiality) : protectConfidentiality = true :=
  h.2

example : informationManagementDuties true true := by unfold informationManagementDuties; decide
example : ¬ informationManagementDuties true false := by unfold informationManagementDuties; decide

/- 原文
第二十四条　自治州、县（市）、乡镇人民政府应当组织开展艾滋病抗病毒治疗、医学随访干预和预防艾滋病母婴传播工作。发挥乡（镇）、村（居）民委员会、村（居）民小组干部和志愿者的作用，组织动员艾滋病病毒感染者和艾滋病病人接受抗病毒治疗、医学随访干预和预防艾滋病母婴传播服务。
艾滋病病毒感染者和艾滋病病人应当配合医疗卫生机构，接受抗病毒治疗、医学随访干预和预防艾滋病母婴传播服务。
艾滋病病毒感染者和艾滋病病人离开现居住地的，外出前应当主动告知随访责任单位和随访责任人。纳入最低生活保障的艾滋病病毒感染者和艾滋病病人，其家庭人口、收入、财产状况发生变化的，县级人民政府民政部门应当及时决定增发、减发或者停发最低生活保障金。
艾滋病病毒感染者和艾滋病病人到医疗机构就诊，医疗卫生机构和工作人员不得以任何理由推诿或者拒绝就诊。
-/

/- 低保家庭情况变动。已纳入低保的相关人员家庭人口、收入或财产变化时，县级民政部门及时决定增发、减发或停发低保金。 -/
def minimumLivingAllowanceReview (covered: Bool) (changed: Bool) (timelyDecision: Bool) : Prop :=
  (covered = true) ∧ (changed = true → timelyDecision = true)

theorem minimumLivingAllowanceReviewRequiresConsequence (covered: Bool) (changed: Bool) (timelyDecision: Bool)
    (h : minimumLivingAllowanceReview covered changed timelyDecision) : changed = true → timelyDecision = true :=
  h.2

example : minimumLivingAllowanceReview true true true := by unfold minimumLivingAllowanceReview; decide
example : ¬ minimumLivingAllowanceReview true true false := by unfold minimumLivingAllowanceReview; decide

/- 原文
第二十六条　未参加基本医疗保险并符合医疗救助条件的艾滋病病毒感染者和艾滋病病人，其艾滋病相关门诊检查费、治疗费，由医疗保障部门按规定予以救助。
-/

/- 未参保人员的医疗救助。对未参加基本医疗保险且符合救助条件的人员，医疗保障部门按规定救助相关门诊检查费、治疗费。 -/
def medicalAidCosts (insured: Bool) (eligible: Bool) (coveredCosts: Bool) : Prop :=
  (insured = false ∧ eligible = true) ∧ (coveredCosts = true)

theorem medicalAidCostsRequiresConsequence (insured: Bool) (eligible: Bool) (coveredCosts: Bool)
    (h : medicalAidCosts insured eligible coveredCosts) : coveredCosts = true :=
  h.2

example : medicalAidCosts false true true := by unfold medicalAidCosts; decide
example : ¬ medicalAidCosts false true false := by unfold medicalAidCosts; decide

/- 原文
第二十七条　民政、教育体育、人力资源社会保障、扶贫开发等部门，根据各自职责，对生活困难的艾滋病病毒感染者和艾滋病病人及其家庭，在生产、生活、教育等方面给予关怀救助。
-/

/- 困难人员及家庭救助。各部门依其职责对生活困难人员及家庭给予关怀，在生产、生活、教育等方面给予救助。 -/
def supportForHouseholdsInDifficulty (careForIndividualsAndFamilies: Bool) (supportProductionLivingAndEducation: Bool) : Prop :=
  (careForIndividualsAndFamilies = true) ∧ (supportProductionLivingAndEducation = true)

theorem supportForHouseholdsInDifficultyRequiresConsequence (careForIndividualsAndFamilies: Bool) (supportProductionLivingAndEducation: Bool)
    (h : supportForHouseholdsInDifficulty careForIndividualsAndFamilies supportProductionLivingAndEducation) : supportProductionLivingAndEducation = true :=
  h.2

example : supportForHouseholdsInDifficulty true true := by unfold supportForHouseholdsInDifficulty; decide
example : ¬ supportForHouseholdsInDifficulty true false := by unfold supportForHouseholdsInDifficulty; decide

/- 原文
第二十八条　自治州、县（市）人民政府要加强艾滋病防治基础设施建设和能力建设，根据疫情情况合理安排人员和经费投入，将艾滋病防治经费纳入本级财政预算，保障宣传教育、预防母婴传播、综合管理和艾滋病防治专业队伍的培养等工作需要。
-/

/- 人力和经费保障。州、县（市）政府结合疫情合理安排人员和投入，将相关防治经费纳入本级预算。 -/
def localBudgetForPublicHealth (needsBasedProvision: Bool) (includedInLocalBudget: Bool) : Prop :=
  (needsBasedProvision = true) ∧ (includedInLocalBudget = true)

theorem localBudgetForPublicHealthRequiresConsequence (needsBasedProvision: Bool) (includedInLocalBudget: Bool)
    (h : localBudgetForPublicHealth needsBasedProvision includedInLocalBudget) : includedInLocalBudget = true :=
  h.2

example : localBudgetForPublicHealth true true := by unfold localBudgetForPublicHealth; decide
example : ¬ localBudgetForPublicHealth true false := by unfold localBudgetForPublicHealth; decide

/- 原文
第二十九条　自治州、县（市）人民政府应当对直接从事艾滋病防治工作的医疗卫生单位和有其他艾滋病职业暴露风险的事业单位，在绩效工资核定时给予适当倾斜。以上单位可在同级人力资源社会保障、财政等主管部门批复的单位内部绩效工资总量内，设立“艾滋病防治岗位津贴”项目，由单位组织实施。
-/

/- 单位防治岗位津贴。法定相关单位可设津贴项目并组织实施，额度须在获批的内部绩效工资总量内。 -/
def publicHealthJobAllowance (established: Bool) (withinApprovedPayroll: Bool) (implementedByUnit: Bool) : Prop :=
  (established = true → implementedByUnit = true) ∧ (established = true → withinApprovedPayroll = true)

theorem publicHealthJobAllowanceRequiresConsequence (established: Bool) (withinApprovedPayroll: Bool) (implementedByUnit: Bool)
    (h : publicHealthJobAllowance established withinApprovedPayroll implementedByUnit) : established = true → withinApprovedPayroll = true :=
  h.2

example : publicHealthJobAllowance true true true := by unfold publicHealthJobAllowance; decide
example : ¬ publicHealthJobAllowance true false true := by unfold publicHealthJobAllowance; decide

/- 原文
第三十二条　本条例有关用语定义如下：
（一）行为干预措施：是指能够有效减少艾滋病传播的各种措施，包括：针对经注射吸毒传播艾滋病的美沙酮维持治疗等措施；针对经性传播艾滋病的安全套推广使用措施，以及规范、方便的性病诊疗措施；针对母婴传播艾滋病的抗病毒药物预防和人工代乳品喂养等措施；早期发现感染者和有助于危险行为改变的自愿咨询检测措施；健康教育措施；提高个人规范意识以及减少危险行为的针对性同伴教育措施。
（二）随访责任机构：艾滋病病毒感染者及病人现住址所在地医疗卫生机构，为艾滋病病毒感染者及病人随访责任机构。
-/

/- 第二项随访责任机构定义。随访责任机构为感染者或病人现住址所在地的医疗卫生机构。 -/
def isResponsibleFollowUpInstitution
    (isHealthInstitution : Bool) (institutionLocality currentLocality : Nat) : Prop :=
  isHealthInstitution = true ∧ institutionLocality = currentLocality

theorem followUpInstitutionInCurrentLocality
    (isHealthInstitution : Bool) (institutionLocality currentLocality : Nat)
    (h : isResponsibleFollowUpInstitution isHealthInstitution institutionLocality currentLocality) :
    institutionLocality = currentLocality :=
  h.2

example : isResponsibleFollowUpInstitution true 7 7 := by
  unfold isResponsibleFollowUpInstitution
  decide
example : ¬ isResponsibleFollowUpInstitution true 2 7 := by
  unfold isResponsibleFollowUpInstitution
  decide

/- 原文
第三十三条　本条例自2020年9月1日起施行。
— 10 —
— 9 —
-/

/- 施行日期。条例自2020年9月1日起施行。 -/
def publicHealthCommencement (date: Nat) (effective: Bool) : Prop :=
  (date < 20200901 → effective = false) ∧ (20200901 ≤ date → effective = true)

theorem publicHealthCommencementRequiresConsequence (date: Nat) (effective: Bool)
    (h : publicHealthCommencement date effective) : 20200901 ≤ date → effective = true :=
  h.2

example : publicHealthCommencement 20200901 true := by unfold publicHealthCommencement; decide
example : ¬ publicHealthCommencement 20200901 false := by unfold publicHealthCommencement; decide

end LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州艾滋病防治条例»


/- 《凉山彝族自治州艾滋病防治条例》
凉山彝族自治州人民代表大会 · 索引公布日 2020-08-09，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3
-/

namespace LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州艾滋病防治条例».Extra16

/- 原文
第十六条　医疗保健机构将艾滋病自愿检测纳入孕期保健的内容，对孕妇提供免费的艾滋病检测。
-/

/- 孕期免费检测服务。医疗保健机构将自愿检测纳入孕期保健，为孕妇提供免费检测 -/
def freeVoluntaryTestingEligibility (medicalOrHealthCareInstitution pregnantPatient voluntaryTest : Bool) : Bool := medicalOrHealthCareInstitution && pregnantPatient && voluntaryTest

theorem freeVoluntaryTestingEligibilityRequiresVoluntaryTest (x : Bool) :
    freeVoluntaryTestingEligibility true true x = x := by
  simp [freeVoluntaryTestingEligibility]

example : freeVoluntaryTestingEligibility true true true = true := by decide
example : freeVoluntaryTestingEligibility true true false = false := by decide

/- 原文
第二十三条　艾滋病病毒感染者和艾滋病病人的治疗实行属地管理。县级以上综合医疗机构应当设置分院或者专科开展艾滋病抗病毒治疗，疫情严重且有条件的乡镇卫生院可以设置艾滋病抗病毒治疗点。
-/

/- 属地管理和乡镇服务点的设立条件。治疗实行属地管理，县级以上综合医疗机构应设置分院或者专科，乡镇卫生院在疫情严重且具备条件时可以设置服务点 -/
def townshipCareSiteAuthorized (townshipHealthCenter seriousEpidemic hasCapacity : Bool) : Bool :=
  townshipHealthCenter && seriousEpidemic && hasCapacity

def countyFacilityStructureCompliant (atLeastCountyGeneralFacility branch specialty : Bool) : Bool :=
  atLeastCountyGeneralFacility && (branch || specialty)

theorem townshipCareSiteAuthorizedBoundary : townshipCareSiteAuthorized true true true = true ∧ townshipCareSiteAuthorized true false true = false := by decide

example : countyFacilityStructureCompliant true false true = true := by decide
example : countyFacilityStructureCompliant true false false = false := by decide

/- 原文
第二十五条　县（市）、乡镇人民政府和卫生健康部门对感染艾滋病病毒的育龄妇女、孕产妇及所生儿童确定专人负责管理服务，落实预防艾滋病母婴传播综合措施。
夫妻一方或者双方感染艾滋病病毒的，如已达到政策规定生育子女数上限，乡镇人民政府、村（居）民委员会应当动员其落实有效的避孕措施。
-/

/- 确定专人服务与达到生育政策上限时的动员职责。县市、乡镇政府及卫生健康部门对感染者中的育龄妇女、孕产妇及所生儿童确定专人负责管理服务。夫妻任一方感染且已达到政策规定子女数上限时，乡镇政府和村居委会还负有本条规定的动员职责 -/
def dedicatedServiceAssignment (coveredGovernmentOrHealthDepartment coveredWomanOrChild dedicatedStaffAssigned : Bool) : Bool := coveredGovernmentOrHealthDepartment && coveredWomanOrChild && dedicatedStaffAssigned

theorem dedicatedServiceAssignmentRequiresDedicatedStaffAssigned (x : Bool) :
    dedicatedServiceAssignment true true x = x := by
  simp [dedicatedServiceAssignment]

example : dedicatedServiceAssignment true true true = true := by decide
example : dedicatedServiceAssignment true true false = false := by decide

def familyPlanningMobilizationRequired
    (townshipGovernmentOrVillageCommittee eitherSpouseInfected atPolicyMaximum : Bool) : Bool :=
  townshipGovernmentOrVillageCommittee && eitherSpouseInfected && atPolicyMaximum

example : familyPlanningMobilizationRequired true true true = true := by decide
example : familyPlanningMobilizationRequired true true false = false := by decide

end LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州艾滋病防治条例».Extra16
