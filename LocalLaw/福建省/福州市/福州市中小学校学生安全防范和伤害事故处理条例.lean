import Std

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612805e14b478f
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
-/

namespace LocalLaw.«福建省».«福州市».«福州市中小学校学生安全防范和伤害事故处理条例»

/- 原文
第一条　为了加强中小学校学生安全防范，妥善处理学生伤害事故，保护学生合法权益，维护学校正常教育教学秩序，根据国家有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。学生合法权益保护和教学秩序维护均属条例目的。 -/
def rule1 (goal : Nat) : Bool := goal == 0 || goal == 1

theorem studentRightsAndTeachingOrder : rule1 0 = true := by decide

example : rule1 0 = true := by decide
example : rule1 2 = false := by decide

/- 原文
第二条　本条例适用于本市行政区域内的中小学校学生安全防范和中小学校教育教学活动期间学生的人身伤害事故处理。
中小学校（以下简称学校）是指全日制的普通中学、中等职业学校和小学。
学生是指在学校中全日制就读的受教育者。
教育教学活动期间是指在校内教育教学活动期间和寄宿制学生住宿期间,学校至学校指定接送点的接送期间，以及学校组织安排的社会实践、校外活动期间。
-/

/- 学校和学生的范围。以0、1、2分别表示普通中学、中职和小学，学校及学生需具备全日制条件。 -/
def rule2 (school : Nat) (fullTimeSchool fullTimeStudent : Bool) : Bool := (school ≤ 2) && fullTimeSchool && fullTimeStudent

theorem fullTimeVocationalStudent : rule2 1 true true = true := by decide

example : rule2 1 true true = true := by decide
example : rule2 1 true false = false := by decide

/- 原文
第三条　加强学生安全防范，保障学生人身安全是各级人民政府及教育等有关行政部门、学校举办者、学校、学生及其父母或者其他监护人和社会共同的责任。
各级人民政府及其教育等有关行政部门应当构建学校安全工作保障体系，落实学生安全事故责任追究制，按照职责分工，依法负责学校安全工作，履行学校安全管理职责，及时消除安全隐患。
-/

/- 行政责任。各级政府与承担相应职责的有关行政部门负有学校安全管理责任。 -/
def rule3 (government assignedDepartment : Bool) : Bool := government || assignedDepartment

theorem assignedDepartmentResponsible : rule3 false true = true := by decide

example : rule3 false true = true := by decide
example : rule3 false false = false := by decide

/- 原文
第五条　学生安全防范应当遵循积极预防、依法管理、社会参与、各负其责的方针。
处理学生伤害事故应当遵循合法、公正、及时的原则。
-/

/- 伤害事故处理原则。处理应同时符合合法、公正和及时三项原则。 -/
def rule5 (lawful fair timely : Bool) : Bool := lawful && fair && timely

theorem allAccidentHandlingPrinciples : rule5 true true true = true := by decide

example : rule5 true true true = true := by decide
example : rule5 true true false = false := by decide

/- 原文
第六条　市、县（市、区）人民政府应当建立和完善由教育、劳动和社会保障、公安、卫生、安全生产监督等有关部门和学校参加的学生安全防范预警和校园周边整治协调工作机制。
-/

/- 政府建立协调机制。市级及县级政府负有建立和完善协调机制的职责。 -/
def rule6 (municipal countyLevel : Bool) : Bool := municipal || countyLevel

theorem countyGovernmentCoordination : rule6 false true = true := by decide

example : rule6 false true = true := by decide
example : rule6 false false = false := by decide

/- 原文
第八条　学校的举办者应当提供符合国家安全质量标准的校舍、场地、其他教育教学设施和生活设施，保障学生安全防范工作资金的投入。
 
-/

/- 学校举办者职责。举办者应提供符合国家标准的设施并保障相关经费投入。 -/
def rule8 (conformingFacilities funded : Bool) : Bool := conformingFacilities && funded

theorem organizerFacilitiesAndFunding : rule8 true true = true := by decide

example : rule8 true true = true := by decide
example : rule8 false true = false := by decide

/- 原文
第十条　学校应当依法建立、健全校内各项安全管理制度和安全应急机制，履行下列安全防范职责：
（一）定期对校舍、设施设备和接送校车安全进行检查，需要维修的，应当及时予以维修，发现安全隐患的，应当立即停止使用；
（二）保障配备的消防设施和器材能够有效使用，保持安全出口和疏散通道畅通、应急照明设施齐全；
（三）实行门卫制度，配备保卫人员，校外人员未经允许不得进入学校区域；
（四）加强校园食品卫生管理，食堂及食品卫生从业人员应当依法取得有关证照，提供给学生的食品应当符合有关卫生标准，防止食物中毒事件的发生；
（五）设立医务室，配备常用药品和急救器材，按照国家有关规定配备专职医务保健人员或者兼职卫生保健教师；
（六）学校区域内易发生事故的场所，应当设置醒目的安全警示标志和防护设施；
（七）制定火灾、自然灾害、突发公共卫生事件以及其他紧急事件处置预案；
（八）教育、监督教职工履行安全防范职责，及时告诫、制止学生斗殴等危险性行为，及时制止和处理学生举报的敲诈勒索等违法行为，消除事故隐患；
（九）对学生进行安全防范、生命教育和自护自救知识的教育;
（十）组织学生进行社会实践、校外活动时，制定安全防范预案并安排教职工进行陪护和管理；
（十一）法律、法规规定的其他安全防范措施。
-/

