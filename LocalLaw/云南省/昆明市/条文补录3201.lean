import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第十八条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的1个月前将法规草案发送市人大代表，
月数提前量核对
-/
def check_ad2f08168a05_18 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，", "会议举行的", "将法规草案发送市人大代表", .months, 1, false⟩
theorem rule_ad2f08168a05_18 (e : Evidence) :
    review check_ad2f08168a05_18 e = .met ↔ fulfilled check_ad2f08168a05_18 e :=
  met_iff check_ad2f08168a05_18 e
example : tests check_ad2f08168a05_18 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第十九条（节选）　客运出租汽车经营期限届满，经营者需要继续经营的，应当在经营期限届满60日前，向客运出租汽车管理机构提出申请。
日数提前量核对
-/
def check_b8e5cba23f30_19 : Rule := ⟨"客运出租汽车经营期限届满，经营者需要继续经营的，", "经营期限届满", "向客运出租汽车管理机构提出申请", .days, 60, false⟩
theorem rule_b8e5cba23f30_19 (e : Evidence) :
    review check_b8e5cba23f30_19 e = .met ↔ fulfilled check_b8e5cba23f30_19 e :=
  met_iff check_b8e5cba23f30_19 e
example : tests check_b8e5cba23f30_19 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
