import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第二十七条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议。
会议议程入口核对
-/
def check_cad2e06e1f75_27 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议"⟩
theorem rule_cad2e06e1f75_27 (e : Evidence) :
    review check_cad2e06e1f75_27 e = .entryMet ↔ entryConditions check_cad2e06e1f75_27 e :=
  entry_iff check_cad2e06e1f75_27 e
example : tests check_cad2e06e1f75_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_1eeca84e8c15_24 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_1eeca84e8c15_24 (e : Evidence) :
    review check_1eeca84e8c15_24 e = .entryMet ↔ entryConditions check_1eeca84e8c15_24 e :=
  entry_iff check_1eeca84e8c15_24 e
example : tests check_1eeca84e8c15_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_1eeca84e8c15_25 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_1eeca84e8c15_25 (e : Evidence) :
    review check_1eeca84e8c15_25 e = .entryMet ↔ entryConditions check_1eeca84e8c15_25 e :=
  entry_iff check_1eeca84e8c15_25 e
example : tests check_1eeca84e8c15_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第三十五条（节选）　列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后交付表决，也可以经常务委员会会议第二次审议后交付常务委员会下次会议表决。
会议议程入口核对
-/
def check_1eeca84e8c15_35 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经两次常务委员会会议审议后交付表决，也可以经常务委员会会议第二次审议后交付常务委员会下次会议表决"⟩
theorem rule_1eeca84e8c15_35 (e : Evidence) :
    review check_1eeca84e8c15_35 e = .entryMet ↔ entryConditions check_1eeca84e8c15_35 e :=
  entry_iff check_1eeca84e8c15_35 e
example : tests check_1eeca84e8c15_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第三十七条（节选）　列入常务委员会会议议程的法规案，由有关的专门委员会进行审议，提出审议意见的报告。
会议议程入口核对
-/
def check_1eeca84e8c15_37 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "由有关的专门委员会进行审议，提出审议意见的报告"⟩
theorem rule_1eeca84e8c15_37 (e : Evidence) :
    review check_1eeca84e8c15_37 e = .entryMet ↔ entryConditions check_1eeca84e8c15_37 e :=
  entry_iff check_1eeca84e8c15_37 e
example : tests check_1eeca84e8c15_37 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
