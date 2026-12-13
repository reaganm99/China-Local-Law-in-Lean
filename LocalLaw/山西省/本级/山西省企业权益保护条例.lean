import Std

/- 《山西省企业权益保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2007-07-26
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
-/

namespace LocalLaw.«山西省».«本级».«山西省企业权益保护条例»

/- 原文
第十三条　行政机关向企业收取行政事业性费用，应当具有价格主管部门颁发的收费许可证并使用财政部门统一制发的行政事业性收费票据;依法征税的应当使用税务部门统一印制的完税凭证。
-/

/- 行政事业性收费的许可证与票据。向企业收取行政事业性费用须同时持有价格主管部门颁发的收费许可证和使用财政部门统一制发的收费票据 -/
def feeDocumentsSatisfied (priceAuthorityLicense financeAuthorityReceipt : Bool) : Bool :=
  priceAuthorityLicense && financeAuthorityReceipt

theorem feeDocumentsFailWithoutLicense (receipt : Bool) :
    feeDocumentsSatisfied false receipt = false := rfl

example : feeDocumentsSatisfied true true = true := rfl
example : feeDocumentsSatisfied true false = false := rfl
example : feeDocumentsSatisfied false true = false := rfl

/- 原文
第二十二条　企业认为行政机关及其工作人员的具体行政行为侵犯其合法权益的，可以依法向行政机关提出行政复议申请或者向人民法院提起行政诉讼;对行政机关及其工作人员违法行使行政职权，侵犯其合法权益，造成损害的，可以依法申请国家赔偿。
-/

/- 企业依法申请国家赔偿的条文列举情形。行政机关及其工作人员违法行使职权、侵犯企业合法权益并造成损害时，企业可以依法申请国家赔偿 -/
def compensationConditions (unlawfulExercise rightsInfringement damage : Bool) : Bool :=
  unlawfulExercise && rightsInfringement && damage

theorem compensationFailsWithoutDamage (unlawfulExercise rightsInfringement : Bool) :
    compensationConditions unlawfulExercise rightsInfringement false = false := by
  cases unlawfulExercise <;> cases rightsInfringement <;> rfl

example : compensationConditions true true true = true := rfl
example : compensationConditions true true false = false := rfl
example : compensationConditions false true true = false := rfl

end LocalLaw.«山西省».«本级».«山西省企业权益保护条例»
