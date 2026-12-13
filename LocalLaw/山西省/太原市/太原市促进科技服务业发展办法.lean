import Std

/- 《太原市促进科技服务业发展办法》
太原市人民代表大会常务委员会 · 施行日 2010-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
-/

namespace LocalLaw.«山西省».«太原市».«太原市促进科技服务业发展办法»

/- 原文
第二条　本办法所称科技服务业，是指运用现代科学知识、技术和信息等要素，通过科技服务机构和组织为经济社会发展提供技术和智力服务的产业。主要包括技术转移、推广和咨询等技术中介服务，技术监测检验、科技数据文献检索等科技基础条件服务，科技企业孵化、科技风险投资和知识产权服务等公共科技服务，软件和信息服务等新兴专业技术服务，科学技术知识的传播、普及等。
本办法所称科技服务机构和组织，是指从事科技服务的企业、事业、民办非企业单位和社会团体等。
-/

/- 第一款列举的技术转移服务。检查是否由科技服务机构或组织运用相关要素向经济社会发展提供该项服务 -/
def technologyTransferScope (byServiceOrganization usesScienceTechnologyOrInformation
    servesEconomicOrSocialDevelopment providesTechnologyTransfer : Bool) : Bool :=
  byServiceOrganization && usesScienceTechnologyOrInformation &&
    servesEconomicOrSocialDevelopment && providesTechnologyTransfer

theorem technologyTransferIncluded :
    technologyTransferScope true true true true = true := by decide

example : technologyTransferScope true true true true = true := by decide
example : technologyTransferScope true true false true = false := by decide

/- 原文
第十五条　鼓励金融机构、担保机构为科技服务机构和组织提供信贷支持。
-/

/- 信贷支持的鼓励对象。对金融机构或担保机构，向科技服务机构或组织提供的信贷支持属于本条鼓励事项 -/
def creditSupportEncouraged (financialInstitution guaranteeInstitution
    technologyServiceRecipient providesCreditSupport : Bool) : Bool :=
  (financialInstitution || guaranteeInstitution) && technologyServiceRecipient &&
    providesCreditSupport

theorem guaranteeInstitutionCreditEncouraged :
    creditSupportEncouraged false true true true = true := by decide

example : creditSupportEncouraged true false true true = true := by decide
example : creditSupportEncouraged false true false true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市促进科技服务业发展办法»
