import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第三十一条（节选）　法制委员会根据各方面的意见进行统一审议，提出审议结果的报告和法规草案表决稿，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_1d541eeecafa_31 : Rule := ⟨"法制委员会根据各方面的意见进行统一审议，提出审议结果的报告和法规草案表决稿，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_1d541eeecafa_31 (e : Evidence) :
    review check_1d541eeecafa_31 e = .missing ↔ gap check_1d541eeecafa_31 e :=
  gap_iff check_1d541eeecafa_31 e
example : tests check_1d541eeecafa_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第三十二条（节选）　法制委员会根据分组审议的意见进行统一审议，提出审议结果的报告和法规草案表决稿，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_1d541eeecafa_32 : Rule := ⟨"法制委员会根据分组审议的意见进行统一审议，提出审议结果的报告和法规草案表决稿，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_1d541eeecafa_32 (e : Evidence) :
    review check_1d541eeecafa_32 e = .missing ↔ gap check_1d541eeecafa_32 e :=
  gap_iff check_1d541eeecafa_32 e
example : tests check_1d541eeecafa_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第三十三条（节选）　法制委员会根据分组审议的意见进行统一审议，提出审议结果的报告和法规草案表决稿，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_1d541eeecafa_33 : Rule := ⟨"法制委员会根据分组审议的意见进行统一审议，提出审议结果的报告和法规草案表决稿，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_1d541eeecafa_33 (e : Evidence) :
    review check_1d541eeecafa_33 e = .missing ↔ gap check_1d541eeecafa_33 e :=
  gap_iff check_1d541eeecafa_33 e
example : tests check_1d541eeecafa_33 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
