import Std

/- 《西安市中小学生人身伤害事故预防与处理条例》
西安市人民代表大会常务委员会 · 索引公布日 2024-10-30，施行日 2024-10-30
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
-/

namespace LocalLaw.«陕西省».«西安市».«西安市中小学生人身伤害事故预防与处理条例»

/- 原文
第一条　为积极预防、妥善处理中小学生人身伤害事故，保护中小学生和学校的合法权益，根据国家有关法律法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的中的事故预防与妥善处理。将立法目的中的事故预防与妥善处理表示为布尔判定。 -/
def advancesAccidentObjectives (prevention : Bool) (properHandling : Bool) : Bool := prevention || properHandling

theorem advancesAccidentObjectives_of_condition (prevention : Bool) (properHandling : Bool) (h : prevention = true) : advancesAccidentObjectives prevention properHandling = true := by
  simp [advancesAccidentObjectives, h]

example : advancesAccidentObjectives true false = true := by decide
example : advancesAccidentObjectives false false = false := by decide

/- 原文
第四条　市教育行政部门是本市预防与处理学生伤害事故的行政主管部门。
区县教育行政部门是本辖区内预防与处理学生伤害事故的行政主管部门。
-/

/- 所属辖区的教育行政主管部门。将所属辖区的教育行政主管部门表示为布尔判定。 -/
def isTerritorialEducationAuthority (educationDepartment : Bool) (withinJurisdiction : Bool) : Bool := educationDepartment && withinJurisdiction

theorem isTerritorialEducationAuthority_requires_educationDepartment (educationDepartment : Bool) (withinJurisdiction : Bool) (h : isTerritorialEducationAuthority educationDepartment withinJurisdiction = true) : educationDepartment = true := by
  simp only [isTerritorialEducationAuthority, Bool.and_eq_true] at h
  grind

example : isTerritorialEducationAuthority true true = true := by decide
example : isTerritorialEducationAuthority true false = false := by decide

/- 原文
第十一条　学校教职员工应当认真履行教学和工作职责，遵守教学工作要求、操作规程、职业道德和其他有关规定，不得有侮辱、歧视、殴打、体罚或者变相体罚及其他伤害学生的行为。
学校教职员工在组织学生参加教育教学活动时，发现学生行为具有危险性的，应当及时告诫或者制止。
-/

/- 教育教学活动中发现危险行为后及时告诫或制止。将教育教学活动中发现危险行为后及时告诫或制止表示为布尔判定。 -/
def respondsToObservedDanger (warnedTimely : Bool) (stoppedTimely : Bool) : Bool := warnedTimely || stoppedTimely

theorem respondsToObservedDanger_of_condition (warnedTimely : Bool) (stoppedTimely : Bool) (h : stoppedTimely = true) : respondsToObservedDanger warnedTimely stoppedTimely = true := by
  simp [respondsToObservedDanger, h]

example : respondsToObservedDanger false true = true := by decide
example : respondsToObservedDanger false false = false := by decide

/- 原文
第十二条　学生应当遵守学校的规章制度和纪律，自觉接受学校的安全教育，服从学校的安全管理，避免和消除相应的危险。
-/

/- 学生接受安全教育并服从安全管理。将学生接受安全教育并服从安全管理表示为布尔判定。 -/
def followsSchoolSafetyDuties (acceptsEducation : Bool) (followsManagement : Bool) : Bool := acceptsEducation && followsManagement

theorem followsSchoolSafetyDuties_requires_acceptsEducation (acceptsEducation : Bool) (followsManagement : Bool) (h : followsSchoolSafetyDuties acceptsEducation followsManagement = true) : acceptsEducation = true := by
  simp only [followsSchoolSafetyDuties, Bool.and_eq_true] at h
  grind

example : followsSchoolSafetyDuties true true = true := by decide
example : followsSchoolSafetyDuties true false = false := by decide

/- 原文
第十五条　学生伤害事故的责任，应当根据相关当事人的行为与损害后果之间的因果关系依法确定。
因学校、学生或者其他相关当事人的过错造成的学生伤害事故，相关当事人应当根据其行为过错程度的比例及其与损害后果之间的因果关系承担相应的责任。
当事人的行为是导致伤害后果发生主要原因的，承担主要责任；当事人的行为是导致伤害后果发生非主要原因的，承担次要责任；当事人的行为对伤害后果发生均无过错的，可以根据实际情况，由当事人共同分担责任。
-/

/- 有过错行为与损害存在因果关系时的相应责任。将有过错行为与损害存在因果关系时的相应责任表示为布尔判定。 -/
def bearsFaultBasedResponsibility (fault : Bool) (causal : Bool) : Bool := fault && causal

theorem bearsFaultBasedResponsibility_requires_fault (fault : Bool) (causal : Bool) (h : bearsFaultBasedResponsibility fault causal = true) : fault = true := by
  simp only [bearsFaultBasedResponsibility, Bool.and_eq_true] at h
  grind

example : bearsFaultBasedResponsibility true true = true := by decide
example : bearsFaultBasedResponsibility true false = false := by decide

/- 原文
第二十八条　学生伤害事故的赔偿范围和标准根据学生伤害事故的具体情况，依照现行有关法律法规的规定执行。
-/

/- 赔偿范围和标准考虑具体事故并依法执行。将赔偿范围和标准考虑具体事故并依法执行表示为布尔判定。 -/
def usesCompensationCriteria (considersCircumstances : Bool) (followsApplicableLaw : Bool) : Bool := considersCircumstances && followsApplicableLaw

