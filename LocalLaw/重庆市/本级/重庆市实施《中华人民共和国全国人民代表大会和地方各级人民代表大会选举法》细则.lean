import Std

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
重庆市人民代表大会常务委员会 · 索引公布日 2021-03-31，施行日 2021-04-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
-/

namespace LocalLaw.«重庆市».«本级».«重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则»

/- 原文
第一条　根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法），结合本市实际，制定本细则。
-/

/- 制定依据。细则以全国及地方人大选举法为依据并结合本市实际制定 -/
def electionRulesBasis (electionLawBasis localContext : Bool) : Bool :=
  electionLawBasis && localContext

theorem electionRulesBasisRequiresLocalcontext (localContext : Bool) :
    electionRulesBasis true localContext = localContext := by
  cases localContext <;> rfl

example : electionRulesBasis true true = true := by decide
example : electionRulesBasis true false = false := by decide

/- 原文
第二条　本市各级人民代表大会代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
-/

/- 选举工作原则。本市各级人大代表选举工作遵循条文所列三项原则 -/
def electionWorkingPrinciples (partyLeadership democraticParticipation lawfulProcess : Bool) : Bool :=
  partyLeadership && democraticParticipation && lawfulProcess

theorem electionWorkingPrinciplesRequiresLawfulprocess (lawfulProcess : Bool) :
    electionWorkingPrinciples true true lawfulProcess = lawfulProcess := by
  cases lawfulProcess <;> rfl

example : electionWorkingPrinciples true true true = true := by decide
example : electionWorkingPrinciples true true false = false := by decide

/- 原文
第三条　市人民代表大会代表，由区县（自治县）人民代表大会和中国人民解放军驻渝部队军人代表大会选举产生，每届任期五年。
区县（自治县）和乡、民族乡、镇的人民代表大会的代表，由选民直接选举产生，每届任期五年。
-/

/- 代表选举方式及任期。市代表由区县人民代表大会及驻渝部队军人代表大会选举，区县和乡级代表由选民直选，两类任期均为五年 -/
inductive RepresentativeLevel where
  | municipality
  | districtOrTownship

inductive RepresentativeElection where
  | congressElection
  | directVoterElection

def representativeElection : RepresentativeLevel → RepresentativeElection
  | .municipality => .congressElection
  | .districtOrTownship => .directVoterElection

def representativeYears : Nat := 5

theorem electionMethodTerms :
    representativeElection .municipality = .congressElection ∧
    representativeElection .districtOrTownship = .directVoterElection ∧
    representativeYears = 5 := by
  exact ⟨rfl, rfl, rfl⟩

example : representativeElection .municipality = .congressElection := rfl
example : representativeElection .districtOrTownship ≠ .congressElection := by
  intro h
  cases h

/- 原文
第五条　每一选民或者代表在一次选举中只有一个投票权。
-/

/- 单次投票权。每一选民或代表在一次选举中只有一个投票权 -/
def oneVoteEntitlement (count : Nat) : Prop :=
  count = 1

theorem oneVoteEntitlementBoundary : oneVoteEntitlement 1 ∧ ¬ oneVoteEntitlement 0 ∧ ¬ oneVoteEntitlement 2 := by
  unfold oneVoteEntitlement
  decide

example : oneVoteEntitlement 1 := by unfold oneVoteEntitlement; decide
example : ¬ oneVoteEntitlement 0 := by unfold oneVoteEntitlement; decide

/- 原文
第十八条　区县（自治县）和乡、民族乡、镇的人民代表大会的代表名额分配到选区，按选区进行选举。
-/

/- 代表名额分配和选举单位。区县及乡、民族乡、镇的代表名额分配到选区，按选区选举 -/
def constituencyElection (allocatedToConstituencies heldByConstituency : Bool) : Bool :=
  allocatedToConstituencies && heldByConstituency

theorem constituencyElectionRequiresHeldbyconstituency (heldByConstituency : Bool) :
    constituencyElection true heldByConstituency = heldByConstituency := by
  cases heldByConstituency <;> rfl

example : constituencyElection true true = true := by decide
example : constituencyElection true false = false := by decide

/- 原文
第十九条　选区的大小，按照每一选区选一至三名代表划分。
-/

/- 选区应选代表人数。每个选区选举一至三名代表 -/
def constituencySeats (count : Nat) : Prop :=
  1 ≤ count ∧ count ≤ 3

theorem constituencySeatsBoundaries :
    constituencySeats 1 ∧ constituencySeats 3 ∧ ¬ constituencySeats 4 := by
  unfold constituencySeats
  decide

