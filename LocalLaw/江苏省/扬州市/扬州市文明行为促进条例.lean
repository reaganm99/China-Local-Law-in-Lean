import Std

/- 《扬州市文明行为促进条例》
扬州市人民代表大会常务委员会 · 索引公布日 2023-06-12，施行日 2023-06-12
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市文明行为促进条例»

/- 原文
第十九条　公民应当文明经营，自觉遵守下列规范：
（一）诚实守信，履行法定和约定义务；
（二）不设定不公平、不合理的交易条件，不强制交易；
（三）不作虚假或者引人误解的宣传；
（四）不销售假冒伪劣商品，不侵害消费者合法权益；
（五）不违反规定摆摊设点、出店经营，保持门前整洁卫生；
（六）不采用发出高噪声的方法招揽顾客。
-/

/- 文明经营规范中交易条件、交易方式和宣传的要求。不得设定不公平或不合理的交易条件，不得强制交易，不得作虚假或引人误解的宣传。 -/
def compliesWithTradingAndPromotionRules (unfairTerms unreasonableTerms forcedTransaction
    falsePromotion misleadingPromotion : Bool) : Bool :=
  !(unfairTerms || unreasonableTerms || forcedTransaction || falsePromotion || misleadingPromotion)

theorem misleadingPromotionViolatesCivilBusinessRules :
    compliesWithTradingAndPromotionRules false false false false true = false := by
  decide

example : compliesWithTradingAndPromotionRules false false false false false = true := by decide
example : compliesWithTradingAndPromotionRules false true false false false = false := by decide

/- 原文
第四十一条　违反本条例规定受到行政处罚，拒不履行处罚决定的，作出处罚决定的行政执法部门除依法进行处理外，应当将处罚决定作为当事人个人信用信息予以记录。
-/

/- 行政处罚决定的个人信用信息记录。违反本条例受到行政处罚且拒不履行处罚决定的，作出处罚决定的行政执法部门应当按规定记录该决定。 -/
def creditRecordingRequired (violatesThisRegulation receivedAdministrativePenalty
    refusesToComplyWithDecision : Bool) : Bool :=
  violatesThisRegulation && receivedAdministrativePenalty && refusesToComplyWithDecision

theorem noRefusalDoesNotTriggerCreditRecording :
    creditRecordingRequired true true false = false := by
  decide

example : creditRecordingRequired true true true = true := by decide
example : creditRecordingRequired false true true = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市文明行为促进条例»
