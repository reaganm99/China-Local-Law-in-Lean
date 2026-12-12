import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的地方性法规案，大会全体会议听取提案人的说明后，由各代表团进行审议。
会议议程入口核对
-/
def check_0e16491dc8bb_24 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "大会全体会议听取提案人的说明后，由各代表团进行审议"⟩
theorem rule_0e16491dc8bb_24 (e : Evidence) :
    review check_0e16491dc8bb_24 e = .entryMet ↔ entryConditions check_0e16491dc8bb_24 e :=
  entry_iff check_0e16491dc8bb_24 e
example : tests check_0e16491dc8bb_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的地方性法规案，由市人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_0e16491dc8bb_25 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由市人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果的报告和地方性法规草案修改稿，经主席团会议审议通过后，印发会议"⟩
theorem rule_0e16491dc8bb_25 (e : Evidence) :
    review check_0e16491dc8bb_25 e = .entryMet ↔ entryConditions check_0e16491dc8bb_25 e :=
  entry_iff check_0e16491dc8bb_25 e
example : tests check_0e16491dc8bb_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第三十四条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经过两次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_0e16491dc8bb_34 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经过两次常务委员会会议审议后再交付表决"⟩
theorem rule_0e16491dc8bb_34 (e : Evidence) :
    review check_0e16491dc8bb_34 e = .entryMet ↔ entryConditions check_0e16491dc8bb_34 e :=
  entry_iff check_0e16491dc8bb_34 e
example : tests check_0e16491dc8bb_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
