import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《太原市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa1cc5ba5
原文节选
第九条（节选）　提请市人民代表大会常务委员会会议审议的重大事项的议案或报告，应当在常务委员会会议召开20日前送常务委员会办公厅或有关专门委员会，并同时提交有关资料。
日数提前量核对
-/
def check_946038493011_9 : Rule := ⟨"提请市人民代表大会常务委员会会议审议的重大事项的议案或报告，", "常务委员会会议召开", "送常务委员会办公厅或有关专门委员会，并同时提交有关资料", .days, 20, false⟩
theorem rule_946038493011_9 (e : Evidence) :
    review check_946038493011_9 e = .met ↔ fulfilled check_946038493011_9 e :=
  met_iff check_946038493011_9 e
example : tests check_946038493011_9 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第三十六条（节选）　城市排水许可证有效期满需要继续排放污水的，排水户应当在有效期届满30日前，向市城市排水主管部门提出申请。
日数提前量核对
-/
def check_67c417e9b154_36 : Rule := ⟨"城市排水许可证有效期满需要继续排放污水的，排水户", "有效期届满", "向市城市排水主管部门提出申请", .days, 30, false⟩
theorem rule_67c417e9b154_36 (e : Evidence) :
    review check_67c417e9b154_36 e = .met ↔ fulfilled check_67c417e9b154_36 e :=
  met_iff check_67c417e9b154_36 e
example : tests check_67c417e9b154_36 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第二十五条（节选）　人民法院通知辩护的刑事案件，应当在开庭十日前将提供法律援助通知书、起诉书副本或者判决书副本送交法律援助机构。
日数提前量核对
-/
def check_7b021c09fea8_25 : Rule := ⟨"人民法院通知辩护的刑事案件，", "开庭", "将提供法律援助通知书、起诉书副本或者判决书副本送交法律援助机构", .days, 10, false⟩
theorem rule_7b021c09fea8_25 (e : Evidence) :
    review check_7b021c09fea8_25 e = .met ↔ fulfilled check_7b021c09fea8_25 e :=
  met_iff check_7b021c09fea8_25 e
example : tests check_7b021c09fea8_25 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第二十四条（节选）　常务委员会决定提请市人民代表大会会议审议的法规案，应当在会议举行的三十日前将法规草案发给代表，征求代表意见。
日数提前量核对
-/
def check_ed9f88aacf0d_24 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的法规案，", "会议举行的", "将法规草案发给代表，征求代表意见", .days, 30, false⟩
theorem rule_ed9f88aacf0d_24 (e : Evidence) :
    review check_ed9f88aacf0d_24 e = .met ↔ fulfilled check_ed9f88aacf0d_24 e :=
  met_iff check_ed9f88aacf0d_24 e
example : tests check_ed9f88aacf0d_24 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
