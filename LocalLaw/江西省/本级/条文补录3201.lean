import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第二十七条（节选）　常务委员会决定提请省人民代表大会会议审议的法规案，应当在会议举行的一个月前将法规草案及其说明发给代表，并适时组织代表研读讨论，征求代表的意见。
月数提前量核对
-/
def check_797d3d25c0f4_27 : Rule := ⟨"常务委员会决定提请省人民代表大会会议审议的法规案，", "会议举行的", "将法规草案及其说明发给代表，并适时组织代表研读讨论，征求代表的意见", .months, 1, false⟩
theorem rule_797d3d25c0f4_27 (e : Evidence) :
    review check_797d3d25c0f4_27 e = .met ↔ fulfilled check_797d3d25c0f4_27 e :=
  met_iff check_797d3d25c0f4_27 e
example : tests check_797d3d25c0f4_27 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第三十八条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将该法规草案及其说明发给常务委员会组成人员。
日数提前量核对
-/
def check_797d3d25c0f4_38 : Rule := ⟨"列入常务委员会会议议程的法规案，除特殊情况外，", "会议举行的", "将该法规草案及其说明发给常务委员会组成人员", .days, 7, true⟩
theorem rule_797d3d25c0f4_38 (e : Evidence) :
    review check_797d3d25c0f4_38 e = .met ↔ fulfilled check_797d3d25c0f4_38 e :=
  met_iff check_797d3d25c0f4_38 e
example : tests check_797d3d25c0f4_38 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第十五条（节选）　协商双方应当在协商会议召开的七日前，将拟协商的事项和参加协商的代表名单通知对方。
日数提前量核对
-/
def check_a9f5c93d8fb4_15 : Rule := ⟨"协商双方", "协商会议召开的", "将拟协商的事项和参加协商的代表名单通知对方", .days, 7, false⟩
theorem rule_a9f5c93d8fb4_15 (e : Evidence) :
    review check_a9f5c93d8fb4_15 e = .met ↔ fulfilled check_a9f5c93d8fb4_15 e :=
  met_iff check_a9f5c93d8fb4_15 e
example : tests check_a9f5c93d8fb4_15 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
