import Std

/- 《河北省地方立法条例》
河北省人民代表大会常务委员会 · 索引公布日 2023-07-27，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
-/

namespace LocalLaw.«河北省».«本级».«河北省地方立法条例»

/- 原文
第三十条　列入省人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见并印发会议，但是有关的专门委员会在常务委员会审议中对该法规案已经提出审议意见且没有新的意见的，可以不再提出审议意见。
-/

/- 列入省人民代表大会会议议程的法规案。专门委员会已在常委会审议中提出审议意见且没有新意见时，可以不再提出。 -/
def mayOmitRepeatOpinion (onAgenda alreadySubmitted hasNewOpinion : Bool) : Bool :=
  onAgenda && alreadySubmitted && !hasNewOpinion

theorem newOpinionPrecludesException (onAgenda alreadySubmitted : Bool) :
    mayOmitRepeatOpinion onAgenda alreadySubmitted true = false := by
  cases onAgenda <;> cases alreadySubmitted <;> decide

example : mayOmitRepeatOpinion true true false = true := by decide
example : mayOmitRepeatOpinion true false false = false := by decide

/- 原文
第五十五条　设区的市的地方性法规草案应当在提请本市人民代表大会会议或者常务委员会会议表决的三十日前，送省人民代表大会常务委员会法制工作委员会征求意见。
自治县的自治条例和单行条例草案应当在提请自治县人民代表大会会议表决的五十日前，送省人民代表大会常务委员会有关工作机构、省直相关单位征求意见。
-/

/- 设区的市、自治县的规定草案送征求意见期限。设区的市的地方性法规草案应至少提前三十日送征求意见，自治县的自治条例和单行条例草案应至少提前五十日。 -/
inductive ConsultationDraft where
  | cityLocalRegulation
  | countyAutonomyOrSeparateRegulation

def meetsConsultationDeadline (draft : ConsultationDraft) (daysBeforeVote : Nat) : Bool :=
  match draft with
  | .cityLocalRegulation => decide (30 ≤ daysBeforeVote)
  | .countyAutonomyOrSeparateRegulation => decide (50 ≤ daysBeforeVote)

theorem cityDraftMeetsThirtyDayBoundary :
    meetsConsultationDeadline .cityLocalRegulation 30 = true := by decide

example : meetsConsultationDeadline .countyAutonomyOrSeparateRegulation 50 = true := by decide
example : meetsConsultationDeadline .countyAutonomyOrSeparateRegulation 49 = false := by decide
example : meetsConsultationDeadline .cityLocalRegulation 29 = false := by decide

end LocalLaw.«河北省».«本级».«河北省地方立法条例»
