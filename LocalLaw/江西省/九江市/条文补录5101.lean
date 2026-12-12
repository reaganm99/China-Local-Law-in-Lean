import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的地方性法规案，审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告；
会议议程入口核对
-/
def check_ea03e2b1a720_24 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告"⟩
theorem rule_ea03e2b1a720_24 (e : Evidence) :
    review check_ea03e2b1a720_24 e = .entryMet ↔ entryConditions check_ea03e2b1a720_24 e :=
  entry_iff check_ea03e2b1a720_24 e
example : tests check_ea03e2b1a720_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
