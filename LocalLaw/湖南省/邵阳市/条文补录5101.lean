import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第十三条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_75fba41cc3e6_13 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关的专门委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_75fba41cc3e6_13 (e : Evidence) :
    review check_75fba41cc3e6_13 e = .entryMet ↔ entryConditions check_75fba41cc3e6_13 e :=
  entry_iff check_75fba41cc3e6_13 e
example : tests check_75fba41cc3e6_13 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第十四条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规草案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_75fba41cc3e6_14 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对地方性法规草案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_75fba41cc3e6_14 (e : Evidence) :
    review check_75fba41cc3e6_14 e = .entryMet ↔ entryConditions check_75fba41cc3e6_14 e :=
  entry_iff check_75fba41cc3e6_14 e
example : tests check_75fba41cc3e6_14 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第十六条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该地方性法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_75fba41cc3e6_16 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主席团同意并向大会报告，对该地方性法规案的审议即行终止"⟩
theorem rule_75fba41cc3e6_16 (e : Evidence) :
    review check_75fba41cc3e6_16 e = .entryMet ↔ entryConditions check_75fba41cc3e6_16 e :=
  entry_iff check_75fba41cc3e6_16 e
example : tests check_75fba41cc3e6_16 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第二十三条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，一般应当经过三次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_75fba41cc3e6_23 : Rule :=
  ⟨"市人民代表大会常务委员会会议", .standing, .localRegulation, false, "一般应当经过三次常务委员会会议审议后再交付表决"⟩
theorem rule_75fba41cc3e6_23 (e : Evidence) :
    review check_75fba41cc3e6_23 e = .entryMet ↔ entryConditions check_75fba41cc3e6_23 e :=
  entry_iff check_75fba41cc3e6_23 e
example : tests check_75fba41cc3e6_23 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第三十二条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该地方性法规案的审议即行终止。
议程及表决前阶段核对
-/
def check_75fba41cc3e6_32 : Rule :=
  ⟨"市人民代表大会常务委员会会议", .standing, .localRegulation, true, "提案人要求撤回的，应当说明理由，经主任会议同意并向常务委员会报告，对该地方性法规案的审议即行终止"⟩
theorem rule_75fba41cc3e6_32 (e : Evidence) :
    review check_75fba41cc3e6_32 e = .entryMet ↔ entryConditions check_75fba41cc3e6_32 e :=
  entry_iff check_75fba41cc3e6_32 e
example : tests check_75fba41cc3e6_32 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
