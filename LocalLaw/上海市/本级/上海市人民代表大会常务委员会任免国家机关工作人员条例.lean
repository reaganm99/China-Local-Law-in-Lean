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


/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-06-22，施行日 2022-06-22
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
-/

namespace LocalLaw.«上海市».«本级».«上海市人民代表大会常务委员会任免国家机关工作人员条例».Extra2

/- 原文
第二条　任免国家机关工作人员，必须坚持"革命化、年轻化、知识化、专业化"的方针和德才兼备的标准，充分发扬民主，严格依照法律程序办事。
-/

/- 全文。国家机关工作人员任免坚持法定方针、德才标准、民主及法律程序。 -/
def appointmentProcedure2 (statePersonnelAppointmentOrRemoval prescribedPolicy meritsAndIntegrity democraticProcess lawfulProcedure : Bool) : Bool := statePersonnelAppointmentOrRemoval && prescribedPolicy && meritsAndIntegrity && democraticProcess && lawfulProcedure
theorem appointmentProcedure2Positive : appointmentProcedure2 true true true true true = true := rfl
example : appointmentProcedure2 true true true true true = true := rfl
example : appointmentProcedure2 true true true true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市人民代表大会常务委员会任免国家机关工作人员条例».Extra2
