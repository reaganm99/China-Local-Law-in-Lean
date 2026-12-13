import Std

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
上海市人民代表大会常务委员会 · 索引公布日 2021-03-24，施行日 2021-04-01
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
-/

namespace LocalLaw.«上海市».«本级».«上海市区和乡镇人民代表大会代表直接选举实施细则»

/- 原文
第十五条　选区的大小，按照每一选区选一名至三名代表划分。
本行政区域内各选区每一代表所代表的人口数应当大体相等。
-/

/- 选区应选代表名额。每一选区选一至三名代表。本行政区域各选区每一代表所代表的人口大体相等的要求未建模。 -/
def constituencySeatRange (seats : Nat) : Prop :=
  1 ≤ seats ∧ seats ≤ 3

theorem overThreeSeatsFailsConstituencyRange (seats : Nat) (h : 3 < seats) :
    ¬ constituencySeatRange seats := by
  intro within
  exact Nat.not_le_of_lt h within.2

example : constituencySeatRange 3 := by unfold constituencySeatRange; decide
example : ¬ constituencySeatRange 4 := overThreeSeatsFailsConstituencyRange 4 (by decide)

/- 原文
第十九条　凡年满十八周岁具备选民资格的中华人民共和国公民，按选区进行选民登记。
年满十八周岁选民年龄的计算，以当地的选举日为标准。
-/

/- 选举日年龄及按选区登记。具备选民资格的中国公民以当地选举日的年龄判断是否满十八周岁，达到条件的按选区登记。 -/
def districtRegistrationRequired (citizen eligible : Bool) (ageOnElectionDay : Nat) : Prop :=
  citizen = true ∧ eligible = true ∧ 18 ≤ ageOnElectionDay

theorem eligibleCitizenRegistersAtVotingAge (ageOnElectionDay : Nat)
    (h : 18 ≤ ageOnElectionDay) : districtRegistrationRequired true true ageOnElectionDay :=
  ⟨rfl, rfl, h⟩

example : districtRegistrationRequired true true 18 := eligibleCitizenRegistersAtVotingAge 18 (by decide)
example : ¬ districtRegistrationRequired true true 17 := by unfold districtRegistrationRequired; decide

/- 原文
第三十一条　正式代表候选人的人数应当多于应选代表名额的三分之一至一倍。
-/

/- 正式代表候选人数的差额范围。以正式候选人数减去应选名额计差额，差额至少为应选名额的三分之一且至多为应选名额的一倍。用整数交叉相乘计算，不对分数作截断。 -/
def officialCandidateRange (seats candidates : Nat) : Prop :=
  seats < candidates ∧ seats ≤ 3 * (candidates - seats) ∧ candidates ≤ 2 * seats

theorem moreThanDoubleFailsCandidateRange (seats candidates : Nat)
    (h : 2 * seats < candidates) : ¬ officialCandidateRange seats candidates := by
  intro within
  exact Nat.not_le_of_lt h within.2.2

example : officialCandidateRange 3 4 := by unfold officialCandidateRange; decide
example : ¬ officialCandidateRange 3 7 := moreThanDoubleFailsCandidateRange 3 7 (by decide)
example : ¬ officialCandidateRange 4 5 := by unfold officialCandidateRange; decide

end LocalLaw.«上海市».«本级».«上海市区和乡镇人民代表大会代表直接选举实施细则»


/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
上海市人民代表大会常务委员会 · 索引公布日 2021-03-24，施行日 2021-04-01
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
-/

namespace LocalLaw.«上海市».«本级».«上海市区和乡镇人民代表大会代表直接选举实施细则».Extra13

/- 原文
第十三条　中国人民解放军驻沪部队的代表名额，由所在区人民代表大会常务委员会根据驻军建制或者人数与驻军有关领导机关、人民武装部协商决定。
-/

/- 代表名额决定程序。驻沪部队名额由所在区人大常委会依法协商决定。 -/
def stationedDeputyAllocation13 (districtStandingCommittee stationedUnitQuota consultation : Bool) : Bool := districtStandingCommittee && stationedUnitQuota && consultation
theorem stationedDeputyAllocation13Positive : stationedDeputyAllocation13 true true true = true := rfl
example : stationedDeputyAllocation13 true true true = true := rfl
example : stationedDeputyAllocation13 true true false = false := rfl

/- 原文
第三十七条　投票日期从选举日起，一般为一至三天。
-/

/- 全文。自选举日起计算，通常安排一至三日；本条未列出例外的具体条件。 -/
def inOrdinaryVotingWindow37 (electionDay scheduledFirstDay scheduledDays day : Nat) : Bool :=
  decide (scheduledFirstDay = electionDay ∧ 1 ≤ scheduledDays ∧ scheduledDays ≤ 3 ∧
    scheduledFirstDay ≤ day ∧ day < scheduledFirstDay + scheduledDays)
theorem ordinaryVotingThirdDay37 : inOrdinaryVotingWindow37 20 20 3 22 = true := by decide
example : inOrdinaryVotingWindow37 20 20 1 20 = true := by decide
example : inOrdinaryVotingWindow37 20 20 3 23 = false := by decide
example : inOrdinaryVotingWindow37 20 21 3 22 = false := by decide

/- 原文
第三十八条　选民凭选民证领取选票。选举一律采用无记名投票的方法。
-/

/- 全文。凭选民证领取并以无记名方式投票。 -/
def directElectionBallot38 (voterCredential secretBallot : Bool) : Bool := voterCredential && secretBallot
theorem directElectionBallot38Positive : directElectionBallot38 true true = true := rfl
example : directElectionBallot38 true true = true := rfl
example : directElectionBallot38 true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市区和乡镇人民代表大会代表直接选举实施细则».Extra13
