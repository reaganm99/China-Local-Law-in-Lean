import Std

/- 《安庆市黄梅戏保护传承条例》
安庆市人民代表大会常务委员会 · 索引公布日 2021-12-24，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda
-/

namespace LocalLaw.«安徽省».«安庆市».«安庆市黄梅戏保护传承条例»

/- 原文
第十七条　黄梅戏保护传承经费，主要用于：
（一）黄梅戏资源的普查、挖掘、整理、研究；
（二）黄梅戏相关资料、实物的征集和保存；
（三）黄梅戏艺术创作生产；
（四）黄梅戏宣传、普及和推广；
（五）黄梅戏人才的保护和培养；
（六）黄梅戏重大活动及对外交流；
（七）黄梅戏演出、展示等场所、设施的建设和维护；
（八）中小学黄梅戏教学研学活动；
（九）黄梅戏保护传承的其他事项。
-/

/- 黄梅戏保护传承经费的主要用途。九项用途包括场所设施和中小学教学研学，并保留其他保护传承事项 -/
inductive FundingUse where
  | resourceResearch | collectionAndPreservation | artisticProduction
  | publicityAndPromotion | talentDevelopment | majorEventsAndExchange
  | venueConstructionAndMaintenance | primarySecondaryStudy
  | otherPreservation | unrelated
def principalFundingUse : FundingUse → Bool
  | .unrelated => false
  | _ => true
theorem venue_and_school_are_principal_uses :
    principalFundingUse .venueConstructionAndMaintenance = true ∧
    principalFundingUse .primarySecondaryStudy = true := by decide
example : principalFundingUse .otherPreservation = true := rfl
example : principalFundingUse .unrelated = false := rfl

/- 原文
第十八条　将黄梅戏演出纳入基本公共文化服务目录，通过政府补贴等方式，繁荣戏曲演出市场，培育戏曲消费群体。
-/

/- 黄梅戏演出的基本公共文化服务。纳入目录，并通过政府补贴等方式促进市场和培育消费群体 -/
def performanceService (listed subsidy otherSupport marketGoal audienceGoal : Bool) : Bool :=
  listed && (subsidy || otherSupport) && marketGoal && audienceGoal
theorem alternative_support_requires_listing :
    performanceService false false true true true = false := rfl
example : performanceService true false true true true = true := rfl
example : performanceService true true false true false = false := rfl

end LocalLaw.«安徽省».«安庆市».«安庆市黄梅戏保护传承条例»
