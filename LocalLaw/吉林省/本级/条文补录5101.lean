import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第二十二条（节选）　列入会议议程的地方性法规案，常务委员会听取说明并初次审议后，经主任会议决定，交有关的专门委员会进行审议，并向下次或者以后的常务委员会会议提出审议报告。
会议议程入口核对
-/
def check_f38deb8c9401_22 : Rule :=
  ⟨"会议", .contextual, .localRegulation, false, "常务委员会听取说明并初次审议后，经主任会议决定，交有关的专门委员会进行审议，并向下次或者以后的常务委员会会议提出审议报告"⟩
theorem rule_f38deb8c9401_22 (e : Evidence) :
    review check_f38deb8c9401_22 e = .entryMet ↔ entryConditions check_f38deb8c9401_22 e :=
  entry_iff check_f38deb8c9401_22 e
example : tests check_f38deb8c9401_22 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第三十一条（节选）　列入会议议程的地方性法规案，大会全体会议听取关于该地方性法规案的说明后，由各代表团审议，并由法制委员会、有关的专门委员会审议。
会议议程入口核对
-/
def check_d63fdf5fb53d_31 : Rule :=
  ⟨"会议", .contextual, .localRegulation, false, "大会全体会议听取关于该地方性法规案的说明后，由各代表团审议，并由法制委员会、有关的专门委员会审议"⟩
theorem rule_d63fdf5fb53d_31 (e : Evidence) :
    review check_d63fdf5fb53d_31 e = .entryMet ↔ entryConditions check_d63fdf5fb53d_31 e :=
  entry_iff check_d63fdf5fb53d_31 e
example : tests check_d63fdf5fb53d_31 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第三十三条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以交省人民代表大会常务委员会继续审议，由省人民代表大会常务委员会向省人民代表大会下次会议提出报告，或者授权省人民代表大会常务委员会在大会闭会期间审议决定，报省人民代表大会下次会议备案。
会议议程入口核对
-/
def check_d63fdf5fb53d_33 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以交省人民代表大会常务委员会继续审议，由省人民代表大会常务委员会向省人民代表大会下次会议提出报告，或者授权省人民代表大会常务委员会在大会闭会期间审议决定，报省人民代表大会下次会议备案"⟩
theorem rule_d63fdf5fb53d_33 (e : Evidence) :
    review check_d63fdf5fb53d_33 e = .entryMet ↔ entryConditions check_d63fdf5fb53d_33 e :=
  entry_iff check_d63fdf5fb53d_33 e
example : tests check_d63fdf5fb53d_33 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第十八条（节选）　列入省人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_cd18224d19e5_18 : Rule :=
  ⟨"省人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_cd18224d19e5_18 (e : Evidence) :
    review check_cd18224d19e5_18 e = .entryMet ↔ entryConditions check_cd18224d19e5_18 e :=
  entry_iff check_cd18224d19e5_18 e
example : tests check_cd18224d19e5_18 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第十九条（节选）　列入省人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_cd18224d19e5_19 : Rule :=
  ⟨"省人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_cd18224d19e5_19 (e : Evidence) :
    review check_cd18224d19e5_19 e = .entryMet ↔ entryConditions check_cd18224d19e5_19 e :=
  entry_iff check_cd18224d19e5_19 e
example : tests check_cd18224d19e5_19 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第二十一条（节选）　列入省人民代表大会会议议程的法规案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向下次省人民代表大会会议报告；
会议议程入口核对
-/
def check_cd18224d19e5_21 : Rule :=
  ⟨"省人民代表大会会议", .congress, .regulation, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，作出决定，并将决定情况向下次省人民代表大会会议报告"⟩
theorem rule_cd18224d19e5_21 (e : Evidence) :
    review check_cd18224d19e5_21 e = .entryMet ↔ entryConditions check_cd18224d19e5_21 e :=
  entry_iff check_cd18224d19e5_21 e
example : tests check_cd18224d19e5_21 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第四十条（节选）　列入常务委员会会议议程的法规案，常务委员会办事机构应当收集整理分组审议的意见，印发常务委员会会议。
会议议程入口核对
-/
def check_cd18224d19e5_40 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会办事机构应当收集整理分组审议的意见，印发常务委员会会议"⟩
theorem rule_cd18224d19e5_40 (e : Evidence) :
    review check_cd18224d19e5_40 e = .entryMet ↔ entryConditions check_cd18224d19e5_40 e :=
  entry_iff check_cd18224d19e5_40 e
example : tests check_cd18224d19e5_40 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第四十二条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_cd18224d19e5_42 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该议案的审议即行终止"⟩
theorem rule_cd18224d19e5_42 (e : Evidence) :
    review check_cd18224d19e5_42 e = .entryMet ↔ entryConditions check_cd18224d19e5_42 e :=
  entry_iff check_cd18224d19e5_42 e
example : tests check_cd18224d19e5_42 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
