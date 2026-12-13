import Std

/- 《重庆市国防教育条例》
重庆市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06
-/

namespace LocalLaw.«重庆市».«重庆市国防教育条例»

/- 原文
第十条　教育部门应当把国防教育列入教育工作规划和计划，加强对学校国防教育的指导、监督和检查考核。
-/

/- 教育部门对学校国防教育的规划和管理职责。教育部门应将国防教育纳入教育工作规划和计划，并加强指导、监督、检查考核。 -/
def educationDepartmentMeetsDuties
    (inStrategy inPlan guidance supervision inspectionAssessment : Bool) : Bool :=
  inStrategy && inPlan && guidance && supervision && inspectionAssessment

theorem educationDepartmentRequiresAllItems
    (inStrategy inPlan guidance supervision inspectionAssessment : Bool) :
    educationDepartmentMeetsDuties inStrategy inPlan guidance supervision inspectionAssessment = true ↔
      inStrategy = true ∧ inPlan = true ∧ guidance = true ∧ supervision = true ∧
      inspectionAssessment = true := by
  simp [educationDepartmentMeetsDuties, and_assoc]

example : educationDepartmentMeetsDuties true true true true true = true := by decide
example : educationDepartmentMeetsDuties true true true true false = false := by decide

/- 原文
第十五条　广播电台、电视台、报刊等媒体和政府网站应当开设国防教育节目或者栏目，进行普及国防知识的公益宣传。
-/

/- 媒体及政府网站的公益宣传。适用主体应开设节目或栏目，并据此开展普及国防知识的公益宣传。 -/
def publicEducationMeetsDuty (program column publicInterestEducation : Bool) : Bool :=
  (program || column) && publicInterestEducation

theorem publicEducationRequiresAnOutlet (program column publicInterestEducation : Bool) :
    publicEducationMeetsDuty program column publicInterestEducation = true ↔
      (program = true ∨ column = true) ∧ publicInterestEducation = true := by
  simp [publicEducationMeetsDuty]

example : publicEducationMeetsDuty false true true = true := by decide
example : publicEducationMeetsDuty true true false = false := by decide

/- 原文
第二十条　学校的国防教育是全民国防教育的基础，是素质教育的重要内容。
学校应当把国防教育纳入工作和教学计划，保证国防教育的质量和效果。
-/

/- 学校工作和教学计划及教育质量、效果。学校应将国防教育纳入工作计划和教学计划，并保证质量和效果。 -/
def schoolEducationMeetsDuties
    (inWorkPlan inTeachingPlan quality effectiveness : Bool) : Bool :=
  inWorkPlan && inTeachingPlan && quality && effectiveness

theorem schoolPlanningStillRequiresEffectiveness (effectiveness : Bool) :
    schoolEducationMeetsDuties true true true effectiveness = effectiveness := by
  rfl

example : schoolEducationMeetsDuties true true true true = true := by decide
example : schoolEducationMeetsDuties true false true true = false := by decide

/- 原文
第二十六条　市、区县（自治县）人民政府应当将国防教育工作纳入国民经济和社会发展规划和计划，将国防教育经费列入同级年度财政预算安排，并随着国民经济和社会的发展逐步增加。
-/

/- 市、区县（自治县）政府的发展规划和年度财政预算安排。政府应纳入发展规划及计划，经费纳入同级年度财政预算，并随经济社会发展逐步增加。 -/
def educationFundingMeetsDuties
    (inDevelopmentStrategy inDevelopmentPlan inAnnualBudget increasesWithDevelopment : Bool) : Bool :=
  inDevelopmentStrategy && inDevelopmentPlan && inAnnualBudget && increasesWithDevelopment

theorem developmentPlanningStillRequiresAnnualBudget (inAnnualBudget : Bool) :
    educationFundingMeetsDuties true true inAnnualBudget true = inAnnualBudget := by
  cases inAnnualBudget <;> rfl

example : educationFundingMeetsDuties true true true true = true := by decide
example : educationFundingMeetsDuties true true false true = false := by decide

