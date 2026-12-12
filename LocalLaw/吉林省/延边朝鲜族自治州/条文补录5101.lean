import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第二十条（节选）　列入常务委员会会议议程的地方性法规案，一般应当经过常务委员会会议三次审议后再交付表决。
会议议程入口核对
-/
def check_820c4fada633_20 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般应当经过常务委员会会议三次审议后再交付表决"⟩
theorem rule_820c4fada633_20 (e : Evidence) :
    review check_820c4fada633_20 e = .entryMet ↔ entryConditions check_820c4fada633_20 e :=
  entry_iff check_820c4fada633_20 e
example : tests check_820c4fada633_20 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
