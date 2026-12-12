import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第二十五条（节选）　列入常务委员会会议议程的议案，在交付表决前，提议案人要求撤回的，经主任会议同意，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_38835c5162f5_25 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, true, "提议案人要求撤回的，经主任会议同意，对该议案的审议即行终止"⟩
theorem rule_38835c5162f5_25 (e : Evidence) :
    review check_38835c5162f5_25 e = .entryMet ↔ entryConditions check_38835c5162f5_25 e :=
  entry_iff check_38835c5162f5_25 e
example : tests check_38835c5162f5_25 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第三十三条（节选）　列入会议议程的议案，由主席团提交各代表团进行审议，可以并交有关的专门委员会进行审议、提出报告，由主席团审议决定提请大会全体会议表决。
会议议程入口核对
-/
def check_7de648ef3620_33 : Rule :=
  ⟨"会议", .contextual, .motion, false, "由主席团提交各代表团进行审议，可以并交有关的专门委员会进行审议、提出报告，由主席团审议决定提请大会全体会议表决"⟩
theorem rule_7de648ef3620_33 (e : Evidence) :
    review check_7de648ef3620_33 e = .entryMet ↔ entryConditions check_7de648ef3620_33 e :=
  entry_iff check_7de648ef3620_33 e
example : tests check_7de648ef3620_33 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第三十七条（节选）　列入会议议程的议案，在审议中认为有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会在本次大会闭会后审议决定，并报市人民代表大会下次会议备案。
会议议程入口核对
-/
def check_7de648ef3620_37 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中认为有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会在本次大会闭会后审议决定，并报市人民代表大会下次会议备案"⟩
theorem rule_7de648ef3620_37 (e : Evidence) :
    review check_7de648ef3620_37 e = .entryMet ↔ entryConditions check_7de648ef3620_37 e :=
  entry_iff check_7de648ef3620_37 e
example : tests check_7de648ef3620_37 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第十五条（节选）　列入市人民代表大会会议议程的地方性法规案，大会全体会议听取提案人的说明后，由各代表团进行审议。
会议议程入口核对
-/
def check_46784262d050_15 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "大会全体会议听取提案人的说明后，由各代表团进行审议"⟩
theorem rule_46784262d050_15 (e : Evidence) :
    review check_46784262d050_15 e = .entryMet ↔ entryConditions check_46784262d050_15 e :=
  entry_iff check_46784262d050_15 e
example : tests check_46784262d050_15 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第十七条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案表决稿，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_46784262d050_17 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案表决稿，经主席团会议审议通过后，印发会议"⟩
theorem rule_46784262d050_17 (e : Evidence) :
    review check_46784262d050_17 e = .entryMet ↔ entryConditions check_46784262d050_17 e :=
  entry_iff check_46784262d050_17 e
example : tests check_46784262d050_17 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第十九条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_46784262d050_19 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_46784262d050_19 (e : Evidence) :
    review check_46784262d050_19 e = .entryMet ↔ entryConditions check_46784262d050_19 e :=
  entry_iff check_46784262d050_19 e
example : tests check_46784262d050_19 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第二十八条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经两次常务委员会会议审议后交付下次常务委员会会议表决。
会议议程入口核对
-/
def check_46784262d050_28 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经两次常务委员会会议审议后交付下次常务委员会会议表决"⟩
theorem rule_46784262d050_28 (e : Evidence) :
    review check_46784262d050_28 e = .entryMet ↔ entryConditions check_46784262d050_28 e :=
  entry_iff check_46784262d050_28 e
example : tests check_46784262d050_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第四十条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_46784262d050_40 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_46784262d050_40 (e : Evidence) :
    review check_46784262d050_40 e = .entryMet ↔ entryConditions check_46784262d050_40 e :=
  entry_iff check_46784262d050_40 e
example : tests check_46784262d050_40 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
