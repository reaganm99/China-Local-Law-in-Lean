import Std

/- 《银川市中小学生人身伤害事故防范与处理条例》
银川市人民代表大会常务委员会 · 施行日 2004-09-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市中小学生人身伤害事故防范与处理条例»

/- 原文
第一条　为了保障中小学生(以下简称学生)人身安全，防范和处理学生人身伤害事故，保护学生和学校的合法权益，根据国家有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。事故防范与处理并保护学生及学校合法权益。 -/
def servesStatutoryPurposes1 (safety prevention handling studentRights schoolRights : Bool) : Bool :=
  safety && prevention && handling && studentRights && schoolRights

theorem servesStatutoryPurposes1_applies : servesStatutoryPurposes1 true true true true true = true := by decide

example : servesStatutoryPurposes1 true true true true true = true := by decide
example : servesStatutoryPurposes1 true true true true false = false := by decide

/- 原文
第二条　本行政区域内的中小学校(以下简称学校)在进行教育教学活动期间，学生人身伤害事故(以下简称事故)的防范与处理，适用本条例。
-/

/- 适用范围。本行政区域中小学校教育教学期间的学生人身伤害事故适用。 -/
def ordinanceApplies2 (localSchool educationalActivity studentInjury : Bool) : Bool :=
  localSchool && educationalActivity && studentInjury

theorem ordinanceApplies2_applies : ordinanceApplies2 true true true = true := by decide

example : ordinanceApplies2 true true true = true := by decide
example : ordinanceApplies2 true false true = false := by decide

/- 原文
第三条　创建安全的学校环境，保障学生人身安全，是政府及其有关部门、学校的举办者、学校、家庭和社会的共同责任。
-/

/- 共同责任。安全学校环境及学生人身安全由政府有关部门、举办者、学校、家庭和社会共同承担。 -/
def sharedResponsibilityCovered3 (publicBodies organizer school family society : Bool) : Bool :=
  publicBodies && organizer && school && family && society

theorem sharedResponsibilityCovered3_applies : sharedResponsibilityCovered3 true true true true true = true := by decide

example : sharedResponsibilityCovered3 true true true true true = true := by decide
example : sharedResponsibilityCovered3 true true true false true = false := by decide

/- 原文
第四条　事故的处理应当遵循及时、合法、公开、公正的原则。
-/

/- 处理原则。事故处理并须遵守及时、合法、公开、公正。 -/
def handlingMeetsPrinciples4 (timely lawful openProcess fair : Bool) : Bool :=
  timely && lawful && openProcess && fair

theorem handlingMeetsPrinciples4_applies : handlingMeetsPrinciples4 true true true true = true := by decide

example : handlingMeetsPrinciples4 true true true true = true := by decide
example : handlingMeetsPrinciples4 true true false true = false := by decide

/- 原文
第九条　教育、公安、卫生、工商、文化、城市管理等部门应当在各自职责范围内对学校周边环境加强管理，预防威胁校园安全的违法犯罪活动，维护学校的周边环境和治安秩序。
-/

/- 部门职责范围。所列部门在各自职责范围内承担学校周边环境管理职责。 -/
def departmentDutyApplies9 (listedDepartment withinRemit schoolSurroundings : Bool) : Bool :=
  listedDepartment && withinRemit && schoolSurroundings

theorem departmentDutyApplies9_applies : departmentDutyApplies9 true true true = true := by decide

example : departmentDutyApplies9 true true true = true := by decide
example : departmentDutyApplies9 true false true = false := by decide

/- 原文
第十三条　学校教职工应当遵守工作制度，不得擅离工作岗位，不得有侮辱、殴打或者体罚、变相体罚及其他伤害学生的行为，不得在工作中违反操作规程及其他有关规定。
学校教职工在组织学生参加教育教学活动时，应当根据学生的年龄和认知能力进行安全教育；发现学生行为具有危险性的，应当及时告诫或制止。
-/

/- 教职工工作纪律。遵守工作制度且不得擅离岗位。 -/
def staffAttendanceCompliant13 (followsRules leftWithoutPermission : Bool) : Bool :=
  followsRules && !leftWithoutPermission

theorem staffAttendanceCompliant13_applies : staffAttendanceCompliant13 true false = true := by decide

