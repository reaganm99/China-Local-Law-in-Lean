import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第三十八条（节选）　列入市人民代表大会常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案及其说明、相关依据、参阅资料发送市人民代表大会常务委员会组成人员。
日数提前量核对
-/
def check_6e1533977beb_38 : Rule := ⟨"列入市人民代表大会常务委员会会议议程的法规案，除特殊情况外，", "会议举行的", "将法规草案及其说明、相关依据、参阅资料发送市人民代表大会常务委员会组成人员", .days, 7, true⟩
theorem rule_6e1533977beb_38 (e : Evidence) :
    review check_6e1533977beb_38 e = .met ↔ fulfilled check_6e1533977beb_38 e :=
  met_iff check_6e1533977beb_38 e
example : tests check_6e1533977beb_38 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第二十四条（节选）　预留期内，探矿权人应当在勘查许可证有效期届满的三十日前，申请保留探矿权。
日数提前量核对
-/
def check_6a8481b08d26_24 : Rule := ⟨"预留期内，探矿权人", "勘查许可证有效期届满的", "申请保留探矿权", .days, 30, false⟩
theorem rule_6a8481b08d26_24 (e : Evidence) :
    review check_6a8481b08d26_24 e = .met ↔ fulfilled check_6a8481b08d26_24 e :=
  met_iff check_6a8481b08d26_24 e
example : tests check_6a8481b08d26_24 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第十七条（节选）　市、区县（自治县）政府应当在本级人民代表大会会议举行七日前，将预算草案正式文本送达本级人大常委会。
日数提前量核对
-/
def check_cba3fcc5f6a4_17 : Rule := ⟨"市、区县（自治县）政府", "本级人民代表大会会议举行", "将预算草案正式文本送达本级人大常委会", .days, 7, false⟩
theorem rule_cba3fcc5f6a4_17 (e : Evidence) :
    review check_cba3fcc5f6a4_17 e = .met ↔ fulfilled check_cba3fcc5f6a4_17 e :=
  met_iff check_cba3fcc5f6a4_17 e
example : tests check_cba3fcc5f6a4_17 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
