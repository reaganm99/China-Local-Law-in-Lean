import Std

/- 《重庆市实施《中华人民共和国教师法》办法》
重庆市人民代表大会常务委员会 · 索引公布日 2000-07-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
-/

namespace LocalLaw.«重庆市».«重庆市实施《中华人民共和国教师法》办法»

/- 原文
第七条　按照国家规定，实行教师资格制度。
教师资格的取得和认定、丧失和撤销按照教师法、《教师资格条例》的有关规定办理。
逐步开展面向社会认定教师资格的工作，拓宽教师来源渠道。
取得教师资格的人员首次任教时，应当有试用期，其时间不超过一年，但国家另有规定的除外。
-/

/- 首次任教的试用期。取得教师资格且首次任教时，在国家无另行规定的情形下，应设置不超过一年的试用期。 -/
def passesOrdinaryProbationCheck
    (qualified firstAppointment nationalException : Bool) (months : Option Nat) : Bool :=
  if qualified && firstAppointment && !nationalException then
    match months with
    | some duration => decide (duration ≤ 12)
    | none => false
  else true

theorem oneYearProbationFitsOrdinaryRule :
    passesOrdinaryProbationCheck true true false (some 12) = true := by decide

example : passesOrdinaryProbationCheck true true false (some 13) = false := by decide
example : passesOrdinaryProbationCheck true true false none = false := by decide
example : passesOrdinaryProbationCheck true true true (some 13) = true := by decide

/- 原文
第八条　学校逐步实行教师聘任制。聘任教师遵循公开、公正、公平、竞争、择优的原则，由学校和教师签订聘任合同，明确规定双方的权利、义务和教师应享受的待遇。
中小学校和中等专业学校经县以上教育行政部门或者其主管部门审批，可面向社会公开招聘教师；高等学校依法自主聘任教师。
-/

/- 中小学校和中等专业学校的公开招聘。相关学校经县级以上教育行政部门或其主管部门审批，可以面向社会公开招聘教师。 -/
inductive PublicRecruitmentSchool where
  | primaryOrSecondary
  | secondarySpecialized
  | other

def mayRecruitPubliclyUnderParagraph (school : PublicRecruitmentSchool)
    (countyOrHigherEducationApproval competentDepartmentApproval : Bool) : Bool :=
  match school with
  | .primaryOrSecondary | .secondarySpecialized =>
      countyOrHigherEducationApproval || competentDepartmentApproval
  | .other => false

theorem competentDepartmentApprovalSuffices :
    mayRecruitPubliclyUnderParagraph .secondarySpecialized false true = true := by decide

example : mayRecruitPubliclyUnderParagraph .primaryOrSecondary true false = true := by decide
example : mayRecruitPubliclyUnderParagraph .primaryOrSecondary false false = false := by decide
example : mayRecruitPubliclyUnderParagraph .other true true = false := by decide

/- 原文
第十二条　各级人民政府和有关行政部门应当定期对优秀教师给予表彰和奖励。
对从事学校教育、教学工作满三十年的教职工，由市人民政府授予荣誉证书。
各级人民政府应当支持和鼓励社会组织或者个人向依法成立的奖励教师的基金组织捐助资金，对教师进行奖励。
-/

/- 市人民政府授予荣誉证书。从事学校教育、教学工作满三十年的教职工，由市人民政府授予荣誉证书。 -/
def qualifiesForMunicipalHonorCertificate
    (schoolStaff : Bool) (schoolEducationTeachingYears : Nat) : Bool :=
  schoolStaff && decide (30 ≤ schoolEducationTeachingYears)

theorem thirtyYearsQualifyForHonorCertificate :
    qualifiesForMunicipalHonorCertificate true 30 = true := by decide

example : qualifiesForMunicipalHonorCertificate true 31 = true := by decide
example : qualifiesForMunicipalHonorCertificate true 29 = false := by decide
example : qualifiesForMunicipalHonorCertificate false 30 = false := by decide

/- 原文
第十七条　各级人民政府应当按时足额发放教师退休金。
教龄男满三十年，女满二十五年的中小学教师享受百分之百的退休金待遇；有条件的其他学校也可以对退休教师有原有退休金的基础上给予补贴。
-/

/- 中小学教师百分之百退休金待遇。中小学教师教龄男满三十年、女满二十五年时，享受百分之百的退休金待遇。 -/
inductive PensionTeachingThreshold where
  | male
  | female

def qualifiesForFullTeacherPension (primaryOrSecondaryTeacher : Bool)
    (threshold : PensionTeachingThreshold) (teachingYears : Nat) : Bool :=
  let minimumYears := match threshold with
    | .male => 30
    | .female => 25
  primaryOrSecondaryTeacher && decide (minimumYears ≤ teachingYears)

theorem twentyFiveYearsDistinguishesPensionThresholds :
    qualifiesForFullTeacherPension true .female 25 = true ∧
    qualifiesForFullTeacherPension true .male 25 = false := by decide

example : qualifiesForFullTeacherPension true .male 30 = true := by decide
example : qualifiesForFullTeacherPension true .female 24 = false := by decide
example : qualifiesForFullTeacherPension false .female 30 = false := by decide

/- 原文
第二十条　教师对学校侵犯其合法权益的行为，或者对学校作出的处理不服，可以向市或区县（自治县）教育行政部门提出申诉。教育行政部门应当在接到申诉的三十日内作出处理。
教师对人民政府有关行政部门侵犯其合法权益的行为，可以向同级人民政府或者上一级人民政府有关行政部门提出申诉，同级人民政府或者上一级人民政府有关行政部门应当在三十日内作出处理。属于行政复议、行政诉讼受案范围的，可以依法申请行政复议或提起行政诉讼。
-/

/- 针对学校行为或处理的教师申诉及教育行政部门处理期限。教师因学校侵犯其合法权益或不服学校作出的处理，可以向市或区县（自治县）教育行政部门申诉。教育行政部门应当在接到申诉后三十日内作出处理。 -/
def schoolAppealMeetsGrounds
    (teacher schoolInfringesRights disputesSchoolDecision : Bool) : Bool :=
  teacher && (schoolInfringesRights || disputesSchoolDecision)

def schoolAppealProcessedWithinDeadline (daysSinceReceipt : Nat) : Bool :=
  decide (daysSinceReceipt ≤ 30)

theorem schoolAppealProcessedOnDayThirty :
    schoolAppealMeetsGrounds true false true = true ∧
    schoolAppealProcessedWithinDeadline 30 = true := by decide

example : schoolAppealMeetsGrounds true true false = true := by decide
example : schoolAppealMeetsGrounds true false false = false := by decide
example : schoolAppealProcessedWithinDeadline 31 = false := by decide

end LocalLaw.«重庆市».«重庆市实施《中华人民共和国教师法》办法»
