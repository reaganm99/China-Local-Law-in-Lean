import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第二十八条（节选）　列入常委会会议议程的议案，在交付表决前，提案人要求撤回的，经主任会议同意，并向常委会全体会议报告，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_20a0ab9dc7a3_28 : Rule :=
  ⟨"常委会会议", .standing, .motion, true, "提案人要求撤回的，经主任会议同意，并向常委会全体会议报告，对该议案的审议即行终止"⟩
theorem rule_20a0ab9dc7a3_28 (e : Evidence) :
    review check_20a0ab9dc7a3_28 e = .entryMet ↔ entryConditions check_20a0ab9dc7a3_28 e :=
  entry_iff check_20a0ab9dc7a3_28 e
example : tests check_20a0ab9dc7a3_28 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
