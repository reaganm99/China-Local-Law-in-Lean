import Std

/- 《包头市专业技术人员继续教育条例》
包头市人民代表大会常务委员会 · 索引公布日 1999-02-04，施行日 1999-02-04
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市专业技术人员继续教育条例»

/- 原文
第八条　继续教育经费通过多种渠道投入和筹集；
（一）市人民政府要将继续教育行政主管部门所需经费，列入本级年度财政预算；
（二）企业事业单位应当对继续教育经费做出专项安排，额度不低于专业技术人员工资总额的1.5%；
（三）鼓励社会组织和个人资助继续教育事业。
-/

/- 第二项企业事业单位专项经费额度。以相同货币单位计量专项经费和专业技术人员工资总额，按百分之一点五核验最低额度。 -/
def meetsFundingFloor (funding payroll : Nat) : Prop :=
  3 * payroll ≤ 200 * funding

theorem fundingFloorAtTwoHundred (funding : Nat) :
    meetsFundingFloor funding 200 ↔ 3 ≤ funding := by
  unfold meetsFundingFloor
  omega

example : meetsFundingFloor 3 200 := by unfold meetsFundingFloor; decide
example : ¬ meetsFundingFloor 2 200 := by unfold meetsFundingFloor; decide

/- 原文
第十条　专业技术人员接受继续教育享有以下权利：
（一）高、中级职称的专业技术人员每年接受继续教育的时间累计不少于七十二学时，初级职称的专业技术人员累计不少于四十二学时。继续教育的实施周期为三年，一个周期内接受继续教育的时间可以集中使用或者分散使用；
（二）专业技术人员按规定接受继续教育期间享有与在岗人员同等待遇；
（三）按规定享受由单位或者有关部门提供的学习费用和其他条件。
-/

/- 第一项不同职称的学时标准。分别形式化高、中级与初级职称的年度累计学时标准。 -/
inductive ProfessionalGrade where
  | senior | intermediate | junior

def minimumEducationHours : ProfessionalGrade → Nat
  | .senior | .intermediate => 72
  | .junior => 42

def meetsAnnualHoursStandard (grade : ProfessionalGrade) (hours : Nat) : Prop :=
  minimumEducationHours grade ≤ hours

theorem hoursBetweenListedThresholds (hours : Nat) (lower : 42 ≤ hours) (upper : hours < 72) :
    meetsAnnualHoursStandard .junior hours ∧
    ¬ meetsAnnualHoursStandard .intermediate hours ∧
    ¬ meetsAnnualHoursStandard .senior hours := by
  exact ⟨lower, Nat.not_le_of_gt upper, Nat.not_le_of_gt upper⟩

example : meetsAnnualHoursStandard .junior 42 := by unfold meetsAnnualHoursStandard; decide
example : ¬ meetsAnnualHoursStandard .senior 71 := by unfold meetsAnnualHoursStandard; decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市专业技术人员继续教育条例»
