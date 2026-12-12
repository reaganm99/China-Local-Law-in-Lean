import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的地方性法规案，由法制委员会根据各代表团的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_9a8ce6c14dde_25 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由法制委员会根据各代表团的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_9a8ce6c14dde_25 (e : Evidence) :
    review check_9a8ce6c14dde_25 e = .entryMet ↔ entryConditions check_9a8ce6c14dde_25 e :=
  entry_iff check_9a8ce6c14dde_25 e
example : tests check_9a8ce6c14dde_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第三十四条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经两次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_9a8ce6c14dde_34 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经两次常务委员会会议审议后再交付表决"⟩
theorem rule_9a8ce6c14dde_34 (e : Evidence) :
    review check_9a8ce6c14dde_34 e = .entryMet ↔ entryConditions check_9a8ce6c14dde_34 e :=
  entry_iff check_9a8ce6c14dde_34 e
example : tests check_9a8ce6c14dde_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第四十四条（节选）　列入常务委员会会议议程的地方性法规案，常务委员会有关工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，印发常务委员会主任会议和法制委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_9a8ce6c14dde_44 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "常务委员会有关工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，印发常务委员会主任会议和法制委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_9a8ce6c14dde_44 (e : Evidence) :
    review check_9a8ce6c14dde_44 e = .entryMet ↔ entryConditions check_9a8ce6c14dde_44 e :=
  entry_iff check_9a8ce6c14dde_44 e
example : tests check_9a8ce6c14dde_44 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
