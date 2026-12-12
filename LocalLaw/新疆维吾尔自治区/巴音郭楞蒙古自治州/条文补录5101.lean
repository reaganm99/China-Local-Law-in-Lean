import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第二十三条（节选）　列入自治州人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_995ca5643240_23 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_995ca5643240_23 (e : Evidence) :
    review check_995ca5643240_23 e = .entryMet ↔ entryConditions check_995ca5643240_23 e :=
  entry_iff check_995ca5643240_23 e
example : tests check_995ca5643240_23 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第二十四条（节选）　列入自治州人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团审议通过后，印发会议。
会议议程入口核对
-/
def check_995ca5643240_24 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团审议通过后，印发会议"⟩
theorem rule_995ca5643240_24 (e : Evidence) :
    review check_995ca5643240_24 e = .entryMet ↔ entryConditions check_995ca5643240_24 e :=
  entry_iff check_995ca5643240_24 e
example : tests check_995ca5643240_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第二十六条（节选）　列入自治州人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当提出书面报告，说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_995ca5643240_26 : Rule :=
  ⟨"自治州人民代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当提出书面报告，说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_995ca5643240_26 (e : Evidence) :
    review check_995ca5643240_26 e = .entryMet ↔ entryConditions check_995ca5643240_26 e :=
  entry_iff check_995ca5643240_26 e
example : tests check_995ca5643240_26 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第三十四条（节选）　列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后交付表决；
会议议程入口核对
-/
def check_995ca5643240_34 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经两次常务委员会会议审议后交付表决"⟩
theorem rule_995ca5643240_34 (e : Evidence) :
    review check_995ca5643240_34 e = .entryMet ↔ entryConditions check_995ca5643240_34 e :=
  entry_iff check_995ca5643240_34 e
example : tests check_995ca5643240_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第四十五条（节选）　列入常务委员会会议议程的法规案，常务委员会工作机构应当收集整理常委会会议分组审议的意见和各方面提出的意见以及其他参考资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_995ca5643240_45 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会工作机构应当收集整理常委会会议分组审议的意见和各方面提出的意见以及其他参考资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_995ca5643240_45 (e : Evidence) :
    review check_995ca5643240_45 e = .entryMet ↔ entryConditions check_995ca5643240_45 e :=
  entry_iff check_995ca5643240_45 e
example : tests check_995ca5643240_45 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第二十五条（节选）　列入会议议程的议案，由各代表团进行审议，由主席团决定提请大会全体会议表决；
会议议程入口核对
-/
def check_ff1f610a09ca_25 : Rule :=
  ⟨"会议", .contextual, .motion, false, "由各代表团进行审议，由主席团决定提请大会全体会议表决"⟩
theorem rule_ff1f610a09ca_25 (e : Evidence) :
    review check_ff1f610a09ca_25 e = .entryMet ↔ entryConditions check_ff1f610a09ca_25 e :=
  entry_iff check_ff1f610a09ca_25 e
example : tests check_ff1f610a09ca_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第二十六条（节选）　列入会议议程的法规案，大会全体会议听取关于该法规案的说明后，交各代表团审议，并由法制委员会、有关的专门委员会审议。
会议议程入口核对
-/
def check_ff1f610a09ca_26 : Rule :=
  ⟨"会议", .contextual, .regulation, false, "大会全体会议听取关于该法规案的说明后，交各代表团审议，并由法制委员会、有关的专门委员会审议"⟩
theorem rule_ff1f610a09ca_26 (e : Evidence) :
    review check_ff1f610a09ca_26 e = .entryMet ↔ entryConditions check_ff1f610a09ca_26 e :=
  entry_iff check_ff1f610a09ca_26 e
example : tests check_ff1f610a09ca_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第三十一条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由自治州人民代表大会全体会议决定，可以授权自治州人民代表大会常务委员会审议决定，报自治州人民代表大会下次会议备案，或者交由自治州人民代表大会常务委员会提出报告，提请自治州人民代表大会下次会议审议。
会议议程入口核对
-/
def check_ff1f610a09ca_31 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由自治州人民代表大会全体会议决定，可以授权自治州人民代表大会常务委员会审议决定，报自治州人民代表大会下次会议备案，或者交由自治州人民代表大会常务委员会提出报告，提请自治州人民代表大会下次会议审议"⟩
theorem rule_ff1f610a09ca_31 (e : Evidence) :
    review check_ff1f610a09ca_31 e = .entryMet ↔ entryConditions check_ff1f610a09ca_31 e :=
  entry_iff check_ff1f610a09ca_31 e
example : tests check_ff1f610a09ca_31 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
