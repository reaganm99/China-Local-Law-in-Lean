import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第三十五条（节选）　列入市人民代表大会会议议程的法规案，审议中遇有重大问题需要进一步调研论证的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告；
会议议程入口核对
-/
def check_9c707c404940_35 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "审议中遇有重大问题需要进一步调研论证的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告"⟩
theorem rule_9c707c404940_35 (e : Evidence) :
    review check_9c707c404940_35 e = .entryMet ↔ entryConditions check_9c707c404940_35 e :=
  entry_iff check_9c707c404940_35 e
example : tests check_9c707c404940_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第三十八条（节选）　列入常务委员会会议议程的法规案，常务委员会办公室一般应当在会议举行的七日前将法规草案、说明和立法依据印发常务委员会组成人员。
会议议程入口核对
-/
def check_9c707c404940_38 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会办公室一般应当在会议举行的七日前将法规草案、说明和立法依据印发常务委员会组成人员"⟩
theorem rule_9c707c404940_38 (e : Evidence) :
    review check_9c707c404940_38 e = .entryMet ↔ entryConditions check_9c707c404940_38 e :=
  entry_iff check_9c707c404940_38 e
example : tests check_9c707c404940_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
