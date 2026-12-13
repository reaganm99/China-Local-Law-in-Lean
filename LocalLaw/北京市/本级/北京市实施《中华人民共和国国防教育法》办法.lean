import Std

/-
《北京市实施《中华人民共和国国防教育法》办法》 · 2007年7月27日通过，2007年9月15日起施行
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810fe825169
-/

namespace LocalLaw.«北京市».«国防教育实施»

/- 原文
第二十五条 市和区、县人民政府应当统筹国防教育基地的规划、建设和管理。

国防教育基地应当对有组织的中小学生免费开放，在全民国防教育日向社会免费开放。
-/

-- 只判断第二款的免费开放义务。organizedSchoolPupils 表示有组织的中小学生。
@[reducible]
def freeAdmissionRequired (organizedSchoolPupils educationDay : Bool) : Prop :=
  organizedSchoolPupils = true ∨ educationDay = true

theorem educationDayTriggersFreeAdmission (organizedSchoolPupils : Bool) :
    freeAdmissionRequired organizedSchoolPupils true := Or.inr rfl

example : freeAdmissionRequired true false := by decide
example : freeAdmissionRequired false true := by decide
example : ¬ freeAdmissionRequired false false := by decide

end LocalLaw.«北京市».«国防教育实施»


/- 《北京市实施《中华人民共和国国防教育法》办法》
北京市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612810fe825169
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810fe825169
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国国防教育法》办法».Extra1

/- 原文
第一条　为了实施《中华人民共和国国防教育法》，结合本市实际情况，制定本办法。
-/

/- 立法依据和地方适配。实施国防教育法并结合北京实际 -/
def localImplementationPurpose (implementsNationalEducationLaw reflectsBeijingCircumstances : Bool) : Bool :=
  implementsNationalEducationLaw && reflectsBeijingCircumstances

theorem localImplementationPurposeBoundary :
    localImplementationPurpose true true = true ∧ localImplementationPurpose true false = false := by decide

example : localImplementationPurpose true true = true := by decide
example : localImplementationPurpose true false = false := by decide

/- 原文
第三条　本市通过开展国防教育，使公民增强国防观念，掌握基本的国防知识，学习必要的军事技能，激发爱国热情，自觉履行国防义务。
-/

/- 国防教育列明的公民教育目的。增强国防观念、普及基本国防知识、激发爱国热情并自觉履行义务 -/
def civilianEducationAims (defenseAwareness basicKnowledge patriotism voluntaryDutyPerformance : Bool) : Bool :=
  defenseAwareness && basicKnowledge && patriotism && voluntaryDutyPerformance

theorem civilianEducationAimsBoundary :
    civilianEducationAims true true true true = true ∧ civilianEducationAims true true true false = false := by decide

example : civilianEducationAims true true true true = true := by decide
example : civilianEducationAims true true true false = false := by decide

/- 原文
第四条　本市国防教育贯彻全民参与、长期坚持、讲求实效的方针，实行经常教育与集中教育相结合、普及教育与重点教育相结合、理论教育与行为教育相结合的原则，针对不同对象确定相应的教育内容、考核标准，分类组织实施。
-/

/- 分类组织及考核。不同对象分别确定教育内容及考核标准 -/
def differentiatedEducation (contentAdaptedToGroup assessmentAdaptedToGroup : Bool) : Bool :=
  contentAdaptedToGroup && assessmentAdaptedToGroup

theorem differentiatedEducationBoundary :
    differentiatedEducation true true = true ∧ differentiatedEducation true false = false := by decide

example : differentiatedEducation true true = true := by decide
example : differentiatedEducation true false = false := by decide

/- 原文
第五条　接受国防教育是公民的权利和义务。
普及和加强国防教育是全社会的共同责任。
-/

/- 接受教育的主体资格。公民接受国防教育享有权利并负有义务 -/
def citizenEducationalEntitlement (citizen seeksDefenseEducation : Bool) : Bool :=
  citizen && seeksDefenseEducation

theorem citizenEducationalEntitlementBoundary :
    citizenEducationalEntitlement true true = true ∧ citizenEducationalEntitlement true false = false := by decide

