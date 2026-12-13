import Std

/- 《辽宁省奖励和保护见义勇为人员条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2025-11-28
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省奖励和保护见义勇为人员条例»

/- 原文
第二十八条　因见义勇为造成他人财产损失，依法应当承担赔偿责任的，由见义勇为奖励和保护基金给予适当经济补助。
-/

/- 第三人财产损失补助。因见义勇为造成他人财产损失且依法应当承担赔偿责任时，由奖励和保护基金给予适当经济补助 -/
def fundSubsidyTriggered (causedThirdPartyPropertyLoss legallyLiable : Bool) : Bool :=
  causedThirdPartyPropertyLoss && legallyLiable

theorem lossAloneDoesNotTriggerSubsidy :
    fundSubsidyTriggered true false = false := rfl

example : fundSubsidyTriggered true true = true := rfl
example : fundSubsidyTriggered false true = false := rfl

/- 原文
第三十二条　见义勇为基金主要用于：
（一）奖励见义勇为人员的奖励抚慰金；
（二）补助见义勇为死亡和伤残人员的抚慰费用；
（三）其他为奖励和保护见义勇为人员需要支付的费用。
-/

/- 基金列举的主要用途。奖励抚慰金和补助死亡、伤残人员的抚慰费用列入主要用途；其他费用须为奖励和保护见义勇为人员所需 -/
inductive FundExpense where
  | monetaryAward
  | compensatorySupport
  | other (neededForRewardAndProtection : Bool)

def isListedMainUse : FundExpense → Bool
  | .monetaryAward => true
  | .compensatorySupport => true
  | .other needed => needed

theorem otherExpenseRequiresStatutoryPurpose (needed : Bool) :
    isListedMainUse (.other needed) = true ↔ needed = true := Iff.rfl

example : isListedMainUse .monetaryAward = true := rfl
example : isListedMainUse (.other false) = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省奖励和保护见义勇为人员条例»
