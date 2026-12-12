import Std

/- 《上海市人民代表大会专门委员会工作条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-09-25，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
-/

namespace LocalLaw.«上海市».«上海市人民代表大会专门委员会工作条例»

/- 原文
第二十二条　专门委员会会议应当有专门委员会全体成员的过半数出席，始得举行。专门委员会成员因故不能出席专门委员会会议时，应当履行请假手续。
专门委员会会议议决事项，须经专门委员会全体成员的过半数通过。
-/

/- 专门委员会会议出席与表决。出席人数和赞成票数分别须超过全体成员的一半。 -/
def meetingQuorum (members present : Nat) : Prop := members < present + present

def majorityVote (members votes : Nat) : Prop := members < votes + votes

theorem quorum_of_majority_vote (members present votes : Nat)
    (votesLePresent : votes ≤ present) (passed : majorityVote members votes) :
    meetingQuorum members present := by
  exact Nat.lt_of_lt_of_le passed (Nat.add_le_add votesLePresent votesLePresent)

example : meetingQuorum 10 6 := by unfold meetingQuorum; decide
example : ¬ majorityVote 10 5 := by unfold majorityVote; decide

end LocalLaw.«上海市».«上海市人民代表大会专门委员会工作条例»
