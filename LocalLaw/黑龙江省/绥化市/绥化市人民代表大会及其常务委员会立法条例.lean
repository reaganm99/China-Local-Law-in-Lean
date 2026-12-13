import Std

/- 《绥化市人民代表大会及其常务委员会立法条例》
绥化市人民代表大会 · 索引公布日 2025-04-03，施行日 2025-04-03
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
-/

namespace LocalLaw.«黑龙江省».«绥化市».«绥化市人民代表大会及其常务委员会立法条例»

/- 原文
第六十七条　经常务委员会表决未获通过的地方性法规案，如果提案人认为必须制定地方性法规的，可以按照本章规定的程序重新提出。
-/

/- 常务委员会未通过的地方性法规案。常务委员会表决未通过后，提案人认为必须制定的，可以按照本章程序重新提出。 -/
def resubmissionUnderArticle67
    (voteFailed sponsorFindsNecessary chapterProcedureFollowed : Bool) : Bool :=
  voteFailed && sponsorFindsNecessary && chapterProcedureFollowed

theorem failed_vote_and_necessity_allow_procedural_resubmission
    (procedureFollowed : Bool) :
    resubmissionUnderArticle67 true true procedureFollowed = procedureFollowed := rfl

example : resubmissionUnderArticle67 true true true = true := rfl
example : resubmissionUnderArticle67 true true false = false := rfl

/- 原文
第七十六条　地方性法规适用中，如果与国务院部门规章对同一事项的规定不一致，不能确定如何适用时，执行机关应当向市人民代表大会常务委员会及时报告，由市人民代表大会常务委员会履行有关程序，依法报请国务院提出处理意见。
-/

/- 地方性法规与国务院部门规章的适用冲突。对同一事项规定不一致且不能确定如何适用的，执行机关应及时向市人大常委会报告，市人大常委会履行程序并依法报请国务院提出处理意见。 -/
def article76ProcedureTriggered
    (sameMatter inconsistent applicationUndetermined : Bool) : Bool :=
  sameMatter && inconsistent && applicationUndetermined

theorem determinate_application_leaves_article_76_procedure_untriggered
    (sameMatter inconsistent : Bool) :
    article76ProcedureTriggered sameMatter inconsistent false = false := by
  cases sameMatter <;> cases inconsistent <;> rfl

example : article76ProcedureTriggered true true true = true := rfl
example : article76ProcedureTriggered true true false = false := rfl

end LocalLaw.«黑龙江省».«绥化市».«绥化市人民代表大会及其常务委员会立法条例»
