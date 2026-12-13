import Std

/- 《重庆市消费者权益保护条例》
重庆市人民代表大会常务委员会 · 索引公布日 1998-03-28，施行日 1998-07-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
-/

namespace LocalLaw.«重庆市».«本级».«重庆市消费者权益保护条例»

/- 原文
第三十二条　消费者协会和其他消费者组织，是依法成立的对商品和服务进行社会监督的保护消费者合法权益的社会团体。
-/

/- 消费者组织性质。消费者协会等为依法成立、对商品及服务实施社会监督并保护消费者权益的社会团体。 -/
def consumerOrganizationMandate (legallyEstablished socialAssociation oversightOfGoods oversightOfServices protectsConsumerRights : Bool) : Bool :=
  legallyEstablished && socialAssociation && oversightOfGoods && oversightOfServices && protectsConsumerRights

theorem consumerOrganizationMandateIff (legallyEstablished socialAssociation oversightOfGoods oversightOfServices protectsConsumerRights : Bool) :
    consumerOrganizationMandate legallyEstablished socialAssociation oversightOfGoods oversightOfServices protectsConsumerRights = true ↔ legallyEstablished = true ∧ socialAssociation = true ∧ oversightOfGoods = true ∧ oversightOfServices = true ∧ protectsConsumerRights = true := by
  simp [consumerOrganizationMandate, Bool.and_eq_true, and_assoc]

example : consumerOrganizationMandate true true true true true = true := by decide
example : consumerOrganizationMandate false true true true true = false := by decide
example : consumerOrganizationMandate true false true true true = false := by decide
example : consumerOrganizationMandate true true false true true = false := by decide
example : consumerOrganizationMandate true true true false true = false := by decide
example : consumerOrganizationMandate true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市消费者权益保护条例»
