import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的法规案，由市人民代表大会法制委员会根据各代表团的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_eed50226ea34_23 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由市人民代表大会法制委员会根据各代表团的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，经主席团会议审议通过后，印发会议"⟩
theorem rule_eed50226ea34_23 (e : Evidence) :
    review check_eed50226ea34_23 e = .entryMet ↔ entryConditions check_eed50226ea34_23 e :=
  entry_iff check_eed50226ea34_23 e
example : tests check_eed50226ea34_23 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第三十四条（节选）　列入常务委员会会议议程的法规案，一般应当经三次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_eed50226ea34_34 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经三次常务委员会会议审议后再交付表决"⟩
theorem rule_eed50226ea34_34 (e : Evidence) :
    review check_eed50226ea34_34 e = .entryMet ↔ entryConditions check_eed50226ea34_34 e :=
  entry_iff check_eed50226ea34_34 e
example : tests check_eed50226ea34_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第五十八条（节选）　列入常务委员会会议议程的法规案，常务委员会认为有必要提请市人民代表大会审议的，经常务委员会决定，提请市人民代表大会审议。
会议议程入口核对
-/
def check_eed50226ea34_58 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会认为有必要提请市人民代表大会审议的，经常务委员会决定，提请市人民代表大会审议"⟩
theorem rule_eed50226ea34_58 (e : Evidence) :
    review check_eed50226ea34_58 e = .entryMet ↔ entryConditions check_eed50226ea34_58 e :=
  entry_iff check_eed50226ea34_58 e
example : tests check_eed50226ea34_58 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第六十条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_eed50226ea34_60 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_eed50226ea34_60 (e : Evidence) :
    review check_eed50226ea34_60 e = .entryMet ↔ entryConditions check_eed50226ea34_60 e :=
  entry_iff check_eed50226ea34_60 e
example : tests check_eed50226ea34_60 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
