import Std

/- 《上海市人民代表大会关于代表议案的规定》
上海市人民代表大会常务委员会 · 索引公布日 2025-09-25，施行日 2025-09-26
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
-/

namespace LocalLaw.«上海市».«本级».«上海市人民代表大会关于代表议案的规定»

/- 原文
第二条　代表依法向市人民代表大会提出议案，是法律赋予代表参与管理地方国家事务的权利。
-/

/- 代表提出议案的权利。依法向市人民代表大会提出议案属于代表参与管理地方国家事务的权利。 -/
def isArticle2MotionRight (deputy lawful toMunicipalCongress : Bool) : Bool :=
  deputy && lawful && toMunicipalCongress

theorem article2MunicipalCongressRequired (deputy lawful : Bool) :
    isArticle2MotionRight deputy lawful false = false := by simp [isArticle2MotionRight]

example : isArticle2MotionRight true true true = true := rfl
example : isArticle2MotionRight false true true = false := rfl

/- 原文
第十一条　大会秘书处根据市人民代表大会有关专门委员会或者议案审查委员会的处理意见，向市人民代表大会主席团提出代表议案处理意见的报告，由主席团决定是否列入本次大会议程，或者先交有关专门委员会或者议案审查委员会审查，提出审查意见，再由主席团决定是否列入本次大会议程。
经市人民代表大会主席团审议通过的代表议案处理意见的报告，印发大会全体代表。
-/

/- 议程决定程序及报告印发。秘书处根据委员会处理意见向主席团报告。主席团可直接决定，也可先交委员会审查再决定。主席团审议通过的报告印发大会全体代表。 -/
inductive MotionAgendaStage where
  | committeeReview | presidiumDecision
  deriving DecidableEq

def motionAgendaStage (referred opinionReceived : Bool) : MotionAgendaStage :=
  if referred && !opinionReceived then .committeeReview else .presidiumDecision

inductive MotionReportDistribution where
  | circulateToAllDeputies | awaitingApproval

def motionReportDistribution (presidiumApproved : Bool) : MotionReportDistribution :=
  if presidiumApproved then .circulateToAllDeputies else .awaitingApproval

theorem article11ReferredMotionAwaitsOpinion :
    motionAgendaStage true false = .committeeReview := rfl

theorem article11ApprovedReportDistributed :
    motionReportDistribution true = .circulateToAllDeputies := rfl

example : motionAgendaStage true true = .presidiumDecision := rfl
example : motionAgendaStage false false = .presidiumDecision := rfl
example : motionReportDistribution false = .awaitingApproval := rfl

end LocalLaw.«上海市».«本级».«上海市人民代表大会关于代表议案的规定»
