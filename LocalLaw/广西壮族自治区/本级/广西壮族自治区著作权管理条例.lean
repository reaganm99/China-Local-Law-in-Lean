import Std

/- 《广西壮族自治区著作权管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2010-09-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区著作权管理条例»

/- 原文
第九条　使用他人的作品，除法律另有规定外，应当向著作权人支付报酬。合同约定付酬标准的，按合同执行；合同未约定标准的，按国家规定的付酬标准执行。
作品使用者应当自作品使用或者发表之日起六个月（报社三个月）内向著作权人支付报酬。双方另有约定的除外。
作品使用者向著作权人支付报酬时，著作权人姓名（名称）、地址不明的，应当在一个月内将报酬交中国著作权使用报酬收转中心指定的单位转递著作权人。
-/

/- 作品使用报酬的标准与一般期限。在应付报酬的情形下，有合同标准时按合同执行；无约定标准时按国家标准执行。双方另有期限约定时按约定，其余情形报社三个月、其他使用者六个月。 -/
def remunerationRate (contractRate : Option Nat) (nationalRate : Nat) : Nat :=
  contractRate.getD nationalRate

def remunerationDeadline (newspaper : Bool) (agreedMonths : Option Nat) : Nat :=
  agreedMonths.getD (if newspaper then 3 else 6)

def remunerationOnTime (newspaper : Bool) (agreedMonths : Option Nat)
    (elapsedMonths : Nat) : Bool :=
  decide (elapsedMonths ≤ remunerationDeadline newspaper agreedMonths)

theorem fourMonthPaymentDependsOnNewspaperStatus (newspaper : Bool) :
    remunerationOnTime newspaper none 4 = !newspaper := by
  cases newspaper <;> rfl

example : remunerationOnTime true (some 5) 5 = true := by decide
example : remunerationOnTime false none 7 = false := by decide

/- 原文
第二十二条　著作权行政管理部门应当在收到申请书之日起十五日内决定是否受理，并书面通知申请人。对不予受理的，应当说明理由。
-/

/- 查处申请受理决定与通知。自收到申请书之日起十五日内决定是否受理，并书面通知申请人。不予受理的须说明理由。 -/
def intakeProcedureComplete (decisionDays : Nat)
    (accepted writtenNotice reasonsGiven : Bool) : Bool :=
  decide (decisionDays ≤ 15) && writtenNotice && (accepted || reasonsGiven)

theorem refusalRequiresWrittenNoticeAndReasons (days : Nat) (notice reasons : Bool)
    (h : intakeProcedureComplete days false notice reasons = true) :
    notice = true ∧ reasons = true := by
  cases notice <;> cases reasons <;> simp_all [intakeProcedureComplete]

example : intakeProcedureComplete 15 false true true = true := by decide
example : intakeProcedureComplete 16 true true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区著作权管理条例»
