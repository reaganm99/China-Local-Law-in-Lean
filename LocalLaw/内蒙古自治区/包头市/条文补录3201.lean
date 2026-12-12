import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第二十二条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的一个月前将地方性法规草案发给代表，
月数提前量核对
-/
def check_3cb1c0258161_22 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案发给代表", .months, 1, false⟩
theorem rule_3cb1c0258161_22 (e : Evidence) :
    review check_3cb1c0258161_22 e = .met ↔ fulfilled check_3cb1c0258161_22 e :=
  met_iff check_3cb1c0258161_22 e
example : tests check_3cb1c0258161_22 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第三十二条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将地方性法规草案及有关资料发给常务委员会组成人员。
日数提前量核对
-/
def check_3cb1c0258161_32 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，", "会议举行的", "将地方性法规草案及有关资料发给常务委员会组成人员", .days, 7, true⟩
theorem rule_3cb1c0258161_32 (e : Evidence) :
    review check_3cb1c0258161_32 e = .met ↔ fulfilled check_3cb1c0258161_32 e :=
  met_iff check_3cb1c0258161_32 e
example : tests check_3cb1c0258161_32 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第十六条（节选）　需延续的，被许可人应当在有效期届满三十日前按照职责管理权限向市或者旗县区人民政府燃气主管部门提出申请。
日数提前量核对
-/
def check_7ab5320e6888_16 : Rule := ⟨"需延续的，被许可人", "有效期届满", "按照职责管理权限向市或者旗县区人民政府燃气主管部门提出申请", .days, 30, false⟩
theorem rule_7ab5320e6888_16 (e : Evidence) :
    review check_7ab5320e6888_16 e = .met ↔ fulfilled check_7ab5320e6888_16 e :=
  met_iff check_7ab5320e6888_16 e
example : tests check_7ab5320e6888_16 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