example : citizenEducationalEntitlement true true = true := by decide
example : citizenEducationalEntitlement true false = false := by decide

/- 原文
第六条　本市各级人民政府领导本行政区域内国防教育工作，并将国防教育纳入国民经济和社会发展规划，为单位开展国防教育和公民接受国防教育创造条件。
驻京军事机关应当协助和支持本市各级人民政府开展国防教育。
-/

/- 属地政府的领导和规划。各级政府领导辖区国防教育并纳入经济社会发展规划 -/
def governmentEducationPlanning (localGovernment withinJurisdiction includedInDevelopmentPlan : Bool) : Bool :=
  localGovernment && withinJurisdiction && includedInDevelopmentPlan

theorem governmentEducationPlanningBoundary :
    governmentEducationPlanning true true true = true ∧ governmentEducationPlanning true true false = false := by decide

example : governmentEducationPlanning true true true = true := by decide
example : governmentEducationPlanning true true false = false := by decide

/- 原文
第七条　市和区、县国防教育办公室负责组织、指导、协调和检查本行政区域内的国防教育工作。
教育行政部门负责各级各类学校的国防教育工作，指导、监督学校开展国防教育。
人事行政部门负责本市国家机关的国防教育工作，将国防教育纳入培训计划，指导、协调各机关开展国防教育。
兵役机关负责所属民兵、预备役人员的国防教育工作和学校、本市国家机关以外的单位和人员的国防教育工作。
民防行政部门负责人民防空教育工作。
民政行政部门结合拥军优属工作，开展国防教育。
文化、新闻出版、广播电视等行政部门将国防教育纳入工作计划，根据各自职责开展面向社会公众的国防教育。
征兵、国防科研生产、国民经济动员、国防交通、军事设施保护等工作的主管部门，应当依照有关法律、法规和本办法的规定，负责国防教育工作。
工会、共产主义青年团、妇女联合会以及其他有关社会团体结合工作特点，协助人民政府开展国防教育。
-/

/- 教育行政部门的学校教育指导监督。由教育行政部门指导和监督各级各类学校开展国防教育 -/
def schoolEducationSupervision (educationAdministration school defenseEducation : Bool) : Bool :=
  educationAdministration && school && defenseEducation

theorem schoolEducationSupervisionBoundary :
    schoolEducationSupervision true true true = true ∧ schoolEducationSupervision true true false = false := by decide

example : schoolEducationSupervision true true true = true := by decide
example : schoolEducationSupervision true true false = false := by decide

/- 原文
第十一条　小学和初级中学应当将国防教育的内容纳入有关课程，采取课堂教学与课外活动相结合的方式，对学生进行国防教育。
小学和初级中学可以通过少年军校、组织军事夏令营和聘请校外辅导员等形式开展国防教育。
-/

/- 小学和初中课程安排。小学和初中纳入有关课程并结合课堂教学与课外活动 -/
def compulsorySchoolEducation (primary juniorSecondary inRelevantCourses combinesClassroomAndExtracurricular : Bool) : Bool :=
  (primary || juniorSecondary) && inRelevantCourses && combinesClassroomAndExtracurricular

theorem compulsorySchoolEducationBoundary :
    compulsorySchoolEducation true true true true = true ∧ compulsorySchoolEducation true true true false = false := by decide

example : compulsorySchoolEducation true true true true = true := by decide
example : compulsorySchoolEducation true true true false = false := by decide

/- 原文
第十二条　高等学校、高级中学和相当于高级中学的学校对学生进行国防教育，应当将课堂教学与军事训练相结合，并将学生的国防教育课程成绩记入学生档案。
-/

/- 国防教育成绩入档。高等学校、高中及相当于高中学校将学生国防教育成绩记入档案 -/
def resultsRecorded (higherEducation seniorSecondary equivalent resultsInStudentRecord : Bool) : Bool :=
  (higherEducation || seniorSecondary || equivalent) && resultsInStudentRecord

theorem resultsRecordedBoundary :
    resultsRecorded true true true true = true ∧ resultsRecorded true true true false = false := by decide

