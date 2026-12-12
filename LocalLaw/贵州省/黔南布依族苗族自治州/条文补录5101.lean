import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第二十二条（节选）　列入常务委员会会议议程的地方性法规案，一般经两次常务委员会会议审议后再交付表决。
会议议程入口核对
-/
def check_e6983cc7edef_22 : Rule :=
  ⟨"常务委员会会议", .standing, .localRegulation, false, "一般经两次常务委员会会议审议后再交付表决"⟩
theorem rule_e6983cc7edef_22 (e : Evidence) :
    review check_e6983cc7edef_22 e = .entryMet ↔ entryConditions check_e6983cc7edef_22 e :=
  entry_iff check_e6983cc7edef_22 e
example : tests check_e6983cc7edef_22 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .differentItem, .entryMet, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
