import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第十九条（节选）　列入常务委员会会议议程的议案，常务委员会全体会议听取关于议案的说明。
会议议程入口核对
-/
def check_03894ebd38e9_19 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, false, "常务委员会全体会议听取关于议案的说明"⟩
theorem rule_03894ebd38e9_19 (e : Evidence) :
    review check_03894ebd38e9_19 e = .entryMet ↔ entryConditions check_03894ebd38e9_19 e :=
  entry_iff check_03894ebd38e9_19 e
example : tests check_03894ebd38e9_19 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第二十四条（节选）　列入常务委员会会议议程的议案，在交付表决前，提出议案的机关或者提案人要求撤回的，经主任会议同意，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_03894ebd38e9_24 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, true, "提出议案的机关或者提案人要求撤回的，经主任会议同意，对该议案的审议即行终止"⟩
theorem rule_03894ebd38e9_24 (e : Evidence) :
    review check_03894ebd38e9_24 e = .entryMet ↔ entryConditions check_03894ebd38e9_24 e :=
  entry_iff check_03894ebd38e9_24 e
example : tests check_03894ebd38e9_24 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第二十八条（节选）　列入会议议程的议案，在交付表决前，提案人要求撤回的，经主席团同意，会议对议案的审议即行终止。
议程及表决前阶段核对
-/
def check_0b5ffb63b6d9_28 : Rule :=
  ⟨"会议", .contextual, .motion, true, "提案人要求撤回的，经主席团同意，会议对议案的审议即行终止"⟩
theorem rule_0b5ffb63b6d9_28 (e : Evidence) :
    review check_0b5ffb63b6d9_28 e = .entryMet ↔ entryConditions check_0b5ffb63b6d9_28 e :=
  entry_iff check_0b5ffb63b6d9_28 e
example : tests check_0b5ffb63b6d9_28 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第二十九条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会审议决定，并报省人民代表大会备案，或者提请省人民代表大会下次会议审议。
会议议程入口核对
-/
def check_0b5ffb63b6d9_29 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会审议决定，并报省人民代表大会备案，或者提请省人民代表大会下次会议审议"⟩
theorem rule_0b5ffb63b6d9_29 (e : Evidence) :
    review check_0b5ffb63b6d9_29 e = .entryMet ↔ entryConditions check_0b5ffb63b6d9_29 e :=
  entry_iff check_0b5ffb63b6d9_29 e
example : tests check_0b5ffb63b6d9_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第三十七条（节选）　列入省人大常委会会议议程的地方性法规案，一般经两次会议审议才交付表决；
会议议程入口核对
-/
def check_f96c7ddec92d_37 : Rule :=
  ⟨"省人大常委会会议", .standing, .localRegulation, false, "一般经两次会议审议才交付表决"⟩
theorem rule_f96c7ddec92d_37 (e : Evidence) :
    review check_f96c7ddec92d_37 e = .entryMet ↔ entryConditions check_f96c7ddec92d_37 e :=
  entry_iff check_f96c7ddec92d_37 e
example : tests check_f96c7ddec92d_37 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
