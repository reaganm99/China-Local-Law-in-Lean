import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第三十四条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由省人民代表大会全体会议决定，可以交省人民代表大会下次会议审议决定，或者授权省人民代表大会常务委员会审议决定。
会议议程入口核对
-/
def check_f58f26040028_34 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由省人民代表大会全体会议决定，可以交省人民代表大会下次会议审议决定，或者授权省人民代表大会常务委员会审议决定"⟩
theorem rule_f58f26040028_34 (e : Evidence) :
    review check_f58f26040028_34 e = .entryMet ↔ entryConditions check_f58f26040028_34 e :=
  entry_iff check_f58f26040028_34 e
example : tests check_f58f26040028_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第二十八条（节选）　列入省人民代表大会会议议程的地方性法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_8f72b9c1c125_28 : Rule :=
  ⟨"省人民代表大会会议", .congress, .localRegulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_8f72b9c1c125_28 (e : Evidence) :
    review check_8f72b9c1c125_28 e = .entryMet ↔ entryConditions check_8f72b9c1c125_28 e :=
  entry_iff check_8f72b9c1c125_28 e
example : tests check_8f72b9c1c125_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经两次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_8f72b9c1c125_42 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经两次常务委员会会议审议后交付表决"⟩
theorem rule_8f72b9c1c125_42 (e : Evidence) :
    review check_8f72b9c1c125_42 e = .entryMet ↔ entryConditions check_8f72b9c1c125_42 e :=
  entry_iff check_8f72b9c1c125_42 e
example : tests check_8f72b9c1c125_42 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
