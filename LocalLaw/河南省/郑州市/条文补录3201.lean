import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第二十二条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的一个月前将地方性法规草案发给代表，
月数提前量核对
-/
def check_c00845561029_22 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案发给代表", .months, 1, false⟩
theorem rule_c00845561029_22 (e : Evidence) :
    review check_c00845561029_22 e = .met ↔ fulfilled check_c00845561029_22 e :=
  met_iff check_c00845561029_22 e
example : tests check_c00845561029_22 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第三十三条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将地方性法规草案发给常务委员会组成人员。
日数提前量核对
-/
def check_c00845561029_33 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，", "会议举行的", "将地方性法规草案发给常务委员会组成人员", .days, 7, true⟩
theorem rule_c00845561029_33 (e : Evidence) :
    review check_c00845561029_33 e = .met ↔ fulfilled check_c00845561029_33 e :=
  met_iff check_c00845561029_33 e
example : tests check_c00845561029_33 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第十九条（节选）　《采矿许可证》有效期满，法定矿区范围内仍有资源，需要继续开采的，采矿权人应当在《采矿许可证》有效期届满三十日前，到原发证机关办理延续登记手续。
日数提前量核对
-/
def check_6360480652f7_19 : Rule := ⟨"《采矿许可证》有效期满，法定矿区范围内仍有资源，需要继续开采的，采矿权人", "《采矿许可证》有效期届满", "到原发证机关办理延续登记手续", .days, 30, false⟩
theorem rule_6360480652f7_19 (e : Evidence) :
    review check_6360480652f7_19 e = .met ↔ fulfilled check_6360480652f7_19 e :=
  met_iff check_6360480652f7_19 e
example : tests check_6360480652f7_19 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
