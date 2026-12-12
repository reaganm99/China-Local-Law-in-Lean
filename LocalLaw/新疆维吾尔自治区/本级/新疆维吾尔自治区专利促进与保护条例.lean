import Std

/- 《新疆维吾尔自治区专利促进与保护条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-10-15
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区专利促进与保护条例»

/- 原文
第十四条　对技术进步产生重大作用、取得显著经济和社会效益的专利技术，其主要发明人或者设计人可以破格申报相关专业技术职称。
-/

/- 破格申报专业技术职称。主要发明人或者设计人须具备技术进步重大作用、显著经济效益和显著社会效益三项条件。 -/
def exceptionalApplication (principalInventor principalDesigner majorProgress
    economicBenefit socialBenefit : Bool) : Bool :=
  (principalInventor || principalDesigner) && majorProgress &&
    economicBenefit && socialBenefit
theorem exceptionalApplicationRequiresSocialBenefit
    (principalInventor principalDesigner majorProgress economicBenefit : Bool) :
    exceptionalApplication principalInventor principalDesigner majorProgress economicBenefit
      false = false := by
  simp [exceptionalApplication]
example : exceptionalApplication false true true true true = true := by decide
example : exceptionalApplication true false true false true = false := by decide

/- 原文
第二十七条　展览会、展销会、博览会、交易会、展示会等会展主办方，应当与参展方在参展协议中约定参展的专利产品、专利技术，不得侵犯他人专利权、不得假冒专利。
对标有专利标识的产品或者技术，会展主办方应当查验其专利权有效证明或者专利许可合同；未提供专利权有效证明或者专利许可合同的，会展主办方应当拒绝其以专利产品、专利技术的名义参展。
专利工作部门应当派员对参展的专利产品、专利技术依法进行监督检查。
-/

/- 第二款会展查验及拒绝参展。带专利标识的产品或技术缺少有效权利证明和许可合同时，应拒绝其以专利名义参展。 -/
def rejectPatentDesignation (marked validPatentProof licenseContract : Bool) : Bool :=
  marked && !(validPatentProof || licenseContract)
theorem licensePreventsMissingEvidenceRejection (marked validPatentProof : Bool) :
    rejectPatentDesignation marked validPatentProof true = false := by
  simp [rejectPatentDesignation]
example : rejectPatentDesignation true false false = true := by decide
example : rejectPatentDesignation true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区专利促进与保护条例»
