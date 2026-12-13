import Std

/- 《天津市住房公积金管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2017-06-02，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
-/

namespace LocalLaw.«天津市».«本级».«天津市住房公积金管理条例»

/- 原文
第二十九条　职工申请提取住房公积金账户内的存储余额的，应当按照规定提供相关证明文件。市住房公积金管理中心应当自受理申请之日起三日内作出是否准予提取的决定，并通知申请人。
住房公积金使用
-/

/- 提取证明与受理后处理。职工按规定提供相关证明文件。市住房公积金管理中心须在受理之日起三日内作出是否准予提取的决定，并通知申请人。 -/
-- 仅核对申请人证明义务。未申请时本项义务未触发。
def withdrawalDocumentsCompliant (appliesForWithdrawal requiredProofProvided : Bool) : Bool :=
  !appliesForWithdrawal || requiredProofProvided

example : withdrawalDocumentsCompliant true true = true := rfl
example : withdrawalDocumentsCompliant true false = false := rfl
example : withdrawalDocumentsCompliant false false = true := rfl

def withdrawalHandlingCompliant (decisionDay : Option Nat) (applicantNotified : Bool) : Bool :=
  match decisionDay with
  | none => false
  | some elapsedDays => decide (elapsedDays ≤ 3) && applicantNotified

theorem timelyDecisionAloneInsufficient (elapsedDays : Nat) :
    withdrawalHandlingCompliant (some elapsedDays) false = false := by
  simp [withdrawalHandlingCompliant]

example : withdrawalHandlingCompliant (some 3) true = true := by decide
example : withdrawalHandlingCompliant (some 4) true = false := by decide
example : withdrawalHandlingCompliant none true = false := rfl

/- 原文
第四十一条　职工和市住房公积金管理中心有权督促单位按时履行下列义务：
（一）办理住房公积金的缴存登记或者变更、注销登记；
（二）办理住房公积金账户的设立、转移或者封存；
（三）足额缴存住房公积金。
职工发现所在单位未履行前款义务的，可以向市住房公积金管理中心举报。
-/

/- 职工举报单位未履行义务。职工发现所在单位没有按时履行登记、账户或足额缴存任一类义务时，可以向市住房公积金管理中心举报。 -/
def mayReportToFundCenter (discovered registrationMet accountMet paidInFull : Bool) : Bool :=
  discovered && !(registrationMet && accountMet && paidInFull)

theorem discoveredUnderpaymentReportable (registrationMet accountMet : Bool) :
    mayReportToFundCenter true registrationMet accountMet false = true := by
  simp [mayReportToFundCenter]

example : mayReportToFundCenter true true false true = true := rfl
example : mayReportToFundCenter true true true true = false := rfl
example : mayReportToFundCenter false false true true = false := rfl

end LocalLaw.«天津市».«本级».«天津市住房公积金管理条例»


/- 《天津市住房公积金管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2017-06-02，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
-/

namespace LocalLaw.«天津市».«本级».«天津市住房公积金管理条例».Extra23

/- 原文
第二十三条　本市住房公积金的结算年度、住房公积金缴存比例以及缴存基数的调整年度为当年的7月1日至下一年的6月30日。
-/

/- 公积金结算及调整年度。每年七月一日至次年六月三十日为一年度，以有效月日编码决定归属 -/
def housingFundAccountingYear (calendarYear monthDay : Nat) : Nat :=
  if 701 ≤ monthDay then calendarYear else calendarYear - 1

theorem housingFundYearCutoverBoundary : housingFundAccountingYear 2026 630 = 2025 ∧ housingFundAccountingYear 2026 701 = 2026 := by decide

example : housingFundAccountingYear 2027 101 = 2026 := by decide
example : housingFundAccountingYear 2027 101 ≠ 2027 := by decide

end LocalLaw.«天津市».«本级».«天津市住房公积金管理条例».Extra23
