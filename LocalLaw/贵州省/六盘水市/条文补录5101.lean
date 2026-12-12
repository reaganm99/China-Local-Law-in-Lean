import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第三十一条（节选）　列入常务委员会会议议程的法规案，一般应当经三次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_d653614b330a_31 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "一般应当经三次常务委员会会议审议后再交付表决"⟩
theorem rule_d653614b330a_31 (e : Evidence) :
    review check_d653614b330a_31 e = .entryMet ↔ entryConditions check_d653614b330a_31 e :=
  entry_iff check_d653614b330a_31 e
example : tests check_d653614b330a_31 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第三十五条（节选）　列入常务委员会会议议程的法规案，由法制委员会根据常务委员会组成人员、有关专门委员会的审议意见和各方面的意见，对法规案进行统一审议，提出修改情况的说明或者审议结果报告和法规草案修改稿，对重要的不同意见应当在修改情况的说明或者审议结果报告中予以说明。
会议议程入口核对
-/
def check_d653614b330a_35 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "由法制委员会根据常务委员会组成人员、有关专门委员会的审议意见和各方面的意见，对法规案进行统一审议，提出修改情况的说明或者审议结果报告和法规草案修改稿，对重要的不同意见应当在修改情况的说明或者审议结果报告中予以说明"⟩
theorem rule_d653614b330a_35 (e : Evidence) :
    review check_d653614b330a_35 e = .entryMet ↔ entryConditions check_d653614b330a_35 e :=
  entry_iff check_d653614b330a_35 e
example : tests check_d653614b330a_35 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