example : staffAttendanceCompliant13 true false = true := by decide
example : staffAttendanceCompliant13 true true = false := by decide

/- 原文
第十五条　学生的父母或其他监护人应当依法履行监护职责，培养学生自我保护意识和自我防范能力，配合学校做好学生的教育、管理和保护工作。
对有特异体质或者疾病的学生，学生的父母或其他监护人应当向学校提供医疗机构书面证明。
-/

/- 一般监护职责。监护人履行监护职责，培养学生自护自防能力，并配合学校工作。 -/
def generalGuardianDutiesMet15 (performsGuardianship teachesSelfProtection cooperatesWithSchool : Bool) : Bool :=
  performsGuardianship && teachesSelfProtection && cooperatesWithSchool

theorem generalGuardianDutiesMet15_applies : generalGuardianDutiesMet15 true true true = true := by decide

example : generalGuardianDutiesMet15 true true true = true := by decide
example : generalGuardianDutiesMet15 true true false = false := by decide

/- 原文
第十八条　事故发生后，学校应当及时调查事故原因，必要时应当保护事故现场及相关证据，并请求教育、公安、卫生等部门进行调查和处理。
教育行政部门及有关部门、受伤害学生的父母或其他监护人调查取证、了解事故情况时，学校应当协助、配合，提供真实情况和证据，不得弄虚作假。
-/

/- 调查取证配合。有权主体调查事故时，学校应协助并据实提供情况及证据。 -/
def schoolCooperationComplete18 (authorizedInquiry assists truthful evidence : Bool) : Bool :=
  authorizedInquiry && assists && truthful && evidence

theorem schoolCooperationComplete18_applies : schoolCooperationComplete18 true true true true = true := by decide

example : schoolCooperationComplete18 true true true true = true := by decide
example : schoolCooperationComplete18 true true false true = false := by decide

/- 原文
第二十三条　因下列情形之一造成事故的，学校应当承担相应的责任：
(一)学校未履行本条例第十二条规定职责或者履行职责有过失的；
(二)学校教职工未履行本条例第十三条规定职责或者履行职责有过错的；
(三)法律、法规规定学校应当承担责任的其他情形。
-/

/- 学校责任触发。所列学校或教职工履职过失导致事故，或有其他法定责任时，学校承担相应责任。 -/
def schoolResponsibilityApplies23 (schoolDutyCause staffDutyCause otherStatutoryGround : Bool) : Bool :=
  schoolDutyCause || staffDutyCause || otherStatutoryGround

theorem schoolResponsibilityApplies23_applies : schoolResponsibilityApplies23 false true false = true := by decide

example : schoolResponsibilityApplies23 false true false = true := by decide
example : schoolResponsibilityApplies23 false false false = false := by decide

/- 原文
第二十五条　学校教职工未履行本条例第十三条规定的职责或者履行职责有过错造成事故的，学校在承担损害赔偿责任后，有权向有责任的教职工追偿。
-/

/- 追偿条件。教职工履职过错导致事故且学校已承担赔偿责任后，学校有权追偿。 -/
def schoolRecourseAvailable25 (staffDutyBreachCausedAccident compensated : Bool) : Bool :=
  staffDutyBreachCausedAccident && compensated

theorem schoolRecourseAvailable25_applies : schoolRecourseAvailable25 true true = true := by decide

example : schoolRecourseAvailable25 true true = true := by decide
example : schoolRecourseAvailable25 true false = false := by decide

/- 原文
第二十八条　学校的举办者应当设立学生伤害赔偿准备金，用于办理学校责任保险，或支付保险费不足以补偿的部分。
提倡学生自愿参加意外伤害保险。在尊重学生意愿的前提下，学校可以为学生参加意外伤害保险创造便利条件，但不得从中收取任何费用。
-/

/- 学生意外保险便利。学校提供投保便利时应尊重学生自愿并不得收费。 -/
def insuranceAssistanceCompliant28 (voluntary chargedFee : Bool) : Bool :=
  voluntary && !chargedFee

theorem insuranceAssistanceCompliant28_applies : insuranceAssistanceCompliant28 true false = true := by decide

example : insuranceAssistanceCompliant28 true false = true := by decide
example : insuranceAssistanceCompliant28 true true = false := by decide

