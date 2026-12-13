import Std

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2008-12-23
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市中小学校学生人身伤害事故预防与处理条例»

/- 原文
第一条　为了有效预防和妥善处理中小学校学生人身伤害事故，保护学生的合法权益，维护正常的教育教学秩序，根据《中华人民共和国教育法》、《中华人民共和国未成年人保护法》等有关法律、法规规定，结合本市实际，制定本条例。
-/

/- 立法目的。事故预防及妥善处理同属立法目的 -/
def schoolSafetyPurpose (prevention properHandling : Bool) : Bool :=
  prevention && properHandling

theorem schoolSafetyPurposeRequiresPrevention (prevention properHandling : Bool)
    (h : schoolSafetyPurpose prevention properHandling = true) : prevention = true :=
  (Bool.and_eq_true_iff.mp h).1

example : schoolSafetyPurpose true true = true := rfl
example : schoolSafetyPurpose false true = false := rfl

/- 原文
第三条　预防伤害事故的发生，保障学生人身安全，是各级人民政府及其有关部门、学校举办者、学校、学生及其监护人和社会的共同责任。
-/

/- 共同预防责任。学校和监护人均承担学生伤害事故预防责任 -/
def jointPrevention (schoolResponsible guardianResponsible : Bool) : Bool :=
  schoolResponsible && guardianResponsible

theorem jointPreventionRequiresSchoolResponsible (schoolResponsible guardianResponsible : Bool)
    (h : jointPrevention schoolResponsible guardianResponsible = true) : schoolResponsible = true :=
  (Bool.and_eq_true_iff.mp h).1

example : jointPrevention true true = true := rfl
example : jointPrevention false true = false := rfl

/- 原文
第五条　学校依法负有对学生进行教育、管理和保护的责任。
-/

/- 学校责任。学校依法承担学生管理和保护责任 -/
def schoolManagementProtection (managesStudents protectsStudents : Bool) : Bool :=
  managesStudents && protectsStudents

theorem schoolManagementProtectionRequiresManagesStudents (managesStudents protectsStudents : Bool)
    (h : schoolManagementProtection managesStudents protectsStudents = true) : managesStudents = true :=
  (Bool.and_eq_true_iff.mp h).1

example : schoolManagementProtection true true = true := rfl
example : schoolManagementProtection false true = false := rfl

/- 原文
第十条　卫生行政部门应当对学校的教育教学场所、教学用品、生活设施以及食品和饮用水的卫生状况依法进行监督检查，指导学校做好卫生工作；组织和督促有关医疗单位和专业防治机构做好学校学生传染病、常见病的预防控制工作；发现重大疫情，应当按照规定及时上报。
-/

/- 学校一般卫生监督。卫生行政部门依法检查教学场所卫生状况并指导学校卫生工作 -/
def schoolSanitationOversight (inspectsTeachingPremises guidesSchool : Bool) : Bool :=
  inspectsTeachingPremises && guidesSchool

theorem schoolSanitationOversightRequiresInspectsTeachingPremises (inspectsTeachingPremises guidesSchool : Bool)
    (h : schoolSanitationOversight inspectsTeachingPremises guidesSchool = true) : inspectsTeachingPremises = true :=
  (Bool.and_eq_true_iff.mp h).1

example : schoolSanitationOversight true true = true := rfl
example : schoolSanitationOversight false true = false := rfl