theorem usesCompensationCriteria_requires_considersCircumstances (considersCircumstances : Bool) (followsApplicableLaw : Bool) (h : usesCompensationCriteria considersCircumstances followsApplicableLaw = true) : considersCircumstances = true := by
  simp only [usesCompensationCriteria, Bool.and_eq_true] at h
  grind

example : usesCompensationCriteria true true = true := by decide
example : usesCompensationCriteria true false = false := by decide

/- 原文
第三十条　因学校教职员工在履行职务中的故意或者重大过失造成的学生伤害事故，学校予以赔偿后，可以向有责任的教职员工追偿。
-/

/- 学校赔偿后向因履职故意或重大过失造成事故的责任人员追偿。将学校赔偿后向因履职故意或重大过失造成事故的责任人员追偿表示为布尔判定。 -/
def mayRecoverAfterPayment (compensated : Bool) (causedByConduct : Bool) (intentional : Bool) (grossNegligence : Bool) : Bool := compensated && causedByConduct && (intentional || grossNegligence)

theorem mayRecoverAfterPayment_requires_compensated (compensated : Bool) (causedByConduct : Bool) (intentional : Bool) (grossNegligence : Bool) (h : mayRecoverAfterPayment compensated causedByConduct intentional grossNegligence = true) : compensated = true := by
  simp only [mayRecoverAfterPayment, Bool.and_eq_true] at h
  grind

example : mayRecoverAfterPayment true true false true = true := by decide
example : mayRecoverAfterPayment false true true false = false := by decide

/- 原文
第三十二条　未成年学生对学生伤害事故负有责任的，由其监护人依法承担相应的赔偿责任。
-/

/- 未成年学生负有责任时由监护人承担相应赔偿责任。将未成年学生负有责任时由监护人承担相应赔偿责任表示为布尔判定。 -/
def guardianCompensationApplies (minor : Bool) (responsible : Bool) : Bool := minor && responsible

theorem guardianCompensationApplies_requires_minor (minor : Bool) (responsible : Bool) (h : guardianCompensationApplies minor responsible = true) : minor = true := by
  simp only [guardianCompensationApplies, Bool.and_eq_true] at h
  grind

example : guardianCompensationApplies true true = true := by decide
example : guardianCompensationApplies true false = false := by decide

/- 原文
第三十四条　学校及其教职员工有下列情形之一的，由教育行政部门对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）未按本条例规定履行职责的；
（二）由于学校及其教职员工的过错，造成学生伤害事故的；
（三）缓报、瞒报或者谎报学生伤害事故的；
（四）妨碍学生伤害事故调查或者提供虚假情况的；
（五）在预防和处理学生伤害事故中，玩忽职守、滥用职权、徇私舞弊的。
-/

/- 缓报瞒报谎报事故均可触发处分程序。将缓报瞒报谎报事故均可触发处分程序表示为布尔判定。 -/
def triggersReportingDiscipline (late : Bool) (concealed : Bool) (falseReport : Bool) : Bool := late || concealed || falseReport

theorem triggersReportingDiscipline_of_condition (late : Bool) (concealed : Bool) (falseReport : Bool) (h : falseReport = true) : triggersReportingDiscipline late concealed falseReport = true := by
  simp [triggersReportingDiscipline, h]

example : triggersReportingDiscipline false false true = true := by decide
example : triggersReportingDiscipline false false false = false := by decide

/- 原文
第三十八条　本条例下列名称和用语的含义：
（一）学校是指本市行政区域内的全日制小学、初级中学、高级中学、中等专业学校、中等职业学校、中等技术学校和其他中等以下教育教学机构；
（二）学生是指在前项所列学校中就读的受教育者；
（三）教职员工是指校长、教师以及学校的其他职工；
（四）学校举办者是指各级人民政府、行业主管部门、企业和民办学校的出资人；
（五）人身伤害是指肢体残疾、组织器官功能障碍及其他影响人身健康的损伤。
-/

/- 本市全日制小学及初高中属于学校范围。将本市全日制小学及初高中属于学校范围表示为布尔判定。 -/
def includedSchoolType (inCity : Bool) (fullTime : Bool) (primary : Bool) (juniorSenior : Bool) : Bool := inCity && fullTime && (primary || juniorSenior)

theorem includedSchoolType_requires_inCity (inCity : Bool) (fullTime : Bool) (primary : Bool) (juniorSenior : Bool) (h : includedSchoolType inCity fullTime primary juniorSenior = true) : inCity = true := by
  simp only [includedSchoolType, Bool.and_eq_true] at h
  grind

example : includedSchoolType true true false true = true := by decide
example : includedSchoolType true false true false = false := by decide

/- 原文
第三十九条　学前教育机构中的学龄前儿童，少年宫、少年儿童活动中心、少年业余体校等校外教育机构中的学生伤害事故的预防与处理，参照本条例执行。
-/

/- 学前机构学龄前儿童与校外教育机构学生事故参照适用。将学前机构学龄前儿童与校外教育机构学生事故参照适用表示为布尔判定。 -/
def appliesByReference (preschoolChildInInstitution : Bool) (studentInExternalInstitution : Bool) : Bool := preschoolChildInInstitution || studentInExternalInstitution

theorem appliesByReference_of_condition (preschoolChildInInstitution : Bool) (studentInExternalInstitution : Bool) (h : studentInExternalInstitution = true) : appliesByReference preschoolChildInInstitution studentInExternalInstitution = true := by
  simp [appliesByReference, h]

example : appliesByReference false true = true := by decide
example : appliesByReference false false = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市中小学生人身伤害事故预防与处理条例»
