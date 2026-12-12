import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第五十五条（节选）　常务委员会法制工作机构应当在省人民代表大会常务委员会会议举行十五日前，向省人民代表大会常务委员会提交报请批准的书面报告，并附地方性法规文本及其说明以及法律依据等有关材料。
日数提前量核对
-/
def check_f9df89fcc933_55 : Rule := ⟨"常务委员会法制工作机构", "省人民代表大会常务委员会会议举行", "向省人民代表大会常务委员会提交报请批准的书面报告，并附地方性法规文本及其说明以及法律依据等有关材料", .days, 15, false⟩
theorem rule_f9df89fcc933_55 (e : Evidence) :
    review check_f9df89fcc933_55 e = .met ↔ fulfilled check_f9df89fcc933_55 e :=
  met_iff check_f9df89fcc933_55 e
example : tests check_f9df89fcc933_55 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
原文节选
第十二条（节选）　市人民政府、市中级人民法院、市人民检察院应当在市人民代表大会常务委员会举行会议的二十日前，将有关重大事项的议案、报告送交市人民代表大会常务委员会办事机构。
日数提前量核对
-/
def check_b0c5f2f61d67_12 : Rule := ⟨"市人民政府、市中级人民法院、市人民检察院", "市人民代表大会常务委员会举行会议的", "将有关重大事项的议案、报告送交市人民代表大会常务委员会办事机构", .days, 20, false⟩
theorem rule_b0c5f2f61d67_12 (e : Evidence) :
    review check_b0c5f2f61d67_12 e = .met ↔ fulfilled check_b0c5f2f61d67_12 e :=
  met_iff check_b0c5f2f61d67_12 e
example : tests check_b0c5f2f61d67_12 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