/- 原文
第十二条　学校应当加强对伤害事故的预防，并履行下列职责：
（一）建立健全学校安全管理和伤害事故预防的组织机构、工作制度，制订各类突发事件应急预案，组织学生每学期进行应急演练，落实学校安全管理和伤害事故的预防措施；
（二）每学期对学生进行法制、安全、心理健康、应急知识以及自我保护、自救与互救知识等教育，增强学生的安全意识，提高学生的防范能力。
（三）学校不得组织学生参加抢险等应当由专业人员或者成年人从事的有危险的活动；
（四）按照课程标准和教学要求开展的教育教学活动、社会实践和其他集体活动，应当采取必要的安全防护措施；
（五）提供的教育教学和生活设施、设备，以及其他与学生的学习、生活有关的物品和服务，应当符合相关的质量、安全、卫生标准；
（六）对所选择的实习单位和向学生提供设施、设备、物品和服务的经营者，应当审查其是否具备相应的资质和必要的安全保障条件，提供的设施、设备、物品和服务是否符合安全、卫生标准；
（七）加强安全检查，必要时委托有资质的单位对校舍进行质量监测。对存在安全隐患的房屋、设施、设备，应当停止使用，采取防护、警示措施并予以维修或者更换，及时消除安全隐患；
（八）加强消防安全意识，配备必要的消防器材，消除火灾隐患；
（九）建立健全校车及其驾驶人安全管理制度，校车及其驾驶人资格应当符合国家和省有关规定；
（十）对具有危险性的教学和生活设施设备、教学科研实验仪器、辐射材料及其他有毒有害物品、易燃易爆物品，应当建立健全使用和管理制度；
（十一）对患有疾病或者有其他原因不适宜从事教育教学及辅助工作的教职员工，应当及时调整工作岗位；
（十二）加强学校门卫管理和学生住宿区的安全保卫工作；
（十三）对监护人书面告知以及学校自行发现的有特异体质或者疾病不适宜参加某种教育教学活动的学生，给予必要的照顾；
（十四）对在教育教学活动期间以及学校负有管理责任的校舍、场地及其他教育教学设施、生活设施内突发疾病或者人身受到伤害的学生及时予以救助；
（十五）知道或者应当知道学生有未到校、擅自离校等与学生人身安全直接相关的情形时，及时告知其监护人；
（十六）发生自然灾害、重大事故、公共卫生事件、社会安全事件等突发公共事件时，启动应急预案，及时采取抢险、救助、防护措施，优先保护学生人身安全；
（十七）法律、法规规定的其他职责。
-/

/- 第十五项通知监护人。学校知道或应知学生未到校或擅离校时应及时告知监护人 -/
def absenceNotice (knowsOrShouldKnow timelyGuardianNotice : Bool) : Bool :=
  knowsOrShouldKnow && timelyGuardianNotice

theorem absenceNoticeRequiresKnowsOrShouldKnow (knowsOrShouldKnow timelyGuardianNotice : Bool)
    (h : absenceNotice knowsOrShouldKnow timelyGuardianNotice = true) : knowsOrShouldKnow = true :=
  (Bool.and_eq_true_iff.mp h).1

example : absenceNotice true true = true := rfl
example : absenceNotice false true = false := rfl

/- 原文
第十三条　学校教职员工应当遵守法律、法规、规章和工作纪律，恪守职业道德，履行工作职责；不得在工作中违反操作规程及其他有关规定，不得擅离工作岗位；不得有侮辱、歧视、体罚以及其他伤害学生的行为。
学校教职员工发现学生行为具有危险性或者学生遭受侵害时，应当及时告诫、制止、保护，必要时报告公安机关处理。
突发自然灾害、事故灾难、公共卫生及社会安全事件时，教职员工应当及时采取必要措施，对学生进行救助。
-/

/- 首款工作职责。教职员工应履行工作职责且不得擅离岗位 -/
def staffDutyCompliance (performsAssignedDuties staysAtPost : Bool) : Bool :=
  performsAssignedDuties && staysAtPost

theorem staffDutyComplianceRequiresPerformsAssignedDuties (performsAssignedDuties staysAtPost : Bool)
    (h : staffDutyCompliance performsAssignedDuties staysAtPost = true) : performsAssignedDuties = true :=
  (Bool.and_eq_true_iff.mp h).1

example : staffDutyCompliance true true = true := rfl
example : staffDutyCompliance false true = false := rfl

/- 原文
第十四条　学生的监护人应当依法履行监护职责，对学生进行正确的教育、引导和管理，预防和制止学生的不良行为，配合学校做好学生的安全教育、管理和保护工作。
对有特异体质、特殊疾病或者异常心理状况的学生，其监护人应当将相关情况及时书面告知学校，并提供医疗机构出具的诊断证明。
对患有需要隔离治疗传染病的学生在传染期内应当隔离治疗；返校上课时应当提供医疗机构出具的相应证明。
-/

