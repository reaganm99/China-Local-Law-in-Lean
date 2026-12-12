import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第十二条（节选）　自治州人民代表大会常务委员会(以下简称常务委员会)通过建立立法项目库、编制五年立法规划、拟订年度立法计划等形式，统筹安排立法工作，具体工作由常务委员会法制工作委员会负责。
办理管理主体
-/
def check_e170ceb835b4_12 : Rule := ⟨"自治州人民代表大会常务委员会(以下简称常务委员会)通过建立立法项目库、编制五年立法规划、拟订年度立法计划等形式，统筹安排立法工作，具体工作", "常务委员会法制工作委员会", .administer, "负责", false, false⟩
theorem rule_e170ceb835b4_12 (e : Evidence) :
    review check_e170ceb835b4_12 e = .missing ↔ gap check_e170ceb835b4_12 e :=
  gap_iff check_e170ceb835b4_12 e
example : tests check_e170ceb835b4_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
