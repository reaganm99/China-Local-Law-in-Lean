import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第五十九条（节选）　地方性法规草案经市人民代表大会及其常务委员会通过后，由市人民代表大会常务委员会报省人民代表大会常务委员会批准。
决定审批主体
-/
def check_b49fe23c210b_59 : Rule := ⟨"地方性法规草案经市人民代表大会及其常务委员会通过后，", "市人民代表大会常务委员会报省人民代表大会常务委员会", .decide, "批准", false, false⟩
theorem rule_b49fe23c210b_59 (e : Evidence) :
    review check_b49fe23c210b_59 e = .missing ↔ gap check_b49fe23c210b_59 e :=
  gap_iff check_b49fe23c210b_59 e
example : tests check_b49fe23c210b_59 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第七十七条（节选）　常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_b49fe23c210b_77 : Rule := ⟨"常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_b49fe23c210b_77 (e : Evidence) :
    review check_b49fe23c210b_77 e = .missing ↔ gap check_b49fe23c210b_77 e :=
  gap_iff check_b49fe23c210b_77 e
example : tests check_b49fe23c210b_77 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第十条（节选）　县（市）人民政府所在地镇的总体规划，由县（市）人民政府组织编制，
组织实施主体
-/
def check_e661935c6fa3_10 : Rule := ⟨"县（市）人民政府所在地镇的总体规划，", "县（市）人民政府", .organize, "组织编制", false, false⟩
theorem rule_e661935c6fa3_10 (e : Evidence) :
    review check_e661935c6fa3_10 e = .missing ↔ gap check_e661935c6fa3_10 e :=
  gap_iff check_e661935c6fa3_10 e
example : tests check_e661935c6fa3_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