/- 首款监护义务。监护人依法履行监护职责并配合学校开展学生管理保护工作 -/
def guardianCooperation (performsGuardianship cooperatesWithSchool : Bool) : Bool :=
  performsGuardianship && cooperatesWithSchool

theorem guardianCooperationRequiresPerformsGuardianship (performsGuardianship cooperatesWithSchool : Bool)
    (h : guardianCooperation performsGuardianship cooperatesWithSchool = true) : performsGuardianship = true :=
  (Bool.and_eq_true_iff.mp h).1

example : guardianCooperation true true = true := rfl
example : guardianCooperation false true = false := rfl

/- 原文
第二十二条　学校应当在较大伤害事故处理结束之日起五日内将事故处理结果书面报告所在地的教育行政部门；重大或者群体性伤害事故的处理结果应当在处理结束之日起五日内书面报告本级人民政府和上一级教育行政部门。
-/

/- 处理结果书面报告期限。较大及重大或者群体性事故均须在处理结束之日起五日内书面报告 -/
def writtenReportWithinFiveDays (elapsedDays : Nat) : Bool :=
  decide (elapsedDays ≤ 5)

theorem writtenReportWithinFiveDaysBoundary : writtenReportWithinFiveDays 5 = true := by decide

example : writtenReportWithinFiveDays 5 = true := by decide
example : writtenReportWithinFiveDays 6 = false := by decide

/- 原文
第二十三条　任何单位和个人不得阻挠、干涉依法进行的伤害事故调查处理，不得侮辱、恐吓、殴打、扣留学校教职员工和学生，不得侵占、损毁学校的教育教学、生活设施、设备和其他财产，不得妨碍学校正常教育教学秩序。
-/

/- 调查处理秩序。不得阻挠或干涉依法进行的事故调查处理 -/
def investigationUndisturbed (noObstruction noInterference : Bool) : Bool :=
  noObstruction && noInterference

theorem investigationUndisturbedRequiresNoObstruction (noObstruction noInterference : Bool)
    (h : investigationUndisturbed noObstruction noInterference = true) : noObstruction = true :=
  (Bool.and_eq_true_iff.mp h).1

example : investigationUndisturbed true true = true := rfl
example : investigationUndisturbed false true = false := rfl

/- 原文
第二十五条　因下列情形之一造成的伤害事故，由学校承担与其过错相应的赔偿责任：
（一）学校的教育教学设施、生活设施及设备不符合安全标准或者管理、维护不当的；
（二）学校组织教育教学活动，未按照规定对学生进行必要的安全教育或者未采取必要的安全防护措施的；
（三）学校组织的劳动、体育运动等体力活动，明显超出学生年龄和生理承受能力的；
（四）学校向学生提供的药品、食品、饮用水、文具或者其他物品不符合质量、安全、卫生标准的；
（五）学校明知学生有不适应某种教育教学活动的特异体质或者疾病，未予以必要照顾的；
（六）学校明知学生患有需要隔离治疗的传染病，未采取有效防范措施的；
（七）学校发生学生突发疾病或者受到伤害，未及时采取相应救护措施的；
（八）学校教职员工侮辱、体罚、殴打学生的；
（九）学校教职员工擅离工作岗位，或者虽在工作岗位，未履行职责的；
（十）学校教职员工发现学生行为具有危险性，未进行必要的告诫、制止的；
（十一）学校知道或者应当知道教职员工患有不适宜担任教育教学及辅助工作的疾病，未采取必要措施而发生教职员工伤害学生事故的；
（十二）学校的安全保卫、消防、设备管理等安全制度有疏漏，或者管理混乱，存在安全隐患的；
（十三）对于可以预见的自然灾害防范不力而造成学生伤害的；
（十四）学校知道或者应当知道学生非正常缺席、擅自离校，但未及时发现或者未及时告知其监护人，导致学生脱离监护人的保护而发生伤害的；
（十五）法律、法规规定由学校承担责任的其他情形。
-/

