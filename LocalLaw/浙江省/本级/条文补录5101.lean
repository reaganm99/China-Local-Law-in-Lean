import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第二十三条（节选）　列入常务委员会会议议程的议案，在交付表决前，提案人要求撤回的，经主任会议研究，并征得多数委员同意，对该议案的审议即行终止。
议程及表决前阶段核对
-/
def check_47248d851c8c_23 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, true, "提案人要求撤回的，经主任会议研究，并征得多数委员同意，对该议案的审议即行终止"⟩
theorem rule_47248d851c8c_23 (e : Evidence) :
    review check_47248d851c8c_23 e = .entryMet ↔ entryConditions check_47248d851c8c_23 e :=
  entry_iff check_47248d851c8c_23 e
example : tests check_47248d851c8c_23 =
    [.notListed, .entryMet, .tooLate, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第二十八条（节选）　列入会议议程的议案，提案人在交付表决以前要求撤回的，经主席团同意，对该议案的审议即行终止。
会议议程入口核对
-/
def check_c378060d1ceb_28 : Rule :=
  ⟨"会议", .contextual, .motion, false, "提案人在交付表决以前要求撤回的，经主席团同意，对该议案的审议即行终止"⟩
theorem rule_c378060d1ceb_28 (e : Evidence) :
    review check_c378060d1ceb_28 e = .entryMet ↔ entryConditions check_c378060d1ceb_28 e :=
  entry_iff check_c378060d1ceb_28 e
example : tests check_c378060d1ceb_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第二十九条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由省人民代表大会全体会议决定，交省人民代表大会下次会议审议决定，或者授权省人民代表大会常务委员会审议决定。
会议议程入口核对
-/
def check_c378060d1ceb_29 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由省人民代表大会全体会议决定，交省人民代表大会下次会议审议决定，或者授权省人民代表大会常务委员会审议决定"⟩
theorem rule_c378060d1ceb_29 (e : Evidence) :
    review check_c378060d1ceb_29 e = .entryMet ↔ entryConditions check_c378060d1ceb_29 e :=
  entry_iff check_c378060d1ceb_29 e
example : tests check_c378060d1ceb_29 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第二十条（节选）　列入省人民代表大会会议议程的地方性法规案，主席团可以交省人民代表大会有关的专门委员会审议，提出审议意见，并印发会议。
会议议程入口核对
-/
def check_c36d7bfedabb_20 : Rule :=
  ⟨"省人民代表大会会议", .congress, .localRegulation, false, "主席团可以交省人民代表大会有关的专门委员会审议，提出审议意见，并印发会议"⟩
theorem rule_c36d7bfedabb_20 (e : Evidence) :
    review check_c36d7bfedabb_20 e = .entryMet ↔ entryConditions check_c36d7bfedabb_20 e :=
  entry_iff check_c36d7bfedabb_20 e
example : tests check_c36d7bfedabb_20 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第三十五条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经过两次常务委员会会议审议后交付表决。
会议议程入口核对
-/
def check_c36d7bfedabb_35 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经过两次常务委员会会议审议后交付表决"⟩
theorem rule_c36d7bfedabb_35 (e : Evidence) :
    review check_c36d7bfedabb_35 e = .entryMet ↔ entryConditions check_c36d7bfedabb_35 e :=
  entry_iff check_c36d7bfedabb_35 e
example : tests check_c36d7bfedabb_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
