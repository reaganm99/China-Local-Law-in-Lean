import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_0e62c40738f6_24 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_0e62c40738f6_24 (e : Evidence) :
    review check_0e62c40738f6_24 e = .entryMet ↔ entryConditions check_0e62c40738f6_24 e :=
  entry_iff check_0e62c40738f6_24 e
example : tests check_0e62c40738f6_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团审议通过后，印发会议。
会议议程入口核对
-/
def check_0e62c40738f6_25 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团审议通过后，印发会议"⟩
theorem rule_0e62c40738f6_25 (e : Evidence) :
    review check_0e62c40738f6_25 e = .entryMet ↔ entryConditions check_0e62c40738f6_25 e :=
  entry_iff check_0e62c40738f6_25 e
example : tests check_0e62c40738f6_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第三十四条（节选）　列入常务委员会会议议程的法规案，一般应当经三次常务委员会会议审议后再交付下次常务委员会会议表决。
会议议程入口核对
-/
def check_0e62c40738f6_34 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经三次常务委员会会议审议后再交付下次常务委员会会议表决"⟩
theorem rule_0e62c40738f6_34 (e : Evidence) :
    review check_0e62c40738f6_34 e = .entryMet ↔ entryConditions check_0e62c40738f6_34 e :=
  entry_iff check_0e62c40738f6_34 e
example : tests check_0e62c40738f6_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
