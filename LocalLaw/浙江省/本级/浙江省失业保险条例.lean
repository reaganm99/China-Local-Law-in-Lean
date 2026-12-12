import Std

/- 《浙江省失业保险条例》
浙江省人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
-/

namespace LocalLaw.«浙江省».«本级».«浙江省失业保险条例»

/- 原文
第九条　失业保险基金用于下列支出：
（一）失业保险金；
（二）领取失业保险金期间应当缴纳的职工基本医疗保险费；
（三）领取失业保险金期间死亡的失业人员的丧葬补助金和由其供养的配偶、直系亲属的抚恤金；
（四）职业培训、职业介绍等促进再就业的补贴；
（五）国家规定可以开支的其他费用。
用于前款第四项促进再就业补贴的经费不超过当年筹集的失业保险基金总额的百分之二十，具体使用办法由省人民政府规定。
-/

/- 促进再就业补贴支出。用同一金额单位核对补贴经费与当年筹集基金总额的百分之二十上限。 -/
def reemploymentSpendingWithinCap (spending annualReceipts : Nat) : Prop :=
  spending * 5 ≤ annualReceipts

theorem reemployment_spending_aggregate_within_cap (first second firstReceipts secondReceipts : Nat)
    (hFirst : reemploymentSpendingWithinCap first firstReceipts)
    (hSecond : reemploymentSpendingWithinCap second secondReceipts) :
    reemploymentSpendingWithinCap (first + second) (firstReceipts + secondReceipts) := by
  unfold reemploymentSpendingWithinCap at *
  omega

example : reemploymentSpendingWithinCap 20 100 := by
  unfold reemploymentSpendingWithinCap
  decide

example : ¬ reemploymentSpendingWithinCap 21 100 := by
  unfold reemploymentSpendingWithinCap
  decide

/- 原文
第十七条　失业保险费应当以货币形式全额缴纳，非因不可抗力等法定事由不得缓缴、减免，不得以实物或者其他形式抵缴。
-/

/- 失业保险费缴纳。区分货币全额缴纳与具备法定事由时的缓缴或减免，实物和其他形式均不得抵缴。 -/
inductive InsurancePaymentMode where
  | fullMoney
  | deferral
  | reduction
  | inKindOffset
  | otherOffset

def paymentModePermitted (mode : InsurancePaymentMode) (statutoryReason : Bool) : Bool :=
  match mode with
  | .fullMoney => true
  | .deferral | .reduction => statutoryReason
  | .inKindOffset | .otherOffset => false

theorem insurance_offset_disallowed (statutoryReason : Bool) :
    paymentModePermitted .inKindOffset statutoryReason = false ∧
      paymentModePermitted .otherOffset statutoryReason = false :=
  ⟨rfl, rfl⟩

example : paymentModePermitted .deferral true = true := rfl
example : paymentModePermitted .reduction false = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省失业保险条例»
