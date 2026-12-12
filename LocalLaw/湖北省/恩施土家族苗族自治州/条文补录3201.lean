import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第二十三条（节选）　常务委员会决定提请州人民代表大会会议审议的法规案，应当在会议举行的十五日前将法规草案发给代表，
日数提前量核对
-/
def check_e974b325f56d_23 : Rule := ⟨"常务委员会决定提请州人民代表大会会议审议的法规案，", "会议举行的", "将法规草案发给代表", .days, 15, false⟩
theorem rule_e974b325f56d_23 (e : Evidence) :
    review check_e974b325f56d_23 e = .met ↔ fulfilled check_e974b325f56d_23 e :=
  met_iff check_e974b325f56d_23 e
example : tests check_e974b325f56d_23 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第三十四条（节选）　主任会议建议列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案及其说明等相关材料发给常务委员会组成人员。
日数提前量核对
-/
def check_e974b325f56d_34 : Rule := ⟨"主任会议建议列入常务委员会会议议程的法规案，除特殊情况外，", "会议举行的", "将法规草案及其说明等相关材料发给常务委员会组成人员", .days, 7, true⟩
theorem rule_e974b325f56d_34 (e : Evidence) :
    review check_e974b325f56d_34 e = .met ↔ fulfilled check_e974b325f56d_34 e :=
  met_iff check_e974b325f56d_34 e
example : tests check_e974b325f56d_34 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
