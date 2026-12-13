import Std

/- 《忻州市人民代表大会议事规则》
忻州市人民代表大会 · 索引公布日 2025-06-12，施行日 2025-06-12
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市人民代表大会议事规则»

/- 原文
第二十九条　代表十人以上联名可以对列入会议议程的议案或者准备交付大会表决的决议草案提出书面修正案，由主席团决定是否提交代表团审议和提请全体会议表决。
-/

/- 第二十九条书面修正案的提出条件。至少十名代表联名，书面修正案须针对议程内议案或准备交付大会表决的决议草案 -/
def canSubmitAmendment (signers : Nat) (written agendaBill draftReadyForVote : Bool) : Bool :=
  decide (10 ≤ signers) && written && (agendaBill || draftReadyForVote)

theorem tenJointSignersMeetAmendmentThreshold (agendaBill draftReadyForVote : Bool)
    (eligible : (agendaBill || draftReadyForVote) = true) :
    canSubmitAmendment 10 true agendaBill draftReadyForVote = true := by
  unfold canSubmitAmendment
  rw [eligible]
  decide

example : canSubmitAmendment 10 true false true = true := rfl
example : canSubmitAmendment 9 true true false = false := rfl

/- 原文
第四十五条　代表大会补选省人民代表大会代表，常务委员会组成人员，市长、副市长，市监察委员会主任，市中级人民法院院长和市人民检察院检察长时，候选人人数可以多于应选人数，也可以与应选人数相等。
-/

/- 第四十五条所列补选的候选人数。候选人数可等于应选人数，也可多于应选人数 -/
def byElectionCountAllowed (seats candidates : Nat) : Bool :=
  decide (seats ≤ candidates)

theorem equalByElectionCountsAllowed (seats : Nat) :
    byElectionCountAllowed seats seats = true := by
  simp [byElectionCountAllowed]

example : byElectionCountAllowed 2 3 = true := rfl
example : byElectionCountAllowed 3 2 = false := rfl

end LocalLaw.«山西省».«忻州市».«忻州市人民代表大会议事规则»


/- 《忻州市人民代表大会议事规则》
忻州市人民代表大会 · 索引公布日 2025-06-12，施行日 2025-06-12
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市人民代表大会议事规则».Extra14

/- 原文
第十四条　代表大会会议主席团成员在代表中产生。
除每届代表大会第一次会议外，市人民政府组成人员，市监察委员会、市中级人民法院和市人民检察院的负责人不担任主席团成员职务。
-/

/- 主席团成员的代表身份与任职限制。以代表身份、是否为本届首次会议及是否担任条文列举职务核查资格。 -/
def meetsPresidiumEligibility (deputy firstMeeting listedOffice : Bool) : Bool :=
  deputy && (firstMeeting || !listedOffice)

theorem firstMeetingStillRequiresDeputy (listedOffice : Bool) :
    meetsPresidiumEligibility false true listedOffice = false := rfl

example : meetsPresidiumEligibility true true true = true := rfl
example : meetsPresidiumEligibility true false true = false := rfl
example : meetsPresidiumEligibility true false false = true := rfl

end LocalLaw.«山西省».«忻州市».«忻州市人民代表大会议事规则».Extra14
