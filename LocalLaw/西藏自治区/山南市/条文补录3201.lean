import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第十二条（节选）　砂石料采矿许可证有效期满，需要继续采矿的，砂石料采矿权人应当在砂石料采矿许可证有效期届满三十日前到市、县（区）自然资源主管部门办理延续登记手续。
日数提前量核对
-/
def check_ad216f7c397d_12 : Rule := ⟨"砂石料采矿许可证有效期满，需要继续采矿的，砂石料采矿权人", "砂石料采矿许可证有效期届满", "到市、县（区）自然资源主管部门办理延续登记手续", .days, 30, false⟩
theorem rule_ad216f7c397d_12 (e : Evidence) :
    review check_ad216f7c397d_12 e = .met ↔ fulfilled check_ad216f7c397d_12 e :=
  met_iff check_ad216f7c397d_12 e
example : tests check_ad216f7c397d_12 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第三十条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将地方性法规草案印送常务委员会组成人员。
日数提前量核对
-/
def check_c9885e79679d_30 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，", "会议举行的", "将地方性法规草案印送常务委员会组成人员", .days, 7, true⟩
theorem rule_c9885e79679d_30 (e : Evidence) :
    review check_c9885e79679d_30 e = .met ↔ fulfilled check_c9885e79679d_30 e :=
  met_iff check_c9885e79679d_30 e
example : tests check_c9885e79679d_30 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
