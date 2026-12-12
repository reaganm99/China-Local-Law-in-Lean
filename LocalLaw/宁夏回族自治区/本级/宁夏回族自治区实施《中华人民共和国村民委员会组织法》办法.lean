import Std

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-09-24，施行日 2026-09-24
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法»

/- 原文
第十三条　人数较多或者居住分散的村，可以设立村民代表会议，讨论决定村民会议授权的事项。村民代表会议由村民委员会成员和村民代表组成，村民代表应当占村民代表会议组成人员的五分之四以上，妇女村民代表应当占村民代表会议组成人员的三分之一以上。
-/

/- 村民代表会议的组成人员比例。模型核对村民代表占组成人员至少五分之四且妇女村民代表占组成人员至少三分之一的两项要求。 -/
def RepresentativeCompositionRatios (members representatives womenRepresentatives : Nat) : Prop :=
  4 * members ≤ 5 * representatives ∧ members ≤ 3 * womenRepresentatives

theorem insufficient_women_prevents_composition_compliance
    {members representatives womenRepresentatives : Nat}
    (shortfall : 3 * womenRepresentatives < members) :
    ¬ RepresentativeCompositionRatios members representatives womenRepresentatives :=
  fun qualified => Nat.not_le_of_lt shortfall qualified.2

example : RepresentativeCompositionRatios 30 24 10 := by
  unfold RepresentativeCompositionRatios
  decide

example : ¬ RepresentativeCompositionRatios 30 24 9 := by
  unfold RepresentativeCompositionRatios
  decide

/- 原文
第十八条　召开村民小组会议，应当有本村民小组十八周岁以上的村民三分之二以上，或者本村民小组三分之二以上的户的代表参加，所作决定应当经到会人员的过半数同意。
召开村民小组会议，村民小组组长应当提前通知村民拟讨论的具体事项，并做好村民小组会议记录。村民小组会议记录应当包括时间、地点、会议内容、决定事项等。
-/

/- 村民小组会议的出席比例和决定表决比例。出席需达到本小组成年村民人数或户数相应基数的三分之二，户数口径以出席的户代表为单位。决定须获得到会人员过半数同意。 -/
def GroupDecisionPasses (adults adultAttendees households householdRepresentatives attendees approvals : Nat) :
    Prop :=
  (2 * adults ≤ 3 * adultAttendees ∨ 2 * households ≤ 3 * householdRepresentatives) ∧
    attendees < 2 * approvals

theorem half_of_attendees_cannot_approve
    {adults adultAttendees households householdRepresentatives attendees approvals : Nat}
    (atMostHalf : 2 * approvals ≤ attendees) :
    ¬ GroupDecisionPasses adults adultAttendees households householdRepresentatives attendees approvals :=
  fun passed => Nat.not_lt_of_ge atMostHalf passed.2

example : GroupDecisionPasses 12 8 9 5 8 5 := by
  unfold GroupDecisionPasses
  decide

example : GroupDecisionPasses 12 7 9 6 8 5 := by
  unfold GroupDecisionPasses
  decide

example : ¬ GroupDecisionPasses 12 8 9 5 8 4 := by
  unfold GroupDecisionPasses
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法»
