import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第二十八条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权自治区人民代表大会常务委员会审议决定，并报自治区人民代表大会下次会议备案或者提请自治区人民代表大会下次会议审议。
会议议程入口核对
-/
def check_86c365e18969_28 : Rule :=
  ⟨"会议", .contextual, .motion, false, "在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权自治区人民代表大会常务委员会审议决定，并报自治区人民代表大会下次会议备案或者提请自治区人民代表大会下次会议审议"⟩
theorem rule_86c365e18969_28 (e : Evidence) :
    review check_86c365e18969_28 e = .entryMet ↔ entryConditions check_86c365e18969_28 e :=
  entry_iff check_86c365e18969_28 e
example : tests check_86c365e18969_28 =
    [.notListed, .entryMet, .entryMet, .pending, .differentMeeting, .pending, .differentItem, .pending, .differentMeeting, .differentMeeting, .entryMet, .entryMet, .differentItem, .differentItem, .differentItem, .differentItem] := by rfl

end LocalLaw.Supplement
