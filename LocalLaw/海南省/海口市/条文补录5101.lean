import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第二十五条（节选）　列入会议议程的议案，由各代表团进行审议，主席团可以并交有关的专门委员会进行审议、提出报告，由主席团审议决定提请大会全体会议表决。
会议议程入口核对
-/
def check_7088bbed4a44_25 : Rule :=
  ⟨"会议", .contextual, .motion, false, "由各代表团进行审议，主席团可以并交有关的专门委员会进行审议、提出报告，由主席团审议决定提请大会全体会议表决"⟩
theorem rule_7088bbed4a44_25 (e : Evidence) :
    review check_7088bbed4a44_25 e = .entryMet ↔ entryConditions check_7088bbed4a44_25 e :=
  entry_iff check_7088bbed4a44_25 e
example : tests check_7088bbed4a44_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第二十六条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由全体会议决定，可以授权常务委员会审议决定，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议。
会议议程入口核对
-/
def check_7088bbed4a44_26 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由全体会议决定，可以授权常务委员会审议决定，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议"⟩
theorem rule_7088bbed4a44_26 (e : Evidence) :
    review check_7088bbed4a44_26 e = .entryMet ↔ entryConditions check_7088bbed4a44_26 e :=
  entry_iff check_7088bbed4a44_26 e
example : tests check_7088bbed4a44_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的地方性法规案，由市人大常委会或者提案人向大会全体会议作说明。
会议议程入口核对
-/
def check_8857ef91bd5b_24 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由市人大常委会或者提案人向大会全体会议作说明"⟩
theorem rule_8857ef91bd5b_24 (e : Evidence) :
    review check_8857ef91bd5b_24 e = .entryMet ↔ entryConditions check_8857ef91bd5b_24 e :=
  entry_iff check_8857ef91bd5b_24 e
example : tests check_8857ef91bd5b_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的地方性法规案，由市人民代表大会法制委员会根据各代表团和有关专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议代表。
会议议程入口核对
-/
def check_8857ef91bd5b_27 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由市人民代表大会法制委员会根据各代表团和有关专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议代表"⟩
theorem rule_8857ef91bd5b_27 (e : Evidence) :
    review check_8857ef91bd5b_27 e = .entryMet ↔ entryConditions check_8857ef91bd5b_27 e :=
  entry_iff check_8857ef91bd5b_27 e
example : tests check_8857ef91bd5b_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第三十八条（节选）　列入市人大常委会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向市人大常委会报告，经市人大常委会会议同意，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_8857ef91bd5b_38 : Rule :=
  ⟨"市人大常委会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向市人大常委会报告，经市人大常委会会议同意，对该法规案的审议即行终止"⟩
theorem rule_8857ef91bd5b_38 (e : Evidence) :
    review check_8857ef91bd5b_38 e = .entryMet ↔ entryConditions check_8857ef91bd5b_38 e :=
  entry_iff check_8857ef91bd5b_38 e
example : tests check_8857ef91bd5b_38 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第四十条（节选）　列入市人大常委会会议议程的地方性法规案，搁置满两年的，或者因暂不交付表决经过两年没有再次列入市人大常委会会议议程的，由主任会议向市人大常委会报告，该地方性法规案终止审议。
会议议程入口核对
-/
def check_8857ef91bd5b_40 : Rule :=
  ⟨"市人大常委会会议", .standing, .localRegulation, false, "搁置满两年的，或者因暂不交付表决经过两年没有再次列入市人大常委会会议议程的，由主任会议向市人大常委会报告，该地方性法规案终止审议"⟩
theorem rule_8857ef91bd5b_40 (e : Evidence) :
    review check_8857ef91bd5b_40 e = .entryMet ↔ entryConditions check_8857ef91bd5b_40 e :=
  entry_iff check_8857ef91bd5b_40 e
example : tests check_8857ef91bd5b_40 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
