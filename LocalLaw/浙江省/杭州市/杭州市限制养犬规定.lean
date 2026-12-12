import Std

/- 《杭州市限制养犬规定》
杭州市人民代表大会常务委员会 · 索引公布日 2004-08-16
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市限制养犬规定»

/- 原文
第十二条　从事犬类养殖、销售的，应当符合国家规定的动物防疫条件，向工商行政管理部门申请办理营业执照并报犬类主管部门和农业部门备案。
开办犬类诊疗所的，应当依法取得动物诊疗许可证，办理工商登记注册，并报犬类主管部门备案。
-/

/- 犬类养殖、销售经营手续。犬类养殖、销售须符合国家规定的动物防疫条件，申请办理营业执照并报犬类主管部门及农业部门备案。 -/
def businessRequirementsMet (prevention licenceApplication dogFiling agriculturalFiling : Bool) : Bool :=
  prevention && licenceApplication && dogFiling && agriculturalFiling

theorem missingAgriculturalFiling (p l d : Bool) :
    businessRequirementsMet p l d false = false := by
  simp [businessRequirementsMet]

example : businessRequirementsMet true true true true = true := by decide
example : businessRequirementsMet true true true false = false := by decide

/- 原文
第十三条　销售的犬只，必须具有有效的狂犬病等疾病的检疫、免疫证明。
从外地引进的犬只，须有当地有效的检疫、免疫证明，方可销售。
-/

/- 犬只销售所需证明。销售须有有效检疫及免疫证明，从外地引进的犬只还须具有当地有效证明。 -/
def saleDocumentsMet (imported validInspection validImmunization localInspection localImmunization : Bool) : Bool :=
  validInspection && validImmunization &&
    (!imported || (localInspection && localImmunization))

theorem importedDogRequiresLocalImmunizationCertificate (i m li : Bool) :
    saleDocumentsMet true i m li false = false := by
  simp [saleDocumentsMet]

example : saleDocumentsMet true true true true true = true := by decide
example : saleDocumentsMet true true true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市限制养犬规定»
