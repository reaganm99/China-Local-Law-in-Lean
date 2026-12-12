import Std

/- 《宁夏回族自治区保护消费者合法权益条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-03-26
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区保护消费者合法权益条例»

/- 原文
第十五条　从事供电、供水、供热、供气的经营者，应当严格按照计量标准、价格收取费用，定期对设备进行检查维护，保证设备正常使用。不得限定消费者向其指定的经营者购买商品；不得擅自增加收费项目或者提高收费标准；不得强制消费者代收费用。
因计量不准或者不按规定标准而多收的费用，应当退还消费者。因所供电、水、热、气的质量不合格而造成消费者财产损失和人身损害的，应当赔偿消费者的损失。
-/

/- 供电、供水、供热、供气多收费退还。计量不准或不按规定标准导致多收费用的，退还消费者。 -/
def utilityRefundDue (overcharged inaccurateMeasurement departedFromStandard : Bool) : Bool :=
  overcharged && (inaccurateMeasurement || departedFromStandard)

theorem noUtilityRefundWithoutOvercharge (measurement standard : Bool) :
    utilityRefundDue false measurement standard = false := by
  rfl

example : utilityRefundDue true false true = true := by decide
example : utilityRefundDue false true true = false := by decide

/- 原文
第二十四条　县级以上人民政府及有关部门应当支持消费者协会和其他消费者组织开展工作。为消费者协会提供必要的经费和工作条件，保障其职责的正常履行。
对消费者协会提出的查询，有关部门应当在15日内作出答复；拒不答复的，消费者协会可向有关部门的本级人民政府或者上级机关报告，也可向社会披露。
-/

/- 有关部门答复消费者协会查询。有关部门应在十五日内答复消费者协会查询。 -/
def associationReplyTimely (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 15

theorem associationReplyDeadlineBoundary :
    associationReplyTimely 15 ∧ ¬ associationReplyTimely 16 := by
  unfold associationReplyTimely
  decide

example : associationReplyTimely 14 := by unfold associationReplyTimely; decide
example : ¬ associationReplyTimely 20 := by unfold associationReplyTimely; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区保护消费者合法权益条例»
