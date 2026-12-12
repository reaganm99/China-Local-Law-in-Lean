import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿。
会议议程入口核对
-/
def check_2655412843ea_27 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿"⟩
theorem rule_2655412843ea_27 (e : Evidence) :
    review check_2655412843ea_27 e = .entryMet ↔ entryConditions check_2655412843ea_27 e :=
  entry_iff check_2655412843ea_27 e
example : tests check_2655412843ea_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第四十五条（节选）　列入常务委员会会议议程的法规案，法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_2655412843ea_45 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，并根据需要，印发常务委员会会议"⟩
theorem rule_2655412843ea_45 (e : Evidence) :
    review check_2655412843ea_45 e = .entryMet ↔ entryConditions check_2655412843ea_45 e :=
  entry_iff check_2655412843ea_45 e
example : tests check_2655412843ea_45 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第四十七条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会会议报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_2655412843ea_47 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会会议报告，对该法规案的审议即行终止"⟩
theorem rule_2655412843ea_47 (e : Evidence) :
    review check_2655412843ea_47 e = .entryMet ↔ entryConditions check_2655412843ea_47 e :=
  entry_iff check_2655412843ea_47 e
example : tests check_2655412843ea_47 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
