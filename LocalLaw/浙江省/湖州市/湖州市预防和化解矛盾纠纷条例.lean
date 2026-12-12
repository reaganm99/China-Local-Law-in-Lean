import Std

/- 《湖州市预防和化解矛盾纠纷条例》
湖州市人民代表大会常务委员会 · 索引公布日 2021-06-08，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市预防和化解矛盾纠纷条例»

/- 原文
第二十六条　对与行政管理活动密切相关的民事纠纷，行政机关可以根据当事人的申请依法作出行政裁决。
行政裁决机关在行政裁决过程中可以依法先行调解，调解不成的，应当作出行政裁决，并且告知当事人救济途径。
-/

/- 第一款。行政机关根据当事人申请对与行政管理活动密切相关的民事纠纷依法作出行政裁决 -/
def adjudicationAvailable (civil closelyRelated application legalConditions : Bool) : Bool :=
  civil && closelyRelated && application && legalConditions

theorem unrelatedDisputeExcluded (civil application legalConditions : Bool) :
    adjudicationAvailable civil false application legalConditions = false := by
  simp [adjudicationAvailable]

example : adjudicationAvailable true true true true = true := by decide
example : adjudicationAvailable true false true true = false := by decide

/- 原文
第四十一条　各级人民政府及有关部门违反本条例第十五条规定造成决策严重失误，或者依法应当及时作出决策而久拖不决，造成重大损失、恶劣影响的，应当倒查责任，实行终身责任追究，对其主要负责人、负有责任的其他领导人员和直接责任人员依法追究责任。
-/

/- 久拖不决分支。在负有依法及时决策义务时久拖不决，并且造成重大损失和恶劣影响，触发该分支的责任倒查 -/
def reviewForDelayedDecision (owedTimelyDecision prolongedDelay causedMajorLoss
    causedAdverseImpact : Bool) : Bool :=
  owedTimelyDecision && prolongedDelay && causedMajorLoss && causedAdverseImpact

theorem delayWithoutMajorLossInsufficient
    (owedTimelyDecision prolongedDelay causedAdverseImpact : Bool) :
    reviewForDelayedDecision owedTimelyDecision prolongedDelay false causedAdverseImpact =
      false := by
  simp [reviewForDelayedDecision]

example : reviewForDelayedDecision true true true true = true := by decide
example : reviewForDelayedDecision true true false true = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市预防和化解矛盾纠纷条例»