example : constituencySeats 2 := by unfold constituencySeats; decide
example : ¬ constituencySeats 0 := by unfold constituencySeats; decide

/- 原文
第二十一条　本行政区域内各选区每一代表所代表的人口数应当大体相等。
-/

/- 同一区域代表人口原则。同一行政区域内各选区每名代表所代表人口数应大体相等，输入为按原文标准作出的人口相近判断 -/
def representationBalance (sameAdministrativeArea approximatelyEqualPopulation : Bool) : Bool :=
  sameAdministrativeArea && approximatelyEqualPopulation

theorem representationBalanceRequiresApproximatelyequalpopulation (approximatelyEqualPopulation : Bool) :
    representationBalance true approximatelyEqualPopulation = approximatelyEqualPopulation := by
  cases approximatelyEqualPopulation <;> rfl

example : representationBalance true true = true := by decide
example : representationBalance true false = false := by decide

/- 原文
第二十六条　经医院鉴定或者精神病患者监护人书面证明不能行使选举权和被选举权的精神病患者，由选举委员会确认后，不列入选民名单；间歇性的精神病患者，应当进行登记，病发时应当暂时中止行使选举权利。
-/

/- 名单处理决定程序。选取不能行使权利结论的名单程序，由医院鉴定或监护人书面证明并经选举委员会确认 -/
def electoralListExclusionProcedure (hospitalOpinionOrWrittenGuardianProof electionCommitteeConfirmation : Bool) : Bool :=
  hospitalOpinionOrWrittenGuardianProof && electionCommitteeConfirmation

theorem electoralListExclusionProcedureRequiresElectioncommitteeconfirmation (electionCommitteeConfirmation : Bool) :
    electoralListExclusionProcedure true electionCommitteeConfirmation = electionCommitteeConfirmation := by
  cases electionCommitteeConfirmation <;> rfl

example : electoralListExclusionProcedure true true = true := by decide
example : electoralListExclusionProcedure true false = false := by decide

/- 原文
第二十七条　下列人员准予行使选举权利，并进行选民登记：
（一）被判处有期徒刑、拘役、管制而没有被剥夺政治权利的；
（二）被羁押、正在受侦查、起诉、审判，人民检察院或者人民法院没有决定停止行使选举权利的；
（三）正在取保候审或者被监视居住的；
（四）正在受拘留处罚的；
（五）其他未被剥夺政治权利的。
前款所列人员参加选举的方式，由选举委员会和执行机关共同决定，可以在投票站、流动票箱投票，或者委托有选举权的亲属、其他选民代为投票。被判处拘役、受拘留处罚的人，也可以在选举日回原选区参加选举。
-/

/- 部分列明人员的登记。被判处有期徒刑、拘役或管制而未被剥夺政治权利的，准予行使选举权利并登记 -/
def registrationAfterListedSentence (fixedTermDetentionOrPublicSurveillance politicalRightsRetained : Bool) : Bool :=
  fixedTermDetentionOrPublicSurveillance && politicalRightsRetained

theorem registrationAfterListedSentenceRequiresPoliticalrightsretained (politicalRightsRetained : Bool) :
    registrationAfterListedSentence true politicalRightsRetained = politicalRightsRetained := by
  cases politicalRightsRetained <;> rfl

example : registrationAfterListedSentence true true = true := by decide
example : registrationAfterListedSentence true false = false := by decide

/- 原文
第二十八条　因危害国家安全或者其他严重刑事犯罪被羁押，正在受侦查、起诉、审判的人，经人民检察院或者人民法院决定，在被羁押期间停止行使选举权利的，不进行选民登记。
-/

/- 被羁押期间停止行使选举权利。羁押中的严重刑事案件人员经检察院或法院决定暂停行使选举权利时不登记 -/
def detentionRegistrationExclusion (detainedInCoveredSeriousCase investigationProsecutionOrTrial decisionToSuspend : Bool) : Bool :=
  detainedInCoveredSeriousCase && investigationProsecutionOrTrial && decisionToSuspend

theorem detentionRegistrationExclusionRequiresDecisiontosuspend (decisionToSuspend : Bool) :
    detentionRegistrationExclusion true true decisionToSuspend = decisionToSuspend := by
  cases decisionToSuspend <;> rfl

example : detentionRegistrationExclusion true true true = true := by decide
example : detentionRegistrationExclusion true true false = false := by decide

/- 原文
第四十五条　选举人对于代表候选人可以投赞成票，可以投反对票，可以另选其他任何选民，也可以弃权。
-/

/- 选举人表决方式。赞成、反对、弃权及另选符合选民身份者是条文列明的方式 -/
inductive VoterChoice where
  | approve
  | oppose
  | abstain
  | other (isVoter : Bool)

