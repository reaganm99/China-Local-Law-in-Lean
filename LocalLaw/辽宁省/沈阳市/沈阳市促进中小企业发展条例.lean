import Std

/- 《沈阳市促进中小企业发展条例》
沈阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612800b6c2421b
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市促进中小企业发展条例»

/- 原文
第一条　根据《中华人民共和国中小企业促进法》《辽宁省促进中小企业发展条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 条例制定依据。列举中华人民共和国中小企业促进法与辽宁省促进中小企业发展条例，并结合本市实际。 -/
def enterpriseBasisCovered (firstBasis secondBasis localContext : Bool) : Bool :=
  firstBasis && secondBasis && localContext

theorem localContextRequired : enterpriseBasisCovered true true false = false := rfl

example : enterpriseBasisCovered true true true = true := rfl
example : enterpriseBasisCovered true false true = false := rfl

/- 原文
第十条　扶持中小企业发展专项资金主要用于扶持中小企业公共服务体系建设、信用担保体系建设、实施品牌发展战略、国际市场开拓和中小企业技术创新等事项。
-/

/- 专项资金的具名主要用途。公共服务体系、信用担保体系、品牌战略、国际市场开拓和技术创新均属具名主要用途。 -/
inductive FundingUse where
  | publicServices | creditGuarantees | brandStrategy | internationalMarkets
  | technicalInnovation | other

def mainUseExpresslyListed : FundingUse → Bool
  | .other => false
  | _ => true

theorem innovationListed : mainUseExpresslyListed .technicalInnovation = true := rfl

example : mainUseExpresslyListed .creditGuarantees = true := rfl
example : mainUseExpresslyListed .other = false := rfl

/- 原文
第二十条　具有本市户籍的城镇登记失业人员，大中专毕业生、外出务工返乡创业人员、军队退役人员、军人家属或者残疾人，在本市自主创业或者合伙经营，均可以向户籍所在地的区、县（市）就业服务机构申请小额担保贷款，对于从事微利项目的，由政府按照规定给予贴息支持。
-/

/- 小额担保贷款申请与微利项目贴息。本市户籍的规定对象在本市自主创业或合伙经营，可向户籍地就业服务机构申请；微利项目按规定贴息。 -/
def canApply (localRegistration listedApplicant localStartup localPartnership : Bool) : Bool :=
  localRegistration && listedApplicant && (localStartup || localPartnership)

def interestSupport (canApplyUnderArticle lowProfit : Bool) : Bool :=
  canApplyUnderArticle && lowProfit

theorem localRegistrationRequired (listed startup partnership : Bool) :
    canApply false listed startup partnership = false := rfl

example : interestSupport (canApply true true false true) true = true := rfl
example : canApply true true false false = false := rfl

end LocalLaw.«辽宁省».«沈阳市».«沈阳市促进中小企业发展条例»
