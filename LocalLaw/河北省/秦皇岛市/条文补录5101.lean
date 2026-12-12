import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_cc8a510eee99_28 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_cc8a510eee99_28 (e : Evidence) :
    review check_cc8a510eee99_28 e = .entryMet ↔ entryConditions check_cc8a510eee99_28 e :=
  entry_iff check_cc8a510eee99_28 e
example : tests check_cc8a510eee99_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_cc8a510eee99_29 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_cc8a510eee99_29 (e : Evidence) :
    review check_cc8a510eee99_29 e = .entryMet ↔ entryConditions check_cc8a510eee99_29 e :=
  entry_iff check_cc8a510eee99_29 e
example : tests check_cc8a510eee99_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第三十六条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经两次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_cc8a510eee99_36 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经两次常务委员会会议审议后再交付表决"⟩
theorem rule_cc8a510eee99_36 (e : Evidence) :
    review check_cc8a510eee99_36 e = .entryMet ↔ entryConditions check_cc8a510eee99_36 e :=
  entry_iff check_cc8a510eee99_36 e
example : tests check_cc8a510eee99_36 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第三十八条（节选）　列入常务委员会会议议程的地方性法规案，调整事项较为单一或者修改、废止的地方性法规案，各方面意见比较一致的，经主任会议决定，可以经一次常务委员会会议审议后即交付表决。
会议议程入口核对
-/
def check_cc8a510eee99_38 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "调整事项较为单一或者修改、废止的地方性法规案，各方面意见比较一致的，经主任会议决定，可以经一次常务委员会会议审议后即交付表决"⟩
theorem rule_cc8a510eee99_38 (e : Evidence) :
    review check_cc8a510eee99_38 e = .entryMet ↔ entryConditions check_cc8a510eee99_38 e :=
  entry_iff check_cc8a510eee99_38 e
example : tests check_cc8a510eee99_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