/- 第九项过错赔偿。教职员工擅离岗位造成伤害事故时学校承担相应过错赔偿责任 -/
def staffAbsenceLiability (staffLeftPostWithoutPermission causedInjury : Bool) : Bool :=
  staffLeftPostWithoutPermission && causedInjury

theorem staffAbsenceLiabilityRequiresStaffLeftPostWithoutPermission (staffLeftPostWithoutPermission causedInjury : Bool)
    (h : staffAbsenceLiability staffLeftPostWithoutPermission causedInjury = true) : staffLeftPostWithoutPermission = true :=
  (Bool.and_eq_true_iff.mp h).1

example : staffAbsenceLiability true true = true := rfl
example : staffAbsenceLiability false true = false := rfl

/- 原文
第二十六条　学校对发生的伤害事故，已履行相应职责，行为并无不当，且法律、法规规定不属于学校承担责任的情形，不承担赔偿责任。
-/

/- 学校赔偿责任排除。依法不属于学校责任且学校已履职、行为无不当，学校不承担赔偿责任 -/
def schoolCompensationExemption (fulfilledDutiesWithoutWrongdoing lawExcludesSchoolLiability : Bool) : Bool :=
  fulfilledDutiesWithoutWrongdoing && lawExcludesSchoolLiability

theorem schoolCompensationExemptionRequiresFulfilledDutiesWithoutWrongdoing (fulfilledDutiesWithoutWrongdoing lawExcludesSchoolLiability : Bool)
    (h : schoolCompensationExemption fulfilledDutiesWithoutWrongdoing lawExcludesSchoolLiability = true) : fulfilledDutiesWithoutWrongdoing = true :=
  (Bool.and_eq_true_iff.mp h).1

example : schoolCompensationExemption true true = true := rfl
example : schoolCompensationExemption false true = false := rfl

/- 原文
第二十八条　伤害事故损害赔偿费用的范围和标准，依照国家和省有关规定，根据事故和学生的具体情况确定。
-/

/- 赔偿费用范围与标准。依国家和省有关规定并考虑事故与学生具体情况确定赔偿费用 -/
def compensationAssessment (followsNationalAndProvincialRules considersIndividualCircumstances : Bool) : Bool :=
  followsNationalAndProvincialRules && considersIndividualCircumstances

theorem compensationAssessmentRequiresFollowsNationalAndProvincialRules (followsNationalAndProvincialRules considersIndividualCircumstances : Bool)
    (h : compensationAssessment followsNationalAndProvincialRules considersIndividualCircumstances = true) : followsNationalAndProvincialRules = true :=
  (Bool.and_eq_true_iff.mp h).1

example : compensationAssessment true true = true := rfl
example : compensationAssessment false true = false := rfl

/- 原文
第三十条　学生为了维护国家、集体利益或者他人的合法权益而受到伤害的，由侵害人承担赔偿责任。没有侵害人、不能确定侵害人或者侵害人没有赔偿能力的，受益人应当给予适当经济补偿。
-/

/- 无法确定侵害人时的补偿。为保护他人合法权益受伤且不能确定侵害人时受益人应给予适当经济补偿 -/
def beneficiaryCompensation (injuredProtectingLawfulRights wrongdoerUnidentified : Bool) : Bool :=
  injuredProtectingLawfulRights && wrongdoerUnidentified

theorem beneficiaryCompensationRequiresInjuredProtectingLawfulRights (injuredProtectingLawfulRights wrongdoerUnidentified : Bool)
    (h : beneficiaryCompensation injuredProtectingLawfulRights wrongdoerUnidentified = true) : injuredProtectingLawfulRights = true :=
  (Bool.and_eq_true_iff.mp h).1

example : beneficiaryCompensation true true = true := rfl
example : beneficiaryCompensation false true = false := rfl

