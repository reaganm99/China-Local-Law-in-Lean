import Std

/- 《浙江省反不正当竞争条例》
浙江省人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
-/

namespace LocalLaw.«浙江省».«本级».«浙江省反不正当竞争条例»

/- 原文
第十一条　经营者不得对下列信息作虚假或者引人误解的商业宣传，欺骗、误导消费者或者相关公众：
（一）经营者的商业信誉；
（二）商品的性能、功能（功效）、工艺、质量、用途、产地、成分、售后服务等；
（三）商品的交易额、成交量、预约量、市场占有率等；
（四）商品的收藏量、点赞量、投票量、关注量、转发量、浏览量等；
（五）商品的用户评价、曾获荣誉、品牌历史或者来源等；
（六）有关经营者和商品的其他信息。
-/

/- 经营者面向消费者或相关公众的商业宣传。模型按条文六类列举标的记录受规制信息，分别检查虚假或引人误解以及欺骗或误导。 -/
inductive PublicitySubject where
  | commercialReputation
  | productAttributes
  | transactionMetrics
  | engagementMetrics
  | evaluationOrBrand
  | otherOperatorOrProductInformation
  | unrelated

def coveredPublicitySubject : PublicitySubject → Bool
  | .unrelated => false
  | _ => true

def publicityProhibited (subject : PublicitySubject) (operator commercial falseClaim
    misleadingClaim deceivesConsumersOrPublic misleadsConsumersOrPublic : Bool) : Bool :=
  operator && commercial && coveredPublicitySubject subject &&
    (falseClaim || misleadingClaim) && (deceivesConsumersOrPublic || misleadsConsumersOrPublic)

theorem misleadingPublicityCanTriggerProhibition (subject : PublicitySubject) :
    publicityProhibited subject true true false true false true =
      coveredPublicitySubject subject := by
  cases subject <;> rfl

example : publicityProhibited .engagementMetrics true true false true false true = true := by decide
example : publicityProhibited .commercialReputation true true true false false false = false := by decide

/- 原文
第十三条　经营者明知或者应知其他经营者进行虚假或者引人误解的商业宣传，而为其提供组织、策划、制作、发布等服务或者提供经营场所、工具等条件的，应当认定为帮助其他经营者进行虚假或者引人误解的商业宣传的行为。
-/

/- 帮助其他经营者实施虚假或者引人误解的商业宣传。分别记录明知或应知、他人的商业宣传性质以及提供服务或条件。 -/
def advertisingAssistance (operator otherOperator commercial falseClaim misleadingClaim
    knows shouldKnow providesServices providesConditions : Bool) : Bool :=
  operator && otherOperator && commercial && (falseClaim || misleadingClaim) &&
    (knows || shouldKnow) && (providesServices || providesConditions)

theorem constructiveKnowledgeWithServicesSuffices (falseClaim misleadingClaim : Bool) :
    advertisingAssistance true true true falseClaim misleadingClaim false true true false =
      (falseClaim || misleadingClaim) := by
  cases falseClaim <;> cases misleadingClaim <;> rfl

example : advertisingAssistance true true true false true false true true false = true := by decide
example : advertisingAssistance true true true true false true false false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省反不正当竞争条例»
