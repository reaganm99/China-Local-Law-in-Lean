import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42
原文节选
第十二条（节选）　主任会议提出的法规案，法规草案由主任会议决定交有关委员会起草。
决定审批主体
-/
def check_888f755b0196_12 : Rule := ⟨"主任会议提出的法规案，法规草案", "主任会议", .decide, "决定交有关委员会起草", false, false⟩
theorem rule_888f755b0196_12 (e : Evidence) :
    review check_888f755b0196_12 e = .missing ↔ gap check_888f755b0196_12 e :=
  gap_iff check_888f755b0196_12 e
example : tests check_888f755b0196_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