/- 原文
第三十四条　当事人及其他有关人员在伤害事故处理过程中有下列情形之一的，由教育行政部门或者其他有关部门予以制止；造成损害的，依法承担民事责任；违反有关法律法规的，依法处理；构成犯罪的，依法追究刑事责任：
（一）侮辱、恐吓、殴打学校教职员工、学生的；
（二）侵占、损毁学校教育教学、生活设施、设备和其他财产的；
（三）扰乱学校正常教学秩序的。
对伤害事故负有责任的学生，学校可以依据相关管理规定给予相应处分；情节严重的，由有关部门依照有关法律、法规予以处理。
-/

/- 首款第三项处置。事故处理中扰乱正常教学秩序由教育行政部门或者其他有关部门制止 -/
def orderDisruptionIntervention (duringAccidentHandling disruptsTeaching : Bool) : Bool :=
  duringAccidentHandling && disruptsTeaching

theorem orderDisruptionInterventionRequiresDuringAccidentHandling (duringAccidentHandling disruptsTeaching : Bool)
    (h : orderDisruptionIntervention duringAccidentHandling disruptsTeaching = true) : duringAccidentHandling = true :=
  (Bool.and_eq_true_iff.mp h).1

example : orderDisruptionIntervention true true = true := rfl
example : orderDisruptionIntervention false true = false := rfl

/- 原文
第三十五条　本条例下列用语的含义：
（一）中小学校，是指本市行政区域内经批准依法设立的全日制小学、初级中学、高级中学、特殊教育学校和各类中等职业学校等教育机构；
（二）学生，是指在本条第（一）项所列中小学校就读的受教育者；
（三）教职员工，是指本条第（一）项所列中小学校的行政管理人员、教师及其他工作人员；
（四）学校的举办者，是指举办学校的人民政府、行业主管部门和民办学校的出资人；
（五）教育教学活动期间，是指在校内与教育教学相关的活动期间和寄宿学生住宿期间，以及学校组织的校外活动期间；
（六）伤害事故，是指由于外因造成学生的死亡，肢体残疾，组织器官、精神功能障碍，以及其他影响人身健康的受伤害事件；
（七）较大伤害事故，是指发生学生重伤一人，或者轻伤二人的受伤害事件；
（八）重大或者群体性伤害事故，是指发生学生死亡一人以上，或者重伤二人以上，以及三人以上群体的受伤害事件。
-/

/- 第一项学校定义。在本市经批准依法设立的全日制小学属于中小学校 -/
def schoolCoverageDefinition (approvedInCity fullTimePrimarySchool : Bool) : Bool :=
  approvedInCity && fullTimePrimarySchool

theorem schoolCoverageDefinitionRequiresApprovedInCity (approvedInCity fullTimePrimarySchool : Bool)
    (h : schoolCoverageDefinition approvedInCity fullTimePrimarySchool = true) : approvedInCity = true :=
  (Bool.and_eq_true_iff.mp h).1

example : schoolCoverageDefinition true true = true := rfl
example : schoolCoverageDefinition false true = false := rfl

/- 原文
第三十六条　幼儿园的儿童，少年宫、少年儿童活动中心、少年业余体校等其他教育机构中的学生伤害事故的预防与处理，参照本条例执行。
-/

/- 参照执行范围。幼儿园儿童伤害事故的预防与处理参照本条例 -/
def kindergartenReference (kindergartenChild preventionOrHandling : Bool) : Bool :=
  kindergartenChild && preventionOrHandling

theorem kindergartenReferenceRequiresKindergartenChild (kindergartenChild preventionOrHandling : Bool)
    (h : kindergartenReference kindergartenChild preventionOrHandling = true) : kindergartenChild = true :=
  (Bool.and_eq_true_iff.mp h).1

example : kindergartenReference true true = true := rfl
example : kindergartenReference false true = false := rfl

/- 原文
第三十七条　本条例自2009年3月1日起施行。
-/

/- 施行日。以年月日编码核验2009年3月1日施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def schoolInjuryStart (date : Nat) : Bool :=
  decide (20090301 ≤ date)

theorem schoolInjuryStartBoundary : schoolInjuryStart 20090301 = true := by decide

example : schoolInjuryStart 20090301 = true := by decide
example : schoolInjuryStart 20090228 = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市中小学校学生人身伤害事故预防与处理条例»
