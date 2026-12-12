import Std

/- 《义乌国际贸易综合改革试验区条例》
浙江省人民代表大会常务委员会 · 索引公布日 2019-11-29，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
-/

namespace LocalLaw.«浙江省».«本级».«义乌国际贸易综合改革试验区条例»

/- 原文
第二十五条　金融机构和依法获得跨境支付业务资质的非银行支付机构，可以按照规定为跨境电子商务提供跨境本外币支付结算服务。
-/

/- 跨境电子商务支付结算。金融机构或有相应资质的非银行支付机构可以按照规定提供服务。 -/
inductive PaymentProvider where
  | financialInstitution
  | nonbankPaymentInstitution (qualified : Bool)

def paymentPermitted (provider : PaymentProvider) (compliesWithRules : Bool) : Bool :=
  match provider with
  | .financialInstitution => compliesWithRules
  | .nonbankPaymentInstitution qualified => qualified && compliesWithRules

theorem unqualifiedNonbankExcluded (compliesWithRules : Bool) :
    paymentPermitted (.nonbankPaymentInstitution false) compliesWithRules = false := rfl

example : paymentPermitted (.nonbankPaymentInstitution true) true = true := rfl
example : paymentPermitted .financialInstitution false = false := rfl

/- 原文
第三十六条　法律、行政法规和国务院在国际贸易综合改革方面有新的改革要求和举措的，按照新的规定执行。
义乌试验区管委会可以依照本条例，根据国际贸易综合改革需要制定具体办法。
-/

/- 国际贸易综合改革的新规定。法律、行政法规和国务院有新的相关改革要求和举措时，执行新的规定。 -/
def applyNewReformRules (statute regulation stateCouncil : Bool) : Bool :=
  statute || regulation || stateCouncil

theorem stateCouncilRuleTriggers (statute regulation : Bool) :
    applyNewReformRules statute regulation true = true := by
  cases statute <;> cases regulation <;> rfl

example : applyNewReformRules false false true = true := rfl
example : applyNewReformRules false false false = false := rfl

end LocalLaw.«浙江省».«本级».«义乌国际贸易综合改革试验区条例»