end LocalLaw.«重庆市».«重庆市国防教育条例»


/- 《重庆市国防教育条例》
重庆市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06
-/

namespace LocalLaw.«重庆市».«本级».«重庆市国防教育条例».Extra1

/- 原文
第一条　为了普及和加强国防教育，弘扬爱国主义精神，增强公民国防观念，促进国防建设，根据《中华人民共和国国防教育法》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法宗旨。普及国防教育、弘扬爱国精神、增强国防观念并促进国防建设，依据法律且结合实际。 -/
def defenseEducationPolicyPurpose (broadEducation patriotism publicDefenseAwareness contributesToDefenseDevelopment legalBasis localContext : Bool) : Bool :=
  broadEducation && patriotism && publicDefenseAwareness && contributesToDefenseDevelopment && legalBasis && localContext

theorem defenseEducationPolicyPurposeIff (broadEducation patriotism publicDefenseAwareness contributesToDefenseDevelopment legalBasis localContext : Bool) :
    defenseEducationPolicyPurpose broadEducation patriotism publicDefenseAwareness contributesToDefenseDevelopment legalBasis localContext = true ↔ broadEducation = true ∧ patriotism = true ∧ publicDefenseAwareness = true ∧ contributesToDefenseDevelopment = true ∧ legalBasis = true ∧ localContext = true := by
  simp [defenseEducationPolicyPurpose, Bool.and_eq_true, and_assoc]

example : defenseEducationPolicyPurpose true true true true true true = true := by decide
example : defenseEducationPolicyPurpose false true true true true true = false := by decide
example : defenseEducationPolicyPurpose true false true true true true = false := by decide
example : defenseEducationPolicyPurpose true true false true true true = false := by decide
example : defenseEducationPolicyPurpose true true true false true true = false := by decide
example : defenseEducationPolicyPurpose true true true true false true = false := by decide
example : defenseEducationPolicyPurpose true true true true true false = false := by decide

/- 原文
第二条　本条例所称国防教育，是指使公民增强国防观念，掌握国防基本知识，学习必要军事技能，激发爱国热情，自觉履行国防义务的全民性终身教育活动。
国防教育是国防建设和社会主义精神文明建设的重要组成部分，是全民教育体系的重要内容。
-/

/- 全民终身教育定义的行政层面。国防教育面向全民并贯穿终身，增强观念、普及基础知识、激发爱国热情及履行义务。 -/
def lifelongDefenseEducation (universal lifelong buildsAwareness impartsBasicKnowledge encouragesPatriotism encouragesDutyAwareness : Bool) : Bool :=
  universal && lifelong && buildsAwareness && impartsBasicKnowledge && encouragesPatriotism && encouragesDutyAwareness

theorem lifelongDefenseEducationIff (universal lifelong buildsAwareness impartsBasicKnowledge encouragesPatriotism encouragesDutyAwareness : Bool) :
    lifelongDefenseEducation universal lifelong buildsAwareness impartsBasicKnowledge encouragesPatriotism encouragesDutyAwareness = true ↔ universal = true ∧ lifelong = true ∧ buildsAwareness = true ∧ impartsBasicKnowledge = true ∧ encouragesPatriotism = true ∧ encouragesDutyAwareness = true := by
  simp [lifelongDefenseEducation, Bool.and_eq_true, and_assoc]

example : lifelongDefenseEducation true true true true true true = true := by decide
example : lifelongDefenseEducation false true true true true true = false := by decide
example : lifelongDefenseEducation true false true true true true = false := by decide
example : lifelongDefenseEducation true true false true true true = false := by decide
example : lifelongDefenseEducation true true true false true true = false := by decide
example : lifelongDefenseEducation true true true true false true = false := by decide
example : lifelongDefenseEducation true true true true true false = false := by decide

