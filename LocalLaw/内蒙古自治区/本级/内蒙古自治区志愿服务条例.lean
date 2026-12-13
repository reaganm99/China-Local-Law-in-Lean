import Std

/- 《内蒙古自治区志愿服务条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区志愿服务条例»

/- 原文
第五十二条　自治区建立志愿服务领域信用信息归集机制，有关部门和单位应当将有良好志愿服务记录或者受到表彰、奖励的志愿者和志愿服务组织信息向自治区公共信用信息服务平台归集，依法给予信用激励。
法律责任
-/

/- 向自治区公共信用信息服务平台归集的信息范围。对志愿者或者志愿服务组织，有良好志愿服务记录或者受到表彰、奖励时，其信息纳入列明归集范围。 -/
def volunteerCreditCollection (listedSubject goodRecord commended rewarded : Bool) : Bool :=
  listedSubject && (goodRecord || commended || rewarded)

theorem creditCollectionCriteria (listedSubject goodRecord commended rewarded : Bool) :
    volunteerCreditCollection listedSubject goodRecord commended rewarded = true ↔
      listedSubject = true ∧
        (goodRecord = true ∨ commended = true ∨ rewarded = true) := by
  simp [volunteerCreditCollection, or_assoc]

example : volunteerCreditCollection true false false true = true := rfl
example : volunteerCreditCollection true false false false = false := rfl
example : volunteerCreditCollection false true true true = false := rfl

/- 原文
第五十六条　旗县级以上人民政府民政部门和其他有关部门及其工作人员违反本条例规定，未依法履行监督管理职责，或者滥用职权、玩忽职守、徇私舞弊的，对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
附  则
-/

/- 监管失职等情形中的处分对象及行为条件。对条文所涉部门及其工作人员的列明行为，分别核对未依法履行监管职责、滥用职权、玩忽职守、徇私舞弊和人员责任。 -/
def listedVolunteerDiscipline (responsibleSupervisor otherDirectlyResponsible
    supervisionFailure abuseOfAuthority dereliction favoritism : Bool) : Bool :=
  (responsibleSupervisor || otherDirectlyResponsible) &&
    (supervisionFailure || abuseOfAuthority || dereliction || favoritism)

theorem disciplineRequiresCoveredResponsibilityAndConduct (responsibleSupervisor
    otherDirectlyResponsible supervisionFailure abuseOfAuthority dereliction favoritism : Bool) :
    listedVolunteerDiscipline responsibleSupervisor otherDirectlyResponsible
      supervisionFailure abuseOfAuthority dereliction favoritism = true ↔
      (responsibleSupervisor = true ∨ otherDirectlyResponsible = true) ∧
        (supervisionFailure = true ∨ abuseOfAuthority = true ∨
          dereliction = true ∨ favoritism = true) := by
  simp [listedVolunteerDiscipline, or_assoc]

example : listedVolunteerDiscipline false true false true false false = true := rfl
example : listedVolunteerDiscipline false false true true true true = false := rfl
example : listedVolunteerDiscipline true false false false false false = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区志愿服务条例»
