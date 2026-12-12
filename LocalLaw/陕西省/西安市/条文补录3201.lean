import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第十九条（节选）　职工代表大会议题和议案等主要文件，应当在会议召开七日前以书面形式送达职工代表。
日数提前量核对
-/
def check_fbb1087d55a0_19 : Rule := ⟨"职工代表大会议题和议案等主要文件，", "会议召开", "以书面形式送达职工代表", .days, 7, false⟩
theorem rule_fbb1087d55a0_19 (e : Evidence) :
    review check_fbb1087d55a0_19 e = .met ↔ fulfilled check_fbb1087d55a0_19 e :=
  met_iff check_fbb1087d55a0_19 e
example : tests check_fbb1087d55a0_19 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第十四条（节选）　出租汽车经营权使用期限届满，经营者申请继续经营的，应当在车辆经营权使用期限届满六十日前，向原许可机关提出申请，由原许可机关根据有关规定审核处理。
日数提前量核对
-/
def check_64a2967834fa_14 : Rule := ⟨"出租汽车经营权使用期限届满，经营者申请继续经营的，", "车辆经营权使用期限届满", "向原许可机关提出申请，由原许可机关根据有关规定审核处理", .days, 60, false⟩
theorem rule_64a2967834fa_14 (e : Evidence) :
    review check_64a2967834fa_14 e = .met ↔ fulfilled check_64a2967834fa_14 e :=
  met_iff check_64a2967834fa_14 e
example : tests check_64a2967834fa_14 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第二十一条（节选）　常务委员会决定提请市人民代表大会会议审议的法规案，应当在会议举行的二十日前将法规草案发给市人民代表大会代表，
日数提前量核对
-/
def check_3c64ec771c33_21 : Rule := ⟨"常务委员会决定提请市人民代表大会会议审议的法规案，", "会议举行的", "将法规草案发给市人民代表大会代表", .days, 20, false⟩
theorem rule_3c64ec771c33_21 (e : Evidence) :
    review check_3c64ec771c33_21 e = .met ↔ fulfilled check_3c64ec771c33_21 e :=
  met_iff check_3c64ec771c33_21 e
example : tests check_3c64ec771c33_21 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第三十一条（节选）　提请常务委员会会议审议的法规案，提案人应当在会议举行的三十日前向常务委员会提出。
日数提前量核对
-/
def check_3c64ec771c33_31 : Rule := ⟨"提请常务委员会会议审议的法规案，提案人", "会议举行的", "向常务委员会提出", .days, 30, false⟩
theorem rule_3c64ec771c33_31 (e : Evidence) :
    review check_3c64ec771c33_31 e = .met ↔ fulfilled check_3c64ec771c33_31 e :=
  met_iff check_3c64ec771c33_31 e
example : tests check_3c64ec771c33_31 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
