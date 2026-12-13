import Std

/- 《桂林市地方性法规制定条例》
桂林市人民代表大会 · 索引公布日 2025-10-12，施行日 2025-10-12
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
-/

namespace LocalLaw.«广西壮族自治区».«桂林市».«桂林市地方性法规制定条例»

/- 原文
第二条　本市地方性法规的制定、修改、解释和废止，适用本条例。
-/

/- 本市地方性法规适用的程序。本条例覆盖本市地方性法规的制定、修改、解释、废止 -/
inductive LegislativeAction where
  | enact | amend | interpret | repeal | other

def appliesTo (municipal : Bool) (action : LegislativeAction) : Bool :=
  match action with
  | .enact | .amend | .interpret | .repeal => municipal
  | .other => false

theorem municipalInterpretationCovered : appliesTo true .interpret = true := rfl

example : appliesTo true .repeal = true := rfl
example : appliesTo false .amend = false := rfl

/- 原文
第五条　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和自治区地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对设区的市制定地方性法规的事项另有规定的，从其规定。
-/

/- 列举领域内且法律无另行规定的制定权限。市人大及其常委会制定法规时须满足实际需要并不抵触列举的上位规范 -/
def ordinaryAuthority (listedField localNeed noConflict : Bool) : Bool :=
  listedField && localNeed && noConflict

theorem conflictBlocksOrdinaryAuthority (listedField localNeed : Bool) :
    ordinaryAuthority listedField localNeed false = false := by
  cases listedField <;> cases localNeed <;> rfl

example : ordinaryAuthority true true true = true := rfl
example : ordinaryAuthority true false true = false := rfl

/- 原文
第五十六条　市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
-/

/- 地方性法规解释的效力。市人大常委会作出的地方性法规解释与地方性法规同等效力 -/
inductive InterpretationForce where
  | equalToRegulation | outsideArticle
  deriving DecidableEq

def interpretationForce (fromStandingCommittee formalInterpretation : Bool) :
    InterpretationForce :=
  if fromStandingCommittee && formalInterpretation then .equalToRegulation
  else .outsideArticle

theorem standingCommitteeInterpretationHasEqualForce :
    interpretationForce true true = .equalToRegulation := rfl

example : interpretationForce true true = .equalToRegulation := rfl
example : interpretationForce false true = .outsideArticle := rfl

/- 原文
第六十一条　交付表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。
-/

/- 未获通过的法规案重新提出。提案人认为必须制定时可依程序重新提出，市人大未通过的须提请市人大审议决定 -/
inductive ResubmissionRoute where
  | unavailable | agendaDecision | assemblyDeliberation
  deriving DecidableEq

def resubmissionRoute (failedVote proposerDeemsNecessary assemblyRejected : Bool) :
    ResubmissionRoute :=
  if failedVote && proposerDeemsNecessary then
    if assemblyRejected then .assemblyDeliberation else .agendaDecision
  else .unavailable

theorem assemblyRejectionReturnsToAssembly :
    resubmissionRoute true true true = .assemblyDeliberation := rfl

example : resubmissionRoute true true false = .agendaDecision := rfl
example : resubmissionRoute true false true = .unavailable := rfl

end LocalLaw.«广西壮族自治区».«桂林市».«桂林市地方性法规制定条例»
