import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第二十四条（节选）　常务委员会决定提请市人民代表大会审议的地方性法规案，应当在会议举行的十五日前将地方性法规草案及有关资料发给市人民代表大会代表。
日数提前量核对
-/
def check_a4c7a87c16d3_24 : Rule := ⟨"常务委员会决定提请市人民代表大会审议的地方性法规案，", "会议举行的", "将地方性法规草案及有关资料发给市人民代表大会代表", .days, 15, false⟩
theorem rule_a4c7a87c16d3_24 (e : Evidence) :
    review check_a4c7a87c16d3_24 e = .met ↔ fulfilled check_a4c7a87c16d3_24 e :=
  met_iff check_a4c7a87c16d3_24 e
example : tests check_a4c7a87c16d3_24 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第三十六条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将地方性法规草案及有关资料发给常务委员会组成人员。
日数提前量核对
-/
def check_a4c7a87c16d3_36 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，", "会议举行的", "将地方性法规草案及有关资料发给常务委员会组成人员", .days, 7, true⟩
theorem rule_a4c7a87c16d3_36 (e : Evidence) :
    review check_a4c7a87c16d3_36 e = .met ↔ fulfilled check_a4c7a87c16d3_36 e :=
  met_iff check_a4c7a87c16d3_36 e
example : tests check_a4c7a87c16d3_36 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第五十八条（节选）　法制工作机构应当在省人民代表大会常务委员会会议举行十五日前，向省人民代表大会常务委员会提交报请批准的书面报告，并附地方性法规文本及其说明和法律依据等有关材料。
日数提前量核对
-/
def check_a4c7a87c16d3_58 : Rule := ⟨"法制工作机构", "省人民代表大会常务委员会会议举行", "向省人民代表大会常务委员会提交报请批准的书面报告，并附地方性法规文本及其说明和法律依据等有关材料", .days, 15, false⟩
theorem rule_a4c7a87c16d3_58 (e : Evidence) :
    review check_a4c7a87c16d3_58 e = .met ↔ fulfilled check_a4c7a87c16d3_58 e :=
  met_iff check_a4c7a87c16d3_58 e
example : tests check_a4c7a87c16d3_58 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
