import Std

/- 《浙江省院前医疗急救条例》
浙江省人民代表大会常务委员会 · 索引公布日 2025-09-26，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
-/

namespace LocalLaw.«浙江省».«本级».«浙江省院前医疗急救条例»

/- 原文
第三十九条　对本省行政区域内需要实施院前医疗急救的患者，因其身份不明确或者无力支付急救费用的，可以按照相关规定由疾病应急救助基金支付相应费用。
鼓励红十字会和各类慈善组织等依法设立相关公益救助项目，对符合条件的患者进行救助。
-/

/- 第一款的应急救助费用。本省行政区域内需要院前医疗急救的患者，身份不明确或者无力支付急救费用，并符合相关规定时，可由基金支付相应费用。 -/
def fundMayPay (inProvince needsPrehospitalCare identityUnknown unableToPay meetsRelatedRules : Bool) : Bool :=
  inProvince && needsPrehospitalCare && (identityUnknown || unableToPay) && meetsRelatedRules

theorem fundPaymentUnderOtherRequirements (identityUnknown unableToPay : Bool) :
    fundMayPay true true identityUnknown unableToPay true = (identityUnknown || unableToPay) := by
  cases identityUnknown <;> cases unableToPay <;> rfl

example : fundMayPay true true true false true = true := rfl
example : fundMayPay true true false true true = true := rfl
example : fundMayPay false true true true true = false := rfl
example : fundMayPay true true true true false = false := rfl

/- 原文
第四十条　县级以上人民政府及有关部门对在院前医疗急救工作中做出突出贡献的单位和个人，按照有关规定给予表彰和奖励。
社会公众实施紧急救护，符合见义勇为奖励条件的，按照有关规定给予表彰和奖励。
-/

/- 表彰和奖励的两条路径。突出贡献的单位或个人可按有关规定得到表彰和奖励。社会公众实施紧急救护并符合见义勇为奖励条件的，按有关规定给予表彰和奖励。 -/
def awardRequired (outstandingContribution publicEmergencyRescue qualifiesForBraveryAward
    meetsRelatedRules : Bool) : Bool :=
  (outstandingContribution || (publicEmergencyRescue && qualifiesForBraveryAward)) &&
    meetsRelatedRules

theorem publicRescueAwardRequiresBothConditions (publicEmergencyRescue qualifiesForBraveryAward : Bool) :
    awardRequired false publicEmergencyRescue qualifiesForBraveryAward true =
      (publicEmergencyRescue && qualifiesForBraveryAward) := by
  cases publicEmergencyRescue <;> cases qualifiesForBraveryAward <;> rfl

example : awardRequired true false false true = true := rfl
example : awardRequired false true true true = true := rfl
example : awardRequired false true false true = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省院前医疗急救条例»