/- 原文
第六条　市、区县（自治县）国防教育办公室组织、指导、协调和检查本行政区域内的国防教育工作。其职责如下:
（一）宣传和落实国防教育法律、法规和政策；
（二）贯彻实施国防教育规划、计划；
（三）组织开展国防教育活动；
（四）组织国防教育师资队伍建设；
（五）总结推广国防教育经验，评选表彰国防教育先进典型；
（六）指导督查本行政区域内的国防教育工作；
（七）国防教育领导机构确定的其他国防教育工作事项。
-/

/- 教育办公室职责。市区县办公室组织协调监督，落实法政策规划，组织活动师资与推广表彰。 -/
def defenseEducationOfficeMandate (cityAndCountyCoverage implementsPolicyAndLaw implementsPlans organizesEducation organizesTeachingStaff promotesAndRecognizesExamples coordinatesAndSupervises handlesAssignedItems : Bool) : Bool :=
  cityAndCountyCoverage && implementsPolicyAndLaw && implementsPlans && organizesEducation && organizesTeachingStaff && promotesAndRecognizesExamples && coordinatesAndSupervises && handlesAssignedItems

theorem defenseEducationOfficeMandateIff (cityAndCountyCoverage implementsPolicyAndLaw implementsPlans organizesEducation organizesTeachingStaff promotesAndRecognizesExamples coordinatesAndSupervises handlesAssignedItems : Bool) :
    defenseEducationOfficeMandate cityAndCountyCoverage implementsPolicyAndLaw implementsPlans organizesEducation organizesTeachingStaff promotesAndRecognizesExamples coordinatesAndSupervises handlesAssignedItems = true ↔ cityAndCountyCoverage = true ∧ implementsPolicyAndLaw = true ∧ implementsPlans = true ∧ organizesEducation = true ∧ organizesTeachingStaff = true ∧ promotesAndRecognizesExamples = true ∧ coordinatesAndSupervises = true ∧ handlesAssignedItems = true := by
  simp [defenseEducationOfficeMandate, Bool.and_eq_true, and_assoc]

example : defenseEducationOfficeMandate true true true true true true true true = true := by decide
example : defenseEducationOfficeMandate false true true true true true true true = false := by decide
example : defenseEducationOfficeMandate true false true true true true true true = false := by decide
example : defenseEducationOfficeMandate true true false true true true true true = false := by decide
example : defenseEducationOfficeMandate true true true false true true true true = false := by decide
example : defenseEducationOfficeMandate true true true true false true true true = false := by decide
example : defenseEducationOfficeMandate true true true true true false true true = false := by decide
example : defenseEducationOfficeMandate true true true true true true false true = false := by decide
example : defenseEducationOfficeMandate true true true true true true true false = false := by decide

/- 原文
第十一条　人力社保、民政部门应当结合干部选拔任用和考核、安置转业退伍军人、拥军优属等工作，开展国防教育活动。
公安、司法行政、国家安全、信访部门应当结合加强社会治安、法制宣传和维护社会稳定等工作，开展国防教育活动。
科技、财政、建设、交通、体育等部门应当按照各自职责，结合工作特点，做好国防教育工作。
-/

/- 部门联动教育。人社民政、公安司法国安信访及科技等部门，依本职工作特点开展教育。 -/
def defenseEducationDepartmentResponsibilities (humanResourcesAndCivilAffairsParticipate publicSafetyJusticeSecurityAndPetitionParticipate scienceFinanceConstructionTransportAndSportsParticipate actsWithinEachRemit : Bool) : Bool :=
  humanResourcesAndCivilAffairsParticipate && publicSafetyJusticeSecurityAndPetitionParticipate && scienceFinanceConstructionTransportAndSportsParticipate && actsWithinEachRemit

