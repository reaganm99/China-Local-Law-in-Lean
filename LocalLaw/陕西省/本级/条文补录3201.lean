import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第二十六条（节选）　经协商一致形成的工资专项集体合同草案，应当在职工大会或者职工代表大会召开的五个工作日前向全体职工公示。
工作日提前量核对
-/
def check_99a20e2e8c05_26 : Rule := ⟨"经协商一致形成的工资专项集体合同草案，", "职工大会或者职工代表大会召开的", "向全体职工公示", .business, 5, false⟩
theorem rule_99a20e2e8c05_26 (e : Evidence) :
    review check_99a20e2e8c05_26 e = .met ↔ fulfilled check_99a20e2e8c05_26 e :=
  met_iff check_99a20e2e8c05_26 e
example : tests check_99a20e2e8c05_26 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第十四条（节选）　常务委员会决定提请省人民代表大会会议审议的法规案，应当在会议举行的三十日前将法规草案发给代表，并适时组织代表研读讨论，征求代表的意见建议。
日数提前量核对
-/
def check_83bf6fcfef56_14 : Rule := ⟨"常务委员会决定提请省人民代表大会会议审议的法规案，", "会议举行的", "将法规草案发给代表，并适时组织代表研读讨论，征求代表的意见建议", .days, 30, false⟩
theorem rule_83bf6fcfef56_14 (e : Evidence) :
    review check_83bf6fcfef56_14 e = .met ↔ fulfilled check_83bf6fcfef56_14 e :=
  met_iff check_83bf6fcfef56_14 e
example : tests check_83bf6fcfef56_14 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第二十五条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案发给常务委员会组成人员。
日数提前量核对
-/
def check_83bf6fcfef56_25 : Rule := ⟨"列入常务委员会会议议程的法规案，除特殊情况外，", "会议举行的", "将法规草案发给常务委员会组成人员", .days, 7, true⟩
theorem rule_83bf6fcfef56_25 (e : Evidence) :
    review check_83bf6fcfef56_25 e = .met ↔ fulfilled check_83bf6fcfef56_25 e :=
  met_iff check_83bf6fcfef56_25 e
example : tests check_83bf6fcfef56_25 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第二十一条（节选）　〔公布选举时间地点〕村民选举委员会应当在选举日的五日前向选民公布投票选举的具体时间、地点等事项。
日数提前量核对
-/
def check_9aa1d2537adf_21 : Rule := ⟨"〔公布选举时间地点〕村民选举委员会", "选举日的", "向选民公布投票选举的具体时间、地点等事项", .days, 5, false⟩
theorem rule_9aa1d2537adf_21 (e : Evidence) :
    review check_9aa1d2537adf_21 e = .met ↔ fulfilled check_9aa1d2537adf_21 e :=
  met_iff check_9aa1d2537adf_21 e
example : tests check_9aa1d2537adf_21 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
