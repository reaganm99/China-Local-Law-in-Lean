import Std

/-
《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》 · 2021年5月27日修正，同日起施行
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
-/

namespace LocalLaw.«北京市».«区乡镇代表选举»

/- 原文
第二十六条　选区的大小，按照每一选区选一名至三名代表划分。

本行政区域内各选区每一代表所代表的人口数应当大体相等。
-/

/- 仅检验选区的应选名额。第二款的人口代表比例另行判断。 -/
def districtSeatCount (seats : Nat) : Prop :=
  1 ≤ seats ∧ seats ≤ 3

theorem districtSeatBounds (seats : Nat) :
    districtSeatCount seats ↔ seats = 1 ∨ seats = 2 ∨ seats = 3 := by
  unfold districtSeatCount
  omega

example : districtSeatCount 1 := by
  unfold districtSeatCount
  decide
example : districtSeatCount 3 := by
  unfold districtSeatCount
  decide
example : ¬ districtSeatCount 0 := by
  unfold districtSeatCount
  decide
example : ¬ districtSeatCount 4 := by
  unfold districtSeatCount
  decide

/- 原文
第四十一条　预选按选区进行，参加预选的选民人数不得少于该选区选民总数的三分之一；预选采用无记名投票的方式，可以召开选民大会或者以选民小组为单位进行投票；预选由选举委员会主持，或者由选举委员会委托选区工作组主持；预选结果由选举委员会审查确认后向选民公告。
-/

/- 输入该选区实际参加预选人数与选民总数，仅检验最低人数。 -/
def primaryTurnoutThreshold (participating electorate : Nat) : Prop :=
  electorate ≤ 3 * participating

theorem primaryExactThird (participating : Nat) :
    primaryTurnoutThreshold participating (3 * participating) := by
  exact Nat.le_refl _

example : primaryTurnoutThreshold 3 9 := by
  unfold primaryTurnoutThreshold
  decide
example : ¬ primaryTurnoutThreshold 3 10 := by
  unfold primaryTurnoutThreshold
  decide

/- 原文
第五十四条　每次选举所投的票数，等于或者少于投票人数的有效，多于投票人数的无效。

每一张选票所选的人数，等于或者少于规定应选代表人数的有效，多于规定应选代表人数的作废。
-/

/- 分别检验整场投票的票数与单张选票所选人数。 -/
def pollingCountWithinLimit (ballots participating : Nat) : Prop :=
  ballots ≤ participating

def ballotSelectionsWithinLimit (selected seats : Nat) : Prop :=
  selected ≤ seats

theorem exactCountsMeetLimits (participating seats : Nat) :
    pollingCountWithinLimit participating participating ∧
      ballotSelectionsWithinLimit seats seats :=
  ⟨Nat.le_refl _, Nat.le_refl _⟩

example : pollingCountWithinLimit 99 100 := by
  unfold pollingCountWithinLimit
  decide
example : ¬ pollingCountWithinLimit 101 100 := by
  unfold pollingCountWithinLimit
  decide
example : ballotSelectionsWithinLimit 2 3 := by
  unfold ballotSelectionsWithinLimit
  decide
example : ¬ ballotSelectionsWithinLimit 4 3 := by
  unfold ballotSelectionsWithinLimit
  decide

/- 原文
第六十四条　补选代表，采用无记名投票方式进行。选区全体选民的过半数参加投票，补选有效。代表候选人获得参加投票的选民过半数的选票时，始得当选。
-/

/- 仅检验补选的投票方式和两项人数门槛。 -/
def byElectionThresholds (secretBallot : Bool) (electorate participating votes : Nat) : Prop :=
  secretBallot = true ∧ electorate < 2 * participating ∧ participating < 2 * votes

theorem halfTurnoutFailsByElection (secretBallot : Bool) (participating votes : Nat) :
    ¬ byElectionThresholds secretBallot (2 * participating) participating votes := by
  simp [byElectionThresholds]

example : byElectionThresholds true 100 51 26 := by
  unfold byElectionThresholds
  decide
