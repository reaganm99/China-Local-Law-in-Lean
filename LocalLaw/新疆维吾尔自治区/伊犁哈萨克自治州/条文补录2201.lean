import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第二十七条（节选）　法制委员会根据各方面的意见进行统一审议，提出审议结果的报告和法规草案修改稿，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_de809fdb6188_27 : Rule := ⟨"法制委员会根据各方面的意见进行统一审议，提出审议结果的报告和法规草案修改稿，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_de809fdb6188_27 (e : Evidence) :
    review check_de809fdb6188_27 e = .missing ↔ gap check_de809fdb6188_27 e :=
  gap_iff check_de809fdb6188_27 e
example : tests check_de809fdb6188_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第二十八条（节选）　法制委员会根据分组审议的意见进行统一审议，提出修改情况的报告和法规草案表决稿，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_de809fdb6188_28 : Rule := ⟨"法制委员会根据分组审议的意见进行统一审议，提出修改情况的报告和法规草案表决稿，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_de809fdb6188_28 (e : Evidence) :
    review check_de809fdb6188_28 e = .missing ↔ gap check_de809fdb6188_28 e :=
  gap_iff check_de809fdb6188_28 e
example : tests check_de809fdb6188_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第二十九条（节选）　法制委员会根据分组审议的意见进行统一审议，提出修改情况的报告和法规草案表决稿，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_de809fdb6188_29 : Rule := ⟨"法制委员会根据分组审议的意见进行统一审议，提出修改情况的报告和法规草案表决稿，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_de809fdb6188_29 (e : Evidence) :
    review check_de809fdb6188_29 e = .missing ↔ gap check_de809fdb6188_29 e :=
  gap_iff check_de809fdb6188_29 e
example : tests check_de809fdb6188_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第四条（节选）　自治州人民代表大会会议每年至少举行一次，一般于第一季度举行，会议召开的日期由自治州人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_e565cc57b887_4 : Rule := ⟨"自治州人民代表大会会议每年至少举行一次，一般于第一季度举行，会议召开的日期", "自治州人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_e565cc57b887_4 (e : Evidence) :
    review check_e565cc57b887_4 e = .missing ↔ gap check_e565cc57b887_4 e :=
  gap_iff check_e565cc57b887_4 e
example : tests check_e565cc57b887_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第十五条（节选）　会议审议议案和有关报告，一般由代表团全体会议、代表小组会议审议。
决定审批主体
-/
def check_e565cc57b887_15 : Rule := ⟨"会议审议议案和有关报告，一般", "代表团全体会议、代表小组会议", .decide, "审议", false, false⟩
theorem rule_e565cc57b887_15 (e : Evidence) :
    review check_e565cc57b887_15 e = .missing ↔ gap check_e565cc57b887_15 e :=
  gap_iff check_e565cc57b887_15 e
example : tests check_e565cc57b887_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第二十一条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由有各代表团团长参加的主席团会议决定。
决定审批主体
-/
def check_e565cc57b887_21 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "有各代表团团长参加的主席团会议", .decide, "决定", false, false⟩
theorem rule_e565cc57b887_21 (e : Evidence) :
    review check_e565cc57b887_21 e = .missing ↔ gap check_e565cc57b887_21 e :=
  gap_iff check_e565cc57b887_21 e
example : tests check_e565cc57b887_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第三十三条（节选）　自治州人民代表大会代表议案的处理，代表建议、批评和意见的办理工作办法，由自治州人民代表大会常务委员会另行规定。
制定编制主体
-/
def check_e565cc57b887_33 : Rule := ⟨"自治州人民代表大会代表议案的处理，代表建议、批评和意见的办理工作办法，", "自治州人民代表大会常务委员会", .prepare, "规定", false, true⟩
theorem rule_e565cc57b887_33 (e : Evidence) :
    review check_e565cc57b887_33 e = .missing ↔ gap check_e565cc57b887_33 e :=
  gap_iff check_e565cc57b887_33 e
example : tests check_e565cc57b887_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第四十二条（节选）　自治州人民代表大会会议补选时，补选程序和方式由大会全体会议决定。
决定审批主体
-/
def check_e565cc57b887_42 : Rule := ⟨"自治州人民代表大会会议补选时，补选程序和方式", "大会全体会议", .decide, "决定", false, false⟩
theorem rule_e565cc57b887_42 (e : Evidence) :
    review check_e565cc57b887_42 e = .missing ↔ gap check_e565cc57b887_42 e :=
  gap_iff check_e565cc57b887_42 e
example : tests check_e565cc57b887_42 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
