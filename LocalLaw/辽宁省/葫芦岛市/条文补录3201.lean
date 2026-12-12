import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第二十九条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的十五日前将地方性法规草案及有关资料发给市人民代表大会代表，
日数提前量核对
-/
def check_5d22049e413e_29 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案及有关资料发给市人民代表大会代表", .days, 15, false⟩
theorem rule_5d22049e413e_29 (e : Evidence) :
    review check_5d22049e413e_29 e = .met ↔ fulfilled check_5d22049e413e_29 e :=
  met_iff check_5d22049e413e_29 e
example : tests check_5d22049e413e_29 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第六十条（节选）　常务委员会法制工作机构应当在省人民代表大会常务委员会会议举行十五日前，提交报请批准的书面报告，并附地方性法规文本及其说明和法律法规依据等有关材料。
日数提前量核对
-/
def check_5d22049e413e_60 : Rule := ⟨"常务委员会法制工作机构", "省人民代表大会常务委员会会议举行", "提交报请批准的书面报告，并附地方性法规文本及其说明和法律法规依据等有关材料", .days, 15, false⟩
theorem rule_5d22049e413e_60 (e : Evidence) :
    review check_5d22049e413e_60 e = .met ↔ fulfilled check_5d22049e413e_60 e :=
  met_iff check_5d22049e413e_60 e
example : tests check_5d22049e413e_60 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
