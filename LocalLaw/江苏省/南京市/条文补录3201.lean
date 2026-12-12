import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第五条（节选）　市人民政府计划部门、财政部门应当在市人民代表大会会议举行的一个月前，向财经委员会提交计划草案和预算草案的主要内容及其有关材料，由财经委员会进行初步审查。
月数提前量核对
-/
def check_553514854e2c_5 : Rule := ⟨"市人民政府计划部门、财政部门", "市人民代表大会会议举行的", "向财经委员会提交计划草案和预算草案的主要内容及其有关材料，由财经委员会进行初步审查", .months, 1, false⟩
theorem rule_553514854e2c_5 (e : Evidence) :
    review check_553514854e2c_5 e = .met ↔ fulfilled check_553514854e2c_5 e :=
  met_iff check_553514854e2c_5 e
example : tests check_553514854e2c_5 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第二十七条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的七日前将法规草案及其说明、必要的参阅资料发给代表，
日数提前量核对
-/
def check_6e31a4b6b7a9_27 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，", "会议举行的", "将法规草案及其说明、必要的参阅资料发给代表", .days, 7, false⟩
theorem rule_6e31a4b6b7a9_27 (e : Evidence) :
    review check_6e31a4b6b7a9_27 e = .met ↔ fulfilled check_6e31a4b6b7a9_27 e :=
  met_iff check_6e31a4b6b7a9_27 e
example : tests check_6e31a4b6b7a9_27 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第四十条（节选）　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的七日前将法规草案及其说明、必要的参阅资料发给常务委员会组成人员。
日数提前量核对
-/
def check_6e31a4b6b7a9_40 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，除特殊情况外，", "会议举行的", "将法规草案及其说明、必要的参阅资料发给常务委员会组成人员", .days, 7, true⟩
theorem rule_6e31a4b6b7a9_40 (e : Evidence) :
    review check_6e31a4b6b7a9_40 e = .met ↔ fulfilled check_6e31a4b6b7a9_40 e :=
  met_iff check_6e31a4b6b7a9_40 e
example : tests check_6e31a4b6b7a9_40 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
