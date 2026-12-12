import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第二十三条（节选）　市人民代表大会常务委员会决定提请市人民代表大会审议的地方性法规案，常务委员会办公室应当在会议举行一个月前将地方性法规草案发给市人民代表大会代表，
月数提前量核对
-/
def check_2b25cd94db11_23 : Rule := ⟨"市人民代表大会常务委员会决定提请市人民代表大会审议的地方性法规案，常务委员会办公室", "会议举行", "将地方性法规草案发给市人民代表大会代表", .months, 1, false⟩
theorem rule_2b25cd94db11_23 (e : Evidence) :
    review check_2b25cd94db11_23 e = .met ↔ fulfilled check_2b25cd94db11_23 e :=
  met_iff check_2b25cd94db11_23 e
example : tests check_2b25cd94db11_23 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
