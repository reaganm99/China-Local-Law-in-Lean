import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第十七条（节选）　常务委员会决定提请市人民代表大会审议的法规案，应当在会议举行一个月前将法规草案发给代表，
月数提前量核对
-/
def check_4fb05441b184_17 : Rule := ⟨"常务委员会决定提请市人民代表大会审议的法规案，", "会议举行", "将法规草案发给代表", .months, 1, false⟩
theorem rule_4fb05441b184_17 (e : Evidence) :
    review check_4fb05441b184_17 e = .met ↔ fulfilled check_4fb05441b184_17 e :=
  met_iff check_4fb05441b184_17 e
example : tests check_4fb05441b184_17 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第二十七条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，应当在举行会议的七日前将法规草案及有关资料发给常务委员会组成人员。
日数提前量核对
-/
def check_4fb05441b184_27 : Rule := ⟨"列入常务委员会会议议程的法规案，除特殊情况外，", "举行会议的", "将法规草案及有关资料发给常务委员会组成人员", .days, 7, true⟩
theorem rule_4fb05441b184_27 (e : Evidence) :
    review check_4fb05441b184_27 e = .met ↔ fulfilled check_4fb05441b184_27 e :=
  met_iff check_4fb05441b184_27 e
example : tests check_4fb05441b184_27 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第十二条（节选）　市发改委和财政局应当在市人民代表大会举行的三十日前，将计划和预算草案或五年规划草案的主要内容，提交市人民代表大会财政经济委员会进行初步审查。
日数提前量核对
-/
def check_55f0e797b17b_12 : Rule := ⟨"市发改委和财政局", "市人民代表大会举行的", "将计划和预算草案或五年规划草案的主要内容，提交市人民代表大会财政经济委员会进行初步审查", .days, 30, false⟩
theorem rule_55f0e797b17b_12 (e : Evidence) :
    review check_55f0e797b17b_12 e = .met ↔ fulfilled check_55f0e797b17b_12 e :=
  met_iff check_55f0e797b17b_12 e
example : tests check_55f0e797b17b_12 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
