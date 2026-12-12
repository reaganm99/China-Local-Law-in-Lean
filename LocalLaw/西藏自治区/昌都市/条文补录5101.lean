import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_b1817d99a17d_28 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_b1817d99a17d_28 (e : Evidence) :
    review check_b1817d99a17d_28 e = .entryMet ↔ entryConditions check_b1817d99a17d_28 e :=
  entry_iff check_b1817d99a17d_28 e
example : tests check_b1817d99a17d_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以就地方性法规案中的重大问题召开各代表团团长会议，也可以就地方性法规案中的重大的专门性问题，召集代表团推选的有关代表进行讨论，并将讨论的情况和意见向主席团报告。
会议议程入口核对
-/
def check_b1817d99a17d_29 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "必要时，主席团常务主席可以就地方性法规案中的重大问题召开各代表团团长会议，也可以就地方性法规案中的重大的专门性问题，召集代表团推选的有关代表进行讨论，并将讨论的情况和意见向主席团报告"⟩
theorem rule_b1817d99a17d_29 (e : Evidence) :
    review check_b1817d99a17d_29 e = .entryMet ↔ entryConditions check_b1817d99a17d_29 e :=
  entry_iff check_b1817d99a17d_29 e
example : tests check_b1817d99a17d_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第三十条（节选）　列入市人民代表大会会议议程的地方性法规案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据市人民代表大会代表的意见进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告；
会议议程入口核对
-/
def check_b1817d99a17d_30 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据市人民代表大会代表的意见进一步审议，作出决定，并将决定情况向市人民代表大会下次会议报告"⟩
theorem rule_b1817d99a17d_30 (e : Evidence) :
    review check_b1817d99a17d_30 e = .entryMet ↔ entryConditions check_b1817d99a17d_30 e :=
  entry_iff check_b1817d99a17d_30 e
example : tests check_b1817d99a17d_30 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第四十七条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会会议报告，对该地方性法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_b1817d99a17d_47 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会会议报告，对该地方性法规案的审议即行终止"⟩
theorem rule_b1817d99a17d_47 (e : Evidence) :
    review check_b1817d99a17d_47 e = .entryMet ↔ entryConditions check_b1817d99a17d_47 e :=
  entry_iff check_b1817d99a17d_47 e
example : tests check_b1817d99a17d_47 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
