import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第十三条（节选）　列入会议议程的议案，在交付表决前，提案人要求撤回的，经大会主席团同意，会议对该项议案的审议即行终止。
议程及表决前阶段核对
-/
def check_c2046ba81427_13 : Rule :=
  ⟨"会议", .contextual, .motion, true, "提案人要求撤回的，经大会主席团同意，会议对该项议案的审议即行终止"⟩
theorem rule_c2046ba81427_13 (e : Evidence) :
    review check_c2046ba81427_13 e = .entryMet ↔ entryConditions check_c2046ba81427_13 e :=
  entry_iff check_c2046ba81427_13 e
example : tests check_c2046ba81427_13 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_87603b381bc0_25 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_87603b381bc0_25 (e : Evidence) :
    review check_87603b381bc0_25 e = .entryMet ↔ entryConditions check_87603b381bc0_25 e :=
  entry_iff check_87603b381bc0_25 e
example : tests check_87603b381bc0_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_87603b381bc0_26 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_87603b381bc0_26 (e : Evidence) :
    review check_87603b381bc0_26 e = .entryMet ↔ entryConditions check_87603b381bc0_26 e :=
  entry_iff check_87603b381bc0_26 e
example : tests check_87603b381bc0_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当书面说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_87603b381bc0_27 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, true, "提案人要求撤回的，应当书面说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_87603b381bc0_27 (e : Evidence) :
    review check_87603b381bc0_27 e = .entryMet ↔ entryConditions check_87603b381bc0_27 e :=
  entry_iff check_87603b381bc0_27 e
example : tests check_87603b381bc0_27 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第三十六条（节选）　列入常务委员会会议议程的地方性法规案，一般经两次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_87603b381bc0_36 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般经两次常务委员会会议审议后再交付表决"⟩
theorem rule_87603b381bc0_36 (e : Evidence) :
    review check_87603b381bc0_36 e = .entryMet ↔ entryConditions check_87603b381bc0_36 e :=
  entry_iff check_87603b381bc0_36 e
example : tests check_87603b381bc0_36 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第四十条（节选）　列入常务委员会会议议程的地方性法规案，由有关专门委员会进行审议或者常务委员会工作机构进行审查，提出审议或者审查意见，印发常务委员会会议。
会议议程入口核对
-/
def check_87603b381bc0_40 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "由有关专门委员会进行审议或者常务委员会工作机构进行审查，提出审议或者审查意见，印发常务委员会会议"⟩
theorem rule_87603b381bc0_40 (e : Evidence) :
    review check_87603b381bc0_40 e = .entryMet ↔ entryConditions check_87603b381bc0_40 e :=
  entry_iff check_87603b381bc0_40 e
example : tests check_87603b381bc0_40 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
