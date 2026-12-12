import Std

/- 《江西省保护人民代表大会代表人身自由的规定》
江西省人民代表大会常务委员会 · 索引公布日 2019-09-28，施行日 2019-09-28
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920a9d7e8d243d
-/

namespace LocalLaw.«江西省».«本级».«江西省保护人民代表大会代表人身自由的规定»

/- 原文
第五条　对依照本规定已经被许可限制人身自由强制措施的县级以上地方各级人民代表大会代表，如果对其进一步采取法律规定的其他限制人身自由的强制措施或者刑事审判时，不需再报经许可。
-/

/- 县级以上地方各级人大代表进一步被采取措施或者接受刑事审判。此前已依规定获准采取限制人身自由的强制措施，进一步措施是法定的其他限制人身自由强制措施或者刑事审判时，无须再次报经许可。 -/
inductive FurtherAction where
  | otherStatutoryRestrictiveMeasure
  | criminalTrial
  | other
  deriving DecidableEq

def repeatPermissionWaived (localCountyOrAbove priorPermission : Prop)
    (action : FurtherAction) : Prop :=
  localCountyOrAbove ∧ priorPermission ∧
    (action = .otherStatutoryRestrictiveMeasure ∨ action = .criminalTrial)

theorem priorPermission_required_for_trial_waiver
    {localCountyOrAbove priorPermission : Prop}
    (h : repeatPermissionWaived localCountyOrAbove priorPermission .criminalTrial) :
    priorPermission :=
  h.2.1

example : repeatPermissionWaived True True .otherStatutoryRestrictiveMeasure := by
  unfold repeatPermissionWaived
  decide

example : ¬ repeatPermissionWaived True False .criminalTrial := by
  unfold repeatPermissionWaived
  decide

/- 原文
第七条　在人民代表大会及其常务委员会闭会期间，如果县级以上地方各级人民代表大会代表因为涉嫌犯罪，必须依法立即逮捕、刑事拘传、刑事拘留、取保候审、监视居住，否则可能严重影响案件侦查，又来不及召开人民代表大会或者常务委员会的会议时，可以先由常务委员会主任会议决定是否许可，再由主任会议提请常务委员会下一次会议确认。
-/

/- 县级以上地方各级人大代表涉嫌犯罪时的紧急许可。人大及常委会闭会、必须依法立即采取条文所列措施、否则可能严重影响侦查且来不及开会时，主任会议可先决定是否许可，再提请常委会下次会议确认。 -/
def emergencyPreliminaryDecision (localCountyOrAbove bothInRecess suspectedCrime
    listedMeasureImmediatelyRequired seriousInvestigationRisk
    timelyAssemblyOrStandingCommitteeMeeting : Prop) : Prop :=
  localCountyOrAbove ∧ bothInRecess ∧ suspectedCrime ∧
    listedMeasureImmediatelyRequired ∧ seriousInvestigationRisk ∧
    ¬ timelyAssemblyOrStandingCommitteeMeeting

theorem timelyMeeting_blocks_emergency_procedure
    {localCountyOrAbove bothInRecess suspectedCrime listedMeasureImmediatelyRequired
      seriousInvestigationRisk timelyAssemblyOrStandingCommitteeMeeting : Prop}
    (meeting : timelyAssemblyOrStandingCommitteeMeeting) :
    ¬ emergencyPreliminaryDecision localCountyOrAbove bothInRecess suspectedCrime
      listedMeasureImmediatelyRequired seriousInvestigationRisk
      timelyAssemblyOrStandingCommitteeMeeting :=
  fun h => h.2.2.2.2.2 meeting

example : emergencyPreliminaryDecision True True True True True False := by
  unfold emergencyPreliminaryDecision
  decide

example : ¬ emergencyPreliminaryDecision True True True True False False := by
  unfold emergencyPreliminaryDecision
  decide

/- 原文
第九条　对依照本规定已经许可实施刑事审判以及限制人身自由的强制措施或者处罚后，决定或者批准机关应当按照下列规定将处理情况或者结果书面报告代表所属该级人民代表大会主席团或者常务委员会：
（一）在判决生效后的三日内报告判决结果；
（二）在释放或者解除限制人身自由的强制措施后的三日内报告释放或者解除的原因和时间。
-/

/- 已获准实施刑事审判、限制人身自由的强制措施或者处罚后的书面报告。决定或者批准机关向代表所属的该级人大主席团或者常委会书面报告。判决生效后三日内报告结果，释放或者解除限制人身自由的强制措施后三日内报告原因和时间。 -/
inductive ReportingEvent where
  | judgmentEffective
  | released
  | measureLifted

def reportContentComplete (event : ReportingEvent)
    (includesResult includesReason includesTime : Prop) : Prop :=
  match event with
  | .judgmentEffective => includesResult
  | .released | .measureLifted => includesReason ∧ includesTime

def timelyWrittenReport (event : ReportingEvent) (daysAfterEvent : Nat)
    (written sentToProperBody includesResult includesReason includesTime : Prop) : Prop :=
  daysAfterEvent ≤ 3 ∧ written ∧ sentToProperBody ∧
    reportContentComplete event includesResult includesReason includesTime

theorem fourDays_exceeds_reporting_deadline
    (event : ReportingEvent)
    (written sentToProperBody includesResult includesReason includesTime : Prop) :
    ¬ timelyWrittenReport event 4 written sentToProperBody
      includesResult includesReason includesTime :=
  fun h => (by decide : ¬ 4 ≤ 3) h.1

example : timelyWrittenReport .judgmentEffective 3 True True True False False := by
  unfold timelyWrittenReport reportContentComplete
  decide

example : ¬ timelyWrittenReport .released 3 True True False True False := by
  unfold timelyWrittenReport reportContentComplete
  decide

end LocalLaw.«江西省».«本级».«江西省保护人民代表大会代表人身自由的规定»
