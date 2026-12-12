import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第十六条（节选）　列入市人民代表大会会议议程的地方性法规案，主席团可以交有关的专门委员会进行审议，提出审议意见，并印发会议。
会议议程入口核对
-/
def check_e2036c93dbaf_16 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "主席团可以交有关的专门委员会进行审议，提出审议意见，并印发会议"⟩
theorem rule_e2036c93dbaf_16 (e : Evidence) :
    review check_e2036c93dbaf_16 e = .entryMet ↔ entryConditions check_e2036c93dbaf_16 e :=
  entry_iff check_e2036c93dbaf_16 e
example : tests check_e2036c93dbaf_16 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第十七条（节选）　列入市人民代表大会会议议程的地方性法规案，由市人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_e2036c93dbaf_17 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由市人民代表大会法制委员会根据各代表团和有关的专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_e2036c93dbaf_17 (e : Evidence) :
    review check_e2036c93dbaf_17 e = .entryMet ↔ entryConditions check_e2036c93dbaf_17 e :=
  entry_iff check_e2036c93dbaf_17 e
example : tests check_e2036c93dbaf_17 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第二十条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_e2036c93dbaf_20 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_e2036c93dbaf_20 (e : Evidence) :
    review check_e2036c93dbaf_20 e = .entryMet ↔ entryConditions check_e2036c93dbaf_20 e :=
  entry_iff check_e2036c93dbaf_20 e
example : tests check_e2036c93dbaf_20 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第二十八条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经两次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_e2036c93dbaf_28 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经两次常务委员会会议审议后再交付表决"⟩
theorem rule_e2036c93dbaf_28 (e : Evidence) :
    review check_e2036c93dbaf_28 e = .entryMet ↔ entryConditions check_e2036c93dbaf_28 e :=
  entry_iff check_e2036c93dbaf_28 e
example : tests check_e2036c93dbaf_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第三十五条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构应当就法规案的有关问题进行调查研究，听取各方面的意见。
会议议程入口核对
-/
def check_e2036c93dbaf_35 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "法制委员会、有关的专门委员会和常务委员会工作机构应当就法规案的有关问题进行调查研究，听取各方面的意见"⟩
theorem rule_e2036c93dbaf_35 (e : Evidence) :
    review check_e2036c93dbaf_35 e = .entryMet ↔ entryConditions check_e2036c93dbaf_35 e :=
  entry_iff check_e2036c93dbaf_35 e
example : tests check_e2036c93dbaf_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第四十条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经常务委员会主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_e2036c93dbaf_40 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经常务委员会主任会议同意，并向常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_e2036c93dbaf_40 (e : Evidence) :
    review check_e2036c93dbaf_40 e = .entryMet ↔ entryConditions check_e2036c93dbaf_40 e :=
  entry_iff check_e2036c93dbaf_40 e
example : tests check_e2036c93dbaf_40 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
