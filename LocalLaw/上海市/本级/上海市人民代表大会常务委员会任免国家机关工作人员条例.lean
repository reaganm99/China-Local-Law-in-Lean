import Std

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-06-22，施行日 2022-06-22
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
-/

namespace LocalLaw.«上海市».«上海市人民代表大会常务委员会任免国家机关工作人员条例»

/- 原文
第十六条　市人大常委会会议表决任免案前，市人大常委会组成人员认为有重大问题需要进一步研究的，经市人大常委会主任或者主任会议提议，出席会议的市人大常委会组成人员过半数同意，可以暂不付表决。
列入市人大常委会会议议程需要表决的任免案，在交付表决前，提名人要求撤回的，应当说明理由，经主任会议同意，对该任免案的审议即行终止。
-/

/- 第一款，任免案付表决前。存在需进一步研究的重大问题，并经常委会主任或主任会议提议、出席组成人员过半数同意，才可按本款暂不付表决。 -/
def mayDeferVote (majorIssue chairProposal meetingProposal : Bool)
    (present approvals : Nat) : Bool :=
  majorIssue && (chairProposal || meetingProposal) &&
    decide (approvals ≤ present ∧ present < 2 * approvals)

theorem halfVotesDoNotPermitDeferral (half : Nat) :
    mayDeferVote true true false (2 * half) half = false := by
  simp [mayDeferVote]

example : mayDeferVote true false true 10 6 = true := by decide
example : mayDeferVote true true false 10 5 = false := by decide
example : mayDeferVote true false false 10 6 = false := by decide

end LocalLaw.«上海市».«上海市人民代表大会常务委员会任免国家机关工作人员条例»
