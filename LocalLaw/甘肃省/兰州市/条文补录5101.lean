import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和法规草案修改稿，重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_e40e3e9871ba_32 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和法规草案修改稿，重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_e40e3e9871ba_32 (e : Evidence) :
    review check_e40e3e9871ba_32 e = .entryMet ↔ entryConditions check_e40e3e9871ba_32 e :=
  entry_iff check_e40e3e9871ba_32 e
example : tests check_e40e3e9871ba_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第三十四条（节选）　列入市人民代表大会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_e40e3e9871ba_34 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, true, "提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_e40e3e9871ba_34 (e : Evidence) :
    review check_e40e3e9871ba_34 e = .entryMet ↔ entryConditions check_e40e3e9871ba_34 e :=
  entry_iff check_e40e3e9871ba_34 e
example : tests check_e40e3e9871ba_34 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第五十条（节选）　列入常务委员会会议议程的法规案，因各方面对其必要性、可行性等重大问题存在较大分歧而搁置审议满两年，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，由主任会议向常务委员会报告，该法规案终止审议；
会议议程入口核对
-/
def check_e40e3e9871ba_50 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "因各方面对其必要性、可行性等重大问题存在较大分歧而搁置审议满两年，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，由主任会议向常务委员会报告，该法规案终止审议"⟩
theorem rule_e40e3e9871ba_50 (e : Evidence) :
    review check_e40e3e9871ba_50 e = .entryMet ↔ entryConditions check_e40e3e9871ba_50 e :=
  entry_iff check_e40e3e9871ba_50 e
example : tests check_e40e3e9871ba_50 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
