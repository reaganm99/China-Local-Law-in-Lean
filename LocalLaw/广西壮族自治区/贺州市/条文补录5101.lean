import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_89df44f09412_26 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_89df44f09412_26 (e : Evidence) :
    review check_89df44f09412_26 e = .entryMet ↔ entryConditions check_89df44f09412_26 e :=
  entry_iff check_89df44f09412_26 e
example : tests check_89df44f09412_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的法规案，由法制监察司法委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_89df44f09412_27 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制监察司法委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_89df44f09412_27 (e : Evidence) :
    review check_89df44f09412_27 e = .entryMet ↔ entryConditions check_89df44f09412_27 e :=
  entry_iff check_89df44f09412_27 e
example : tests check_89df44f09412_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第三十条（节选）　列入市人民代表大会会议议程的法规案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告；
会议议程入口核对
-/
def check_89df44f09412_30 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告"⟩
theorem rule_89df44f09412_30 (e : Evidence) :
    review check_89df44f09412_30 e = .entryMet ↔ entryConditions check_89df44f09412_30 e :=
  entry_iff check_89df44f09412_30 e
example : tests check_89df44f09412_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第三十八条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，经主任会议决定，可以经过两次常务委员会会议审议后交付表决；
会议议程入口核对
-/
def check_89df44f09412_38 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "各方面意见比较一致的，经主任会议决定，可以经过两次常务委员会会议审议后交付表决"⟩
theorem rule_89df44f09412_38 (e : Evidence) :
    review check_89df44f09412_38 e = .entryMet ↔ entryConditions check_89df44f09412_38 e :=
  entry_iff check_89df44f09412_38 e
example : tests check_89df44f09412_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第四十九条（节选）　列入常务委员会会议议程的法规案，主任会议认为应当提交市人民代表大会会议审议的，应当提请常务委员会会议决定提交市人民代表大会会议审议。
会议议程入口核对
-/
def check_89df44f09412_49 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "主任会议认为应当提交市人民代表大会会议审议的，应当提请常务委员会会议决定提交市人民代表大会会议审议"⟩
theorem rule_89df44f09412_49 (e : Evidence) :
    review check_89df44f09412_49 e = .entryMet ↔ entryConditions check_89df44f09412_49 e :=
  entry_iff check_89df44f09412_49 e
example : tests check_89df44f09412_49 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
