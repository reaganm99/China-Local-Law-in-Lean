import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第九条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团的审议意见，对法规案进行统一审议和修改，向主席团提出审议报告和法规草案修改稿，审议报告应当对法规草案主要修改情况和重要的不同意见予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_008ac7551bd8_9 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团的审议意见，对法规案进行统一审议和修改，向主席团提出审议报告和法规草案修改稿，审议报告应当对法规草案主要修改情况和重要的不同意见予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_008ac7551bd8_9 (e : Evidence) :
    review check_008ac7551bd8_9 e = .entryMet ↔ entryConditions check_008ac7551bd8_9 e :=
  entry_iff check_008ac7551bd8_9 e
example : tests check_008ac7551bd8_9 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第十七条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，也可以经一次常务委员会会议审议即可交付表决。
会议议程入口核对
-/
def check_008ac7551bd8_17 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "各方面意见比较一致的，也可以经一次常务委员会会议审议即可交付表决"⟩
theorem rule_008ac7551bd8_17 (e : Evidence) :
    review check_008ac7551bd8_17 e = .entryMet ↔ entryConditions check_008ac7551bd8_17 e :=
  entry_iff check_008ac7551bd8_17 e
example : tests check_008ac7551bd8_17 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第二十一条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会会议报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_008ac7551bd8_21 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会会议报告，对该法规案的审议即行终止"⟩
theorem rule_008ac7551bd8_21 (e : Evidence) :
    review check_008ac7551bd8_21 e = .entryMet ↔ entryConditions check_008ac7551bd8_21 e :=
  entry_iff check_008ac7551bd8_21 e
example : tests check_008ac7551bd8_21 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
