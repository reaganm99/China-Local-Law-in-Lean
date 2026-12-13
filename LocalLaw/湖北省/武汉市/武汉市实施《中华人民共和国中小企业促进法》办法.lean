import Std

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
武汉市人民代表大会常务委员会 · 索引公布日 2005-01-31
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市实施《中华人民共和国中小企业促进法》办法»

/- 原文
第五条　凡是国家法律、法规没有明令禁止的经营领域，中小企业都可以进入并依法经营，任何单位和个人不得加以限制，但污染环境、浪费资源和不符合安全生产条件的除外。
-/

/- 中小企业经营领域准入。以国家法律法规无明令禁止，且无环境污染、资源浪费或不符合安全生产条件为本条准入的条件。 -/
def qualifiesForMarketAccess (expresslyProhibited pollutes wastesResources meetsSafetyConditions : Bool) : Bool :=
  !expresslyProhibited && !pollutes && !wastesResources && meetsSafetyConditions
theorem pollution_blocks_article_five_access :
    qualifiesForMarketAccess false true false true = false := rfl
example : qualifiesForMarketAccess false false false true = true := rfl
example : qualifiesForMarketAccess false false false false = false := rfl

/- 原文
第十二条　对中小企业技术创新项目以及为大企业产品配套的技术改造项目，市、区人民政府及其有关部门在贷款、贷款贴息等方面予以扶持。
-/

/- 中小企业项目的贷款及贷款贴息扶持范围。技术创新项目及为大企业产品配套的技术改造项目属于市、区政府及有关部门的扶持项目范围。 -/
inductive EnterpriseProject where
  | innovation | technicalUpgrade (supportsLargeEnterpriseProduct : Bool) | other
def withinFinancingSupportScope : EnterpriseProject → Bool
  | .innovation => true
  | .technicalUpgrade supportsLargeEnterpriseProduct => supportsLargeEnterpriseProduct
  | .other => false
theorem qualifying_product_support_project :
    withinFinancingSupportScope (.technicalUpgrade true) = true := rfl
example : withinFinancingSupportScope .innovation = true := rfl
example : withinFinancingSupportScope (.technicalUpgrade false) = false := rfl

end LocalLaw.«湖北省».«武汉市».«武汉市实施《中华人民共和国中小企业促进法》办法»
