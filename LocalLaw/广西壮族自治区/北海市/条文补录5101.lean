import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的法规案，由监察和司法法律委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_321b9ca12ad7_27 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由监察和司法法律委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_321b9ca12ad7_27 (e : Evidence) :
    review check_321b9ca12ad7_27 e = .entryMet ↔ entryConditions check_321b9ca12ad7_27 e :=
  entry_iff check_321b9ca12ad7_27 e
example : tests check_321b9ca12ad7_27 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第四十三条（节选）　列入常务委员会会议议程的法规案，由常务委员会法制工作机构负责汇总、收集整理常务委员会组成人员的审议意见和各方面提出的意见建议，分送监察和司法法律委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_321b9ca12ad7_43 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "由常务委员会法制工作机构负责汇总、收集整理常务委员会组成人员的审议意见和各方面提出的意见建议，分送监察和司法法律委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_321b9ca12ad7_43 (e : Evidence) :
    review check_321b9ca12ad7_43 e = .entryMet ↔ entryConditions check_321b9ca12ad7_43 e :=
  entry_iff check_321b9ca12ad7_43 e
example : tests check_321b9ca12ad7_43 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第四十四条（节选）　列入常务委员会会议议程的法规案，由监察和司法法律委员会根据常务委员会组成人员、有关的专门委员会的审议意见和各方面意见建议，对法规案进行统一审议，提出修改情况的汇报或者审议结果报告和法规草案修改稿，对重要的不同意见应当在汇报或者审议结果报告中予以说明。
会议议程入口核对
-/
def check_321b9ca12ad7_44 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "由监察和司法法律委员会根据常务委员会组成人员、有关的专门委员会的审议意见和各方面意见建议，对法规案进行统一审议，提出修改情况的汇报或者审议结果报告和法规草案修改稿，对重要的不同意见应当在汇报或者审议结果报告中予以说明"⟩
theorem rule_321b9ca12ad7_44 (e : Evidence) :
    review check_321b9ca12ad7_44 e = .entryMet ↔ entryConditions check_321b9ca12ad7_44 e :=
  entry_iff check_321b9ca12ad7_44 e
example : tests check_321b9ca12ad7_44 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
