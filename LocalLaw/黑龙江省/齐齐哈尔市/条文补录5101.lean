import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的法规案，由有关专门委员会审议，向主席团提出审议意见并印发会议。
会议议程入口核对
-/
def check_10332f7df3b4_24 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关专门委员会审议，向主席团提出审议意见并印发会议"⟩
theorem rule_10332f7df3b4_24 (e : Evidence) :
    review check_10332f7df3b4_24 e = .entryMet ↔ entryConditions check_10332f7df3b4_24 e :=
  entry_iff check_10332f7df3b4_24 e
example : tests check_10332f7df3b4_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，由市人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团会议作审议结果的报告，提出法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发全体会议。
会议议程入口核对
-/
def check_10332f7df3b4_25 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由市人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团会议作审议结果的报告，提出法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发全体会议"⟩
theorem rule_10332f7df3b4_25 (e : Evidence) :
    review check_10332f7df3b4_25 e = .entryMet ↔ entryConditions check_10332f7df3b4_25 e :=
  entry_iff check_10332f7df3b4_25 e
example : tests check_10332f7df3b4_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第三十二条（节选）　列入常务委员会会议议程的法规案，法制委员会，有关专门委员会，常务委员会工作机构、办事机构应当开展调查研究，广泛听取意见。
会议议程入口核对
-/
def check_10332f7df3b4_32 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "法制委员会，有关专门委员会，常务委员会工作机构、办事机构应当开展调查研究，广泛听取意见"⟩
theorem rule_10332f7df3b4_32 (e : Evidence) :
    review check_10332f7df3b4_32 e = .entryMet ↔ entryConditions check_10332f7df3b4_32 e :=
  entry_iff check_10332f7df3b4_32 e
example : tests check_10332f7df3b4_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第三十三条（节选）　列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_10332f7df3b4_33 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经两次常务委员会会议审议后交付表决"⟩
theorem rule_10332f7df3b4_33 (e : Evidence) :
    review check_10332f7df3b4_33 e = .entryMet ↔ entryConditions check_10332f7df3b4_33 e :=
  entry_iff check_10332f7df3b4_33 e
example : tests check_10332f7df3b4_33 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第十九条（节选）　列入常务委员会会议议程的法规案，由有关专门委员会进行审议并提出审议意见，印发常务委员会会议。
会议议程入口核对
-/
def check_1d64eb3027bf_19 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "由有关专门委员会进行审议并提出审议意见，印发常务委员会会议"⟩
theorem rule_1d64eb3027bf_19 (e : Evidence) :
    review check_1d64eb3027bf_19 e = .entryMet ↔ entryConditions check_1d64eb3027bf_19 e :=
  entry_iff check_1d64eb3027bf_19 e
example : tests check_1d64eb3027bf_19 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
