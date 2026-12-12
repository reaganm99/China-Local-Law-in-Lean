import Std

/- 《新疆维吾尔自治区人民调解条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2022-10-06，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区人民调解条例»

/- 原文
第二十五条　人民调解委员会不得受理调解下列纠纷：
（一）法律、法规规定只能由专门机关管辖处理的纠纷；
（二）法律、法规禁止采用人民调解方式解决的纠纷；
（三）人民法院、有关行政机关、仲裁机构已经受理（委托调解的除外）或者解决的纠纷；
（四）一方当事人明确拒绝调解的纠纷。
-/

/- 人民调解不予受理条件。检查专属管辖、法定禁止、有关机构已受理或已解决，以及当事人拒绝等条件。委托调解例外只适用于已经受理的情形。 -/
def barredFromMediation (exclusiveJurisdiction prohibited accepted resolved referred refused : Bool) : Bool :=
  resolved || exclusiveJurisdiction || prohibited || (accepted && !referred) || refused

theorem resolved_dispute_barred_even_if_referred
    (exclusiveJurisdiction prohibited accepted refused : Bool) :
    barredFromMediation exclusiveJurisdiction prohibited accepted true true refused = true := rfl

example : barredFromMediation false false true false true false = false := rfl
example : barredFromMediation false false true false false false = true := rfl

/- 原文
第三十条　人民调解委员会调解民间纠纷，一般在受理纠纷之日起三十日内调结。需要专家咨询或者鉴定的，专家咨询或者鉴定时间不计入调解期限。因特殊情况需要延长期限的，人民调解员和双方当事人可以约定延长调解期限。超过调解期限未达成调解协议的，视为调解不成。
-/

/- 调解期间与逾期后果。从实际经过日数中扣除不计入期限且已去重的咨询或鉴定日数，加计依条文有效约定的延长日数。仅在超期且未达成协议时视为调解不成。 -/
def deemedUnsuccessful (elapsed excluded extension : Nat) (agreement : Bool) : Prop :=
  30 + extension < elapsed - excluded ∧ agreement = false

theorem adjusted_day_thirty_within_deadline (elapsed excluded : Nat)
    (h : elapsed - excluded = 30) :
    ¬ deemedUnsuccessful elapsed excluded 0 false := by
  intro hFailure
  unfold deemedUnsuccessful at hFailure
  rw [h] at hFailure
  exact (Nat.lt_irrefl 30) hFailure.1

example : deemedUnsuccessful 36 3 2 false := by
  unfold deemedUnsuccessful
  decide
example : ¬ deemedUnsuccessful 35 3 2 false := by
  unfold deemedUnsuccessful
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区人民调解条例»
