import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第八条（节选）　常务委员会举行会议，应当在会议召开七日前将开会日期、建议会议审议的主要事项，通知常务委员会组成人员和列席会议的人员。
日数提前量核对
-/
def check_75b84e53d7f9_8 : Rule := ⟨"常务委员会举行会议，", "会议召开", "将开会日期、建议会议审议的主要事项，通知常务委员会组成人员和列席会议的人员", .days, 7, false⟩
theorem rule_75b84e53d7f9_8 (e : Evidence) :
    review check_75b84e53d7f9_8 e = .met ↔ fulfilled check_75b84e53d7f9_8 e :=
  met_iff check_75b84e53d7f9_8 e
example : tests check_75b84e53d7f9_8 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
