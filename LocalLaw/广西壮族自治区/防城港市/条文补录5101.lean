import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_738e59bdae18_26 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_738e59bdae18_26 (e : Evidence) :
    review check_738e59bdae18_26 e = .entryMet ↔ entryConditions check_738e59bdae18_26 e :=
  entry_iff check_738e59bdae18_26 e
example : tests check_738e59bdae18_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的法规案，由法制和监察司法委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿。
会议议程入口核对
-/
def check_738e59bdae18_27 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制和监察司法委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿"⟩
theorem rule_738e59bdae18_27 (e : Evidence) :
    review check_738e59bdae18_27 e = .entryMet ↔ entryConditions check_738e59bdae18_27 e :=
  entry_iff check_738e59bdae18_27 e
example : tests check_738e59bdae18_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第四十三条（节选）　列入常务委员会会议议程的法规案，由常务委员会法制工作机构负责收集整理常务委员会组成人员的审议意见和各方面提出的意见送法制和监察司法委员会、有关的专门委员会，并根据需要印发常务委员会会议。
会议议程入口核对
-/
def check_738e59bdae18_43 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "由常务委员会法制工作机构负责收集整理常务委员会组成人员的审议意见和各方面提出的意见送法制和监察司法委员会、有关的专门委员会，并根据需要印发常务委员会会议"⟩
theorem rule_738e59bdae18_43 (e : Evidence) :
    review check_738e59bdae18_43 e = .entryMet ↔ entryConditions check_738e59bdae18_43 e :=
  entry_iff check_738e59bdae18_43 e
example : tests check_738e59bdae18_43 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第四十九条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_738e59bdae18_49 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_738e59bdae18_49 (e : Evidence) :
    review check_738e59bdae18_49 e = .entryMet ↔ entryConditions check_738e59bdae18_49 e :=
  entry_iff check_738e59bdae18_49 e
example : tests check_738e59bdae18_49 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
