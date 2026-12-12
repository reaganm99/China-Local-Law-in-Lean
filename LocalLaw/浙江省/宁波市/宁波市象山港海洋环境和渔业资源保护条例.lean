import Std

/- 《宁波市象山港海洋环境和渔业资源保护条例》
宁波市人民代表大会常务委员会 · 索引公布日 2005-05-12
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市象山港海洋环境和渔业资源保护条例»

/- 原文
第二十七条　可能对象山港海洋环境造成较大影响的项目，建设单位应当在报批建设项目环境影响评价文件前举行论证会、听证会，征求有关单位、专家和公众的意见。建设单位报批的环境影响评价文件，应当附具对听证意见采纳或者不采纳的说明。
-/

/- 可能造成较大海洋环境影响的项目。报批前举行论证会和听证会，并征求有关单位、专家和公众意见；报批文件附具听证意见采纳情况说明 -/
def environmentalFilingCompliance (possibleMajorImpact deliberationBeforeFiling hearingBeforeFiling
    contactedUnits consultedExperts consultedPublic explainedHearingResponses : Bool) : Bool :=
  !possibleMajorImpact ||
    (deliberationBeforeFiling && hearingBeforeFiling && contactedUnits &&
      consultedExperts && consultedPublic && explainedHearingResponses)

theorem filingRequiresHearingResponse (explainedHearingResponses : Bool) :
    environmentalFilingCompliance true true true true true true explainedHearingResponses =
      explainedHearingResponses := by
  rfl

example : environmentalFilingCompliance true true true true true true true = true := by decide
example : environmentalFilingCompliance true true true true true false true = false := by decide

/- 原文
第二十九条　沿象山港县（市）、区人民政府应当加强对下列区域的保护：
（一）西沪港、鸿屿双山港、西店、鲒埼、瞻岐、横里等养殖区；
（二）万礁东、小狮子口、南沙、铜山、白石山等准养区；
（三）白石山列岛鱼类繁殖区；
（四）铁港、黄墩港的菲律宾蛤子贝类苗种区。
-/

/- 沿象山港地方政府对列举区域的保护。本条列出养殖区、准养区、白石山列岛鱼类繁殖区和铁港、黄墩港的菲律宾蛤子贝类苗种区；由沿象山港县市区政府加强保护 -/
inductive ListedProtectionArea where
  | cultivationArea
  | approvedCultivationArea
  | baishishanFishBreedingArea
  | tiegangOrHuangdungangClamSeedArea
  | outsideListedCategories

def enhancedProtectionRequired (localGovernmentAlongHarbor : Bool)
    (area : ListedProtectionArea) : Bool :=
  localGovernmentAlongHarbor &&
    match area with
    | .cultivationArea | .approvedCultivationArea | .baishishanFishBreedingArea
    | .tiegangOrHuangdungangClamSeedArea => true
    | .outsideListedCategories => false

theorem approvedCultivationProtectionByLocalGovernment (localGovernmentAlongHarbor : Bool) :
    enhancedProtectionRequired localGovernmentAlongHarbor .approvedCultivationArea =
      localGovernmentAlongHarbor := by
  cases localGovernmentAlongHarbor <;> rfl

example : enhancedProtectionRequired true .tiegangOrHuangdungangClamSeedArea = true := by decide
example : enhancedProtectionRequired true .outsideListedCategories = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市象山港海洋环境和渔业资源保护条例»
