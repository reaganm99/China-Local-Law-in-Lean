import Std

/- 《广西壮族自治区旅游条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-07-21
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区旅游条例»

/- 原文
第十条　旅游者与旅游经营者发生纠纷时，可以通过下列途径解决：
（一）与旅游经营者协商和解；
（二）向相关主管部门、旅游投诉受理机构或者消费者权益保护组织投诉；
（三）向有关调解组织申请调解；
（四）旅游合同中约定有仲裁条款或者有书面仲裁协议的，提请仲裁机构仲裁；
（五）向人民法院提起诉讼；
（六）法律、法规规定的其他途径。
-/

/- 旅游纠纷的仲裁途径。旅游者与旅游经营者发生纠纷，且旅游合同含仲裁条款或有书面仲裁协议时，可提请仲裁。 -/
def arbitrationAvailable (dispute contractClause writtenAgreement : Bool) : Bool :=
  dispute && (contractClause || writtenAgreement)

theorem arbitrationRequiresOneBasis : arbitrationAvailable true false false = false := rfl

example : arbitrationAvailable true false true = true := rfl
example : arbitrationAvailable false true true = false := rfl

/- 原文
第四十一条　旅行社与旅游者订立旅游合同，应当明确服务项目、标准、价格、违约责任等事项，增加合同约定之外的其他服务，应当征得旅游者的书面同意。
旅行社与旅游者订立旅游合同，可以使用旅游主管部门和工商行政管理部门共同推荐的格式合同示范文本。
-/

/- 旅行社在旅游合同以外增加服务。旅行社增加合同约定之外的其他服务，应取得旅游者书面同意。 -/
def additionalServicesComply (outsideContract writtenConsent : Bool) : Bool :=
  !outsideContract || writtenConsent

theorem additionalServicesNeedWrittenConsent (consent : Bool) :
    additionalServicesComply true consent = consent := rfl

example : additionalServicesComply true true = true := rfl
example : additionalServicesComply true false = false := rfl

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区旅游条例»
