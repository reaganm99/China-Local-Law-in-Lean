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


/- 《绥化市人民代表大会及其常务委员会立法条例》
绥化市人民代表大会 · 索引公布日 2025-04-03，施行日 2025-04-03
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
-/

namespace LocalLaw.«黑龙江省».«绥化市».«绥化市人民代表大会及其常务委员会立法条例».Extra43

/- 原文
第四十三条　经市人民代表大会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以依照本章规定的程序重新提出。
-/

/- 未通过的地方性法规案重新提出。经市人民代表大会全体会议表决未获通过的地方性法规案，提案人认为必须制定的，可以依本章规定程序重新提出。 -/
inductive PlenaryVoteResult where
  | notHeld | passed | failed

def municipalBillResubmissionAllowed (localRegulationBill : Bool) (vote : PlenaryVoteResult)
    (proposerConsidersNecessary followsChapterProcedure : Bool) : Bool :=
  match vote with
  | .failed => localRegulationBill && proposerConsidersNecessary && followsChapterProcedure
  | .notHeld | .passed => false

theorem failedBillMayBeResubmitted :
    municipalBillResubmissionAllowed true .failed true true = true := by rfl

example : municipalBillResubmissionAllowed true .failed true true = true := by decide
example : municipalBillResubmissionAllowed true .failed true false = false := by decide
example : municipalBillResubmissionAllowed true .notHeld true true = false := by decide

/- 原文
第七十三条　地方性法规在本市行政区域内具有法律效力，其效力高于本市人民政府规章。
-/

/- 地方性法规效力地域和层级。地方性法规在本市行政区域内具有法律效力，且高于本市人民政府规章。 -/
inductive MunicipalNorm where
  | localRegulation | governmentRule

def municipalNormRank (norm : MunicipalNorm) : Nat :=
  match norm with
  | .localRegulation => 2
  | .governmentRule => 1

def localRegulationEffective (inCityAdministrativeArea : Bool) : Prop :=
  inCityAdministrativeArea = true

theorem municipalRegulationHasHigherForce :
    localRegulationEffective true ∧
      municipalNormRank .governmentRule < municipalNormRank .localRegulation := by
  exact ⟨rfl, by decide⟩

example : municipalNormRank .governmentRule < municipalNormRank .localRegulation := by decide
example : ¬ municipalNormRank .localRegulation < municipalNormRank .governmentRule := by decide
example : ¬ localRegulationEffective false := by
  unfold localRegulationEffective
  decide

end LocalLaw.«黑龙江省».«绥化市».«绥化市人民代表大会及其常务委员会立法条例».Extra43
