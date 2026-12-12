import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第三十条（节选）　列入常务委员会会议议程的议案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会会议报告，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_52d9ef2a5f71_30 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, true, "提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会会议报告，对该议案的审议即行终止"⟩
theorem rule_52d9ef2a5f71_30 (e : Evidence) :
    review check_52d9ef2a5f71_30 e = .entryMet ↔ entryConditions check_52d9ef2a5f71_30 e :=
  entry_iff check_52d9ef2a5f71_30 e
example : tests check_52d9ef2a5f71_30 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第二十四条（节选）　列入会议议程的法规案，大会全体会议听取关于该法规案的说明后，由各代表团审议，并由省人民代表大会法制委员会、有关专门委员会审议。
会议议程入口核对
-/
def check_39dd36ea59f5_24 : Rule :=
  ⟨"会议", .contextual, .regulation, false, "大会全体会议听取关于该法规案的说明后，由各代表团审议，并由省人民代表大会法制委员会、有关专门委员会审议"⟩
theorem rule_39dd36ea59f5_24 (e : Evidence) :
    review check_39dd36ea59f5_24 e = .entryMet ↔ entryConditions check_39dd36ea59f5_24 e :=
  entry_iff check_39dd36ea59f5_24 e
example : tests check_39dd36ea59f5_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第十六条（节选）　列入省人民代表大会会议议程的法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_83bf6fcfef56_16 : Rule :=
  ⟨"省人民代表大会会议", .congress, .regulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_83bf6fcfef56_16 (e : Evidence) :
    review check_83bf6fcfef56_16 e = .entryMet ↔ entryConditions check_83bf6fcfef56_16 e :=
  entry_iff check_83bf6fcfef56_16 e
example : tests check_83bf6fcfef56_16 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第十七条（节选）　列入省人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对涉及的合法性问题以及重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_83bf6fcfef56_17 : Rule :=
  ⟨"省人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果的报告和法规草案修改稿，对涉及的合法性问题以及重要的不同意见应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_83bf6fcfef56_17 (e : Evidence) :
    review check_83bf6fcfef56_17 e = .entryMet ↔ entryConditions check_83bf6fcfef56_17 e :=
  entry_iff check_83bf6fcfef56_17 e
example : tests check_83bf6fcfef56_17 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第三十五条（节选）　列入常务委员会会议议程的法规案，常务委员会办事机构应当收集整理分组审议的意见、编印简报，印发常务委员会会议，同时分送法制委员会、有关的委员会和常务委员会法制工作委员会。
会议议程入口核对
-/
def check_83bf6fcfef56_35 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会办事机构应当收集整理分组审议的意见、编印简报，印发常务委员会会议，同时分送法制委员会、有关的委员会和常务委员会法制工作委员会"⟩
theorem rule_83bf6fcfef56_35 (e : Evidence) :
    review check_83bf6fcfef56_35 e = .entryMet ↔ entryConditions check_83bf6fcfef56_35 e :=
  entry_iff check_83bf6fcfef56_35 e
example : tests check_83bf6fcfef56_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
