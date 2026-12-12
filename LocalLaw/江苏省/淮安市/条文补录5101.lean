import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第二十二条（节选）　列入人民代表大会会议议程的地方性法规案，由市人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_979ba8366144_22 : Rule :=
  ⟨"人民代表大会会议", .congress, .localRegulation, false, "由市人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关专门委员会的审议意见进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_979ba8366144_22 (e : Evidence) :
    review check_979ba8366144_22 e = .entryMet ↔ entryConditions check_979ba8366144_22 e :=
  entry_iff check_979ba8366144_22 e
example : tests check_979ba8366144_22 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第三十四条（节选）　列入常务委员会会议议程的地方性法规案，一般经两次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_979ba8366144_34 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般经两次常务委员会会议审议后再交付表决"⟩
theorem rule_979ba8366144_34 (e : Evidence) :
    review check_979ba8366144_34 e = .entryMet ↔ entryConditions check_979ba8366144_34 e :=
  entry_iff check_979ba8366144_34 e
example : tests check_979ba8366144_34 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第四十条（节选）　列入常务委员会会议议程的地方性法规案，由法制工作委员会收集整理分组审议意见，印发常务委员会会议。
会议议程入口核对
-/
def check_979ba8366144_40 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "由法制工作委员会收集整理分组审议意见，印发常务委员会会议"⟩
theorem rule_979ba8366144_40 (e : Evidence) :
    review check_979ba8366144_40 e = .entryMet ↔ entryConditions check_979ba8366144_40 e :=
  entry_iff check_979ba8366144_40 e
example : tests check_979ba8366144_40 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
