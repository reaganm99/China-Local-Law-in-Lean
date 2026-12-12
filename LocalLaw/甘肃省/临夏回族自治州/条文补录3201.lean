import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第二十四条（节选）　常务委员会会议决定提请自治州人民代表大会会议审议的法规案，除特殊情况外，应当在会议举行的三十日前将该法规案分送给代表。
日数提前量核对
-/
def check_33bf3bc0a0e0_24 : Rule := ⟨"常务委员会会议决定提请自治州人民代表大会会议审议的法规案，除特殊情况外，", "会议举行的", "将该法规案分送给代表", .days, 30, true⟩
theorem rule_33bf3bc0a0e0_24 (e : Evidence) :
    review check_33bf3bc0a0e0_24 e = .met ↔ fulfilled check_33bf3bc0a0e0_24 e :=
  met_iff check_33bf3bc0a0e0_24 e
example : tests check_33bf3bc0a0e0_24 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第三十七条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规案分送常务委员会组成人员。
日数提前量核对
-/
def check_33bf3bc0a0e0_37 : Rule := ⟨"列入常务委员会会议议程的法规案，除特殊情况外，", "会议举行的", "将法规案分送常务委员会组成人员", .days, 7, true⟩
theorem rule_33bf3bc0a0e0_37 (e : Evidence) :
    review check_33bf3bc0a0e0_37 e = .met ↔ fulfilled check_33bf3bc0a0e0_37 e :=
  met_iff check_33bf3bc0a0e0_37 e
example : tests check_33bf3bc0a0e0_37 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
