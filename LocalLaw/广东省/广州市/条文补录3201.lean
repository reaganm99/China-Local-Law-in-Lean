import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第二十条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的一个月前将地方性法规草案发给代表，
月数提前量核对
-/
def check_c864b564e634_20 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案发给代表", .months, 1, false⟩
theorem rule_c864b564e634_20 (e : Evidence) :
    review check_c864b564e634_20 e = .met ↔ fulfilled check_c864b564e634_20 e :=
  met_iff check_c864b564e634_20 e
example : tests check_c864b564e634_20 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第三十一条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将地方性法规草案发给常务委员会组成人员。
日数提前量核对
-/
def check_c864b564e634_31 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，", "会议举行的", "将地方性法规草案发给常务委员会组成人员", .days, 7, true⟩
theorem rule_c864b564e634_31 (e : Evidence) :
    review check_c864b564e634_31 e = .met ↔ fulfilled check_c864b564e634_31 e :=
  met_iff check_c864b564e634_31 e
example : tests check_c864b564e634_31 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第二十三条（节选）　生活垃圾经营性清捞、收集、运输服务许可证的有效期为三年，被许可人需要延期的，应当在有效期届满三十日前向市城市管理行政主管部门提出延期申请。
日数提前量核对
-/
def check_d3b001ac09d2_23 : Rule := ⟨"生活垃圾经营性清捞、收集、运输服务许可证的有效期为三年，被许可人需要延期的，", "有效期届满", "向市城市管理行政主管部门提出延期申请", .days, 30, false⟩
theorem rule_d3b001ac09d2_23 (e : Evidence) :
    review check_d3b001ac09d2_23 e = .met ↔ fulfilled check_d3b001ac09d2_23 e :=
  met_iff check_d3b001ac09d2_23 e
example : tests check_d3b001ac09d2_23 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
