import Std

/- 《徐州市制定地方性法规条例》
徐州市人民代表大会 · 索引公布日 2024-04-03，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市制定地方性法规条例»

/- 原文
第三十九条　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将法规草案、对法规草案的说明及相关资料发给常务委员会组成人员。
常务委员会组成人员应当听取人民群众的意见和建议，参加统一组织的调研等活动，认真研究法规草案，做好审议发言准备。
常务委员会会议审议地方性法规案时，应当安排必要的时间，保证常务委员会组成人员充分发表意见。
-/

/- 第一款审议材料送达期限。列入常务委员会会议议程且无特殊情况时，法规草案及其说明和相关资料均应至少提前七日发给常务委员会组成人员 -/
def meetsOrdinaryDispatchDeadline
    (onStandingCommitteeAgenda specialCircumstances : Bool)
    (draftLeadDays explanationLeadDays materialsLeadDays : Nat) : Bool :=
  !(onStandingCommitteeAgenda && !specialCircumstances) ||
    (decide (7 ≤ draftLeadDays) && decide (7 ≤ explanationLeadDays) &&
      decide (7 ≤ materialsLeadDays))

theorem ordinaryDispatchNeedsSevenDaysForRelatedMaterials
    (draftLeadDays explanationLeadDays materialsLeadDays : Nat)
    (late : materialsLeadDays < 7) :
    meetsOrdinaryDispatchDeadline true false draftLeadDays explanationLeadDays
      materialsLeadDays = false := by
  simp [meetsOrdinaryDispatchDeadline, Nat.not_le_of_lt late]

example : meetsOrdinaryDispatchDeadline true false 7 7 7 = true := by decide
example : meetsOrdinaryDispatchDeadline true false 8 7 6 = false := by decide
example : meetsOrdinaryDispatchDeadline true true 6 6 6 = true := by decide

/- 原文
第五十二条　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告；必要时，主任会议也可以决定延期审议。
-/

/- 主任会议终止审议裁量。对已列入常务委员会会议审议的法规案，因重大分歧搁置审议满一年，或暂不付表决满一年且未再次列入议程时，主任会议可以决定终止并报告 -/
inductive ReviewInterruption where
  | shelvedOverMajorDisagreement
  | voteDeferred (relisted : Bool)

def terminationPermitted (enteredStandingCommitteeReview : Bool)
    (interruption : ReviewInterruption) (fullYears : Nat) : Bool :=
  enteredStandingCommitteeReview && decide (1 ≤ fullYears) &&
    match interruption with
    | .shelvedOverMajorDisagreement => true
    | .voteDeferred relisted => !relisted

theorem relistedDeferredBillCannotTerminateOnThatGround
    (enteredStandingCommitteeReview : Bool) (fullYears : Nat) :
    terminationPermitted enteredStandingCommitteeReview (.voteDeferred true) fullYears =
      false := by
  simp [terminationPermitted]

example : terminationPermitted true .shelvedOverMajorDisagreement 1 = true := by decide
example : terminationPermitted true (.voteDeferred false) 1 = true := by decide
example : terminationPermitted true (.voteDeferred false) 0 = false := by decide
example : terminationPermitted true (.voteDeferred true) 1 = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市制定地方性法规条例»
