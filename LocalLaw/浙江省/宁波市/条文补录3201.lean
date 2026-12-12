import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第十九条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的三十日前将地方性法规草案发给代表。
日数提前量核对
-/
def check_ff1c158752a9_19 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，", "会议举行的", "将地方性法规草案发给代表", .days, 30, false⟩
theorem rule_ff1c158752a9_19 (e : Evidence) :
    review check_ff1c158752a9_19 e = .met ↔ fulfilled check_ff1c158752a9_19 e :=
  met_iff check_ff1c158752a9_19 e
example : tests check_ff1c158752a9_19 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第十七条（节选）　燃气经营许可证有效期届满，燃气经营者需要继续经营的，应当在有效期届满三十日前向市、县（市）燃气主管部门提出申请。
日数提前量核对
-/
def check_96e9ff15fea7_17 : Rule := ⟨"燃气经营许可证有效期届满，燃气经营者需要继续经营的，", "有效期届满", "向市、县（市）燃气主管部门提出申请", .days, 30, false⟩
theorem rule_96e9ff15fea7_17 (e : Evidence) :
    review check_96e9ff15fea7_17 e = .met ↔ fulfilled check_96e9ff15fea7_17 e :=
  met_iff check_96e9ff15fea7_17 e
example : tests check_96e9ff15fea7_17 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
