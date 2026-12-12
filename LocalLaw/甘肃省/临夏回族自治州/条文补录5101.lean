import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第二十六条（节选）　列入自治州人民代表大会会议议程的法规案，由相关专门委员会进行审议，向大会主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_33bf3bc0a0e0_26 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "由相关专门委员会进行审议，向大会主席团提出审议意见，并印发会议"⟩
theorem rule_33bf3bc0a0e0_26 (e : Evidence) :
    review check_33bf3bc0a0e0_26 e = .entryMet ↔ entryConditions check_33bf3bc0a0e0_26 e :=
  entry_iff check_33bf3bc0a0e0_26 e
example : tests check_33bf3bc0a0e0_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第二十七条（节选）　列入自治州人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向大会主席团提出审议结果报告和法规案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经大会主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_33bf3bc0a0e0_27 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向大会主席团提出审议结果报告和法规案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经大会主席团会议审议通过后，印发会议"⟩
theorem rule_33bf3bc0a0e0_27 (e : Evidence) :
    review check_33bf3bc0a0e0_27 e = .entryMet ↔ entryConditions check_33bf3bc0a0e0_27 e :=
  entry_iff check_33bf3bc0a0e0_27 e
example : tests check_33bf3bc0a0e0_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第二十八条（节选）　列入自治州人民代表大会会议议程的法规案，在审议中有重大问题需要进一步研究的，经大会主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向州人民代表大会下次会议报告；
会议议程入口核对
-/
def check_33bf3bc0a0e0_28 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "在审议中有重大问题需要进一步研究的，经大会主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向州人民代表大会下次会议报告"⟩
theorem rule_33bf3bc0a0e0_28 (e : Evidence) :
    review check_33bf3bc0a0e0_28 e = .entryMet ↔ entryConditions check_33bf3bc0a0e0_28 e :=
  entry_iff check_33bf3bc0a0e0_28 e
example : tests check_33bf3bc0a0e0_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第二十九条（节选）　列入自治州人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经大会主席团同意，并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_33bf3bc0a0e0_29 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当说明理由，经大会主席团同意，并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_33bf3bc0a0e0_29 (e : Evidence) :
    review check_33bf3bc0a0e0_29 e = .entryMet ↔ entryConditions check_33bf3bc0a0e0_29 e :=
  entry_iff check_33bf3bc0a0e0_29 e
example : tests check_33bf3bc0a0e0_29 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第三十八条（节选）　列入常务委员会会议议程的法规案，各专门委员会之间对法规案的重要内容，审议意见不一致时，向主任会议报告，由主任会议审定。
会议议程入口核对
-/
def check_33bf3bc0a0e0_38 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "各专门委员会之间对法规案的重要内容，审议意见不一致时，向主任会议报告，由主任会议审定"⟩
theorem rule_33bf3bc0a0e0_38 (e : Evidence) :
    review check_33bf3bc0a0e0_38 e = .entryMet ↔ entryConditions check_33bf3bc0a0e0_38 e :=
  entry_iff check_33bf3bc0a0e0_38 e
example : tests check_33bf3bc0a0e0_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第三十九条（节选）　列入常务委员会会议议程的法规案，法制委员会、相关专门委员会和常务委员会相关工作机构应当采取座谈会、论证会、听证会等形式听取各方面的意见。
会议议程入口核对
-/
def check_33bf3bc0a0e0_39 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "法制委员会、相关专门委员会和常务委员会相关工作机构应当采取座谈会、论证会、听证会等形式听取各方面的意见"⟩
theorem rule_33bf3bc0a0e0_39 (e : Evidence) :
    review check_33bf3bc0a0e0_39 e = .entryMet ↔ entryConditions check_33bf3bc0a0e0_39 e :=
  entry_iff check_33bf3bc0a0e0_39 e
example : tests check_33bf3bc0a0e0_39 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第四十三条（节选）　列入常务委员会会议议程的法规案，因各方面对制定或者修改该法规案的必要性、可行性等问题存在较大意见分歧，需要搁置审议或者暂不付表决的，由常务委员会主任会议决定。
会议议程入口核对
-/
def check_33bf3bc0a0e0_43 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "因各方面对制定或者修改该法规案的必要性、可行性等问题存在较大意见分歧，需要搁置审议或者暂不付表决的，由常务委员会主任会议决定"⟩
theorem rule_33bf3bc0a0e0_43 (e : Evidence) :
    review check_33bf3bc0a0e0_43 e = .entryMet ↔ entryConditions check_33bf3bc0a0e0_43 e :=
  entry_iff check_33bf3bc0a0e0_43 e
example : tests check_33bf3bc0a0e0_43 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第四十四条（节选）　列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后再交付下一次常务委员会会议表决。
会议议程入口核对
-/
def check_33bf3bc0a0e0_44 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经两次常务委员会会议审议后再交付下一次常务委员会会议表决"⟩
theorem rule_33bf3bc0a0e0_44 (e : Evidence) :
    review check_33bf3bc0a0e0_44 e = .entryMet ↔ entryConditions check_33bf3bc0a0e0_44 e :=
  entry_iff check_33bf3bc0a0e0_44 e
example : tests check_33bf3bc0a0e0_44 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
