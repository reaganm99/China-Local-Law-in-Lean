import Std

/- 《吉林市人民代表大会专门委员会工作条例》
吉林市人民代表大会 · 索引公布日 2023-08-08，施行日 2023-08-08
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市人民代表大会专门委员会工作条例»

/- 原文
第十九条　专门委员会实行例会制。专门委员会会议，一般每季度举行一次。必要时，可随时召集。
专门委员会二分之一以上的组成人员提议召开专门委员会会议，主任委员应当召集。
-/

/- 第二款。达到组成人员二分之一的成员提议召开会议时，主任委员应当召集 -/
def CommitteeMembersTriggerMeeting (members proposers : Nat) : Prop :=
  0 < members ∧ proposers ≤ members ∧ members ≤ 2 * proposers

theorem oddCommitteeFloorHalfFallsShort (half : Nat) :
    ¬ CommitteeMembersTriggerMeeting (2 * half + 1) half := by
  unfold CommitteeMembersTriggerMeeting
  omega

example : CommitteeMembersTriggerMeeting 6 3 := by
  unfold CommitteeMembersTriggerMeeting
  decide
example : ¬ CommitteeMembersTriggerMeeting 7 3 := by
  unfold CommitteeMembersTriggerMeeting
  decide
example : CommitteeMembersTriggerMeeting 7 4 := by
  unfold CommitteeMembersTriggerMeeting
  decide

end LocalLaw.«吉林省».«吉林市».«吉林市人民代表大会专门委员会工作条例»