/- 第十项校外活动管理。组织活动时应同时安排教职工陪护和管理并制定预案。 -/
def rule10 (plan staffedSupervision : Bool) : Bool := plan && staffedSupervision

theorem offCampusPreparation : rule10 true true = true := by decide

example : rule10 true true = true := by decide
example : rule10 false true = false := by decide

/- 原文
第十六条　发生学生伤害事故，学校应当及时采取措施救护受伤害学生;无能力自行救护的，学校应当及时将学生送往医院救治，并及时通知受伤害学生的父母或者其他监护人。
学生父母或者其他监护人以及与事故发生有关的第三人，应当对受伤害学生采取救护措施，防止伤害扩大。
-/

/- 学校通知监护人。学生伤害事故发生后，学校应及时通知父母或者其他监护人。 -/
def rule16 (studentInjuryOccurred notifyParent notifyOtherGuardian timely : Bool) : Bool :=
  !studentInjuryOccurred || ((notifyParent || notifyOtherGuardian) && timely)

theorem notifyGuardianAfterInjury : rule16 true false true true = true := by decide

example : rule16 true false true true = true := by decide
example : rule16 true true false false = false := by decide

/- 原文
第二十四条　 
有下列情形之一，造成学生伤害事故的，学校有过错的，应当承担相应的责任;学校无过错的，不承担责任。法律法规另有规定的除外：
（一）在教育教学活动期间，学校和学生以外的第三人造成事故的;
（二）在学生自行上学、放学途中发生的；
（三）在学生擅自离校期间发生的；
（四）在对抗性或者具有风险性的体育竞赛活动中发生意外伤害的；
（五）学生自杀、自伤的；
（六）学生违反学校规定，在放学后，节假日或者假期等学校工作时间以外的非教育教学活动期间自行滞留学校或者自行到校发生的。
-/

/- 所列情形的过错责任。所列情形且无特别规定时，有过错的学校承担相应责任。 -/
def rule24 (listed fault specialRule : Bool) : Bool := listed && fault && !specialRule

theorem listedCaseSchoolFault : rule24 true true false = true := by decide

example : rule24 true true false = true := by decide
example : rule24 true false false = false := by decide

/- 原文
第二十六条　 
学生伤害事故赔偿项目和金额根据国家有关法律、法规，结合人身伤害事故的具体情况确定。
-/

/- 确定赔偿项目和金额的依据。确定项目和金额应结合国家法律法规及事故具体情况。 -/
def rule26 (nationalLaw caseFacts : Bool) : Bool := nationalLaw && caseFacts

theorem compensationUsesLawAndFacts : rule26 true true = true := by decide

example : rule26 true true = true := by decide
example : rule26 true false = false := by decide

/- 原文
第三十一条　 
在学生伤害事故处理过程中，违反本条例第十九条规定的，由公安机关予以制止，并依法处罚；构成犯罪的，依法追究刑事责任，造成人身伤害及财产损失的，应当依法赔偿。
-/

/- 赔偿责任。在事故处理过程中违反第十九条并造成人身伤害或财产损失时应依法赔偿。 -/
def rule31 (violation personalInjury propertyLoss : Bool) : Bool := violation && (personalInjury || propertyLoss)

theorem lossCausedByArticleNineteenViolation : rule31 true false true = true := by decide

example : rule31 true false true = true := by decide
example : rule31 true false false = false := by decide

/- 原文
第三十二条　 
技工学校的学生安全防范和伤害事故处理由劳动和社会保障行政部门参照本条例组织实施。
学前教育机构中的学龄前儿童、面向少年儿童的校外培训教育机构中的学生安全防范和事故处理可以参照本条例执行。
-/

/- 参照实施范围。区分劳动和社会保障行政部门组织技工学校参照实施，以及学前和少年儿童校外培训机构可参照执行。 -/
def rule32 (institution : Nat) (administrativeImplementation : Bool) : Bool := if administrativeImplementation then institution == 0 else institution == 1 || institution == 2

theorem preschoolMayRefer : rule32 1 false = true := by decide

example : rule32 1 false = true := by decide
example : rule32 1 true = false := by decide

/- 原文
第三十三条　  本条例自2007年5月1日起施行。
-/

/- 施行日。以年月日数字编码核对2007年5月1日的起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def rule33 (date : Nat) : Bool := date ≥ 20070501

theorem effectiveFromMayFirst2007 : rule33 20070501 = true := by decide

example : rule33 20070501 = true := by decide
example : rule33 20070430 = false := by decide

end LocalLaw.«福建省».«福州市».«福州市中小学校学生安全防范和伤害事故处理条例»
