import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第十一条（节选）　人大常委会办公厅（室）应当在人大常委会举行会议的七日前，将专项工作报告发给人大常委会组成人员。
日数提前量核对
-/
def check_cbb8d993db2b_11 : Rule := ⟨"人大常委会办公厅（室）", "人大常委会举行会议的", "将专项工作报告发给人大常委会组成人员", .days, 7, false⟩
theorem rule_cbb8d993db2b_11 (e : Evidence) :
    review check_cbb8d993db2b_11 e = .met ↔ fulfilled check_cbb8d993db2b_11 e :=
  met_iff check_cbb8d993db2b_11 e
example : tests check_cbb8d993db2b_11 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第十三条（节选）　常务委员会决定提请市人民代表大会审议的地方性法规案，应当在会议举行的一个月前将地方性法规草案发给代表，
月数提前量核对
-/
def check_2f5eb3d9452c_13 : Rule := ⟨"常务委员会决定提请市人民代表大会审议的地方性法规案，", "会议举行的", "将地方性法规草案发给代表", .months, 1, false⟩
theorem rule_2f5eb3d9452c_13 (e : Evidence) :
    review check_2f5eb3d9452c_13 e = .met ↔ fulfilled check_2f5eb3d9452c_13 e :=
  met_iff check_2f5eb3d9452c_13 e
example : tests check_2f5eb3d9452c_13 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第二十四条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将地方性法规案发给常务委员会组成人员。
日数提前量核对
-/
def check_2f5eb3d9452c_24 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，", "会议举行的", "将地方性法规案发给常务委员会组成人员", .days, 7, true⟩
theorem rule_2f5eb3d9452c_24 (e : Evidence) :
    review check_2f5eb3d9452c_24 e = .met ↔ fulfilled check_2f5eb3d9452c_24 e :=
  met_iff check_2f5eb3d9452c_24 e
example : tests check_2f5eb3d9452c_24 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第二十四条（节选）　排水许可证有效期满需要继续排放污水的，排水户应当在有效期届满三十日前，向城镇排水主管部门提出申请。
日数提前量核对
-/
def check_4973dc53ebc4_24 : Rule := ⟨"排水许可证有效期满需要继续排放污水的，排水户", "有效期届满", "向城镇排水主管部门提出申请", .days, 30, false⟩
theorem rule_4973dc53ebc4_24 (e : Evidence) :
    review check_4973dc53ebc4_24 e = .met ↔ fulfilled check_4973dc53ebc4_24 e :=
  met_iff check_4973dc53ebc4_24 e
example : tests check_4973dc53ebc4_24 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
