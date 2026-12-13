import Std

/- 《长春市住房公积金管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2024-12-03，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
-/

namespace LocalLaw.«吉林省».«长春市».«长春市住房公积金管理条例»

/- 原文
第四条　职工个人缴存的住房公积金和职工所在单位为职工缴存的住房公积金，属于职工个人所有。
-/

/- 住房公积金缴存的归属。职工自行缴存或单位为职工缴存的住房公积金均归该职工个人所有。 -/
inductive HousingContribution where
  | employeePaid (employee : Nat)
  | employerPaid (employer employee : Nat)

def article4Owner : HousingContribution → Nat
  | .employeePaid employee => employee
  | .employerPaid _ employee => employee

theorem article4_employerContributionBelongsToEmployee (employer employee : Nat) :
    article4Owner (.employerPaid employer employee) = employee := rfl

example : article4Owner (.employeePaid 3) = 3 := rfl
example : article4Owner (.employerPaid 4 3) ≠ 4 := by decide

/- 原文
第二十二条　单位和职工缴存的住房公积金利息和职工支付的住房公积金贷款利息，按照国家规定的利率计算。
-/

/- 缴存利息与贷款利息的利率来源。单位和职工的缴存利息及职工支付的住房公积金贷款利息均采用国家规定的利率。 -/
inductive HousingInterest where
  | employerDeposit | employeeDeposit | employeeLoan | other

inductive HousingRateSource where
  | national
  deriving DecidableEq

def article22RateSource : HousingInterest → Option HousingRateSource
  | .employerDeposit | .employeeDeposit | .employeeLoan => some .national
  | .other => none

theorem article22_employerDepositUsesNationalRate :
    article22RateSource .employerDeposit = some .national := rfl

example : article22RateSource .employeeLoan = some .national := rfl
example : article22RateSource .other ≠ some .national := by decide

end LocalLaw.«吉林省».«长春市».«长春市住房公积金管理条例»
