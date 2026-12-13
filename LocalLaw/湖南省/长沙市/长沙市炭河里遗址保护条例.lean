import Std

/- 《长沙市炭河里遗址保护条例》
长沙市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-08-09
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市炭河里遗址保护条例»

/- 原文
第十九条　炭河里遗址保护范围内，不得进行与炭河里遗址保护无关的建设工程或者爆破、钻探、挖掘等作业。但是，因特殊情况需要进行其他建设工程或者爆破、钻探、挖掘等作业的，必须依法履行报批手续。
-/

/- 遗址保护范围内无关建设工程的行政限制。炭河里遗址保护范围内原则上禁止与保护无关的建设工程。因特殊情况需要进行该类工程的，必须依法履行报批手续。模型检验本条所列建设工程限制。 -/
def satisfiesConstructionRestriction
    (insideProtectedArea unrelatedToProtection specialNeed approvalProcedureCompleted : Bool) : Bool :=
  !(insideProtectedArea && unrelatedToProtection) || (specialNeed && approvalProcedureCompleted)

theorem specialNeedDoesNotReplaceApproval :
    satisfiesConstructionRestriction true true true false = false := by decide

example : satisfiesConstructionRestriction true true true true = true := by decide
example : satisfiesConstructionRestriction true true false true = false := by decide
example : satisfiesConstructionRestriction true false false false = true := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市炭河里遗址保护条例»
