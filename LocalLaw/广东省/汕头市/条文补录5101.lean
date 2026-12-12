import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第二十四条（节选）　列入常务委员会会议议程的议案，在审议中有重大问题需要进一步研究的，经主任会议提出，全体会议同意，可以暂时不付表决，交有关的专门委员会、工作委员会或者提议案人进一步研究，提出意见，再由主任会议决定提请以后的常务委员会会议审议。
会议议程入口核对
-/
def check_bc010170df86_24 : Rule :=
  ⟨"常务委员会会议", .standing, .motion, false, "在审议中有重大问题需要进一步研究的，经主任会议提出，全体会议同意，可以暂时不付表决，交有关的专门委员会、工作委员会或者提议案人进一步研究，提出意见，再由主任会议决定提请以后的常务委员会会议审议"⟩
theorem rule_bc010170df86_24 (e : Evidence) :
    review check_bc010170df86_24 e = .entryMet ↔ entryConditions check_bc010170df86_24 e :=
  entry_iff check_bc010170df86_24 e
example : tests check_bc010170df86_24 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第三十八条（节选）　列入常务委员会会议议程的法规案，一般应当经过三次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_93fd6904b1ab_38 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经过三次常务委员会会议审议后再交付表决"⟩
theorem rule_93fd6904b1ab_38 (e : Evidence) :
    review check_93fd6904b1ab_38 e = .entryMet ↔ entryConditions check_93fd6904b1ab_38 e :=
  entry_iff check_93fd6904b1ab_38 e
example : tests check_93fd6904b1ab_38 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第四十二条（节选）　列入常务委员会会议议程的法规案，常务委员会工作机构应当收集整理分组审议的意见以及其他有关资料，送法制委员会，同时印发常务委员会会议。
会议议程入口核对
-/
def check_93fd6904b1ab_42 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "常务委员会工作机构应当收集整理分组审议的意见以及其他有关资料，送法制委员会，同时印发常务委员会会议"⟩
theorem rule_93fd6904b1ab_42 (e : Evidence) :
    review check_93fd6904b1ab_42 e = .entryMet ↔ entryConditions check_93fd6904b1ab_42 e :=
  entry_iff check_93fd6904b1ab_42 e
example : tests check_93fd6904b1ab_42 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第四十五条（节选）　列入常务委员会会议议程的法规案，经常务委员会会议审议后认为需要提请市人民代表大会会议审议的，经常务委员会会议决定，提请市人民代表大会会议审议。
会议议程入口核对
-/
def check_93fd6904b1ab_45 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "经常务委员会会议审议后认为需要提请市人民代表大会会议审议的，经常务委员会会议决定，提请市人民代表大会会议审议"⟩
theorem rule_93fd6904b1ab_45 (e : Evidence) :
    review check_93fd6904b1ab_45 e = .entryMet ↔ entryConditions check_93fd6904b1ab_45 e :=
  entry_iff check_93fd6904b1ab_45 e
example : tests check_93fd6904b1ab_45 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
