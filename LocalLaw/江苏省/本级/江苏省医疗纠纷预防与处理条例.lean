import Std

/- 《江苏省医疗纠纷预防与处理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-03-27，施行日 2025-03-27
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
-/

namespace LocalLaw.«江苏省».«本级».«江苏省医疗纠纷预防与处理条例»

/- 原文
第三十七条　医患双方协商、调解不成，或者就和解、调解协议的内容、履行发生争议的，患方当事人可以依法向人民法院提起诉讼。患方当事人也可以在医疗纠纷发生后直接向人民法院提起诉讼。
-/

/- 患方当事人提起诉讼的途径。区分纠纷发生后直接起诉与协商、调解不成或协议争议后的起诉。 -/
def mayBringSuit (disputeOccurred settlementFailed agreementDisputed : Bool) : Bool :=
  disputeOccurred || settlementFailed || agreementDisputed

theorem directSuitAvailable (settlementFailed agreementDisputed : Bool) :
    mayBringSuit true settlementFailed agreementDisputed = true := by
  rfl

example : mayBringSuit true false false = true := by decide
example : mayBringSuit false false false = false := by decide

/- 原文
第五十二条　推行医疗责任保险制度的，医疗机构应当与承保机构签订保险合同明确具体权利义务，并按照保险合同的约定向承保机构支付保险费，保险费按照规定计入成本。
-/

/- 推行责任保险制度时的合同和费用。推行责任保险制度时，应签订明确权利义务的合同，按约付费并依规计入成本。 -/
def meetsInsuranceDuties (schemeApplies contractSpecifiesRightsAndDuties
    premiumPaidAsAgreed premiumRecordedAsCost : Bool) : Bool :=
  !schemeApplies ||
    (contractSpecifiesRightsAndDuties && premiumPaidAsAgreed && premiumRecordedAsCost)

theorem premiumPaymentRequired (contractSpecifiesRightsAndDuties premiumRecordedAsCost : Bool) :
    meetsInsuranceDuties true contractSpecifiesRightsAndDuties false premiumRecordedAsCost =
      false := by
  cases contractSpecifiesRightsAndDuties <;> rfl

example : meetsInsuranceDuties true true true true = true := by decide
example : meetsInsuranceDuties true true true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省医疗纠纷预防与处理条例»
