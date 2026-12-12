import Std

/- 《安徽省实施《中华人民共和国产品质量法》若干规定》
安徽省人民代表大会常务委员会 · 索引公布日 2020-10-09，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761cf0d35d402e
-/

namespace LocalLaw.«安徽省».«本级».«安徽省实施《中华人民共和国产品质量法》若干规定»

/- 原文
第六条　市场监督管理部门开展产品质量监督抽查时，应当按照国家规定的抽样方法抽取样品。
检验结论为合格并且属于无偿提供的样品，组织监督抽查的市场监督管理部门应当在提出异议处理申请期限届满后及时退还；其他样品，应当在提出异议处理申请期限届满后按照有关规定处理。
-/

/- 监督抽查后无偿样品的退还。检验合格且无偿提供的样品，在异议处理申请期限届满后及时退还。 -/
def timelyReturn (qualified suppliedFree objectionDeadlinePassed : Bool) : Bool :=
  qualified && suppliedFree && objectionDeadlinePassed

theorem timelyReturn_when_requirements_met (qualified suppliedFree objectionDeadlinePassed : Bool)
    (hq : qualified = true) (hf : suppliedFree = true) (hd : objectionDeadlinePassed = true) :
    timelyReturn qualified suppliedFree objectionDeadlinePassed = true := by
  simp [timelyReturn, hq, hf, hd]

example : timelyReturn true true true = true := rfl
example : timelyReturn true true false = false := rfl
example : timelyReturn true false true = false := rfl

/- 原文
第七条　在查处涉嫌假冒案件过程中，市场监督管理部门可以要求权利人对涉案产品是否为权利人生产或者其许可生产的产品进行辨认，也可以要求其对有关事项进行鉴别。
为查明案情，需要对案件中专门事项进行检测、检验、检疫、鉴定的，市场监督管理部门应当委托具有法定资质的机构进行；没有法定资质机构的，可以委托其他具备条件的机构进行。
-/

/- 查处涉嫌假冒案件时专门事项的委托。为查明案情需要委托专业机构时，有法定资质机构的应委托有资质机构；没有法定资质机构的，可以委托其他具备条件的机构。 -/
def mayCommissionOtherInstitution
    (specializedWorkNeeded statutoryInstitutionExists otherMeetsConditions : Bool) : Bool :=
  specializedWorkNeeded && !statutoryInstitutionExists && otherMeetsConditions

theorem otherInstitution_unavailable_when_statutory_exists
    (specializedWorkNeeded statutoryInstitutionExists otherMeetsConditions : Bool)
    (h : statutoryInstitutionExists = true) :
    mayCommissionOtherInstitution specializedWorkNeeded statutoryInstitutionExists otherMeetsConditions = false := by
  simp [mayCommissionOtherInstitution, h]

example : mayCommissionOtherInstitution true false true = true := rfl
example : mayCommissionOtherInstitution true true true = false := rfl
example : mayCommissionOtherInstitution true false false = false := rfl

/- 原文
第十一条　印刷制作产品标识、认证标志，或者含有以上所列标识标志的包装物和铭牌时，应当由承制者查验印制者的有关证明文件，并复印留存备查。无证明文件，承制者不得印制。承制者不得将印制的标识、标志、包装物和铭牌提供给非印制者。
-/

/- 印制标识标志及相应物品的证明文件要求。承制者须查验有关证明文件并复印留存备查，无证明文件不得印制。 -/
def printingDocumentsSatisfied (present verified copyRetained : Bool) : Bool :=
  present && verified && copyRetained

theorem printingDocuments_rejected_when_missing (verified copyRetained : Bool) :
    printingDocumentsSatisfied false verified copyRetained = false := rfl

example : printingDocumentsSatisfied true true true = true := rfl
example : printingDocumentsSatisfied true true false = false := rfl
example : printingDocumentsSatisfied false true true = false := rfl

end LocalLaw.«安徽省».«本级».«安徽省实施《中华人民共和国产品质量法》若干规定»
