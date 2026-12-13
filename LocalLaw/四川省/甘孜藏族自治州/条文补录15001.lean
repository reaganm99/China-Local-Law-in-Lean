import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第十三条（节选）　乡（镇）森林草原防火基础设施由自治州、县（市）人民政府统筹规划和建设。
组织实施主体
-/
def check_e735523eaed2_13 : Rule := ⟨"乡（镇）森林草原防火基础设施", "自治州、县（市）人民政府", .organize, "统筹规划和建设", false, false⟩
theorem rule_e735523eaed2_13 (e : Evidence) :
    review check_e735523eaed2_13 e = .missing ↔ gap check_e735523eaed2_13 e :=
  gap_iff check_e735523eaed2_13 e
example : tests check_e735523eaed2_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