theorem defenseEducationDepartmentResponsibilitiesIff (humanResourcesAndCivilAffairsParticipate publicSafetyJusticeSecurityAndPetitionParticipate scienceFinanceConstructionTransportAndSportsParticipate actsWithinEachRemit : Bool) :
    defenseEducationDepartmentResponsibilities humanResourcesAndCivilAffairsParticipate publicSafetyJusticeSecurityAndPetitionParticipate scienceFinanceConstructionTransportAndSportsParticipate actsWithinEachRemit = true ↔ humanResourcesAndCivilAffairsParticipate = true ∧ publicSafetyJusticeSecurityAndPetitionParticipate = true ∧ scienceFinanceConstructionTransportAndSportsParticipate = true ∧ actsWithinEachRemit = true := by
  simp [defenseEducationDepartmentResponsibilities, Bool.and_eq_true, and_assoc]

example : defenseEducationDepartmentResponsibilities true true true true = true := by decide
example : defenseEducationDepartmentResponsibilities false true true true = false := by decide
example : defenseEducationDepartmentResponsibilities true false true true = false := by decide
example : defenseEducationDepartmentResponsibilities true true false true = false := by decide
example : defenseEducationDepartmentResponsibilities true true true false = false := by decide

/- 原文
第十二条　工会、共产主义青年团、妇女联合会以及其他社会团体，应当发挥各自优势，协助人民政府开展各种形式的国防教育活动。
-/

/- 团体协助。工会、共青团、妇联及其他团体发挥自身优势，协助政府开展多样活动。 -/
def socialOrganizationsEducationSupport (coveredSocialOrganization usesOrganizationalStrengths assistsGovernment variedEducationActivities : Bool) : Bool :=
  coveredSocialOrganization && usesOrganizationalStrengths && assistsGovernment && variedEducationActivities

theorem socialOrganizationsEducationSupportIff (coveredSocialOrganization usesOrganizationalStrengths assistsGovernment variedEducationActivities : Bool) :
    socialOrganizationsEducationSupport coveredSocialOrganization usesOrganizationalStrengths assistsGovernment variedEducationActivities = true ↔ coveredSocialOrganization = true ∧ usesOrganizationalStrengths = true ∧ assistsGovernment = true ∧ variedEducationActivities = true := by
  simp [socialOrganizationsEducationSupport, Bool.and_eq_true, and_assoc]

example : socialOrganizationsEducationSupport true true true true = true := by decide
example : socialOrganizationsEducationSupport false true true true = false := by decide
example : socialOrganizationsEducationSupport true false true true = false := by decide
example : socialOrganizationsEducationSupport true true false true = false := by decide
example : socialOrganizationsEducationSupport true true true false = false := by decide

/- 原文
第十九条　国家机关、社会团体工作人员的国防教育，应当纳入各级各类干部培训机构的教学和培训计划，采取知识讲座、理论授课、形势报告会、军事演练等方式进行。
-/

/- 干部教育纳入教学计划。国家机关、团体工作人员的国防教育须纳入各类干部培训机构计划，采用条文所列教育形式。 -/
def publicOfficialEducationCompliance (governmentOrSocialOrganizationEmployee includedInCadreTrainingPlan usesPermittedEducationalFormat : Bool) : Bool :=
  !(governmentOrSocialOrganizationEmployee) || (includedInCadreTrainingPlan && usesPermittedEducationalFormat)
theorem publicOfficialEducationComplianceRequired (includedInCadreTrainingPlan usesPermittedEducationalFormat : Bool) :
    publicOfficialEducationCompliance true includedInCadreTrainingPlan usesPermittedEducationalFormat = true ↔ includedInCadreTrainingPlan = true ∧ usesPermittedEducationalFormat = true := by
  simp [publicOfficialEducationCompliance, Bool.and_eq_true]
example : publicOfficialEducationCompliance true true true = true := by decide
example : publicOfficialEducationCompliance true false true = false := by decide

/- 原文
第二十三条　企业事业单位职工的国防教育应当结合政治教育、职业道德教育、业务培训、文化体育等活动进行。
-/

/- 企事业职工教育。结合政治职业道德教育、业务培训和文化体育活动开展。 -/
def employeeDefenseEducationIntegration (enterpriseOrInstitutionEmployees integratesPoliticalAndEthicalEducation integratesProfessionalTraining integratesCulturalAndSportsActivities : Bool) : Bool :=
  enterpriseOrInstitutionEmployees && integratesPoliticalAndEthicalEducation && integratesProfessionalTraining && integratesCulturalAndSportsActivities

