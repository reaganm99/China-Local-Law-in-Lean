import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第三十五条（节选）　法制委员会根据各方面的意见进行统一审议，提出审议结果的报告和法规草案修改稿，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_a43a4efdddf9_35 : Rule := ⟨"法制委员会根据各方面的意见进行统一审议，提出审议结果的报告和法规草案修改稿，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_a43a4efdddf9_35 (e : Evidence) :
    review check_a43a4efdddf9_35 e = .missing ↔ gap check_a43a4efdddf9_35 e :=
  gap_iff check_a43a4efdddf9_35 e
example : tests check_a43a4efdddf9_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第三十六条（节选）　法制委员会根据分组审议的意见进行统一审议，提出修改情况的报告和法规草案表决稿，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_a43a4efdddf9_36 : Rule := ⟨"法制委员会根据分组审议的意见进行统一审议，提出修改情况的报告和法规草案表决稿，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_a43a4efdddf9_36 (e : Evidence) :
    review check_a43a4efdddf9_36 e = .missing ↔ gap check_a43a4efdddf9_36 e :=
  gap_iff check_a43a4efdddf9_36 e
example : tests check_a43a4efdddf9_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第三十七条（节选）　经三次常务委员会会议审议交付表决的法规案，由法制委员会根据第一次常务委员会分组会议审议意见、有关的专门委员会审议意见以及其他各方面提出的意见进行统一审议，
决定审批主体
-/
def check_a43a4efdddf9_37 : Rule := ⟨"经三次常务委员会会议审议交付表决的法规案，", "法制委员会根据第一次常务委员会分组会议", .decide, "审议意见、有关的专门委员会审议意见以及其他各方面提出的意见进行统一审议", false, false⟩
theorem rule_a43a4efdddf9_37 (e : Evidence) :
    review check_a43a4efdddf9_37 e = .missing ↔ gap check_a43a4efdddf9_37 e :=
  gap_iff check_a43a4efdddf9_37 e
example : tests check_a43a4efdddf9_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第五十八条（节选）　报请批准的地方性法规、自治条例和单行条例，由法制委员会提出审查报告，
制定编制主体
-/
def check_a43a4efdddf9_58 : Rule := ⟨"报请批准的地方性法规、自治条例和单行条例，", "法制委员会", .prepare, "提出审查报告", false, false⟩
theorem rule_a43a4efdddf9_58 (e : Evidence) :
    review check_a43a4efdddf9_58 e = .missing ↔ gap check_a43a4efdddf9_58 e :=
  gap_iff check_a43a4efdddf9_58 e
example : tests check_a43a4efdddf9_58 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第四条（节选）　自治区人民代表大会会议于每年第一季度举行，会议召开的日期由自治区人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_f8fbae7d799a_4 : Rule := ⟨"自治区人民代表大会会议于每年第一季度举行，会议召开的日期", "自治区人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_f8fbae7d799a_4 (e : Evidence) :
    review check_f8fbae7d799a_4 e = .missing ↔ gap check_f8fbae7d799a_4 e :=
  gap_iff check_f8fbae7d799a_4 e
example : tests check_f8fbae7d799a_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第十五条（节选）　会议审议议案和有关报告，一般由代表团全体会议、代表小组会议审议。
决定审批主体
-/
def check_f8fbae7d799a_15 : Rule := ⟨"会议审议议案和有关报告，一般", "代表团全体会议、代表小组会议", .decide, "审议", false, false⟩
theorem rule_f8fbae7d799a_15 (e : Evidence) :
    review check_f8fbae7d799a_15 e = .missing ↔ gap check_f8fbae7d799a_15 e :=
  gap_iff check_f8fbae7d799a_15 e
example : tests check_f8fbae7d799a_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第二十条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由有各代表团团长参加的主席团会议决定。
决定审批主体
-/
def check_f8fbae7d799a_20 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "有各代表团团长参加的主席团会议", .decide, "决定", false, false⟩
theorem rule_f8fbae7d799a_20 (e : Evidence) :
    review check_f8fbae7d799a_20 e = .missing ↔ gap check_f8fbae7d799a_20 e :=
  gap_iff check_f8fbae7d799a_20 e
example : tests check_f8fbae7d799a_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第五十条（节选）　获得自治区民族团结进步创建活动示范区、示范单位称号的，每年年底可获得一次奖励，具体办法由自治区人民政府制定。
制定编制主体
-/
def check_4959a571f2ad_50 : Rule := ⟨"获得自治区民族团结进步创建活动示范区、示范单位称号的，每年年底可获得一次奖励，具体办法", "自治区人民政府", .prepare, "制定", false, false⟩
theorem rule_4959a571f2ad_50 (e : Evidence) :
    review check_4959a571f2ad_50 e = .missing ↔ gap check_4959a571f2ad_50 e :=
  gap_iff check_4959a571f2ad_50 e
example : tests check_4959a571f2ad_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
