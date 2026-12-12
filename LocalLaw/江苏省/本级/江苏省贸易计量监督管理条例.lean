import Std

/- 《江苏省贸易计量监督管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-01-14，施行日 2025-01-14
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
-/

namespace LocalLaw.«江苏省».«本级».«江苏省贸易计量监督管理条例»

/- 原文
第十一条　经营者在经营商品或者提供服务时，凡以商品、服务的量值作为结算依据的，应当使用计量器具测量量值，不得估量计费，但不具备计量条件并经贸易当事人同意的除外。
-/

/- 以商品、服务量值作为结算依据的交易。适用估量计费例外须同时缺乏计量条件并经贸易当事人同意。 -/
def estimationException (measurementAvailable partiesConsent : Bool) : Bool :=
  !measurementAvailable && partiesConsent
def mustMeasure (quantityBased measurementAvailable partiesConsent : Bool) : Bool :=
  quantityBased && !estimationException measurementAvailable partiesConsent
theorem consent_alone_does_not_exempt (consent : Bool) :
    mustMeasure true true consent = true := rfl
example : mustMeasure true false false = true := by decide
example : mustMeasure true false true = false := by decide

/- 原文
第十九条　经营者在经营活动中，发生商品量、服务量短缺的，应当给用户、消费者补足缺量或者补偿损失。
销售者在补足缺量或者补偿损失后，属于生产者、供货者责任的，销售者有权追偿。
经营者在经营活动中，有计量欺诈行为的，应当按照有关法律、法规关于欺诈行为的赔偿规定，予以赔偿。
-/

/- 商品量、服务量短缺后的追偿。销售者已经补足缺量或者补偿损失，且属于生产者或供货者责任时，有权追偿。 -/
def maySeekRecourse (shortfall replenished compensated producerResponsible supplierResponsible : Bool) : Bool :=
  shortfall && (replenished || compensated) && (producerResponsible || supplierResponsible)
theorem recourse_requires_prior_remedy (shortfall producer supplier : Bool) :
    maySeekRecourse shortfall false false producer supplier = false := by
  cases shortfall <;> rfl
example : maySeekRecourse true false true false true = true := by decide
example : maySeekRecourse true true false false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省贸易计量监督管理条例»
