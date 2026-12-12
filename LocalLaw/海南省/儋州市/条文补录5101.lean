import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第三十六条（节选）　列入市人大常委会会议议程的地方性法规案，一般经两次会议审议才交付表决。
会议议程入口核对
-/
def check_739ad2d3b121_36 : Rule :=
  ⟨"市人大常委会会议", .standing, .localRegulation, false, "一般经两次会议审议才交付表决"⟩
theorem rule_739ad2d3b121_36 (e : Evidence) :
    review check_739ad2d3b121_36 e = .entryMet ↔ entryConditions check_739ad2d3b121_36 e :=
  entry_iff check_739ad2d3b121_36 e
example : tests check_739ad2d3b121_36 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
