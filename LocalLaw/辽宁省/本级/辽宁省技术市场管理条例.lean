import Std

/- 《辽宁省技术市场管理条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612869a9bb283f
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省技术市场管理条例»

/- 原文
第九条　技术贸易和技术贸易服务单位在经营服务活动中，应当对技术的真实性、合法性承担责任，并遵守国家有关技术保密的规定。
-/

/- 技术贸易经营服务中的技术真实性和合法性责任。技术贸易单位和技术贸易服务单位在经营服务中同时承担两项责任。 -/
def tradeResponsibilitiesMet (assumesAuthenticity assumesLegality : Bool) : Bool :=
  assumesAuthenticity && assumesLegality

theorem tradeResponsibilitiesRequireBoth (authenticity legality : Bool) :
    tradeResponsibilitiesMet authenticity legality = true →
      authenticity = true ∧ legality = true := by
  cases authenticity <;> cases legality <;> decide

example : tradeResponsibilitiesMet true true = true := by decide
example : tradeResponsibilitiesMet true false = false := by decide

/- 原文
第二十一条　技术合同买方可以从投产项目的新增留利中提取一定比例，奖励实施该项目有贡献的科技人员。
-/

/- 技术合同买方以投产项目新增留利实施奖励。本条允许买方从该项目新增留利中按一定比例奖励对实施该项目有贡献的科技人员。 -/
def eligibleProjectReward (isTechnicalContractBuyer projectInProduction
    fromAdditionalRetainedProfit contributedToImplementation : Bool) : Bool :=
  isTechnicalContractBuyer && projectInProduction &&
    fromAdditionalRetainedProfit && contributedToImplementation

theorem projectRewardRequiresContribution (buyer production retainedProfit contribution : Bool) :
    eligibleProjectReward buyer production retainedProfit contribution = true →
      contribution = true := by
  cases buyer <;> cases production <;> cases retainedProfit <;>
    cases contribution <;> decide

example : eligibleProjectReward true true true true = true := by decide
example : eligibleProjectReward true true true false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省技术市场管理条例»
