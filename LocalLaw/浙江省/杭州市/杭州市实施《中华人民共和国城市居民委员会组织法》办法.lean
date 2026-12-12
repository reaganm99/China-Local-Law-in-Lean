import Std

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
杭州市人民代表大会常务委员会 · 索引公布日 1999-01-04
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市实施《中华人民共和国城市居民委员会组织法》办法»

/- 原文
第七条　居民委员会根据居民居住状况，按照便于居民自治管理的原则，一般在一百户至七百户的范围内设立；特殊情况，范围可以适当扩大。
居民委员会的设立、撤销、规模调整，由当地人民政府的派出机关提出，报不设区的市、市辖区人民政府审批，并报市民政机关备案。
-/

/- 常规设立户数。通常一百至七百户，包含两端，特殊情况可适当扩大 -/
def normalHouseholdRange (households : Nat) : Bool :=
  decide (100 ≤ households ∧ households ≤ 700)

theorem aboveNormalHouseholdRange (households : Nat) (h : 700 < households) :
    normalHouseholdRange households = false := by
  unfold normalHouseholdRange
  exact decide_eq_false (fun accepted => (Nat.not_le_of_lt h) accepted.2)

example : normalHouseholdRange 100 = true ∧ normalHouseholdRange 700 = true := by decide
example : normalHouseholdRange 99 = false ∧ normalHouseholdRange 701 = false := by decide

/- 原文
第十九条　居民会议必须有全体十八周岁以上居民、户代表或者居民小组选举的代表过半数出席，才能举行。会议的决定，经出席人的过半数通过有效。
-/

/- 居民会议出席及表决门槛。按适用人员类别计总人数，过半数出席方可举行，出席者过半数赞成方可通过 -/
def meetingThresholds (eligible attending votingInFavor : Nat) : Bool :=
  decide (eligible < 2 * attending ∧ attending < 2 * votingInFavor)

theorem exactlyHalfAttendanceFails (eligible attending votingInFavor : Nat)
    (h : eligible = 2 * attending) :
    meetingThresholds eligible attending votingInFavor = false := by
  unfold meetingThresholds
  exact decide_eq_false (fun accepted => (Nat.ne_of_lt accepted.1) h)

example : meetingThresholds 10 6 4 = true := by decide
example : meetingThresholds 10 6 3 = false ∧ meetingThresholds 10 5 5 = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市实施《中华人民共和国城市居民委员会组织法》办法»
