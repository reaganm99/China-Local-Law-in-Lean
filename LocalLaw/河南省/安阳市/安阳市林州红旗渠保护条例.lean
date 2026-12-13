import Std

/- 《安阳市林州红旗渠保护条例》
安阳市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
-/

namespace LocalLaw.«河南省».«安阳市».«安阳市林州红旗渠保护条例»

/- 原文
第十四条　在红旗渠保护范围内不得进行其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，必须经省人民政府批准，在批准前应当征得国务院文物行政部门同意。
-/

/- 红旗渠保护范围内的其他建设工程。原则禁止其他建设工程。特殊情况须先经国务院文物行政部门同意，再经省人民政府批准。 -/
def constructionException (specialNeed priorHeritageConsent provincialApproval : Bool) : Bool :=
  specialNeed && priorHeritageConsent && provincialApproval

theorem constructionNeedsPriorHeritageConsent (specialNeed provincialApproval : Bool) :
    constructionException specialNeed false provincialApproval = false := by
  cases specialNeed <;> rfl

example : constructionException true true true = true := rfl
example : constructionException true false true = false := rfl

end LocalLaw.«河南省».«安阳市».«安阳市林州红旗渠保护条例»
