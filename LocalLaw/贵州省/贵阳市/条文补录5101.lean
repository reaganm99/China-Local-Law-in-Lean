import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第四十五条（节选）　列入常务委员会会议议程的法规案，因重大问题存在较大分歧搁置审议、暂不付表决满两年，没有再次列入常务委员会会议审议的，由主任会议向常务委员会报告，该法规案终止审议。
会议议程入口核对
-/
def check_01f462d4213f_45 : Rule :=
  ⟨"常务委员会会议", .standing, .regulation, false, "因重大问题存在较大分歧搁置审议、暂不付表决满两年，没有再次列入常务委员会会议审议的，由主任会议向常务委员会报告，该法规案终止审议"⟩
theorem rule_01f462d4213f_45 (e : Evidence) :
    review check_01f462d4213f_45 e = .entryMet ↔ entryConditions check_01f462d4213f_45 e :=
  entry_iff check_01f462d4213f_45 e
example : tests check_01f462d4213f_45 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .entryMet, .differentMeeting, .differentItem, .entryMet, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
