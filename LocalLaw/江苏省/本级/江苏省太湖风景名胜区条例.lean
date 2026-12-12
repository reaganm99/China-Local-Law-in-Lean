import Std

/- 《江苏省太湖风景名胜区条例》
江苏省人民代表大会常务委员会 · 索引公布日 2007-03-30，施行日 2007-06-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
-/

namespace LocalLaw.«江苏省».«本级».«江苏省太湖风景名胜区条例»

/- 原文
第十九条　在太湖风景名胜区内从事风景名胜区管理法律、行政法规禁止范围以外的建设活动，投资额在一千万元以上或者占地面积五千平方米以上的建设项目以及在核心景区建设的项目，经省管理机构审核后，依照有关法律、法规办理审批手续；其他建设项目经市、县管理机构审核后，依照有关法律、法规办理审批手续。市、县管理机构办理审核的建设项目应当报省管理机构备案。
前款规定建设项目的具体标准，因情况变化需要调整的，由省人民政府决定。
-/

/- 太湖风景名胜区非禁止建设项目的审核分工。现行条文列明投资、用地或核心景区任一触发省管理机构审核，否则由市、县审核并报省备案。 -/
inductive TaihuConstructionRoute where
  | outsideRule
  | provincialReview
  | localReviewAndProvincialFiling
  deriving DecidableEq

def taihuConstructionReview (insideScenicArea permitted coreArea : Bool)
    (investmentYuan areaSquareMetres : Nat) : TaihuConstructionRoute :=
  if insideScenicArea && permitted then
    if coreArea || decide (10000000 ≤ investmentYuan) || decide (5000 ≤ areaSquareMetres) then
      .provincialReview
    else .localReviewAndProvincialFiling
  else .outsideRule

theorem core_project_requires_provincial_review (investmentYuan areaSquareMetres : Nat) :
    taihuConstructionReview true true true investmentYuan areaSquareMetres = .provincialReview := by
  simp [taihuConstructionReview]

example : taihuConstructionReview true true false 10000000 4999 = .provincialReview := by decide
example : taihuConstructionReview true true false 9999999 5000 = .provincialReview := by decide
example : taihuConstructionReview true true false 9999999 4999 = .localReviewAndProvincialFiling := by decide
example : taihuConstructionReview true false true 10000000 5000 = .outsideRule := by decide

/- 原文
第二十七条　在太湖风景名胜区内，已建博物馆、保管所或者辟为参观游览场所的国有文物保护单位，不得作为企业资产经营。对涉及不可移动文物的工程项目，应当依据文物保护法律、法规办理审批手续。
太湖风景名胜区内设立宗教活动场所，应当依照有关法律、法规办理审批手续。
-/

/- 太湖风景名胜区国有文物保护单位的企业资产经营。景区内已建博物馆、保管所或者已辟为参观游览场所的国有文物保护单位，禁止作为企业资产经营。 -/
def prohibitedHeritageAssetOperation (insideScenicArea stateOwnedProtectedUnit museum
    repository openForVisiting : Bool) : Bool :=
  insideScenicArea && stateOwnedProtectedUnit && (museum || repository || openForVisiting)

theorem museum_triggers_asset_operation_ban (repository openForVisiting : Bool) :
    prohibitedHeritageAssetOperation true true true repository openForVisiting = true := by
  simp [prohibitedHeritageAssetOperation]

example : prohibitedHeritageAssetOperation true true false false true = true := by decide
example : prohibitedHeritageAssetOperation true false false false true = false := by decide
example : prohibitedHeritageAssetOperation true true false false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省太湖风景名胜区条例»
