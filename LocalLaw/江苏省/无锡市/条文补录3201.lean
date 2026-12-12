import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第二十三条（节选）　排水许可证有效期满需要继续排放污水的，排水户应当在有效期届满三十日前，向排水行政主管部门提出延续申请。
日数提前量核对
-/
def check_949201351e5f_23 : Rule := ⟨"排水许可证有效期满需要继续排放污水的，排水户", "有效期届满", "向排水行政主管部门提出延续申请", .days, 30, false⟩
theorem rule_949201351e5f_23 (e : Evidence) :
    review check_949201351e5f_23 e = .met ↔ fulfilled check_949201351e5f_23 e :=
  met_iff check_949201351e5f_23 e
example : tests check_949201351e5f_23 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
