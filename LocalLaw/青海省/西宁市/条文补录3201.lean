import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第十五条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的三十日前将地方性法规草案及其说明发给代表，
日数提前量核对
-/
def check_7e740532c39c_15 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案及其说明发给代表", .days, 30, false⟩
theorem rule_7e740532c39c_15 (e : Evidence) :
    review check_7e740532c39c_15 e = .met ↔ fulfilled check_7e740532c39c_15 e :=
  met_iff check_7e740532c39c_15 e
example : tests check_7e740532c39c_15 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文节选
第六条（节选）　车辆经营权期限届满，经营者提出申请继续经营的，应当在车辆经营权有效期届满六十日前向交通运输主管部门提出申请，符合规定的配置车辆经营权。
日数提前量核对
-/
def check_8dfa612722eb_6 : Rule := ⟨"车辆经营权期限届满，经营者提出申请继续经营的，", "车辆经营权有效期届满", "向交通运输主管部门提出申请，符合规定的配置车辆经营权", .days, 60, false⟩
theorem rule_8dfa612722eb_6 (e : Evidence) :
    review check_8dfa612722eb_6 e = .met ↔ fulfilled check_8dfa612722eb_6 e :=
  met_iff check_8dfa612722eb_6 e
example : tests check_8dfa612722eb_6 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
