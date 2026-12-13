import Std

/- 《吉林市住房公积金管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2025-04-15，施行日 2025-04-15
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市住房公积金管理条例»

/- 原文
第三条　本市行政区域内的国家机关、事业单位、社会团体、企业、民办非企业单位、其他经济组织（以下简称单位）及其在职职工均须缴存住房公积金。
-/

/- 本市单位及其在职职工。适用单位类型及其在职职工均有缴存义务 -/
inductive FundUnitKind where
  | stateOrgan | publicInstitution | socialGroup | enterprise
  | privateNonEnterprise | otherEconomicOrganization | other
def unitFundDuty (inCity : Bool) : FundUnitKind → Bool
  | .other => false
  | _ => inCity
def employeeFundDuty (inCity : Bool) (kind : FundUnitKind) (employed : Bool) : Bool :=
  unitFundDuty inCity kind && employed
theorem outsideCityNoArticleThreeDuty (kind : FundUnitKind) (employed : Bool) :
    employeeFundDuty false kind employed = false := by cases kind <;> rfl
example : employeeFundDuty true .enterprise true = true := rfl
example : employeeFundDuty true .enterprise false = false := rfl

/- 原文
第十二条　单位发生合并、分立、撤销、破产或者解散等情况，应当为职工补缴以前欠缴（包括未缴和少缴）的住房公积金，对无力补缴住房公积金的单位，应当依法清理住房公积金缴存情况后方可办理有关手续。
-/

/- 单位变动及欠缴。欠缴须补缴，无力补缴者办理有关手续前须依法清理 -/
def fundArrears (unpaid underpaid : Bool) : Bool := unpaid || underpaid
def makeUpFundArrears (unitChange unpaid underpaid : Bool) : Bool :=
  unitChange && fundArrears unpaid underpaid
def fundClearanceCondition (unitChange arrears unable cleared : Bool) : Bool :=
  !(unitChange && arrears && unable) || cleared
theorem unclearedArrearsBlockProcedures :
    fundClearanceCondition true true true false = false := rfl
example : makeUpFundArrears true false true = true := rfl
example : fundClearanceCondition true true true true = true := rfl
example : makeUpFundArrears true false false = false := rfl

/- 原文
第十三条　职工住房公积金的月缴存额为职工本人上一年度月平均工资乘以职工住房公积金缴存比例。单位为职工缴存的住房公积金的月缴存额为职工本人上一年度月平均工资乘以单位住房公积金缴存比例。
缴存单位应于每年1月31日前持《住房公积金缴存登记证》办理住房公积金年度缴存调整手续。
-/

/- 月缴存额及年度调整。分别按上年月平均工资与各自比例计算，年度调整须持证且在1月31日前 -/
def housingFundMonthlyAmounts (averageWage employeeRate unitRate : Nat) : Nat × Nat :=
  (averageWage * employeeRate, averageWage * unitRate)
def fundAnnualAdjustment (month day : Nat) (certificate : Bool) : Bool :=
  certificate && (month == 1) && decide (0 < day ∧ day < 31)
theorem equalRatesEqualContributions (averageWage rate : Nat) :
    (housingFundMonthlyAmounts averageWage rate rate).1 =
      (housingFundMonthlyAmounts averageWage rate rate).2 := rfl
example : housingFundMonthlyAmounts 2000 2 3 = (4000, 6000) := rfl
example : fundAnnualAdjustment 1 30 true = true := rfl
example : fundAnnualAdjustment 1 31 true = false := rfl

/- 原文
第十七条　每个单位、每个职工只能设一个住房公积金账户。
-/

/- 单位及职工账户。单位和职工各自账户上限为一 -/
def housingFundAccountLimit (accounts : Nat) : Bool := decide (accounts ≤ 1)
theorem twoAccountsExceedLimit (extra : Nat) :
    housingFundAccountLimit (extra + 2) = false := by
  unfold housingFundAccountLimit
  simp
example : housingFundAccountLimit 1 = true := rfl
example : housingFundAccountLimit 2 = false := rfl

/- 原文
第二十条　单位发生撤销、破产或者解散等情况，欠缴职工的住房公积金本息须按所欠职工工资对待，依法优先清偿。
-/

/- 单位终止情形。撤销、破产、解散等情形下欠缴本息按所欠工资依法优先清偿 -/
def wagePriorityForFund (unitTermination : Bool) (principal interest : Nat) : Bool :=
  unitTermination && decide (0 < principal + interest)
theorem noAmountsNoFundPriority (termination : Bool) :
    wagePriorityForFund termination 0 0 = false := by cases termination <;> rfl
example : wagePriorityForFund true 10 1 = true := rfl
example : wagePriorityForFund false 10 1 = false := rfl

end LocalLaw.«吉林省».«吉林市».«吉林市住房公积金管理条例»
