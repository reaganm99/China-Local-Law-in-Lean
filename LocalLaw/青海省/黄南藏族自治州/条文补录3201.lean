import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第二十四条（节选）　常务委员会决定提请州人民代表大会审议的自治条例、单行条例、地方性法规案，应当在会议举行的三十日前将法规、条例草案文本及其说明发给代表，
日数提前量核对
-/
def check_79f67560119f_24 : Rule := ⟨"常务委员会决定提请州人民代表大会审议的自治条例、单行条例、地方性法规案，", "会议举行的", "将法规、条例草案文本及其说明发给代表", .days, 30, false⟩
theorem rule_79f67560119f_24 (e : Evidence) :
    review check_79f67560119f_24 e = .met ↔ fulfilled check_79f67560119f_24 e :=
  met_iff check_79f67560119f_24 e
example : tests check_79f67560119f_24 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
