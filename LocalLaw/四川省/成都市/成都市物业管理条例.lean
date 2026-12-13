import Std

/- 《成都市物业管理条例》
成都市人民代表大会常务委员会 · 索引公布日 2024-04-17，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
-/

namespace LocalLaw.«四川省».«成都市».«成都市物业管理条例»

/- 原文
第一百条　本条例所称的管理规约包含临时管理规约，所称的物业服务合同包含前期物业服务合同。
-/

/- 物业管理术语的纳入范围。管理规约包含临时管理规约，物业服务合同包含前期物业服务合同 -/
def propertyTermsIncludePreliminaryDocuments (managementCovenant temporaryCovenant propertyServiceContract preliminaryContract : Bool) : Bool :=
  (managementCovenant && temporaryCovenant) || (propertyServiceContract && preliminaryContract)

theorem propertyTermsIncludePreliminaryDocumentsBoundary :
    propertyTermsIncludePreliminaryDocuments true true true true = true ∧ propertyTermsIncludePreliminaryDocuments true false true false = false := by decide

example : propertyTermsIncludePreliminaryDocuments true true true true = true := by decide
example : propertyTermsIncludePreliminaryDocuments true false true false = false := by decide

end LocalLaw.«四川省».«成都市».«成都市物业管理条例»
