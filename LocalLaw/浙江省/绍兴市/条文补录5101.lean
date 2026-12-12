import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第十五条（节选）　列入市人民代表大会会议议程的地方性法规案，可以由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_1d643f0b43b8_15 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "可以由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_1d643f0b43b8_15 (e : Evidence) :
    review check_1d643f0b43b8_15 e = .entryMet ↔ entryConditions check_1d643f0b43b8_15 e :=
  entry_iff check_1d643f0b43b8_15 e
example : tests check_1d643f0b43b8_15 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第十六条（节选）　列入市人民代表大会会议议程的地方性法规案，经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果报告和地方性法规草案表决稿。
会议议程入口核对
-/
def check_1d643f0b43b8_16 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果报告和地方性法规草案表决稿"⟩
theorem rule_1d643f0b43b8_16 (e : Evidence) :
    review check_1d643f0b43b8_16 e = .entryMet ↔ entryConditions check_1d643f0b43b8_16 e :=
  entry_iff check_1d643f0b43b8_16 e
example : tests check_1d643f0b43b8_16 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第二十八条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经两次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_1d643f0b43b8_28 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经两次常务委员会会议审议后交付表决"⟩
theorem rule_1d643f0b43b8_28 (e : Evidence) :
    review check_1d643f0b43b8_28 e = .entryMet ↔ entryConditions check_1d643f0b43b8_28 e :=
  entry_iff check_1d643f0b43b8_28 e
example : tests check_1d643f0b43b8_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