example : resultsRecorded true true true true = true := by decide
example : resultsRecorded true true true false = false := by decide

/- 原文
第十五条　民兵、预备役人员的国防教育按照国家和军队的有关规定执行。
-/

/- 教育规范适用范围。民兵及预备役人员国防教育适用国家及军队有关规定 -/
def educationRulesForReservePersonnel (militia reservist defenseEducation : Bool) : Bool :=
  (militia || reservist) && defenseEducation

theorem educationRulesForReservePersonnelBoundary :
    educationRulesForReservePersonnel true true true = true ∧ educationRulesForReservePersonnel true true false = false := by decide

example : educationRulesForReservePersonnel true true true = true := by decide
example : educationRulesForReservePersonnel true true false = false := by decide

/- 原文
第十七条　北京日报、北京人民广播电台、北京电视台、首都之窗网站等媒体，应当开设栏目或者制作节目，普及国防教育知识。
-/

/- 所列媒体的栏目节目义务。所列媒体通过栏目或节目普及国防教育知识 -/
def mediaPublicityDuty (coveredMedia column program : Bool) : Bool :=
  coveredMedia && (column || program)

theorem mediaPublicityDutyBoundary :
    mediaPublicityDuty true true true = true ∧ mediaPublicityDuty false true true = false := by decide

example : mediaPublicityDuty true true true = true := by decide
example : mediaPublicityDuty false true true = false := by decide

/- 原文
第十八条　在国庆节、中国人民解放军建军节和全民国防教育日，经批准的军营向社会开放。
-/

/- 批准及开放日条件。经批准的军营在国庆节、建军节及全民国防教育日向社会开放 -/
def publicOpeningByApproval (approved nationalDay armyDay educationDay : Bool) : Bool :=
  approved && (nationalDay || armyDay || educationDay)

theorem publicOpeningByApprovalBoundary :
    publicOpeningByApproval true true true true = true ∧ publicOpeningByApproval false true true true = false := by decide

example : publicOpeningByApproval true true true true = true := by decide
example : publicOpeningByApproval false true true true = false := by decide

/- 原文
第二十条　市和区、县人民政府应当根据开展国防教育的需要，在财政预算中保障国防教育所需的经费。
负有国防教育职责的部门应当在本部门预算经费内列支国防教育所需经费。
-/

/- 政府和部门经费安排。市区县政府按需在财政预算保障，负有职责的部门在本部门预算列支 -/
def budgetProvision (cityDistrictOrCounty fiscalProvision departmentWithDuty departmentalProvision : Bool) : Bool :=
  (cityDistrictOrCounty && fiscalProvision) || (departmentWithDuty && departmentalProvision)

theorem budgetProvisionBoundary :
    budgetProvision true true true true = true ∧ budgetProvision true false true false = false := by decide

example : budgetProvision true true true true = true := by decide
example : budgetProvision true false true false = false := by decide

/- 原文
第二十二条　鼓励单位和个人以捐赠、资助，开展国防教育宣传、研究等形式，参与、支持国防教育。
-/

/- 单位和个人参与方式。鼓励单位和个人捐赠资助或开展宣传和研究 -/
def participationEncouraged (unitOrPerson donation sponsorship publicity research : Bool) : Bool :=
  unitOrPerson && (donation || sponsorship || publicity || research)

theorem participationEncouragedBoundary :
    participationEncouraged true true true true true = true ∧ participationEncouraged false true true true true = false := by decide

example : participationEncouraged true true true true true = true := by decide
example : participationEncouraged false true true true true = false := by decide

/- 原文
第二十三条　国防教育经费和捐赠、资助国防教育的财产，应当用于国防教育事业，任何单位或者个人不得挪用、克扣。
-/

/- 经费财产用途限制。教育经费和捐赠资助财产专用于国防教育，禁止挪用克扣 -/
def restrictedEducationFunds (budgetFunds donatedOrSponsoredProperty usedForEducation diverted withheld : Bool) : Bool :=
  (budgetFunds || donatedOrSponsoredProperty) && usedForEducation && !diverted && !withheld

