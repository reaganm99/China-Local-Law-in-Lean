import Std

/- 《江苏省民用航空条例》
江苏省人民代表大会常务委员会 · 索引公布日 2017-01-18，施行日 2017-07-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
-/

namespace LocalLaw.«江苏省».«本级».«江苏省民用航空条例»

/- 原文
第二十四条　运输机场地区零售、餐饮、航空地面服务等经营性业务，机场管理机构可以按照国家规定有偿转让经营权。机场管理机构应当按照公平竞争、满足大众消费需求的原则，与取得经营权的零售、餐饮等经营者签订协议，明确服务标准、价格水平、安全规范和责任等事项。
-/

/- 第二句的零售、餐饮经营协议。检验取得经营权后订约的公平竞争与大众消费原则及规定事项 -/
def concessionAgreementMeetsObligation
    (hasOperatingRight agreementSigned fairCompetition meetsPublicDemand
      serviceStandards priceLevel safetyTerms allocationOfResponsibility : Bool) : Bool :=
  !hasOperatingRight ||
    (agreementSigned && fairCompetition && meetsPublicDemand && serviceStandards &&
      priceLevel && safetyTerms && allocationOfResponsibility)

theorem agreementMissingPriceFails
    (signed fair demand standards safety responsibility : Bool) :
    concessionAgreementMeetsObligation true signed fair demand standards false safety responsibility =
      false := by
  simp [concessionAgreementMeetsObligation, Bool.and_assoc]

example : concessionAgreementMeetsObligation true true true true true true true true = true := by decide
example : concessionAgreementMeetsObligation true true true false true true true true = false := by decide

/- 原文
第五十九条　违反本条例规定的违法行为，有关法律、法规已有处罚规定的，按照有关规定实施行政处罚。
违反本条例第十三条规定，机场管理机构、航空运输企业以及其他驻场单位不按照有关规定提供相应服务的，按照《中华人民共和国民用航空法》、国务院《民用机场管理条例》的规定处理。
-/

/- 第一款的处罚衔接。对违反本条例的违法行为，判定已有法律法规处罚规定的适用路径 -/
def applyExistingPenaltyProvision (violatesOrdinance hasExistingPenaltyProvision : Bool) : Bool :=
  violatesOrdinance && hasExistingPenaltyProvision

theorem existingPenaltyRouteRequiresBoth (violates existing : Bool)
    (applies : applyExistingPenaltyProvision violates existing = true) :
    violates = true ∧ existing = true := by
  simpa [applyExistingPenaltyProvision] using applies

example : applyExistingPenaltyProvision true true = true := by decide
example : applyExistingPenaltyProvision true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省民用航空条例»
