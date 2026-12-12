import Std

/- 《广西壮族自治区大数据发展条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2022-11-25，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区大数据发展条例»

/- 原文
第二十二条　政务部门、公共服务组织应当按照国家和自治区有关规定对其收集、产生的公共数据进行评估，科学合理确定共享、开放类型，并定期更新。
大数据主管部门对同级政务部门、公共服务组织确定的公共数据共享、开放类型有异议，经协商不能达成一致意见的，报本级人民政府决定。
-/

/- 第二款关于公共数据共享及开放类型异议的处理。大数据主管部门对同级政务部门或公共服务组织所定的公共数据共享、开放类型有异议且经协商仍未达成一致时，报本级人民政府决定。 -/
def referClassificationToGovernment
    (sameLevelObjection consulted agreementReached : Bool) : Bool :=
  sameLevelObjection && consulted && !agreementReached

theorem classificationDisagreementRequiresUnsuccessfulConsultation
    (consulted agreementReached : Bool) :
    referClassificationToGovernment true consulted agreementReached =
      (consulted && !agreementReached) := rfl

example : referClassificationToGovernment true true false = true := rfl
example : referClassificationToGovernment true false false = false := rfl
example : referClassificationToGovernment true true true = false := rfl

/- 原文
第五十三条　县级以上人民政府及其有关部门鼓励市场主体在依法设立的数据交易场所开展数据交易，市场主体也可以依照法律、法规规定自行交易。政务部门、财政资金保障运行的公共服务组织应当通过依法设立的数据交易场所开展数据交易。
从事数据交易活动的市场主体可以依法自主定价。但执行政府定价、政府指导价的除外。
自治区相关主管部门制定数据交易价格评估导则，构建交易价格评估指标体系。
-/

/- 前两款指定交易场所和自行定价例外。政务部门及财政资金保障运行的公共服务组织开展数据交易时须通过依法设立的数据交易场所。市场主体执行政府定价或政府指导价时，不适用依法自主定价规则。 -/
def mustUseEstablishedVenue
    (governmentDepartment publicServiceOrganization publiclyFundedOperation : Bool) : Bool :=
  governmentDepartment || (publicServiceOrganization && publiclyFundedOperation)

def permitsSelfPricing
    (marketEntity governmentSetPrice governmentGuidedPrice : Bool) : Bool :=
  marketEntity && !(governmentSetPrice || governmentGuidedPrice)

theorem fundedPublicServiceUsesVenueAndGuidedPriceBarsSelfPricing
    (governmentDepartment marketEntity governmentSetPrice : Bool) :
    mustUseEstablishedVenue governmentDepartment true true = true ∧
      permitsSelfPricing marketEntity governmentSetPrice true = false := by
  simp [mustUseEstablishedVenue, permitsSelfPricing]

example : mustUseEstablishedVenue false true true = true := rfl
example : mustUseEstablishedVenue false true false = false := rfl
example : permitsSelfPricing true false false = true := rfl
example : permitsSelfPricing true false true = false := rfl

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区大数据发展条例»
