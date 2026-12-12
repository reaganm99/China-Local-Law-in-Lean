import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第四十二条（节选）　列入省人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关专门委员会的审议意见对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_56ec4f7d4708_42 : Rule :=
  ⟨"省人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_56ec4f7d4708_42 (e : Evidence) :
    review check_56ec4f7d4708_42 e = .entryMet ↔ entryConditions check_56ec4f7d4708_42 e :=
  entry_iff check_56ec4f7d4708_42 e
example : tests check_56ec4f7d4708_42 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第五十三条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经两次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_56ec4f7d4708_53 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经两次常务委员会会议审议后交付表决"⟩
theorem rule_56ec4f7d4708_53 (e : Evidence) :
    review check_56ec4f7d4708_53 e = .entryMet ↔ entryConditions check_56ec4f7d4708_53 e :=
  entry_iff check_56ec4f7d4708_53 e
example : tests check_56ec4f7d4708_53 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第三十八条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报省人民代表大会下次会议备案或者提请省人民代表大会下次会议审议。
会议议程入口核对
-/
def check_812790524f39_38 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，并报省人民代表大会下次会议备案或者提请省人民代表大会下次会议审议"⟩
theorem rule_812790524f39_38 (e : Evidence) :
    review check_812790524f39_38 e = .entryMet ↔ entryConditions check_812790524f39_38 e :=
  entry_iff check_812790524f39_38 e
example : tests check_812790524f39_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
