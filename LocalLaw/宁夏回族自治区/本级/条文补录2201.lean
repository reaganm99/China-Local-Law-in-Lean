import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第四条（节选）　会议召开的日期由自治区人民代表大会常务委员会决定，
决定审批主体
-/
def check_86c365e18969_4 : Rule := ⟨"会议召开的日期", "自治区人民代表大会常务委员会", .decide, "决定", false, false⟩
theorem rule_86c365e18969_4 (e : Evidence) :
    review check_86c365e18969_4 e = .missing ↔ gap check_86c365e18969_4 e :=
  gap_iff check_86c365e18969_4 e
example : tests check_86c365e18969_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第二十条（节选）　举行秘密会议，经主席团征求各代表团意见后，由主席团会议决定。
决定审批主体
-/
def check_86c365e18969_20 : Rule := ⟨"举行秘密会议，经主席团征求各代表团意见后，", "主席团会议", .decide, "决定", false, false⟩
theorem rule_86c365e18969_20 (e : Evidence) :
    review check_86c365e18969_20 e = .missing ↔ gap check_86c365e18969_20 e :=
  gap_iff check_86c365e18969_20 e
example : tests check_86c365e18969_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第二十一条（节选）　自治区人民代表大会会议期间会议议程的变动，由大会全体会议决定。
决定审批主体
-/
def check_86c365e18969_21 : Rule := ⟨"自治区人民代表大会会议期间会议议程的变动，", "大会全体会议", .decide, "决定", false, false⟩
theorem rule_86c365e18969_21 (e : Evidence) :
    review check_86c365e18969_21 e = .missing ↔ gap check_86c365e18969_21 e :=
  gap_iff check_86c365e18969_21 e
example : tests check_86c365e18969_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第六十九条（节选）　大会闭会期间，由自治区人民代表大会常务委员会负责解释。
办理管理主体
-/
def check_86c365e18969_69 : Rule := ⟨"大会闭会期间，", "自治区人民代表大会常务委员会", .administer, "负责解释", false, false⟩
theorem rule_86c365e18969_69 (e : Evidence) :
    review check_86c365e18969_69 e = .missing ↔ gap check_86c365e18969_69 e :=
  gap_iff check_86c365e18969_69 e
example : tests check_86c365e18969_69 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
