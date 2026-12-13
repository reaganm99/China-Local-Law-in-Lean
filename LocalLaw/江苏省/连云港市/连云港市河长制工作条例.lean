import Std

/- 《连云港市河长制工作条例》
连云港市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市河长制工作条例»

/- 原文
第二十一条　对巡查、举报或者其他途径发现的问题，各级河长应当按照下列规定处理：
（一）属于自身职责范围或者应当由本级河长制责任单位处理的，应当及时处理或者协调督促相关责任单位按照职责分工处理；
（二）按照职责应当由上一级河长或者上一级河长制责任单位处理的，提请上一级河长协调处理；
（三）按照职责应当由下一级河长或者下一级河长制责任单位处理的，移交并督促下一级河长协调处理。
对河湖管理保护问题的处理，同级河长之间有职责争议或者由本级河长协调处理有困难的，应当逐级报告，由上一级河长协调解决。
-/

/- 问题按职责处理及逐级协调。对各途径发现的问题，按本级、上级、下级职责确定处理措施。同级职责争议或本级协调困难时，逐级报告，由上一级河长协调解决 -/
inductive ResponsibleLevel where
  | current | higher | lower
  deriving DecidableEq

inductive IssueHandling where
  | handlePromptlyOrCoordinate
  | requestHigherCoordination
  | transferAndUrgeLowerCoordination
  | reportThroughLevelsForHigherResolution
  deriving DecidableEq

def issueHandling (level : ResponsibleLevel) (peerDispute localCoordinationDifficult : Bool) :
    IssueHandling :=
  if peerDispute || localCoordinationDifficult then .reportThroughLevelsForHigherResolution
  else
    match level with
    | .current => .handlePromptlyOrCoordinate
    | .higher => .requestHigherCoordination
    | .lower => .transferAndUrgeLowerCoordination

theorem coordinationDifficultyRequiresReporting (level : ResponsibleLevel) (peerDispute : Bool) :
    issueHandling level peerDispute true = .reportThroughLevelsForHigherResolution := by
  simp [issueHandling]

example : issueHandling .lower false false = .transferAndUrgeLowerCoordination := by decide
example : issueHandling .current true false ≠ .handlePromptlyOrCoordinate := by decide

/- 原文
第三十九条　各级河长有下列行为之一的，由上一级河长、本级总河长进行提醒、约谈、通报；需要追究责任的，按照有关规定处理：
（一）未按照规定巡查责任河湖的；
（二）对发现的问题处理不及时或者督促整改不到位的；
（三）未按照要求落实本级总河长、上一级河长交办事项的；
（四）对河湖管理突出问题、社会公众反映的问题处理不及时或者处理不当的；
（五）目标任务落实不到位的；
（六）其他未按照规定履行河长职责的行为。
-/

/- 河长履职监督措施的启动。未按规定巡查、发现问题处理迟延或督促整改不到位等列举情形任一成立，进入上一级河长、本级总河长提醒、约谈、通报的适用范围 -/
structure RiverChiefShortcomings where
  failureToPatrolAsRequired : Bool
  delayedIssueHandling : Bool
  inadequateRemediationFollowup : Bool
  assignedMattersNotImplemented : Bool
  delayedOrImproperHandlingOfProminentOrPublicIssues : Bool
  targetsNotMet : Bool
  otherFailureToPerformDuties : Bool

def triggersChiefOversight (s : RiverChiefShortcomings) : Bool :=
  s.failureToPatrolAsRequired || s.delayedIssueHandling || s.inadequateRemediationFollowup ||
  s.assignedMattersNotImplemented || s.delayedOrImproperHandlingOfProminentOrPublicIssues ||
  s.targetsNotMet || s.otherFailureToPerformDuties

theorem delayedHandlingTriggersOversight (s : RiverChiefShortcomings)
    (h : s.delayedIssueHandling = true) : triggersChiefOversight s = true := by
  simp [triggersChiefOversight, h]

example : triggersChiefOversight ⟨false, false, true, false, false, false, false⟩ = true := by decide
example : triggersChiefOversight ⟨false, false, false, false, false, false, false⟩ = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市河长制工作条例»


/- 《连云港市河长制工作条例》
连云港市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市河长制工作条例».Extra29

/- 原文
第二十九条　推进河长制工作与河湖生态恢复性司法的衔接，建立健全河湖生态恢复性资金管理机制，支持司法机关对河湖生态恢复性司法的运用，依法责令破坏河湖水环境的行为人履行河湖生态恢复责任。
-/

/- 河湖水环境破坏行为人的恢复责任。依法责令破坏河湖水环境的行为人履行河湖生态恢复责任 -/
def riverEcologicalRestorationOrder (actorCausedDestruction riverOrLakeWaterEnvironment lawfulOrder : Bool) : Bool :=
  actorCausedDestruction && riverOrLakeWaterEnvironment && lawfulOrder

theorem riverEcologicalRestorationOrderBoundary :
    riverEcologicalRestorationOrder true true true = true ∧ riverEcologicalRestorationOrder true true false = false := by decide

example : riverEcologicalRestorationOrder true true true = true := by decide
example : riverEcologicalRestorationOrder true true false = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市河长制工作条例».Extra29
