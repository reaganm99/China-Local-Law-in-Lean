import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第二十四条（节选）　常务委员会提请省人民代表大会审议的地方性法规案，应当在会议举行的1个月前将地方性法规草案发送代表，
月数提前量核对
-/
def check_97c3cc85b930_24 : Rule := ⟨"常务委员会提请省人民代表大会审议的地方性法规案，", "会议举行的", "将地方性法规草案发送代表", .months, 1, false⟩
theorem rule_97c3cc85b930_24 (e : Evidence) :
    review check_97c3cc85b930_24 e = .met ↔ fulfilled check_97c3cc85b930_24 e :=
  met_iff check_97c3cc85b930_24 e
example : tests check_97c3cc85b930_24 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第八条（节选）　省人民政府编制的总体规划草案，应当在省人民代表大会举行会议的60日前，报送省人大常委会。
日数提前量核对
-/
def check_45e8c844b237_8 : Rule := ⟨"省人民政府编制的总体规划草案，", "省人民代表大会举行会议的", "报送省人大常委会", .days, 60, false⟩
theorem rule_45e8c844b237_8 (e : Evidence) :
    review check_45e8c844b237_8 e = .met ↔ fulfilled check_45e8c844b237_8 e :=
  met_iff check_45e8c844b237_8 e
example : tests check_45e8c844b237_8 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第十条（节选）　常务委员会举行会议，常务委员会办公厅应当在会议召开的7日前，将开会日期、地点和建议会议讨论的主要事项，通知常务委员会组成人员和列席会议的人员，及时将拟提请审议、审查的主要文件送常务委员会组成人员。
日数提前量核对
-/
def check_3160e2171dd0_10 : Rule := ⟨"常务委员会举行会议，常务委员会办公厅", "会议召开的", "将开会日期、地点和建议会议讨论的主要事项，通知常务委员会组成人员和列席会议的人员，及时将拟提请审议、审查的主要文件送常务委员会组成人员", .days, 7, false⟩
theorem rule_3160e2171dd0_10 (e : Evidence) :
    review check_3160e2171dd0_10 e = .met ↔ fulfilled check_3160e2171dd0_10 e :=
  met_iff check_3160e2171dd0_10 e
example : tests check_3160e2171dd0_10 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
