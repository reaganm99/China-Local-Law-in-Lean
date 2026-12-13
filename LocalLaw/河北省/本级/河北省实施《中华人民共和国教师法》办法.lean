import Std

/- 《河北省实施《中华人民共和国教师法》办法》
河北省人民代表大会常务委员会 · 索引公布日 1995-12-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国教师法》办法»

/- 原文
第九条　享受专业奖学金或者助学金的师范专业毕业生，必须到学校或者其他教育机构中从事教育教学工作，履行国家规定的教育教学服务年限。
-/

/- 师范专业毕业生的教育教学服务。师范专业毕业生如享受专业奖学金或助学金，则须在学校或其他教育机构从事教育教学并履行国家规定的服务年限。 -/
inductive TeachingServiceSite where
  | school | otherEducationInstitution | other
  deriving DecidableEq

def teachingServiceRequired (normalProgramGraduate scholarship grant : Bool) : Bool :=
  normalProgramGraduate && (scholarship || grant)

def teachingServiceFulfilled (site : TeachingServiceSite) (teaches : Bool)
    (completedYears requiredYears : Nat) : Bool :=
  (decide (site = .school) || decide (site = .otherEducationInstitution)) &&
    teaches && decide (requiredYears ≤ completedYears)

theorem GrantRecipientMayServeAtOtherEducationInstitution (years : Nat) :
    teachingServiceRequired true false true = true ∧
    teachingServiceFulfilled .otherEducationInstitution true years years = true := by
  simp [teachingServiceRequired, teachingServiceFulfilled]

example : teachingServiceRequired true true false = true := by decide
example : teachingServiceFulfilled .other true 5 5 = false := by decide
example : teachingServiceFulfilled .school true 4 5 = false := by decide

/- 原文
第四十一条　教师对学校或者其他教育机构侵犯其合法权益的，对学校和其他教育机构做出的处理不服的，可以向其主管部门或者当地教育行政部门提出申诉，主管部门或者教育行政部门应当在接到申诉的三十日内，作出处理。
教师认为当地人民政府有关部门侵犯其权利时，可以向同级人民政府或者上一级人民政府有关部门提出申诉，同级人民政府或者上一级人民政府有关部门应当按有关规定作出处理。
-/

/- 针对学校或其他教育机构的教师申诉。教育机构侵犯教师合法权益或者教师不服教育机构处理的，可以向主管部门或当地教育行政部门申诉；受理部门应当在接到申诉后三十日内处理。 -/
inductive InstitutionAppealRecipient where
  | supervisingDepartment | localEducationDepartment | other
  deriving DecidableEq

def institutionAppealAvailable (rightsInfringed contestsDisposition : Bool)
    (recipient : InstitutionAppealRecipient) : Bool :=
  (rightsInfringed || contestsDisposition) &&
    (decide (recipient = .supervisingDepartment) ||
      decide (recipient = .localEducationDepartment))

def institutionAppealTimely (daysSinceReceipt : Nat) : Bool :=
  decide (daysSinceReceipt ≤ 30)

theorem SupervisingDepartmentMayResolveOnDayThirty :
    institutionAppealAvailable false true .supervisingDepartment = true ∧
    institutionAppealTimely 30 = true := by decide

example : institutionAppealAvailable true false .localEducationDepartment = true := by decide
example : institutionAppealAvailable true false .other = false := by decide
example : institutionAppealTimely 31 = false := by decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国教师法》办法»
