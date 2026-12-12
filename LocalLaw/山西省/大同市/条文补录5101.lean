import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第二十五条（节选）　列入会议议程的议案，由主席团提交各代表团审议，可以并交有关专门委员会审议或者议案审查委员会审查并提出报告，由主席团决定提请代表大会全体会议表决。
会议议程入口核对
-/
def check_c1021ec9d121_25 : Rule :=
  ⟨"会议", .contextual, .motion, false, "由主席团提交各代表团审议，可以并交有关专门委员会审议或者议案审查委员会审查并提出报告，由主席团决定提请代表大会全体会议表决"⟩
theorem rule_c1021ec9d121_25 (e : Evidence) :
    review check_c1021ec9d121_25 e = .entryMet ↔ entryConditions check_c1021ec9d121_25 e :=
  entry_iff check_c1021ec9d121_25 e
example : tests check_c1021ec9d121_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第二十九条（节选）　列入会议议程的议案，在审议中认为有重大问题需要进一步研究的，经主席团提出，由代表大会全体会议决定，可以授权常务委员会在本次会议闭会后审议决定，并报代表大会下次会议备案，或者提请代表大会下次会议审议。
会议议程入口核对
-/
def check_c1021ec9d121_29 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中认为有重大问题需要进一步研究的，经主席团提出，由代表大会全体会议决定，可以授权常务委员会在本次会议闭会后审议决定，并报代表大会下次会议备案，或者提请代表大会下次会议审议"⟩
theorem rule_c1021ec9d121_29 (e : Evidence) :
    review check_c1021ec9d121_29 e = .entryMet ↔ entryConditions check_c1021ec9d121_29 e :=
  entry_iff check_c1021ec9d121_29 e
example : tests check_c1021ec9d121_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第十二条（节选）　列入市人民代表大会会议议程的地方性法规案，在会议期间提出的，由提案人向大会全体会议作说明；
会议议程入口核对
-/
def check_96651660d287_12 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "在会议期间提出的，由提案人向大会全体会议作说明"⟩
theorem rule_96651660d287_12 (e : Evidence) :
    review check_96651660d287_12 e = .entryMet ↔ entryConditions check_96651660d287_12 e :=
  entry_iff check_96651660d287_12 e
example : tests check_96651660d287_12 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第十五条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明。
会议议程入口核对
-/
def check_96651660d287_15 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规案进行统一审议，提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明"⟩
theorem rule_96651660d287_15 (e : Evidence) :
    review check_96651660d287_15 e = .entryMet ↔ entryConditions check_96651660d287_15 e :=
  entry_iff check_96651660d287_15 e
example : tests check_96651660d287_15 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第二十五条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经两次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_96651660d287_25 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经两次常务委员会会议审议后再交付表决"⟩
theorem rule_96651660d287_25 (e : Evidence) :
    review check_96651660d287_25 e = .entryMet ↔ entryConditions check_96651660d287_25 e :=
  entry_iff check_96651660d287_25 e
example : tests check_96651660d287_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第三十三条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会法制工作委员会应当收集整理各方面提出的意见，分送法制委员会、有关专门委员会和常务委员会工作机构，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_96651660d287_33 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会法制工作委员会应当收集整理各方面提出的意见，分送法制委员会、有关专门委员会和常务委员会工作机构，并根据需要，印发常务委员会会议"⟩
theorem rule_96651660d287_33 (e : Evidence) :
    review check_96651660d287_33 e = .entryMet ↔ entryConditions check_96651660d287_33 e :=
  entry_iff check_96651660d287_33 e
example : tests check_96651660d287_33 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
