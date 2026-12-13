import Std

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
克孜勒苏柯尔克孜自治州人民代表大会 · 索引公布日 2025-04-23，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
-/

namespace LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州人民代表大会议事规则»

/- 原文
第三条　自治州人民代表大会议事活动坚持以人民为中心，发展全过程人民民主，实行民主集中制原则，充分发扬民主，集体行使职权。
-/

/- 集体行使职权。议事活动中的职权由自治州人民代表大会集体行使。 -/
def collectiveExerciseCompliant (democracyDeliberated collectiveExercise : Bool) : Bool :=
  democracyDeliberated && collectiveExercise

theorem individualExerciseFails (democracyDeliberated : Bool) :
    collectiveExerciseCompliant democracyDeliberated false = false := by
  simp [collectiveExerciseCompliant]

example : collectiveExerciseCompliant true true = true := by decide
example : collectiveExerciseCompliant true false = false := by decide

/- 原文
第十三条　主席团第一次会议分两个阶段举行，第一阶段会议由自治州人民代表大会常务委员会主任召集并主持，推选主席团常务主席；第二阶段会议由推选出的主席团常务主席主持。
-/

/- 主席团第一次会议的阶段、召集与主持。第一阶段由自治州人大常委会主任召集和主持，并推选主席团常务主席。第二阶段由推选出的常务主席主持。 -/
def firstPresidiumMeetingCompliant
    (directorConvened directorChaired executiveChairsElected electedChairChaired : Bool) : Bool :=
  directorConvened && directorChaired && executiveChairsElected && electedChairChaired

theorem secondStageRequiresElectedChair (convened chaired elected : Bool) :
    firstPresidiumMeetingCompliant convened chaired elected false = false := by
  simp [firstPresidiumMeetingCompliant]

example : firstPresidiumMeetingCompliant true true true true = true := by decide
example : firstPresidiumMeetingCompliant true true true false = false := by decide

/- 原文
第三十五条　自治州国民经济和社会发展计划、自治州预算经自治州人民代表大会批准后，在执行过程中必须作部分调整的，自治州人民政府应当将调整方案提请自治州人民代表大会常务委员会审查和批准。
-/

/- 已经批准的计划或预算在执行中必须部分调整时的提请程序。自治州人民政府应向自治州人大常委会提请审查和批准调整方案。 -/
def adjustmentFilingCompliant
    (approved implementing partialAdjustmentRequired requestedReview requestedApproval : Bool) :
    Bool :=
  !(approved && implementing && partialAdjustmentRequired) ||
    (requestedReview && requestedApproval)

theorem reviewRequestAloneInsufficient :
    adjustmentFilingCompliant true true true true false = false := by decide

example : adjustmentFilingCompliant true true true true true = true := by decide
example : adjustmentFilingCompliant true true true false true = false := by decide

/- 原文
第五十八条　自治州人民代表大会选举产生的自治州人民代表大会常务委员会组成人员，自治州人民政府州长、副州长，自治州监察委员会主任，自治州中级人民法院院长，自治州人民检察院检察长，自治州出席自治区人民代表大会代表，通过的自治州人民代表大会专门委员会组成人员，以自治州人民代表大会公告形式予以公布。
-/

/- 所列选举和通过事项的公布形式。所列选举结果及通过的专门委员会组成人员均以自治州人民代表大会公告公布。 -/
inductive PublicationMatter where
  | standingCommitteeMember | governor | deputyGovernor | supervisionCommissionDirector
  | intermediateCourtPresident | chiefProcurator | regionalCongressDelegate
  | specialCommitteeMember | other
  deriving DecidableEq

def article58PublicationRequired : PublicationMatter → Bool
  | .other => false
  | _ => true

def article58PublicationCompliant (matter : PublicationMatter)
    (publishedByCongressAnnouncement : Bool) : Bool :=
  !article58PublicationRequired matter || publishedByCongressAnnouncement

theorem governorElectionRequiresCongressAnnouncement :
    article58PublicationCompliant .governor false = false := by decide

example : article58PublicationCompliant .specialCommitteeMember true = true := by decide
example : article58PublicationCompliant .regionalCongressDelegate false = false := by decide

/- 原文
第六十一条　自治州人民代表大会会议使用国家通用语言文字和柯尔克孜、维吾尔语言文字。
-/

/- 大会会议使用的三种语言文字。会议使用国家通用语言文字、柯尔克孜语言文字和维吾尔语言文字。 -/
def meetingLanguagesCompliant (nationalCommon kirgiz uyghur : Bool) : Bool :=
  nationalCommon && kirgiz && uyghur

theorem meetingUsesBothNamedMinorityLanguages (nationalCommon kirgiz uyghur : Bool)
    (compliant : meetingLanguagesCompliant nationalCommon kirgiz uyghur = true) :
    kirgiz = true ∧ uyghur = true := by
  cases nationalCommon <;> cases kirgiz <;> cases uyghur <;>
    simp_all [meetingLanguagesCompliant]

example : meetingLanguagesCompliant true true true = true := by decide
example : meetingLanguagesCompliant true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州人民代表大会议事规则»
