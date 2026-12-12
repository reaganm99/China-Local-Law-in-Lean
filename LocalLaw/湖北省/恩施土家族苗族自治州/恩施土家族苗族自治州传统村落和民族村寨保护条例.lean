import Std

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
恩施土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
-/

namespace LocalLaw.«湖北省».«恩施土家族苗族自治州».«恩施土家族苗族自治州传统村落和民族村寨保护条例»

/- 原文
第十三条　具备下列条件的自然村或者行政村，可以申报县级民族村寨：
（一）少数民族人口比例不低于百分之三十，村（居）民户数不低于二十户，特色民居比例不低于百分之三十且布局协调、风格典型；
（二）民族传统习俗保存较好，民族风情浓郁；
（三）民族民间传统艺术、工艺留存完好，或者保存有与民族传统文化以及重要历史事件、历史名人相关的文物古迹；
（四）生态环境良好。
申报县级民族村寨应当经村（居）民会议或者村民代表会议讨论同意。
-/

/- 县级民族村寨的申报条件及村内同意程序。以分子和分母交叉相乘表示两项百分之三十门槛。特色民居须兼具协调布局和典型风格。完整留存传统艺术工艺与保存相关文物古迹是同项下的替代条件。 -/
def countyEthnicVillageApplication
    (minorityPopulation totalPopulation householdCount distinctiveHomes totalHomes : Nat)
    (coordinatedLayout typicalStyle wellPreservedCustoms strongEthnicCharacter
     intactTraditionalArtsAndCrafts relevantRelicsOrSites goodEnvironment
     residentMeetingConsent representativeMeetingConsent : Prop) : Prop :=
  0 < totalPopulation ∧ 0 < totalHomes ∧
    30 * totalPopulation ≤ 100 * minorityPopulation ∧ 20 ≤ householdCount ∧
    30 * totalHomes ≤ 100 * distinctiveHomes ∧ coordinatedLayout ∧ typicalStyle ∧
    wellPreservedCustoms ∧ strongEthnicCharacter ∧
    (intactTraditionalArtsAndCrafts ∨ relevantRelicsOrSites) ∧ goodEnvironment ∧
    (residentMeetingConsent ∨ representativeMeetingConsent)

theorem countyEthnicVillageApplicationRequiresThresholdsAndConsent
    (minorityPopulation totalPopulation householdCount distinctiveHomes totalHomes : Nat)
    (coordinatedLayout typicalStyle wellPreservedCustoms strongEthnicCharacter
     intactTraditionalArtsAndCrafts relevantRelicsOrSites goodEnvironment
     residentMeetingConsent representativeMeetingConsent : Prop)
    (eligible : countyEthnicVillageApplication minorityPopulation totalPopulation
      householdCount distinctiveHomes totalHomes coordinatedLayout typicalStyle
      wellPreservedCustoms strongEthnicCharacter intactTraditionalArtsAndCrafts
      relevantRelicsOrSites goodEnvironment residentMeetingConsent representativeMeetingConsent) :
    30 * totalPopulation ≤ 100 * minorityPopulation ∧ 20 ≤ householdCount ∧
      30 * totalHomes ≤ 100 * distinctiveHomes ∧
      (residentMeetingConsent ∨ representativeMeetingConsent) := by
  rcases eligible with ⟨_, _, populationThreshold, householdThreshold, homeThreshold,
    _, _, _, _, _, _, consent⟩
  exact ⟨populationThreshold, householdThreshold, homeThreshold, consent⟩

example : countyEthnicVillageApplication 30 100 20 6 20 True True True True
    False True True False True := by
  unfold countyEthnicVillageApplication
  decide

example : ¬ countyEthnicVillageApplication 30 100 19 6 20 True True True True
    True False True True False := by
  unfold countyEthnicVillageApplication
  decide

/- 原文
第十六条　传统村落、民族村寨保护和利用方案应当经村（居）民会议或者村民代表会议讨论同意后公告，公告期不得少于三十日。公告期满报县（市）人民政府批准后公布实施。
-/

/- 传统村落和民族村寨保护利用方案公布实施程序。公告前须经一种法定会议讨论同意，公告至少三十日，期满后报县（市）人民政府批准，获批后公布实施。 -/
def protectionPlanPublicationProcedure (noticeDays : Nat)
    (residentMeetingConsentBeforeNotice representativeMeetingConsentBeforeNotice
     submittedAfterNoticeExpired countyApprovalBeforePublication : Prop) : Prop :=
  (residentMeetingConsentBeforeNotice ∨ representativeMeetingConsentBeforeNotice) ∧
    30 ≤ noticeDays ∧ submittedAfterNoticeExpired ∧ countyApprovalBeforePublication

theorem protectionPlanPublicationExcludedByShortNotice (noticeDays : Nat)
    (residentMeetingConsentBeforeNotice representativeMeetingConsentBeforeNotice
     submittedAfterNoticeExpired countyApprovalBeforePublication : Prop)
    (shortNotice : noticeDays < 30) :
    ¬ protectionPlanPublicationProcedure noticeDays residentMeetingConsentBeforeNotice
      representativeMeetingConsentBeforeNotice submittedAfterNoticeExpired
      countyApprovalBeforePublication := by
  intro procedure
  exact (Nat.not_le_of_lt shortNotice) procedure.2.1

example : protectionPlanPublicationProcedure 30 False True True True := by
  unfold protectionPlanPublicationProcedure
  decide

example : ¬ protectionPlanPublicationProcedure 29 True False True True := by
  unfold protectionPlanPublicationProcedure
  decide

end LocalLaw.«湖北省».«恩施土家族苗族自治州».«恩施土家族苗族自治州传统村落和民族村寨保护条例»
