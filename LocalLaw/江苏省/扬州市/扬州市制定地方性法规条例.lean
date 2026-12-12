import Std

/- 《扬州市制定地方性法规条例》
扬州市人民代表大会 · 索引公布日 2024-04-07，施行日 2024-04-15
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市制定地方性法规条例»

/- 原文
第三十八条　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将法规草案及其说明、必要的参阅资料发给常务委员会组成人员。
常务委员会组成人员应当听取人民群众的意见和建议，参加统一组织的调研等活动，认真研究法规草案，做好审议发言准备。
常务委员会会议审议地方性法规案时，应当安排必要的时间，保证常务委员会组成人员充分发表意见。
-/

/- 第三十八条第一款，列入常委会会议议程的法规案材料发送。除特殊情况外，应至少提前七日向常委会组成人员发送法规草案、说明及必要参阅资料。 -/
def circulationComplies
    (onAgenda specialCircumstances allRequiredMaterialsSent : Bool) (daysBeforeMeeting : Nat) : Prop :=
  onAgenda = true → specialCircumstances = false →
    allRequiredMaterialsSent = true ∧ 7 ≤ daysBeforeMeeting

theorem sixDaysIsTooLate :
    ¬ circulationComplies true false true 6 := by
  unfold circulationComplies
  decide

example : circulationComplies true false true 7 := by unfold circulationComplies; decide
example : ¬ circulationComplies true false false 8 := by unfold circulationComplies; decide
example : circulationComplies true true false 6 := by unfold circulationComplies; decide

/- 原文
第五十二条　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该地方性法规案的审议即行终止。
-/

/- 第五十二条，常委会会议法规案的撤回与审议终止。列入议程的法规案在交付表决前由提案人要求撤回，经说明理由、主任会议同意并向常委会报告后，审议即行终止。 -/
def withdrawalTerminatesDeliberation
    (onAgenda beforeSubmissionToVote sponsorRequestsWithdrawal reasonExplained
      directorsMeetingAgrees reportedToStandingCommittee : Bool) : Bool :=
  onAgenda && beforeSubmissionToVote && sponsorRequestsWithdrawal && reasonExplained &&
    directorsMeetingAgrees && reportedToStandingCommittee

theorem approvalNecessaryForTermination (onAgenda beforeSubmissionToVote
    sponsorRequestsWithdrawal reasonExplained reportedToStandingCommittee : Bool) :
    withdrawalTerminatesDeliberation onAgenda beforeSubmissionToVote
      sponsorRequestsWithdrawal reasonExplained false reportedToStandingCommittee = false := by
  simp [withdrawalTerminatesDeliberation]

example : withdrawalTerminatesDeliberation true true true true true true = true := rfl
example : withdrawalTerminatesDeliberation true true true true true false = false := rfl
example : withdrawalTerminatesDeliberation true false true true true true = false := rfl

end LocalLaw.«江苏省».«扬州市».«扬州市制定地方性法规条例»
