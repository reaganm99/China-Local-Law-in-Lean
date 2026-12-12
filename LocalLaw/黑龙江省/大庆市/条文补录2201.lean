import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第五十条（节选）　市人民代表大会全体会议决定授权常务委员会根据代表的审议意见，对地方性法规案中的重大问题进一步审议的，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_11d725c005da_50 : Rule := ⟨"市人民代表大会全体会议决定授权常务委员会根据代表的审议意见，对地方性法规案中的重大问题进一步审议的，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_11d725c005da_50 (e : Evidence) :
    review check_11d725c005da_50 e = .missing ↔ gap check_11d725c005da_50 e :=
  gap_iff check_11d725c005da_50 e
example : tests check_11d725c005da_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第八十四条（节选）　地方性法规解释草案由常务委员会法制工作机构拟订，
制定编制主体
-/
def check_11d725c005da_84 : Rule := ⟨"地方性法规解释草案", "常务委员会法制工作机构", .prepare, "拟订", false, false⟩
theorem rule_11d725c005da_84 (e : Evidence) :
    review check_11d725c005da_84 e = .missing ↔ gap check_11d725c005da_84 e :=
  gap_iff check_11d725c005da_84 e
example : tests check_11d725c005da_84 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第九十九条（节选）　地方性法规编纂、译审工作由常务委员会法制工作机构负责。
办理管理主体
-/
def check_11d725c005da_99 : Rule := ⟨"地方性法规编纂、译审工作", "常务委员会法制工作机构", .administer, "负责", false, false⟩
theorem rule_11d725c005da_99 (e : Evidence) :
    review check_11d725c005da_99 e = .missing ↔ gap check_11d725c005da_99 e :=
  gap_iff check_11d725c005da_99 e
example : tests check_11d725c005da_99 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