theorem employeeDefenseEducationIntegrationIff (enterpriseOrInstitutionEmployees integratesPoliticalAndEthicalEducation integratesProfessionalTraining integratesCulturalAndSportsActivities : Bool) :
    employeeDefenseEducationIntegration enterpriseOrInstitutionEmployees integratesPoliticalAndEthicalEducation integratesProfessionalTraining integratesCulturalAndSportsActivities = true ↔ enterpriseOrInstitutionEmployees = true ∧ integratesPoliticalAndEthicalEducation = true ∧ integratesProfessionalTraining = true ∧ integratesCulturalAndSportsActivities = true := by
  simp [employeeDefenseEducationIntegration, Bool.and_eq_true, and_assoc]

example : employeeDefenseEducationIntegration true true true true = true := by decide
example : employeeDefenseEducationIntegration false true true true = false := by decide
example : employeeDefenseEducationIntegration true false true true = false := by decide
example : employeeDefenseEducationIntegration true true false true = false := by decide
example : employeeDefenseEducationIntegration true true true false = false := by decide

/- 原文
第二十四条　其他城乡居民的国防教育应当结合征兵教育、拥军优属以及重大节日、纪念日活动，通过文艺演出、散发资料、演讲竞赛等形式进行。
-/

/- 城乡居民公共教育。结合征兵宣传、拥军优属、节日纪念活动，以演出资料竞赛等形式开展。 -/
def residentialDefenseEducationIntegration (otherUrbanOrRuralResidents combinedWithCivicEvents usesPublicEducationFormats : Bool) : Bool :=
  otherUrbanOrRuralResidents && combinedWithCivicEvents && usesPublicEducationFormats

theorem residentialDefenseEducationIntegrationIff (otherUrbanOrRuralResidents combinedWithCivicEvents usesPublicEducationFormats : Bool) :
    residentialDefenseEducationIntegration otherUrbanOrRuralResidents combinedWithCivicEvents usesPublicEducationFormats = true ↔ otherUrbanOrRuralResidents = true ∧ combinedWithCivicEvents = true ∧ usesPublicEducationFormats = true := by
  simp [residentialDefenseEducationIntegration, Bool.and_eq_true, and_assoc]

example : residentialDefenseEducationIntegration true true true = true := by decide
example : residentialDefenseEducationIntegration false true true = false := by decide
example : residentialDefenseEducationIntegration true false true = false := by decide
example : residentialDefenseEducationIntegration true true false = false := by decide

/- 原文
第二十七条　国家机关、社会团体、事业单位开展国防教育所需的经费，在本单位预算经费内列支；企业开展国防教育所需经费，在本单位职工教育经费中列支。
-/

/- 教育经费来源。机关团体事业单位列本单位预算，企业列职工教育经费。科目1为单位预算、2为职工教育经费。 -/
inductive EducationOrganizer where
  | publicUnit | enterprise
  deriving DecidableEq
def educationFundingAccount : EducationOrganizer → Nat
  | .publicUnit => 1
  | .enterprise => 2
theorem educationFundingAccountClassification : educationFundingAccount .publicUnit = 1 := by rfl
example : educationFundingAccount .publicUnit = 1 := by decide
example : educationFundingAccount .enterprise ≠ 1 := by decide

/- 原文
第三十条　以下场所应当为公民接受国防教育提供便利，对有组织的国防教育活动实行优惠或者免费:
（一）用于缅怀纪念的场所，包括纪念馆、纪念地、重要历史人物故居、烈士陵园、革命历史遗址等；
（二）用于观摩学习的场所，包括博物馆、科技馆、文化馆、青少年宫、国防园、兵器馆、军史馆、部队荣誉室等；
（三）用于开展军事训练的场所，包括民兵训练基地、学生军训基地、少年军校等；
（四）其他具有国防教育功能的场所。
-/

