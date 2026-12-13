import Std

/- 《沈阳市住房公积金管理条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2003-12-15
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市住房公积金管理条例»

/- 原文
第十五条　职工按照市人民政府规定的最低工资标准领取工资的，职工个人可以免缴住房公积金，职工所在单位应当以市人民政府规定的最低工资标准为基数，按照规定的缴存比例为职工缴存住房公积金。
-/

/- 领取市定最低工资时的公积金缴存。领取市定最低工资时存在职工个人免缴选择，单位仍按该工资基数和规定比例为职工缴存。 -/
def minimumWageEmployerTerms (wage minimum prescribedRate : Nat)
    (_employeeWaives : Bool) : Option (Nat × Nat) :=
  if wage = minimum then some (minimum, prescribedRate) else none

theorem minimumWageEmployerTermsIndependentOfWaiver (wage minimum prescribedRate : Nat)
    (employeeWaives : Bool) (atMinimum : wage = minimum) :
    minimumWageEmployerTerms wage minimum prescribedRate employeeWaives =
      some (minimum, prescribedRate) := by
  simp [minimumWageEmployerTerms, atMinimum]

example : minimumWageEmployerTerms 2000 2000 5 true = some (2000, 5) := rfl
example : minimumWageEmployerTerms 2001 2000 5 true = none := rfl

end LocalLaw.«辽宁省».«沈阳市».«沈阳市住房公积金管理条例»


/- 《沈阳市住房公积金管理条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2003-12-15
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市住房公积金管理条例».Extra6

/- 原文
第六条　职工个人缴存的住房公积金和职工所在单位为职工缴存的住房公积金，属于职工个人所有。
-/

/- 公积金个人所有权范围。职工个人缴存及单位为其缴存的公积金均归该职工个人 -/
inductive HousingContributionSource where
  | employee | employerForEmployee | other

def employeeOwnsHousingContribution (source : HousingContributionSource) (employeeIdentified : Bool) : Bool :=
  employeeIdentified && match source with
  | .employee | .employerForEmployee => true
  | .other => false

theorem employerHousingContributionOwnedByEmployee :
    employeeOwnsHousingContribution .employerForEmployee true = true := by decide

example : employeeOwnsHousingContribution .employee true = true := by decide
example : employeeOwnsHousingContribution .other true = false := by decide

/- 原文
第十二条　新参加工作的职工从参加工作的第二个月开始缴存住房公积金，月缴存额为职工本人当月工资乘以职工住房公积金缴存比例。单位新调入的职工从调入单位发放工资之日起缴存住房公积金，月缴存额为职工本人当月工资乘以职工住房公积金缴存比例。
-/

/- 缴存开始条件与月缴存额。新参加工作者自第二个月缴存，调入者自调入单位发放工资起缴存，月额按当月工资乘缴存比例计算 -/
def employmentContributionDue (transfer employerPaidWages : Bool) (employmentMonth : Nat) : Bool :=
  if transfer then employerPaidWages else decide (2 ≤ employmentMonth)

def monthlyContributionScaled (wage rateNumerator : Nat) : Nat := wage * rateNumerator

theorem newEmploymentSecondMonth :
    employmentContributionDue false true 1 = false ∧ employmentContributionDue false true 2 = true := by decide

example : employmentContributionDue true true 1 = true := by decide
example : employmentContributionDue true false 2 = false := by decide
example : monthlyContributionScaled 4000 1 = 400 * 10 := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市住房公积金管理条例».Extra6
