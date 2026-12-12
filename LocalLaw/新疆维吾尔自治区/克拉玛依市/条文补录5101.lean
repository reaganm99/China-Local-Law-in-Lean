import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第二十六条（节选）　列入会议议程的地方性法规案，大会全体会议听取关于该地方性法规案的说明后，交各代表团审议，并由法制委员会、有关的专门委员会审议。
会议议程入口核对
-/
def check_7867c84ff0fc_26 : Rule :=
  ⟨"会议", .contextual, .localRegulation, false, "大会全体会议听取关于该地方性法规案的说明后，交各代表团审议，并由法制委员会、有关的专门委员会审议"⟩
theorem rule_7867c84ff0fc_26 (e : Evidence) :
    review check_7867c84ff0fc_26 e = .entryMet ↔ entryConditions check_7867c84ff0fc_26 e :=
  entry_iff check_7867c84ff0fc_26 e
example : tests check_7867c84ff0fc_26 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第二十八条（节选）　列入会议议程的议案，在交付市人民代表大会全体会议表决前，提案人要求撤回的，经主席团同意，会议对该议案的审议即行终止。
会议议程入口核对
-/
def check_7867c84ff0fc_28 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在交付市人民代表大会全体会议表决前，提案人要求撤回的，经主席团同意，会议对该议案的审议即行终止"⟩
theorem rule_7867c84ff0fc_28 (e : Evidence) :
    review check_7867c84ff0fc_28 e = .entryMet ↔ entryConditions check_7867c84ff0fc_28 e :=
  entry_iff check_7867c84ff0fc_28 e
example : tests check_7867c84ff0fc_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第二十九条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步调查研究的，经主席团提出，由市人民代表大会全体会议决定，可以授权常务委员会审议决定，并由常务委员会报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议。
会议议程入口核对
-/
def check_7867c84ff0fc_29 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步调查研究的，经主席团提出，由市人民代表大会全体会议决定，可以授权常务委员会审议决定，并由常务委员会报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议"⟩
theorem rule_7867c84ff0fc_29 (e : Evidence) :
    review check_7867c84ff0fc_29 e = .entryMet ↔ entryConditions check_7867c84ff0fc_29 e :=
  entry_iff check_7867c84ff0fc_29 e
example : tests check_7867c84ff0fc_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第十五条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_cfaec50ad22c_15 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_cfaec50ad22c_15 (e : Evidence) :
    review check_cfaec50ad22c_15 e = .entryMet ↔ entryConditions check_cfaec50ad22c_15 e :=
  entry_iff check_cfaec50ad22c_15 e
example : tests check_cfaec50ad22c_15 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第十七条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_cfaec50ad22c_17 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该法规案的审议即行终止"⟩
theorem rule_cfaec50ad22c_17 (e : Evidence) :
    review check_cfaec50ad22c_17 e = .entryMet ↔ entryConditions check_cfaec50ad22c_17 e :=
  entry_iff check_cfaec50ad22c_17 e
example : tests check_cfaec50ad22c_17 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第二十五条（节选）　列入常务委员会会议议程的地方性法规案，由法制委员会根据常务委员会组成人员和各方面提出的意见，对法规案进行统一审议，提出修改情况的报告或者审议结果的报告和法规草案修改稿，对重要的不同意见应当在修改情况的报告或者审议结果报告中予以说明。
会议议程入口核对
-/
def check_cfaec50ad22c_25 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "由法制委员会根据常务委员会组成人员和各方面提出的意见，对法规案进行统一审议，提出修改情况的报告或者审议结果的报告和法规草案修改稿，对重要的不同意见应当在修改情况的报告或者审议结果报告中予以说明"⟩
theorem rule_cfaec50ad22c_25 (e : Evidence) :
    review check_cfaec50ad22c_25 e = .entryMet ↔ entryConditions check_cfaec50ad22c_25 e :=
  entry_iff check_cfaec50ad22c_25 e
example : tests check_cfaec50ad22c_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
