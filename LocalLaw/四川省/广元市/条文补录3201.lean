import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第五十条（节选）　市人民代表大会及其常务委员会表决通过的地方性法规，应当在省人民代表大会常务委员会会议举行一个月前向省人民代表大会常务委员会提出报请批准的议案，并附地方性法规的文本、说明以及论证情况、听证情况等有关资料。
月数提前量核对
-/
def check_b6c931c2d55c_50 : Rule := ⟨"市人民代表大会及其常务委员会表决通过的地方性法规，", "省人民代表大会常务委员会会议举行", "向省人民代表大会常务委员会提出报请批准的议案，并附地方性法规的文本、说明以及论证情况、听证情况等有关资料", .months, 1, false⟩
theorem rule_b6c931c2d55c_50 (e : Evidence) :
    review check_b6c931c2d55c_50 e = .met ↔ fulfilled check_b6c931c2d55c_50 e :=
  met_iff check_b6c931c2d55c_50 e
example : tests check_b6c931c2d55c_50 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
