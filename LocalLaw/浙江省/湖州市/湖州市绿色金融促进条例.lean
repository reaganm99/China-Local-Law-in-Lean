import Std

/- 《湖州市绿色金融促进条例》
湖州市人民代表大会常务委员会 · 索引公布日 2021-10-14，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市绿色金融促进条例»

/- 原文
第十一条　市、区县人民政府应当支持绿色企业在资本市场上市融资,对企业上市募集资金投资建设的绿色项目,在土地、能源等要素供给方面给予重点支持。
-/

/- 上市募资绿色项目的要素供给。市、区县人民政府对使用上市所募资金投资建设的绿色项目给予土地、能源等要素供给重点支持。 -/
def prioritySupply (greenProject fundedByListingProceeds : Bool) : Bool :=
  greenProject && fundedByListingProceeds

theorem listedFundingSupportsGreenProject :
    prioritySupply true true = true := rfl

example : prioritySupply true false = false := rfl
example : prioritySupply false true = false := rfl

/- 原文
第二十条　经济和信息化部门应当加强工业碳排放评价管理,及时通过企业码综合服务平台公布"碳效码"等评价结果,并实现与绿色金融服务平台等信息共享。
-/

/- 工业碳排放评价结果发布和共享。经济和信息化部门及时通过企业码综合服务平台发布评价结果，并与绿色金融服务平台等共享。 -/
def evaluationDisclosure
    (publishedThroughEnterpriseCode publishedPromptly sharedWithGreenFinance : Bool) : Bool :=
  publishedThroughEnterpriseCode && publishedPromptly && sharedWithGreenFinance

theorem evaluationDisclosureIncludesSharing
    (publication timely shared : Bool)
    (h : evaluationDisclosure publication timely shared = true) : shared = true := by
  cases shared <;> simp_all [evaluationDisclosure]

example : evaluationDisclosure true true true = true := rfl
example : evaluationDisclosure true false true = false := rfl
example : evaluationDisclosure true true false = false := rfl

end LocalLaw.«浙江省».«湖州市».«湖州市绿色金融促进条例»


/- 《湖州市绿色金融促进条例》
湖州市人民代表大会常务委员会 · 索引公布日 2021-10-14，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市绿色金融促进条例».Extra41

/- 原文
第四十一条　违反本条例规定的行为,法律、行政法规和省的地方性法规已有法律责任规定的,从其规定。
-/

/- 已有上位法责任规定的适用。违反本条例，法律、行政法规或省地方性法规已有法律责任规定的，从其规定 -/
def liabilityDeference (violationOfThisRegulation nationalLawLiability administrativeRegulationLiability provincialRegulationLiability : Bool) : Bool :=
  violationOfThisRegulation && (nationalLawLiability || administrativeRegulationLiability || provincialRegulationLiability)

theorem liabilityDeferenceBoundary :
    liabilityDeference true true true true = true ∧ liabilityDeference false true true true = false := by decide

example : liabilityDeference true true true true = true := by decide
example : liabilityDeference false true true true = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市绿色金融促进条例».Extra41