/- 教育场所开放待遇。纪念、观摩及其他具有相应功能场所提供便利，有组织活动应优惠或免费。 -/
def educationVenueAccess (eligibleVenue facilitatesCitizenAccess organizedActivitiesDiscountedOrFree : Bool) : Bool :=
  !(eligibleVenue) || (facilitatesCitizenAccess && organizedActivitiesDiscountedOrFree)
theorem educationVenueAccessRequired (facilitatesCitizenAccess organizedActivitiesDiscountedOrFree : Bool) :
    educationVenueAccess true facilitatesCitizenAccess organizedActivitiesDiscountedOrFree = true ↔ facilitatesCitizenAccess = true ∧ organizedActivitiesDiscountedOrFree = true := by
  simp [educationVenueAccess, Bool.and_eq_true]
example : educationVenueAccess true true true = true := by decide
example : educationVenueAccess true false true = false := by decide

/- 原文
第三十一条　前条所列场所具备以下条件的，由区县（自治县）人民政府或者市级有关部门推荐，经市国防教育办公室审核，报市人民政府批准，可以命名为国防教育基地:
（一）有明确的国防教育主题内容，教育功能突出；
（二）有相应的国防教育设施，并具备一定规模；
（三）有健全的管理机构和规章制度；
（四）有必要的经费保障；
（五）有显著的社会教育效果。
国防教育基地不再具备规定条件的，由市国防教育办公室报市人民政府撤销命名。
国防教育基地应当对军人以及学校组织开展国防教育活动的中小学生免费开放，并在国防教育宣传周期间向社会免费开放。
-/

/- 教育基地命名及开放。推荐后经市国防教育办公室审核和市政府批准方可命名，失格报撤销，法定人员和宣传周时段免费开放。 -/
def educationBaseEligible (conditionsMet recommended reviewed approved : Bool) : Bool :=
  conditionsMet && recommended && reviewed && approved
def educationBaseFreeEntry (militaryPersonnel organizedSchoolchildren publicityWeek : Bool) : Bool :=
  militaryPersonnel || organizedSchoolchildren || publicityWeek
theorem educationBaseDesignationIff (conditionsMet recommended reviewed approved : Bool) :
    educationBaseEligible conditionsMet recommended reviewed approved = true ↔
    conditionsMet = true ∧ recommended = true ∧ reviewed = true ∧ approved = true := by
  simp [educationBaseEligible, Bool.and_eq_true, and_assoc]
example : educationBaseEligible true true true true = true := by decide
example : educationBaseEligible true true false true = false := by decide
example : educationBaseFreeEntry false false true = true := by decide

/- 原文
第三十五条　有下列行为的，分别依照《中华人民共和国国防教育法》第三十三条、第三十四条、第三十五条、第三十六条规定处理:
（一）拒不开展国防教育活动的；
（二）挪用、克扣国防教育经费的；
（三）侵占、破坏国防教育基地设施或者故意损毁展品的；
（四）寻衅滋事，扰乱国防教育工作和活动秩序的。
-/

/- 违法处理所引条款。拒不开展教育依国防教育法第三十三条，挪扣经费第三十四条，侵占损毁第三十五条，扰乱秩序第三十六条。 -/
inductive DefenseEducationViolation where
  | refusesInstruction | misusesBudget | damagesFacility | disruptsOrder
  deriving DecidableEq
def defenseEducationPenaltyReference : DefenseEducationViolation → Nat
  | .refusesInstruction => 33
  | .misusesBudget => 34
  | .damagesFacility => 35
  | .disruptsOrder => 36
theorem defenseEducationPenaltyReferenceClassification : defenseEducationPenaltyReference .refusesInstruction = 33 := by rfl
example : defenseEducationPenaltyReference .refusesInstruction = 33 := by decide
example : defenseEducationPenaltyReference .disruptsOrder ≠ 33 := by decide

end LocalLaw.«重庆市».«本级».«重庆市国防教育条例».Extra1
