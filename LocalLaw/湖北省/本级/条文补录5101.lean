import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第二十六条（节选）　列入省人民代表大会会议议程的法规案，由有关专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_52bf21deac90_26 : Rule :=
  ⟨"省人民代表大会会议", .congress, .regulation, false, "由有关专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_52bf21deac90_26 (e : Evidence) :
    review check_52bf21deac90_26 e = .entryMet ↔ entryConditions check_52bf21deac90_26 e :=
  entry_iff check_52bf21deac90_26 e
example : tests check_52bf21deac90_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第二十七条（节选）　列入省人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团审议通过后，印发会议。
会议议程入口核对
-/
def check_52bf21deac90_27 : Rule :=
  ⟨"省人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团审议通过后，印发会议"⟩
theorem rule_52bf21deac90_27 (e : Evidence) :
    review check_52bf21deac90_27 e = .entryMet ↔ entryConditions check_52bf21deac90_27 e :=
  entry_iff check_52bf21deac90_27 e
example : tests check_52bf21deac90_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第三十六条（节选）　列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后再交付下次常务委员会会议表决。
会议议程入口核对
-/
def check_52bf21deac90_36 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经两次常务委员会会议审议后再交付下次常务委员会会议表决"⟩
theorem rule_52bf21deac90_36 (e : Evidence) :
    review check_52bf21deac90_36 e = .entryMet ↔ entryConditions check_52bf21deac90_36 e :=
  entry_iff check_52bf21deac90_36 e
example : tests check_52bf21deac90_36 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第二十五条（节选）　列入会议议程的法规草案，其审议程序按照《湖北省人民代表大会及其常务委员会立法条例》办理。
会议议程入口核对
-/
def check_38997af1f283_25 : Rule :=
  ⟨"会议", .contextual, .draft, false, "其审议程序按照《湖北省人民代表大会及其常务委员会立法条例》办理"⟩
theorem rule_38997af1f283_25 (e : Evidence) :
    review check_38997af1f283_25 e = .entryMet ↔ entryConditions check_38997af1f283_25 e :=
  entry_iff check_38997af1f283_25 e
example : tests check_38997af1f283_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .entryMet, .differentItem] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第二十六条（节选）　列入会议议程的议案，在交付表决前，提案者要求撤回的，经主任会议同意，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_38997af1f283_26 : Rule :=
  ⟨"会议", .contextual, .motion, true, "提案者要求撤回的，经主任会议同意，对该议案的审议即行终止"⟩
theorem rule_38997af1f283_26 (e : Evidence) :
    review check_38997af1f283_26 e = .entryMet ↔ entryConditions check_38997af1f283_26 e :=
  entry_iff check_38997af1f283_26 e
example : tests check_38997af1f283_26 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第二十七条（节选）　列入会议议程的议案，在审议中如有较大分歧意见或者有重大问题需要进一步调查研究的，经主任会议研究后，可以决定暂不付表决，交有关专门委员会进一步审议，或者交常委会有关工作机构进行研究修改，提出审议结果的报告或者修改意见，提请下次或者以后的常委会会议审议。
会议议程入口核对
-/
def check_38997af1f283_27 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中如有较大分歧意见或者有重大问题需要进一步调查研究的，经主任会议研究后，可以决定暂不付表决，交有关专门委员会进一步审议，或者交常委会有关工作机构进行研究修改，提出审议结果的报告或者修改意见，提请下次或者以后的常委会会议审议"⟩
theorem rule_38997af1f283_27 (e : Evidence) :
    review check_38997af1f283_27 e = .entryMet ↔ entryConditions check_38997af1f283_27 e :=
  entry_iff check_38997af1f283_27 e
example : tests check_38997af1f283_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第二十八条（节选）　列入会议议程的议案，由各代表团审议，主席团可以并交有关专门委员会审议、提出报告，由主席团决定提请大会全体会议表决。
会议议程入口核对
-/
def check_84590a6880d3_28 : Rule :=
  ⟨"会议", .contextual, .motion, false, "由各代表团审议，主席团可以并交有关专门委员会审议、提出报告，由主席团决定提请大会全体会议表决"⟩
theorem rule_84590a6880d3_28 (e : Evidence) :
    review check_84590a6880d3_28 e = .entryMet ↔ entryConditions check_84590a6880d3_28 e :=
  entry_iff check_84590a6880d3_28 e
example : tests check_84590a6880d3_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第二十九条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会在本次会议闭会后审议决定，并报下次省人民代表大会会议备案，或者提请下次省人民代表大会会议再次审议。
会议议程入口核对
-/
def check_84590a6880d3_29 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会在本次会议闭会后审议决定，并报下次省人民代表大会会议备案，或者提请下次省人民代表大会会议再次审议"⟩
theorem rule_84590a6880d3_29 (e : Evidence) :
    review check_84590a6880d3_29 e = .entryMet ↔ entryConditions check_84590a6880d3_29 e :=
  entry_iff check_84590a6880d3_29 e
example : tests check_84590a6880d3_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
