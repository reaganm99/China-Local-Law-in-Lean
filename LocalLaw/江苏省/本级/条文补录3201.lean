import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第四十一条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将法规草案及其说明、必要的参阅资料发给常务委员会组成人员。
日数提前量核对
-/
def check_b6c8d2f959a6_41 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，", "会议举行的", "将法规草案及其说明、必要的参阅资料发给常务委员会组成人员", .days, 7, true⟩
theorem rule_b6c8d2f959a6_41 (e : Evidence) :
    review check_b6c8d2f959a6_41 e = .met ↔ fulfilled check_b6c8d2f959a6_41 e :=
  met_iff check_b6c8d2f959a6_41 e
example : tests check_b6c8d2f959a6_41 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第三十五条（节选）　人民法院通知鉴定人出庭作证的，应当在开庭三日前将通知书送达鉴定人，为鉴定人出庭设置鉴定人席，保障鉴定人的执业权利和人身安全。
日数提前量核对
-/
def check_8fa0cd95c18d_35 : Rule := ⟨"人民法院通知鉴定人出庭作证的，", "开庭", "将通知书送达鉴定人，为鉴定人出庭设置鉴定人席，保障鉴定人的执业权利和人身安全", .days, 3, false⟩
theorem rule_8fa0cd95c18d_35 (e : Evidence) :
    review check_8fa0cd95c18d_35 e = .met ↔ fulfilled check_8fa0cd95c18d_35 e :=
  met_iff check_8fa0cd95c18d_35 e
example : tests check_8fa0cd95c18d_35 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
