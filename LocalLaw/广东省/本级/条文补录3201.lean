import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第二十九条（节选）　常务委员会决定提请省人民代表大会会议审议的地方性法规案，应当在会议举行的一个月前将法规草案发给代表，
月数提前量核对
-/
def check_a9ef6a47ad76_29 : Rule := ⟨"常务委员会决定提请省人民代表大会会议审议的地方性法规案，", "会议举行的", "将法规草案发给代表", .months, 1, false⟩
theorem rule_a9ef6a47ad76_29 (e : Evidence) :
    review check_a9ef6a47ad76_29 e = .met ↔ fulfilled check_a9ef6a47ad76_29 e :=
  met_iff check_a9ef6a47ad76_29 e
example : tests check_a9ef6a47ad76_29 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第三十五条（节选）　人民代表大会有关专门委员会或者人民代表大会常务委员会有关工作机构应当在常务委员会举行会议的十五日前，提出初步审查意见或者研究意见，反馈本级人民政府财政部门。
日数提前量核对
-/
def check_591612901918_35 : Rule := ⟨"人民代表大会有关专门委员会或者人民代表大会常务委员会有关工作机构", "常务委员会举行会议的", "提出初步审查意见或者研究意见，反馈本级人民政府财政部门", .days, 15, false⟩
theorem rule_591612901918_35 (e : Evidence) :
    review check_591612901918_35 e = .met ↔ fulfilled check_591612901918_35 e :=
  met_iff check_591612901918_35 e
example : tests check_591612901918_35 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
