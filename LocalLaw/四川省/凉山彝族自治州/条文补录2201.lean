import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第十一条（节选）　立法规划和年度立法计划由常务委员会法制工作委员会负责督促落实。
办理管理主体
-/
def check_c870e5fa9ef4_11 : Rule := ⟨"立法规划和年度立法计划", "常务委员会法制工作委员会", .administer, "负责督促落实", false, false⟩
theorem rule_c870e5fa9ef4_11 (e : Evidence) :
    review check_c870e5fa9ef4_11 e = .missing ↔ gap check_c870e5fa9ef4_11 e :=
  gap_iff check_c870e5fa9ef4_11 e
example : tests check_c870e5fa9ef4_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第五十条（节选）　报请批准自治条例和单行条例的书面报告、文本及其说明和有关资料的准备工作，由法制委员会负责办理。
办理管理主体
-/
def check_c870e5fa9ef4_50 : Rule := ⟨"报请批准自治条例和单行条例的书面报告、文本及其说明和有关资料的准备工作，", "法制委员会", .administer, "负责办理", false, false⟩
theorem rule_c870e5fa9ef4_50 (e : Evidence) :
    review check_c870e5fa9ef4_50 e = .missing ↔ gap check_c870e5fa9ef4_50 e :=
  gap_iff check_c870e5fa9ef4_50 e
example : tests check_c870e5fa9ef4_50 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
