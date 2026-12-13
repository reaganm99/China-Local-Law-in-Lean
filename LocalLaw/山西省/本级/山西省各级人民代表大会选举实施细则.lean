import Std

/- 《山西省各级人民代表大会选举实施细则》
山西省人民代表大会常务委员会 · 索引公布日 2025-06-04，施行日 2025-06-04
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
-/

namespace LocalLaw.«山西省».«本级».«山西省各级人民代表大会选举实施细则»

/- 原文
第十七条　选区的大小，按照每一选区选一至三名代表划分。
本行政区域内各选区的每一位代表所代表的人口数应当大体相等。
-/

/- 每一选区应选代表数。每区的应选名额下界为一，上界为三 -/
def districtSeatRange (seats : Nat) : Prop :=
  1 ≤ seats ∧ seats ≤ 3

theorem districtSeats_fourOutOfRange {seats : Nat}
    (h : districtSeatRange seats) (atMaximum : seats = 3) :
    ¬ districtSeatRange (seats + 1) := by
  subst seats
  unfold districtSeatRange
  decide

example : districtSeatRange 1 := by
  unfold districtSeatRange
  decide

example : ¬ districtSeatRange 0 := by
  unfold districtSeatRange
  decide

/- 原文
第三十四条　各政党、各人民团体或者选民、代表十人以上联名推荐的代表候选人，都应当列入代表候选人名单，选举委员会或人民代表大会主席团及任何个人，都不得调换或者增减。
-/

/- 候选人名单的推荐路径。政党或人民团体推荐，或者由十名以上选民或代表联名推荐的，应列入候选人名单 -/
def requiredCandidateListing (recommendedByParty recommendedByPeopleGroup : Bool)
    (qualifiedJointRecommenders : Nat) : Prop :=
  recommendedByParty = true ∨ recommendedByPeopleGroup = true ∨ 10 ≤ qualifiedJointRecommenders

theorem candidateList_jointThreshold :
    ¬ requiredCandidateListing false false 9 ∧ requiredCandidateListing false false 10 := by
  unfold requiredCandidateListing
  decide

example : requiredCandidateListing false true 0 := by
  unfold requiredCandidateListing
  decide

example : ¬ requiredCandidateListing false false 8 := by
  unfold requiredCandidateListing
  decide

end LocalLaw.«山西省».«本级».«山西省各级人民代表大会选举实施细则»
