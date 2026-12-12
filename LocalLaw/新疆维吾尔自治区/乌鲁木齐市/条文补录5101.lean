import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
原文节选
第十三条（节选）　列入会议议程的议案，在交付表决前，提出议案的代表要求撤回的，经主席团同意，对该项议案的审议即行终止。
议程及表决前阶段核对
-/
def check_6c0ccca11d67_13 : Rule :=
  ⟨"会议", .contextual, .motion, true, "提出议案的代表要求撤回的，经主席团同意，对该项议案的审议即行终止"⟩
theorem rule_6c0ccca11d67_13 (e : Evidence) :
    review check_6c0ccca11d67_13 e = .entryMet ↔ entryConditions check_6c0ccca11d67_13 e :=
  entry_iff check_6c0ccca11d67_13 e
example : tests check_6c0ccca11d67_13 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第十九条（节选）　列入市人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_4fb05441b184_19 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_4fb05441b184_19 (e : Evidence) :
    review check_4fb05441b184_19 e = .entryMet ↔ entryConditions check_4fb05441b184_19 e :=
  entry_iff check_4fb05441b184_19 e
example : tests check_4fb05441b184_19 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第二十八条（节选）　列入常务委员会会议议程的法规案，一般应当经过两次常务委员会会议审议后交付表决；
会议议程入口核对
-/
def check_4fb05441b184_28 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经过两次常务委员会会议审议后交付表决"⟩
theorem rule_4fb05441b184_28 (e : Evidence) :
    review check_4fb05441b184_28 e = .entryMet ↔ entryConditions check_4fb05441b184_28 e :=
  entry_iff check_4fb05441b184_28 e
example : tests check_4fb05441b184_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第二十九条（节选）　列入常务委员会会议议程的法规案，调整事项较为单一或者属于部分修改的，各方面意见比较一致的，或者遇有紧急情形的，也可以经一次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_4fb05441b184_29 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "调整事项较为单一或者属于部分修改的，各方面意见比较一致的，或者遇有紧急情形的，也可以经一次常务委员会会议审议后交付表决"⟩
theorem rule_4fb05441b184_29 (e : Evidence) :
    review check_4fb05441b184_29 e = .entryMet ↔ entryConditions check_4fb05441b184_29 e :=
  entry_iff check_4fb05441b184_29 e
example : tests check_4fb05441b184_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
