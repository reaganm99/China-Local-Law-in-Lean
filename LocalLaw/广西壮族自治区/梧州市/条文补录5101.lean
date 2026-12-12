import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
会议议程入口核对
-/
def check_611093d40eb6_25 : Rule :=
  ⟨"市人民代表大会会议", .congress, .regulation, false, "由法制委员会根据各代表团和有关的专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议"⟩
theorem rule_611093d40eb6_25 (e : Evidence) :
    review check_611093d40eb6_25 e = .entryMet ↔ entryConditions check_611093d40eb6_25 e :=
  entry_iff check_611093d40eb6_25 e
example : tests check_611093d40eb6_25 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .entryMet, .differentMeeting, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第三十二条（节选）　列入常务委员会会议议程的法规案，由有关的专门委员会进行审议，提出审议意见，印发常务委员会会议。
会议议程入口核对
-/
def check_611093d40eb6_32 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "由有关的专门委员会进行审议，提出审议意见，印发常务委员会会议"⟩
theorem rule_611093d40eb6_32 (e : Evidence) :
    review check_611093d40eb6_32 e = .entryMet ↔ entryConditions check_611093d40eb6_32 e :=
  entry_iff check_611093d40eb6_32 e
example : tests check_611093d40eb6_32 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第三十五条（节选）　列入常务委员会会议议程的法规案，各方面的意见比较一致的，也可以经过两次常务委员会会议审议后交付表决；
会议议程入口核对
-/
def check_611093d40eb6_35 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "各方面的意见比较一致的，也可以经过两次常务委员会会议审议后交付表决"⟩
theorem rule_611093d40eb6_35 (e : Evidence) :
    review check_611093d40eb6_35 e = .entryMet ↔ entryConditions check_611093d40eb6_35 e :=
  entry_iff check_611093d40eb6_35 e
example : tests check_611093d40eb6_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第三十七条（节选）　列入常务委员会会议议程的法规案，由常务委员会法制工作机构负责汇总、收集整理常务委员会组成人员的审议意见和各方面提出的意见建议以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
会议议程入口核对
-/
def check_611093d40eb6_37 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "由常务委员会法制工作机构负责汇总、收集整理常务委员会组成人员的审议意见和各方面提出的意见建议以及其他有关资料，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议"⟩
theorem rule_611093d40eb6_37 (e : Evidence) :
    review check_611093d40eb6_37 e = .entryMet ↔ entryConditions check_611093d40eb6_37 e :=
  entry_iff check_611093d40eb6_37 e
example : tests check_611093d40eb6_37 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
