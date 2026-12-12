import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第五十六条（节选）　常务委员会法制工作机构应当在省人民代表大会常务委员会会议举行十五日前，向省人民代表大会常务委员会提交报请批准的书面报告，并附地方性法规文本及其说明以及法律依据等有关材料。
日数提前量核对
-/
def check_66e50e816a9c_56 : Rule := ⟨"常务委员会法制工作机构", "省人民代表大会常务委员会会议举行", "向省人民代表大会常务委员会提交报请批准的书面报告，并附地方性法规文本及其说明以及法律依据等有关材料", .days, 15, false⟩
theorem rule_66e50e816a9c_56 (e : Evidence) :
    review check_66e50e816a9c_56 e = .met ↔ fulfilled check_66e50e816a9c_56 e :=
  met_iff check_66e50e816a9c_56 e
example : tests check_66e50e816a9c_56 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
