import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第三十七条（节选）　列入常务委员会会议议程的议案，由主任会议提请常务委员会会议表决。
会议议程入口核对
-/
def check_a5cd4a92aa86_37 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, false, "由主任会议提请常务委员会会议表决"⟩
theorem rule_a5cd4a92aa86_37 (e : Evidence) :
    review check_a5cd4a92aa86_37 e = .entryMet ↔ entryConditions check_a5cd4a92aa86_37 e :=
  entry_iff check_a5cd4a92aa86_37 e
example : tests check_a5cd4a92aa86_37 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的地方性法规案，由市人民代表大会有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_ad4a4313dbf9_28 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由市人民代表大会有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_ad4a4313dbf9_28 (e : Evidence) :
    review check_ad4a4313dbf9_28 e = .entryMet ↔ entryConditions check_ad4a4313dbf9_28 e :=
  entry_iff check_ad4a4313dbf9_28 e
example : tests check_ad4a4313dbf9_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的地方性法规案，由市人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明；
会议议程入口核对
-/
def check_ad4a4313dbf9_29 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由市人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明"⟩
theorem rule_ad4a4313dbf9_29 (e : Evidence) :
    review check_ad4a4313dbf9_29 e = .entryMet ↔ entryConditions check_ad4a4313dbf9_29 e :=
  entry_iff check_ad4a4313dbf9_29 e
example : tests check_ad4a4313dbf9_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第三十一条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向市人民代表大会报告，对该地方性法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_ad4a4313dbf9_31 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主席团同意，并向市人民代表大会报告，对该地方性法规案的审议即行终止"⟩
theorem rule_ad4a4313dbf9_31 (e : Evidence) :
    review check_ad4a4313dbf9_31 e = .entryMet ↔ entryConditions check_ad4a4313dbf9_31 e :=
  entry_iff check_ad4a4313dbf9_31 e
example : tests check_ad4a4313dbf9_31 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第三十八条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，一般应当经三次市人民代表大会常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_ad4a4313dbf9_38 : Rule :=
  ⟨"市人民代表大会常务委员会会议", .standing, .localRegulation, false, "一般应当经三次市人民代表大会常务委员会会议审议后再交付表决"⟩
theorem rule_ad4a4313dbf9_38 (e : Evidence) :
    review check_ad4a4313dbf9_38 e = .entryMet ↔ entryConditions check_ad4a4313dbf9_38 e :=
  entry_iff check_ad4a4313dbf9_38 e
example : tests check_ad4a4313dbf9_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第四十八条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向市人民代表大会常务委员会报告，对该地方性法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_ad4a4313dbf9_48 : Rule :=
  ⟨"市人民代表大会常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向市人民代表大会常务委员会报告，对该地方性法规案的审议即行终止"⟩
theorem rule_ad4a4313dbf9_48 (e : Evidence) :
    review check_ad4a4313dbf9_48 e = .entryMet ↔ entryConditions check_ad4a4313dbf9_48 e :=
  entry_iff check_ad4a4313dbf9_48 e
example : tests check_ad4a4313dbf9_48 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
