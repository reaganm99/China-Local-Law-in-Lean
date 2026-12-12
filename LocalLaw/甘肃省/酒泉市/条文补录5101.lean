import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第十九条（节选）　列入市人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出书面审议意见，并印发会议。
会议议程入口核对
-/
def check_c3732a083d8c_19 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出书面审议意见，并印发会议"⟩
theorem rule_c3732a083d8c_19 (e : Evidence) :
    review check_c3732a083d8c_19 e = .entryMet ↔ entryConditions check_c3732a083d8c_19 e :=
  entry_iff check_c3732a083d8c_19 e
example : tests check_c3732a083d8c_19 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第二十条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿。
会议议程入口核对
-/
def check_c3732a083d8c_20 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿"⟩
theorem rule_c3732a083d8c_20 (e : Evidence) :
    review check_c3732a083d8c_20 e = .entryMet ↔ entryConditions check_c3732a083d8c_20 e :=
  entry_iff check_c3732a083d8c_20 e
example : tests check_c3732a083d8c_20 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第三十九条（节选）　列入常务委员会会议议程的法规案，常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送有关的专门委员会、常务委员会工作机构，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_c3732a083d8c_39 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送有关的专门委员会、常务委员会工作机构，并根据需要，印发常务委员会会议"⟩
theorem rule_c3732a083d8c_39 (e : Evidence) :
    review check_c3732a083d8c_39 e = .entryMet ↔ entryConditions check_c3732a083d8c_39 e :=
  entry_iff check_c3732a083d8c_39 e
example : tests check_c3732a083d8c_39 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第四十一条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会会议报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_c3732a083d8c_41 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会会议报告，对该法规案的审议即行终止"⟩
theorem rule_c3732a083d8c_41 (e : Evidence) :
    review check_c3732a083d8c_41 e = .entryMet ↔ entryConditions check_c3732a083d8c_41 e :=
  entry_iff check_c3732a083d8c_41 e
example : tests check_c3732a083d8c_41 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