example : ¬ byElectionThresholds true 100 50 50 := by
  unfold byElectionThresholds
  decide
example : ¬ byElectionThresholds true 100 60 30 := by
  unfold byElectionThresholds
  decide
example : ¬ byElectionThresholds false 100 51 26 := by
  unfold byElectionThresholds
  decide

end LocalLaw.«北京市».«区乡镇代表选举»


/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
北京市人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-05-27
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
-/

namespace LocalLaw.«北京市».«本级».«北京市区、乡、民族乡、镇人民代表大会代表选举实施细则».Extra8

/- 原文
第八条　驻京人民解放军和人民武装警察部队按照《中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法》选举所在区人民代表大会的代表。
-/

/- 驻京部队选举所在区代表的规范依据。驻京解放军和武警依法选举所在区人大代表 -/
def localMilitaryElectionRule (stationedInBeijingPLA stationedInBeijingArmedPolice electsRepresentativesInStationDistrict : Bool) : Bool :=
  (stationedInBeijingPLA || stationedInBeijingArmedPolice) && electsRepresentativesInStationDistrict

theorem localMilitaryElectionRuleBoundary :
    localMilitaryElectionRule true true true = true ∧ localMilitaryElectionRule true true false = false := by decide

example : localMilitaryElectionRule true true true = true := by decide
example : localMilitaryElectionRule true true false = false := by decide

/- 原文
第三十三条　不能行使选举权利的精神病患者和其他无行为能力的人，经选举委员会确认，不列入选民名单。
-/

/- 无行使能力及委员会确认。不能行使选举权利的精神病患者或其他无行为能力人，经选举委员会确认不列入选民名单 -/
def voterListCapacityExclusion (mentalIllness otherwiseIncapacitated cannotExerciseElectoralRights confirmedByElectionCommittee : Bool) : Bool :=
  (mentalIllness || otherwiseIncapacitated) && cannotExerciseElectoralRights && confirmedByElectionCommittee

theorem voterListCapacityExclusionBoundary :
    voterListCapacityExclusion true true true true = true ∧ voterListCapacityExclusion true true true false = false := by decide

example : voterListCapacityExclusion true true true true = true := by decide
example : voterListCapacityExclusion true true true false = false := by decide

/- 原文
第三十四条　因危害国家安全或者其他严重刑事犯罪案被羁押，正在受侦查、起诉、审判的人，经人民检察院或者人民法院决定，在被羁押期间停止行使选举权利。
-/

/- 在押期间暂时停止行使选举权。严重刑事案件被羁押且处于侦查起诉审判，经检察院法院决定，被羁押期间暂停 -/
def detentionElectoralSuspension (seriousCriminalCase inCustody investigation prosecution trial procuratorateDecision courtDecision : Bool) : Bool :=
  seriousCriminalCase && inCustody && (investigation || prosecution || trial) && (procuratorateDecision || courtDecision)

theorem detentionElectoralSuspensionBoundary :
    detentionElectoralSuspension true true true true true true true = true ∧ detentionElectoralSuspension true false true true true true true = false := by decide

example : detentionElectoralSuspension true true true true true true true = true := by decide
example : detentionElectoralSuspension true false true true true true true = false := by decide

/- 原文
第五十九条　区、乡、民族乡、镇人民代表大会的代表在任期内，因故出缺，由原选区补选。
-/

/- 任期内代表出缺的补选机关。区乡民族乡镇代表任期内出缺由原选区补选 -/
def originalDistrictByelection (coveredDistrictOrTownshipRepresentative vacancyDuringTerm originalElectoralDistrict : Bool) : Bool :=
  coveredDistrictOrTownshipRepresentative && vacancyDuringTerm && originalElectoralDistrict

theorem originalDistrictByelectionBoundary :
    originalDistrictByelection true true true = true ∧ originalDistrictByelection true true false = false := by decide

example : originalDistrictByelection true true true = true := by decide
example : originalDistrictByelection true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市区、乡、民族乡、镇人民代表大会代表选举实施细则».Extra8