/- 原文
第三十条　学校及其教职工有下列情形之一的，由教育行政主管部门依法对直接负责的主管人员和直接责任人员给予行政处分；构成犯罪的，由司法机关依法追究刑事责任：
(一)未履行本条例规定的职责或履行职责有过错，造成重大事故的；
(二)瞒报、缓报或者谎报事故，造成严重后果的；
(三)妨碍事故调查或者提供虚假情况的。
-/

/- 调查相关行政处分事由。妨碍事故调查或提供虚假情况构成行政处分事由。 -/
def investigationDisciplineGround30 (obstructed falseInformation : Bool) : Bool :=
  obstructed || falseInformation

theorem investigationDisciplineGround30_applies : investigationDisciplineGround30 false true = true := by decide

example : investigationDisciplineGround30 false true = true := by decide
example : investigationDisciplineGround30 false false = false := by decide

/- 原文
第三十一条　学校违反本条例，安全管理制度和预防措施不落实、存在重大安全隐患的，负有管理职责的部门应当责令其限期整改，并依法给予行政处罚。
-/

/- 限期整改。校方违反条例，且安全管理和预防措施不落实并存在重大隐患时，主管部门责令限期整改。 -/
def correctionRequired31 (breach measuresNotImplemented majorHazard : Bool) : Bool :=
  breach && measuresNotImplemented && majorHazard

theorem correctionRequired31_applies : correctionRequired31 true true true = true := by decide

example : correctionRequired31 true true true = true := by decide
example : correctionRequired31 true true false = false := by decide

/- 原文
第三十二条　在事故处理过程中，扰乱学校正常教育教学秩序，违反治安管理规定的，由公安机关依法处理，给学校造成损失的，应当依法赔偿损失。
-/

/- 扰乱教学秩序的行政处理。事故处理期间扰乱学校正常教学秩序且违反治安规定，由公安机关依法处理。 -/
def publicOrderProceeding32 (duringHandling disruptedTeaching breachedPublicOrderRule : Bool) : Bool :=
  duringHandling && disruptedTeaching && breachedPublicOrderRule

theorem publicOrderProceeding32_applies : publicOrderProceeding32 true true true = true := by decide

example : publicOrderProceeding32 true true true = true := by decide
example : publicOrderProceeding32 true true false = false := by decide

/- 原文
第三十四条　本条例下列用语的含义为：
(一)学校是指本市行政区域内国家和社会力量举办的全日制中小学（含特殊教育学校）、高级中学、各类中等职业学校。
(二)学生指本条第（一）项所列学校中全日制就读的受教育者。
(三)教职工是指条条第(一)项所列学校的校长、教师以及其他职工。
(四)教育教学活动期间是指学校安排的校内、校外活动期间和寄宿制学生住宿期间。
(五)人身伤害是指死亡、肢体残疾、组织器官功能障碍及其他影响人身健康的损伤。
-/

/- 教育教学活动期间。包括学校安排的校内或校外活动、寄宿制学生住宿期间。 -/
def educationalPeriod34 (organizedOnCampus organizedOffCampus boardingPeriod : Bool) : Bool :=
  organizedOnCampus || organizedOffCampus || boardingPeriod

theorem educationalPeriod34_applies : educationalPeriod34 false true false = true := by decide

example : educationalPeriod34 false true false = true := by decide
example : educationalPeriod34 false false false = false := by decide

/- 原文
第三十五条　学前教育机构中的学龄前儿童及校外教育机构中的学生人身伤害事故的防范和处理，参照本条例执行。
-/

/- 参照执行。学前教育机构学龄前儿童或校外教育机构学生的人身伤害事故参照条例。 -/
def appliesByReference35 (preschoolChild extracurricularInstitutionStudent injuryAccident : Bool) : Bool :=
  (preschoolChild || extracurricularInstitutionStudent) && injuryAccident

theorem appliesByReference35_applies : appliesByReference35 false true true = true := by decide

example : appliesByReference35 false true true = true := by decide
example : appliesByReference35 true false false = false := by decide

end LocalLaw.«宁夏回族自治区».«银川市».«银川市中小学生人身伤害事故防范与处理条例»
