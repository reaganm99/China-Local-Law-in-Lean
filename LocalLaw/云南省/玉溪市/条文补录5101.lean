import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第十九条（节选）　列入市人民代表大会会议议程的地方性法规案，由有关委员会进行审议，向主席团提出审议意见，并印发会议。
会议议程入口核对
-/
def check_9585e9b28bbf_19 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由有关委员会进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_9585e9b28bbf_19 (e : Evidence) :
    review check_9585e9b28bbf_19 e = .entryMet ↔ entryConditions check_9585e9b28bbf_19 e :=
  entry_iff check_9585e9b28bbf_19 e
example : tests check_9585e9b28bbf_19 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第二十条（节选）　列入市人民代表大会会议议程的地方性法规案，由市人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关委员会的审议意见对地方性法规草案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_9585e9b28bbf_20 : Rule :=
  ⟨"市人民代表大会会议", .congress, .localRegulation, false, "由市人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关委员会的审议意见对地方性法规草案进行统一审议，向主席团提出审议结果报告和地方性法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_9585e9b28bbf_20 (e : Evidence) :
    review check_9585e9b28bbf_20 e = .entryMet ↔ entryConditions check_9585e9b28bbf_20 e :=
  entry_iff check_9585e9b28bbf_20 e
example : tests check_9585e9b28bbf_20 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第三十九条（节选）　列入常务委员会会议议程的地方性法规案，自主任会议决定搁置审议或者暂不付表决之日起，经过两年没有再次列入常务委员会会议议程的，由有关委员会或者法制委员会向主任会议提出，主任会议可以决定终止审议，并向常务委员会报告；
会议议程入口核对
-/
def check_9585e9b28bbf_39 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "自主任会议决定搁置审议或者暂不付表决之日起，经过两年没有再次列入常务委员会会议议程的，由有关委员会或者法制委员会向主任会议提出，主任会议可以决定终止审议，并向常务委员会报告"⟩
theorem rule_9585e9b28bbf_39 (e : Evidence) :
    review check_9585e9b28bbf_39 e = .entryMet ↔ entryConditions check_9585e9b28bbf_39 e :=
  entry_iff check_9585e9b28bbf_39 e
example : tests check_9585e9b28bbf_39 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
