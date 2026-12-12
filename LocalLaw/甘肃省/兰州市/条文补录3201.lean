import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第二十八条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案送交常务委员会组成人员。
日数提前量核对
-/
def check_e40e3e9871ba_28 : Rule := ⟨"列入常务委员会会议议程的法规案，除特殊情况外，", "会议举行的", "将法规草案送交常务委员会组成人员", .days, 7, true⟩
theorem rule_e40e3e9871ba_28 (e : Evidence) :
    review check_e40e3e9871ba_28 e = .met ↔ fulfilled check_e40e3e9871ba_28 e :=
  met_iff check_e40e3e9871ba_28 e
example : tests check_e40e3e9871ba_28 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第十五条（节选）　巡游车车辆经营权到期后，巡游车经营者拟继续从事经营的，应当在车辆经营权有效期届满六十日前，向原许可机关提出申请。
日数提前量核对
-/
def check_b5f79c8eeb78_15 : Rule := ⟨"巡游车车辆经营权到期后，巡游车经营者拟继续从事经营的，", "车辆经营权有效期届满", "向原许可机关提出申请", .days, 60, false⟩
theorem rule_b5f79c8eeb78_15 (e : Evidence) :
    review check_b5f79c8eeb78_15 e = .met ↔ fulfilled check_b5f79c8eeb78_15 e :=
  met_iff check_b5f79c8eeb78_15 e
example : tests check_b5f79c8eeb78_15 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第二十一条（节选）　网约车经营许可到期后，网约车经营者拟继续从事经营的，应当在许可有效期届满六十日前，向原许可机关提出申请。
日数提前量核对
-/
def check_b5f79c8eeb78_21 : Rule := ⟨"网约车经营许可到期后，网约车经营者拟继续从事经营的，", "许可有效期届满", "向原许可机关提出申请", .days, 60, false⟩
theorem rule_b5f79c8eeb78_21 (e : Evidence) :
    review check_b5f79c8eeb78_21 e = .met ↔ fulfilled check_b5f79c8eeb78_21 e :=
  met_iff check_b5f79c8eeb78_21 e
example : tests check_b5f79c8eeb78_21 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
