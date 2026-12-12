import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第三十四条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会继续审议、决定，并报市人民代表大会下次会议备案；
会议议程入口核对
-/
def check_6dfd6f3d15ff_34 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会继续审议、决定，并报市人民代表大会下次会议备案"⟩
theorem rule_6dfd6f3d15ff_34 (e : Evidence) :
    review check_6dfd6f3d15ff_34 e = .entryMet ↔ entryConditions check_6dfd6f3d15ff_34 e :=
  entry_iff check_6dfd6f3d15ff_34 e
example : tests check_6dfd6f3d15ff_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_c616770fb9e7_32 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_c616770fb9e7_32 (e : Evidence) :
    review check_c616770fb9e7_32 e = .entryMet ↔ entryConditions check_c616770fb9e7_32 e :=
  entry_iff check_c616770fb9e7_32 e
example : tests check_c616770fb9e7_32 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第四十二条（节选）　列入常务委员会会议议程的法规案，一般应当经两次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_c616770fb9e7_42 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经两次常务委员会会议审议后再交付表决"⟩
theorem rule_c616770fb9e7_42 (e : Evidence) :
    review check_c616770fb9e7_42 e = .entryMet ↔ entryConditions check_c616770fb9e7_42 e :=
  entry_iff check_c616770fb9e7_42 e
example : tests check_c616770fb9e7_42 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
