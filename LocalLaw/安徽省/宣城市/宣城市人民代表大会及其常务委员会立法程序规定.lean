import Std

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
宣城市人民代表大会 · 施行日 2016-05-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
-/

namespace LocalLaw.«安徽省».«宣城市».«宣城市人民代表大会及其常务委员会立法程序规定»

/- 原文
第二十条　常务委员会分组审议法规案时，应全文宣读法规草案或法规草案修改文本；提交常务委员会表决的法规草案表决稿，在表决前应当在全体会议上全文宣读。
-/

/- 第二十条。分组审议时全文宣读草案或修改文本，表决稿在表决前于全体会议全文宣读 -/
def legislativeReadingCompliant
    (groupReview groupReadFull submittedToVote voteDraftReadFull plenary beforeVote : Bool) : Prop :=
  (groupReview = true → groupReadFull = true) ∧
  (submittedToVote = true → voteDraftReadFull = true ∧ plenary = true ∧ beforeVote = true)

theorem submittedVoteNeedsFullReadingInPlenaryBeforeVote
    (groupReview groupReadFull submittedToVote voteDraftReadFull plenary beforeVote : Bool)
    (h : legislativeReadingCompliant groupReview groupReadFull submittedToVote
      voteDraftReadFull plenary beforeVote)
    (submitted : submittedToVote = true) :
    voteDraftReadFull = true ∧ plenary = true ∧ beforeVote = true :=
  h.2 submitted

example : legislativeReadingCompliant true true true true true true := by
  unfold legislativeReadingCompliant
  decide

example : ¬ legislativeReadingCompliant true true true true false true := by
  unfold legislativeReadingCompliant
  decide

end LocalLaw.«安徽省».«宣城市».«宣城市人民代表大会及其常务委员会立法程序规定»
