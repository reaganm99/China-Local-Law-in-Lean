import Std

/- 《盐城市制定地方性法规条例》
盐城市人民代表大会 · 索引公布日 2024-04-07，施行日 2024-04-15
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市制定地方性法规条例»

/- 原文
第三十三条　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当书面说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止。
-/

/- 交付表决前撤回法规案。已列入市人民代表大会会议议程的法规案，在交付表决前由提案人要求撤回，书面说明理由、经主席团同意并向大会报告后终止审议。 -/
def endsDeliberationByWithdrawal
    (onAgenda beforeVote requested writtenReasons presidiumConsent reported : Bool) : Bool :=
  onAgenda && beforeVote && requested && writtenReasons && presidiumConsent && reported

theorem withdrawalRequiresPresidiumConsent :
    endsDeliberationByWithdrawal true true true true false true = false := by decide

example : endsDeliberationByWithdrawal true true true true true true = true := by decide
example : endsDeliberationByWithdrawal true true true false true true = false := by decide

/- 原文
第五十七条　市人民代表大会及其常务委员会制定的地方性法规有以下情况之一的，由常务委员会解释；作出解释前，应当征求省人民代表大会常务委员会法制工作委员会的意见：
（一）地方性法规的规定需要进一步明确具体含义的；
（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
常务委员会对地方性法规的解释，同地方性法规具有同等效力。
-/

/- 地方性法规解释的触发条件。市人民代表大会及其常务委员会制定的法规，规定的具体含义需要进一步明确，或者制定后出现新情况且需明确适用依据时，由常务委员会解释，作出解释前应征求省人大常委会法制工作委员会意见。 -/
def needsStandingCommitteeInterpretation
    (cityEnactment meaningNeedsClarification newCircumstance basisNeedsClarification : Bool) :
    Bool :=
  cityEnactment && (meaningNeedsClarification || (newCircumstance && basisNeedsClarification))

theorem newCircumstanceAloneInsufficient (cityEnactment : Bool) :
    needsStandingCommitteeInterpretation cityEnactment false true false = false := by
  cases cityEnactment <;> decide

example : needsStandingCommitteeInterpretation true true false false = true := by decide
example : needsStandingCommitteeInterpretation true false true true = true := by decide
example : needsStandingCommitteeInterpretation true false false true = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市制定地方性法规条例»
