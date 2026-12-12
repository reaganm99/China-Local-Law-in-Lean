import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第五十四条（节选）　常务委员会工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_e974b325f56d_54 : Rule := ⟨"常务委员会工作机构研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_e974b325f56d_54 (e : Evidence) :
    review check_e974b325f56d_54 e = .missing ↔ gap check_e974b325f56d_54 e :=
  gap_iff check_e974b325f56d_54 e
example : tests check_e974b325f56d_54 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
