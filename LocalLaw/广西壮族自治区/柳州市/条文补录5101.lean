import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_625dff11d637_23 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_625dff11d637_23 (e : Evidence) :
    review check_625dff11d637_23 e = .entryMet ↔ entryConditions check_625dff11d637_23 e :=
  entry_iff check_625dff11d637_23 e
example : tests check_625dff11d637_23 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的法规案，由市人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_625dff11d637_24 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由市人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_625dff11d637_24 (e : Evidence) :
    review check_625dff11d637_24 e = .entryMet ↔ entryConditions check_625dff11d637_24 e :=
  entry_iff check_625dff11d637_24 e
example : tests check_625dff11d637_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第三十四条（节选）　列入常务委员会会议议程的法规案，由有关的专门委员会进行审议，提出审议意见。
会议议程入口核对
-/
def check_625dff11d637_34 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "由有关的专门委员会进行审议，提出审议意见"⟩
theorem rule_625dff11d637_34 (e : Evidence) :
    review check_625dff11d637_34 e = .entryMet ↔ entryConditions check_625dff11d637_34 e :=
  entry_iff check_625dff11d637_34 e
example : tests check_625dff11d637_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第三十六条（节选）　列入常务委员会会议议程的法规案，各方面无原则分歧意见的，经主任会议决定，可以经两次常务委员会会议审议后即交付表决。
会议议程入口核对
-/
def check_625dff11d637_36 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "各方面无原则分歧意见的，经主任会议决定，可以经两次常务委员会会议审议后即交付表决"⟩
theorem rule_625dff11d637_36 (e : Evidence) :
    review check_625dff11d637_36 e = .entryMet ↔ entryConditions check_625dff11d637_36 e :=
  entry_iff check_625dff11d637_36 e
example : tests check_625dff11d637_36 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第四十二条（节选）　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_625dff11d637_42 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_625dff11d637_42 (e : Evidence) :
    review check_625dff11d637_42 e = .entryMet ↔ entryConditions check_625dff11d637_42 e :=
  entry_iff check_625dff11d637_42 e
example : tests check_625dff11d637_42 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
