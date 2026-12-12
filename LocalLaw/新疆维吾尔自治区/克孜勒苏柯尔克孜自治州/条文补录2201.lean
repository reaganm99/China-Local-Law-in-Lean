import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第二十九条（节选）　法制委员会根据各方面的意见进行统一审议，提出审议结果的报告和法规草案修改稿，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_f8464127ec6a_29 : Rule := ⟨"法制委员会根据各方面的意见进行统一审议，提出审议结果的报告和法规草案修改稿，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_f8464127ec6a_29 (e : Evidence) :
    review check_f8464127ec6a_29 e = .missing ↔ gap check_f8464127ec6a_29 e :=
  gap_iff check_f8464127ec6a_29 e
example : tests check_f8464127ec6a_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第三十条（节选）　法制委员会根据分组审议的意见进行统一审议，提出修改情况的报告和法规草案表决稿，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_f8464127ec6a_30 : Rule := ⟨"法制委员会根据分组审议的意见进行统一审议，提出修改情况的报告和法规草案表决稿，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_f8464127ec6a_30 (e : Evidence) :
    review check_f8464127ec6a_30 e = .missing ↔ gap check_f8464127ec6a_30 e :=
  gap_iff check_f8464127ec6a_30 e
example : tests check_f8464127ec6a_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第三十一条（节选）　经三次常务委员会会议审议交付表决的法规案，由法制委员会根据第一次常务委员会分组会议审议意见、有关的专门委员会审议意见以及其他各方面提出的意见进行统一审议，
决定审批主体
-/
def check_f8464127ec6a_31 : Rule := ⟨"经三次常务委员会会议审议交付表决的法规案，", "法制委员会根据第一次常务委员会分组会议", .decide, "审议意见、有关的专门委员会审议意见以及其他各方面提出的意见进行统一审议", false, false⟩
theorem rule_f8464127ec6a_31 (e : Evidence) :
    review check_f8464127ec6a_31 e = .missing ↔ gap check_f8464127ec6a_31 e :=
  gap_iff check_f8464127ec6a_31 e
example : tests check_f8464127ec6a_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第四条（节选）　自治州人民代表大会会议一般于每年第一季度举行，会议召开日期由自治州人民代表大会常务委员会决定并公布。
决定审批主体
-/
def check_073362df1073_4 : Rule := ⟨"自治州人民代表大会会议一般于每年第一季度举行，会议召开日期", "自治州人民代表大会常务委员会", .decide, "决定并公布", false, false⟩
theorem rule_073362df1073_4 (e : Evidence) :
    review check_073362df1073_4 e = .missing ↔ gap check_073362df1073_4 e :=
  gap_iff check_073362df1073_4 e
example : tests check_073362df1073_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第十六条（节选）　会议审议议案和有关报告，一般由代表团全体会议、代表小组会议审议。
决定审批主体
-/
def check_073362df1073_16 : Rule := ⟨"会议审议议案和有关报告，一般", "代表团全体会议、代表小组会议", .decide, "审议", false, false⟩
theorem rule_073362df1073_16 (e : Evidence) :
    review check_073362df1073_16 e = .missing ↔ gap check_073362df1073_16 e :=
  gap_iff check_073362df1073_16 e
example : tests check_073362df1073_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第二十一条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由有各代表团团长参加的主席团会议决定。
决定审批主体
-/
def check_073362df1073_21 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "有各代表团团长参加的主席团会议", .decide, "决定", false, false⟩
theorem rule_073362df1073_21 (e : Evidence) :
    review check_073362df1073_21 e = .missing ↔ gap check_073362df1073_21 e :=
  gap_iff check_073362df1073_21 e
example : tests check_073362df1073_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
