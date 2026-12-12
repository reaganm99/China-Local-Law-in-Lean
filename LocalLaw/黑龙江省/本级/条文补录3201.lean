import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第三十九条（节选）　常务委员会决定提请省人民代表大会审议的法规案，应当在会议举行的一个月前将法规案发给省人民代表大会代表，
月数提前量核对
-/
def check_56ec4f7d4708_39 : Rule := ⟨"常务委员会决定提请省人民代表大会审议的法规案，", "会议举行的", "将法规案发给省人民代表大会代表", .months, 1, false⟩
theorem rule_56ec4f7d4708_39 (e : Evidence) :
    review check_56ec4f7d4708_39 e = .met ↔ fulfilled check_56ec4f7d4708_39 e :=
  met_iff check_56ec4f7d4708_39 e
example : tests check_56ec4f7d4708_39 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第二十八条（节选）　国民经济和社会发展计划、预算执行情况应当在本级人民代表大会常务委员会举行会议的三十日前，提交有关专门委员会和常务委员会有关工作部门征求意见。
日数提前量核对
-/
def check_4c1bc09cc0a7_28 : Rule := ⟨"国民经济和社会发展计划、预算执行情况", "本级人民代表大会常务委员会举行会议的", "提交有关专门委员会和常务委员会有关工作部门征求意见", .days, 30, false⟩
theorem rule_4c1bc09cc0a7_28 (e : Evidence) :
    review check_4c1bc09cc0a7_28 e = .met ↔ fulfilled check_4c1bc09cc0a7_28 e :=
  met_iff check_4c1bc09cc0a7_28 e
example : tests check_4c1bc09cc0a7_28 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
