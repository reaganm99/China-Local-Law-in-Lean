import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_1cf7b48db569_27 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_1cf7b48db569_27 (e : Evidence) :
    review check_1cf7b48db569_27 e = .entryMet ↔ entryConditions check_1cf7b48db569_27 e :=
  entry_iff check_1cf7b48db569_27 e
example : tests check_1cf7b48db569_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第三十九条（节选）　列入常务委员会会议议程的法规案，有关的专门委员会提出审议意见，应当包括法规草案主要制度设计的必要性、合法性、合理性、可行性以及重大分歧问题的处理意见、需要继续研究的重大问题等。
会议议程入口核对
-/
def check_1cf7b48db569_39 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "有关的专门委员会提出审议意见，应当包括法规草案主要制度设计的必要性、合法性、合理性、可行性以及重大分歧问题的处理意见、需要继续研究的重大问题等"⟩
theorem rule_1cf7b48db569_39 (e : Evidence) :
    review check_1cf7b48db569_39 e = .entryMet ↔ entryConditions check_1cf7b48db569_39 e :=
  entry_iff check_1cf7b48db569_39 e
example : tests check_1cf7b48db569_39 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第四十七条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_1cf7b48db569_47 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该法规案的审议即行终止"⟩
theorem rule_1cf7b48db569_47 (e : Evidence) :
    review check_1cf7b48db569_47 e = .entryMet ↔ entryConditions check_1cf7b48db569_47 e :=
  entry_iff check_1cf7b48db569_47 e
example : tests check_1cf7b48db569_47 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