def allowedChoice : VoterChoice → Bool
  | .approve | .oppose | .abstain => true
  | .other isVoter => isVoter

theorem alternativeChoiceRequiresVoter (isVoter : Bool) :
    allowedChoice (.other isVoter) = true ↔ isVoter = true := Iff.rfl

example : allowedChoice (.other true) = true := by decide
example : allowedChoice (.other false) = false := by decide

/- 原文
第四十八条　每次选举所投的票数，多于投票人数的无效，等于或者少于投票人数的有效。
每一选票所选的人数，多于规定应选代表人数的作废，等于或者少于规定应选代表人数的有效。
-/

/- 票数及单票选举人数。总票数不得多于投票人数，每票所选人数不得多于应选人数 -/
def validTotalBallots (ballots voters : Nat) : Prop :=
  ballots ≤ voters

def validBallotSelections (chosen seats : Nat) : Prop :=
  chosen ≤ seats

theorem ballotCountEqualityBoundary (voters seats : Nat) :
    validTotalBallots voters voters ∧ validBallotSelections seats seats :=
  ⟨Nat.le_refl _, Nat.le_refl _⟩

example : validTotalBallots 100 100 ∧ validBallotSelections 3 3 := by
  unfold validTotalBallots validBallotSelections
  decide
example : ¬ validTotalBallots 101 100 ∧ ¬ validBallotSelections 4 3 := by
  unfold validTotalBallots validBallotSelections
  decide

/- 原文
第四十九条　选民直接选举人民代表大会代表时，选区全体选民的过半数参加投票，选举有效。代表候选人或者其他选民获得参加投票的选民过半数的选票，始得当选。
市和区县（自治县）人民代表大会选举上一级人民代表大会代表时，代表候选人或者其他选民获得全体代表过半数的选票，始得当选。
-/

/- 直接和间接选举的过半数。直选需过半数参加投票，候选人需获参加投票的选民过半数票。间接选举以全体代表为分母。 -/
def strictMajority (support denominator : Nat) : Prop :=
  denominator < 2 * support

def directElectionWin (eligible participating support : Nat) : Prop :=
  strictMajority participating eligible ∧ strictMajority support participating

def congressElectionWin (allDelegates support : Nat) : Prop :=
  strictMajority support allDelegates

theorem exactHalfInsufficient (half : Nat) :
    ¬ congressElectionWin (2 * half) half := Nat.lt_irrefl _

example : directElectionWin 100 60 31 ∧ congressElectionWin 100 51 := by
  unfold directElectionWin congressElectionWin strictMajority
  decide
example : ¬ directElectionWin 100 50 30 ∧ ¬ congressElectionWin 100 50 := by
  unfold directElectionWin congressElectionWin strictMajority
  decide

/- 原文
第五十七条　罢免代表采用无记名投票的方式表决。
-/

/- 罢免表决形式。罢免代表采用无记名投票方式表决 -/
def recallVotingMethod (recallConcernsRepresentative secretBallot : Bool) : Bool :=
  recallConcernsRepresentative && secretBallot

theorem recallVotingMethodRequiresSecretballot (secretBallot : Bool) :
    recallVotingMethod true secretBallot = secretBallot := by
  cases secretBallot <;> rfl

example : recallVotingMethod true true = true := by decide
example : recallVotingMethod true false = false := by decide

/- 原文
第六十三条　有下列行为之一，破坏选举，构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》实施处罚；构成犯罪的，依法追究刑事责任：
（一）以金钱或者其他财物贿赂选民或者代表，妨害选民和代表自由行使选举权和被选举权的；
（二）以暴力、威胁、欺骗或者其他非法手段妨害选民和代表自由行使选举权和被选举权的；
（三）伪造选举文件、虚报选举票数或者有其他违法行为的；
（四）对于控告、检举选举中违法行为的人，或者对于提出要求罢免代表的人进行压制、报复的。
国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
以本条第一款所列违法行为当选的，其当选无效。
-/

/- 违法当选效力。通过第一款所列破坏选举违法行为当选的，其当选无效 -/
def unlawfulElectionInvalidity (coveredElectoralViolation electedThroughViolation : Bool) : Bool :=
  coveredElectoralViolation && electedThroughViolation

theorem unlawfulElectionInvalidityRequiresElectedthroughviolation (electedThroughViolation : Bool) :
    unlawfulElectionInvalidity true electedThroughViolation = electedThroughViolation := by
  cases electedThroughViolation <;> rfl

example : unlawfulElectionInvalidity true true = true := by decide
example : unlawfulElectionInvalidity true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则»
