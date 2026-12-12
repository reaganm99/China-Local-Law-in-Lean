import Std

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
无锡市人民代表大会常务委员会 · 索引公布日 2010-12-11，施行日 1999-08-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市各级人民代表大会常务委员会监督司法工作条例»

/- 原文
第十五条　人大常委会受理公民、法人和其他组织对司法机关及其工作人员的申诉、控告和检举，并根据情况交司法机关直接处理；或者转交司法机关处理，并要求在两个月内报告处理结果，不能按期处理完毕的，应当说明情况。
-/

/- 交办申诉、控告、检举后的处理报告。常委会转交司法机关处理并要求报告结果时，期限为两个月；不能按期处理完毕的，应当说明情况。 -/
def handlingReportTimely (referredWithReportRequest : Prop) (elapsedMonths : Nat) : Prop :=
  referredWithReportRequest ∧ elapsedMonths ≤ 2

def handlingExplanationDuty (referredWithReportRequest completedWithinDeadline : Prop) : Prop :=
  referredWithReportRequest ∧ ¬ completedWithinDeadline

theorem unfinishedReportRequiresExplanation
    (referredWithReportRequest completedWithinDeadline : Prop)
    (referred : referredWithReportRequest) (unfinished : ¬ completedWithinDeadline) :
    handlingExplanationDuty referredWithReportRequest completedWithinDeadline :=
  ⟨referred, unfinished⟩

example : handlingReportTimely True 2 ∧ handlingExplanationDuty True False := by
  unfold handlingReportTimely handlingExplanationDuty
  decide
example : ¬ handlingReportTimely True 3 ∧ ¬ handlingExplanationDuty False False := by
  unfold handlingReportTimely handlingExplanationDuty
  decide

/- 原文
第二十二条　司法机关及其工作人员，拒绝、妨碍人大常委会依法监督的，同级人大常委会可以分别情况，作出以下处理：
（一）责成有关机关负责人作出书面检查，并限期纠正；
（二）责成有关机关对直接责任人员作出处理；
（三）对由人大常委会任命的人员，依法作出免去或者撤销职务的决定；
（四）对由人民代表大会选举产生的人员，依法提出罢免案。
-/

/- 拒绝或妨碍依法监督时与任职来源有关的措施。发生拒绝或妨碍依法监督时，经常委会任命的人员可依法免去或撤销职务，经人民代表大会选举产生的人员可依法提出罢免案。 -/
def officeRemovalPermitted (refusalOrObstruction appointedByStandingCommittee lawful : Prop) : Prop :=
  refusalOrObstruction ∧ appointedByStandingCommittee ∧ lawful

def recallProposalPermitted (refusalOrObstruction electedByCongress lawful : Prop) : Prop :=
  refusalOrObstruction ∧ electedByCongress ∧ lawful

theorem electedOfficialRecallProposalPermitted (refusalOrObstruction electedByCongress lawful : Prop)
    (interference : refusalOrObstruction) (elected : electedByCongress) (legal : lawful) :
    recallProposalPermitted refusalOrObstruction electedByCongress lawful :=
  ⟨interference, elected, legal⟩

example : officeRemovalPermitted True True True := by
  unfold officeRemovalPermitted
  decide
example : ¬ recallProposalPermitted True False True := by
  unfold recallProposalPermitted
  decide

end LocalLaw.«江苏省».«无锡市».«无锡市各级人民代表大会常务委员会监督司法工作条例»