theorem restrictedEducationFundsBoundary :
    restrictedEducationFunds true true true false false = true ∧ restrictedEducationFunds true true true true false = false := by decide

example : restrictedEducationFunds true true true false false = true := by decide
example : restrictedEducationFunds true true true true false = false := by decide

/- 原文
第二十四条　具有国防教育功能的博物馆、纪念馆、科技馆、文化馆、青少年宫等场所，应当采取多种形式为公民接受国防教育提供服务，对有组织的国防教育活动实行优惠或者免费。
-/

/- 教育场所提供服务及优惠。具有国防教育功能的场所对有组织教育活动实行优惠或免费 -/
def organizedActivityFeeBenefit (qualifyingVenue organizedActivity discounted free : Bool) : Bool :=
  qualifyingVenue && organizedActivity && (discounted || free)

theorem organizedActivityFeeBenefitBoundary :
    organizedActivityFeeBenefit true true true true = true ∧ organizedActivityFeeBenefit true false true true = false := by decide

example : organizedActivityFeeBenefit true true true true = true := by decide
example : organizedActivityFeeBenefit true false true true = false := by decide

/- 原文
第二十七条　国防教育办公室组织、协调有关单位从热爱国防教育事业、具备国防知识和必要军事技能的人员中选拔国防教育教员，并加强对国防教育教员的培训和管理，协助国家机关、企业事业组织、社会团体等开展国防教育。
-/

/- 办公室的教员选拔管理职责。办公室组织协调选拔教员、加强培训管理并协助有关主体开展教育 -/
def instructorAdministration (educationOffice selectionOrganized trainingAndManagement assistance : Bool) : Bool :=
  educationOffice && selectionOrganized && trainingAndManagement && assistance

theorem instructorAdministrationBoundary :
    instructorAdministration true true true true = true ∧ instructorAdministration true true true false = false := by decide

example : instructorAdministration true true true true = true := by decide
example : instructorAdministration true true true false = false := by decide

/- 原文
第二十八条　国防教育办公室应当会同教育、人事、兵役、民防、保密等部门，根据不同国防教育对象的情况和国防教育需要，依据全民国防教育大纲，组织编写国防教育基础知识教材和应用教材。
-/

/- 教材编写的程序和依据。办公室会同有关部门，根据不同对象及需求，依据全民国防教育大纲组织编写 -/
def teachingMaterialsCoordination (educationOffice jointDepartments tailoredToAudience followsOutline : Bool) : Bool :=
  educationOffice && jointDepartments && tailoredToAudience && followsOutline

theorem teachingMaterialsCoordinationBoundary :
    teachingMaterialsCoordination true true true true = true ∧ teachingMaterialsCoordination true true true false = false := by decide

example : teachingMaterialsCoordination true true true true = true := by decide
example : teachingMaterialsCoordination true true true false = false := by decide

/- 原文
第三十条　本市对在国防教育中做出突出贡献的单位和个人，予以表彰和奖励。
-/

/- 表彰奖励条件。在国防教育中作出突出贡献的单位或个人受表彰奖励 -/
def educationAwardEligibility (unitOrIndividual outstandingEducationContribution : Bool) : Bool :=
  unitOrIndividual && outstandingEducationContribution

theorem educationAwardEligibilityBoundary :
    educationAwardEligibility true true = true ∧ educationAwardEligibility true false = false := by decide

example : educationAwardEligibility true true = true := by decide
example : educationAwardEligibility true false = false := by decide

/- 原文
第三十三条　本办法自2007年9月15日起施行。1993年7月30日北京市第十届人民代表大会常务委员会第四次会议通过的《北京市国防教育条例》同时废止。
-/

/- 施行日。施行和废止共同以2007年9月15日为界。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveEducationMeasure (date : Nat) : Bool :=
  decide (20070915 ≤ date)

theorem effectiveEducationMeasureBoundary :
    effectiveEducationMeasure 20070915 = true ∧ effectiveEducationMeasure 20070914 = false := by decide

example : effectiveEducationMeasure 20070915 = true := by decide
example : effectiveEducationMeasure 20070914 = false := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国国防教育法》办法».Extra1
