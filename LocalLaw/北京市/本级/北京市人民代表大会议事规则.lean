import Std

/-
《北京市人民代表大会议事规则》 · 2022年1月10日修订并施行
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
-/

namespace LocalLaw.«北京市».«人大议事»

/- 原文
第五条　市人民代表大会会议每年至少举行一次。有五分之一以上的市人民代表大会代表提议，可以临时召集市人民代表大会会议。
-/

/- total 为全体代表人数，proposers 为提出临时召集的代表人数。 -/
def extraordinaryProposalThreshold (total proposers : Nat) : Prop :=
  0 < total ∧ proposers ≤ total ∧ total ≤ 5 * proposers

theorem oneFifthSuffices (total proposers : Nat)
    (positive : 0 < total) (exactFifth : total = 5 * proposers) :
    extraordinaryProposalThreshold total proposers := by
  unfold extraordinaryProposalThreshold
  omega

example : extraordinaryProposalThreshold 100 20 := by simp [extraordinaryProposalThreshold]
example : ¬ extraordinaryProposalThreshold 101 20 := by simp [extraordinaryProposalThreshold]

/- 原文
第七条　市人民代表大会会议有三分之二以上的市人民代表大会代表出席，始得举行。
-/

/- total 为全体代表人数，present 为出席代表人数。 -/
def assemblyQuorum (total present : Nat) : Prop :=
  0 < total ∧ present ≤ total ∧ 2 * total ≤ 3 * present

theorem exactTwoThirdsFormsQuorum (groups : Nat) (positive : 0 < groups) :
    assemblyQuorum (3 * groups) (2 * groups) := by
  unfold assemblyQuorum
  omega

example : assemblyQuorum 101 68 := by simp [assemblyQuorum]
example : ¬ assemblyQuorum 101 67 := by simp [assemblyQuorum]

/- 原文
第五十三条　市人民代表大会举行会议的时候，代表十人以上联名可以书面提出对市人民政府和它所属各工作部门、市监察委员会、市高级人民法院、市人民检察院的质询案。

质询案必须写明质询对象、质询的问题和内容。
-/

/- 适用于大会举行会议期间向本条所列机关提出的质询案。 -/
def writtenInquiryComplete (signers : Nat) (written targetNamed questionStated
    contentStated : Bool) : Prop :=
  10 ≤ signers ∧ written = true ∧ targetNamed = true ∧ questionStated = true ∧
    contentStated = true

theorem nineSignaturesInsufficient :
    ¬ writtenInquiryComplete 9 true true true true := by simp [writtenInquiryComplete]

example : writtenInquiryComplete 10 true true true true := by simp [writtenInquiryComplete]
example : ¬ writtenInquiryComplete 10 true true true false := by simp [writtenInquiryComplete]

/- 原文
第五十六条　主席团或者十分之一以上代表书面联名，可以向市人民代表大会提议组织关于特定问题的调查委员会，由主席团提请全体会议决定。

调查委员会由主任委员、副主任委员和委员组成，由主席团在代表中提名，提请市人民代表大会全体会议通过。
-/

inductive InvestigationProposer where
  | presidium
  | representatives (signers : Nat) (written : Bool)

/- 本定义只判断向大会提议组织调查委员会的资格。 -/
def mayProposeInvestigation (total : Nat) (proposer : InvestigationProposer) : Prop :=
  match proposer with
  | .presidium => True
  | .representatives signers written =>
    0 < total ∧ signers ≤ total ∧ total ≤ 10 * signers ∧ written = true

theorem presidiumMayProposeInvestigation (total : Nat) :
    mayProposeInvestigation total .presidium := by
  trivial

example : mayProposeInvestigation 101 (.representatives 11 true) := by simp [mayProposeInvestigation]
example : ¬ mayProposeInvestigation 101 (.representatives 10 true) := by simp [mayProposeInvestigation]
example : ¬ mayProposeInvestigation 100 (.representatives 10 false) := by simp [mayProposeInvestigation]

/- 原文
第六十三条　市人民代表大会表决议案，由全体代表的过半数通过。表决结果由会议主持人当场宣布。

会议表决采取无记名按表决器方式。如遇到表决器无法使用的情况，采取无记名投票方式、举手方式或者其他方式。具体表决方式由主席团决定。
-/

/- total 为全体代表人数，yesVotes 为赞成票数。本定义只判断议案票数门槛。 -/
def assemblyMotionPasses (total yesVotes : Nat) : Prop :=
  yesVotes ≤ total ∧ total < 2 * yesVotes

theorem exactHalfCannotPass (half : Nat) :
    ¬ assemblyMotionPasses (2 * half) half := by
  simp [assemblyMotionPasses]

example : assemblyMotionPasses 100 51 := by simp [assemblyMotionPasses]
example : ¬ assemblyMotionPasses 100 50 := by simp [assemblyMotionPasses]

end LocalLaw.«北京市».«人大议事»


/- 《北京市人民代表大会议事规则》
北京市人民代表大会 · 索引公布日 2022-01-10，施行日 2022-01-10
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
-/

namespace LocalLaw.«北京市».«本级».«北京市人民代表大会议事规则».Extra12

/- 原文
第十二条　市人民代表大会临时会议不适用第八、九、十、十一条的规定。
-/

/- 临时会议的法定程序例外。市人大临时会议不适用第八至十一条 -/
def beijingTemporarySessionException (municipalPeopleCongress temporarySession rule8 rule9 rule10 rule11 : Bool) : Bool :=
  municipalPeopleCongress && temporarySession && (rule8 || rule9 || rule10 || rule11)

theorem beijingTemporarySessionExceptionBoundary :
    beijingTemporarySessionException true true true true true true = true ∧ beijingTemporarySessionException true false true true true true = false := by decide

example : beijingTemporarySessionException true true true true true true = true := by decide
example : beijingTemporarySessionException true false true true true true = false := by decide

end LocalLaw.«北京市».«本级».«北京市人民代表大会议事规则».Extra12
