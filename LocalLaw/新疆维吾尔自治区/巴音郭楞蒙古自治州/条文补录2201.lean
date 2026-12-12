import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第三十五条（节选）　法制委员会根据各方面的意见进行统一审议，提出审议结果的报告和法规草案修改稿，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_995ca5643240_35 : Rule := ⟨"法制委员会根据各方面的意见进行统一审议，提出审议结果的报告和法规草案修改稿，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_995ca5643240_35 (e : Evidence) :
    review check_995ca5643240_35 e = .missing ↔ gap check_995ca5643240_35 e :=
  gap_iff check_995ca5643240_35 e
example : tests check_995ca5643240_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第三十六条（节选）　法制委员会根据分组审议的意见进行统一审议，提出修改情况的报告和法规草案表决稿，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_995ca5643240_36 : Rule := ⟨"法制委员会根据分组审议的意见进行统一审议，提出修改情况的报告和法规草案表决稿，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_995ca5643240_36 (e : Evidence) :
    review check_995ca5643240_36 e = .missing ↔ gap check_995ca5643240_36 e :=
  gap_iff check_995ca5643240_36 e
example : tests check_995ca5643240_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第三十七条（节选）　经三次常务委员会会议审议交付表决的法规案，由法制委员会根据第一次常务委员会分组会议审议意见、有关的专门委员会审议意见以及其他各方面提出的意见进行统一审议，
决定审批主体
-/
def check_995ca5643240_37 : Rule := ⟨"经三次常务委员会会议审议交付表决的法规案，", "法制委员会根据第一次常务委员会分组会议", .decide, "审议意见、有关的专门委员会审议意见以及其他各方面提出的意见进行统一审议", false, false⟩
theorem rule_995ca5643240_37 (e : Evidence) :
    review check_995ca5643240_37 e = .missing ↔ gap check_995ca5643240_37 e :=
  gap_iff check_995ca5643240_37 e
example : tests check_995ca5643240_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第五十七条（节选）　常务委员会工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_995ca5643240_57 : Rule := ⟨"常务委员会工作机构研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_995ca5643240_57 (e : Evidence) :
    review check_995ca5643240_57 e = .missing ↔ gap check_995ca5643240_57 e :=
  gap_iff check_995ca5643240_57 e
example : tests check_995ca5643240_57 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第十五条（节选）　会议审议议案和有关报告，一般由代表团全体会议、代表小组会议审议。
决定审批主体
-/
def check_ff1f610a09ca_15 : Rule := ⟨"会议审议议案和有关报告，一般", "代表团全体会议、代表小组会议", .decide, "审议", false, false⟩
theorem rule_ff1f610a09ca_15 (e : Evidence) :
    review check_ff1f610a09ca_15 e = .missing ↔ gap check_ff1f610a09ca_15 e :=
  gap_iff check_ff1f610a09ca_15 e
example : tests check_ff1f610a09ca_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第二十条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由有各代表团团长参加的主席团会议决定。
决定审批主体
-/
def check_ff1f610a09ca_20 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "有各代表团团长参加的主席团会议", .decide, "决定", false, false⟩
theorem rule_ff1f610a09ca_20 (e : Evidence) :
    review check_ff1f610a09ca_20 e = .missing ↔ gap check_ff1f610a09ca_20 e :=
  gap_iff check_ff1f610a09ca_20 e
example : tests check_ff1f610a09ca_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f221a975f0246
原文节选
第五条（节选）　自治州人民政府林业行政主管部门负责保护区管理工作，具体管理工作由保护区管理机构负责。
办理管理主体
-/
def check_587681fe5ce2_5 : Rule := ⟨"自治州人民政府林业行政主管部门负责保护区管理工作，具体管理工作", "保护区管理机构", .administer, "负责", false, false⟩
theorem rule_587681fe5ce2_5 (e : Evidence) :
    review check_587681fe5ce2_5 e = .missing ↔ gap check_587681fe5ce2_5 e :=
  gap_iff check_587681fe5ce2_5 e
example : tests check_587681fe5ce2_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
