import Std

/- 《凤阳明中都城和明皇陵遗址保护条例》
滁州市人民代表大会常务委员会 · 索引公布日 2021-08-12，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
-/

namespace LocalLaw.«安徽省».«滁州市».«凤阳明中都城和明皇陵遗址保护条例»

/- 原文
第十三条　明中都城和明皇陵遗址保护范围内，不得进行除文物考古调查、勘探、发掘以及文物保护工程和必要的保护设施建设之外的其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要进行其他建设工程或者爆破、钻探、挖掘等作业的，必须保证遗址的安全，并依法履行报批手续。
-/

/- 遗址保护范围内的建设工程。对条文列举的考古、保护活动以外的建设工程，检查是否确因特殊情况需要、保证遗址安全并依法履行报批手续。 -/
def constructionAllowedByArticle (withinProtectedArea listedActivity specialNeed
    siteSafetyEnsured approvalProcedureCompleted : Bool) : Bool :=
  !withinProtectedArea || listedActivity ||
    (specialNeed && siteSafetyEnsured && approvalProcedureCompleted)

theorem otherConstructionRequiresApproval (specialNeed siteSafetyEnsured : Bool) :
    constructionAllowedByArticle true false specialNeed siteSafetyEnsured false = false := by
  simp [constructionAllowedByArticle]

example : constructionAllowedByArticle true false true true true = true := by decide
example : constructionAllowedByArticle true false true false true = false := by decide
example : constructionAllowedByArticle true true false false false = true := by decide

end LocalLaw.«安徽省».«滁州市».«凤阳明中都城和明皇陵遗址保护条例»
