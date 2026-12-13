import Std

/- 《潮州市制定地方性法规条例》
潮州市人民代表大会 · 索引公布日 2024-08-12，施行日 2024-08-12
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
-/

namespace LocalLaw.«广东省».«潮州市».«潮州市制定地方性法规条例»

/- 原文
第二条　本条例适用于潮州市地方性法规的制定、修改和废止。
-/

/- 条例适用的行为范围。潮州市地方性法规的制定、修改和废止均属条例适用范围。 -/
inductive LegislativeAct where
  | enact | amend | repeal | other

def article2Applies (isChaozhouLocalRegulation : Bool) : LegislativeAct → Bool
  | .enact | .amend | .repeal => isChaozhouLocalRegulation
  | .other => false

theorem amendmentInScope : article2Applies true .amend = true := rfl

example : article2Applies true .repeal = true := rfl
example : article2Applies false .enact = false := rfl

/- 原文
第四十七条　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明；由会议分组会议对法规草案有关专门委员会的审议意见或常务委员会有关工作机构的审查意见等进行初步审议。
-/

/- 常委会会议初次审议。在全体会议听取提案人说明，并由分组会议进行初步审议。 -/
def article47Check (plenaryHearsProposer groupsReviewPreliminarily : Bool) : Bool :=
  plenaryHearsProposer && groupsReviewPreliminarily

theorem firstReviewNeedsPlenaryExplanation groupsReviewPreliminarily :
    article47Check false groupsReviewPreliminarily = false := rfl

example : article47Check true true = true := rfl
example : article47Check false true = false := rfl

/- 原文
第六十八条　列入常务委员会会议议程的地方性法规解释案，由常务委员会法制工作委员会在会议上作法规解释说明，由分组会议对法规解释草案进行审议。
-/

/- 列入议程的法规解释案。法工委在会议上作解释说明，分组会议审议解释草案。 -/
def article68Check (committeeExplainsAtMeeting groupsReviewDraft : Bool) : Bool :=
  committeeExplainsAtMeeting && groupsReviewDraft

theorem interpretationDraftNeedsCommitteeExplanation groupsReviewDraft :
    article68Check false groupsReviewDraft = false := rfl

example : article68Check true true = true := rfl
example : article68Check false true = false := rfl

/- 原文
第七十条　市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
-/

/- 地方性法规解释效力。市人大常委会所作地方性法规解释与地方性法规具有同等效力。 -/
inductive MunicipalInstrument where
  | localRegulation | standingCommitteeInterpretation | other

inductive LegalEffect where
  | localRegulationEffect

def article70Effect : MunicipalInstrument → Option LegalEffect
  | .localRegulation | .standingCommitteeInterpretation => some .localRegulationEffect
  | .other => none

theorem interpretationHasEqualEffect :
    article70Effect .standingCommitteeInterpretation = article70Effect .localRegulation := rfl

example : article70Effect .standingCommitteeInterpretation = some .localRegulationEffect := rfl
example : article70Effect .other = none := rfl

end LocalLaw.«广东省».«潮州市».«潮州市制定地方性法规条例»
