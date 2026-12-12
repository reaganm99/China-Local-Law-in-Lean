import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第四十六条（节选）　法制委员会根据会议审议意见进行修改，提出审议结果的报告和法规草案表决稿，由主任会议决定提请常务委员会全体会议表决。
决定审批主体
-/
def check_95b01c94bf01_46 : Rule := ⟨"法制委员会根据会议审议意见进行修改，提出审议结果的报告和法规草案表决稿，", "主任会议", .decide, "决定提请常务委员会全体会议表决", false, false⟩
theorem rule_95b01c94bf01_46 (e : Evidence) :
    review check_95b01c94bf01_46 e = .missing ↔ gap check_95b01c94bf01_46 e :=
  gap_iff check_95b01c94bf01_46 e
example : tests check_95b01c94bf01_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第五十条（节选）　公布法规、报送法规备案材料的具体工作由常务委员会法制工作机构负责。
办理管理主体
-/
def check_95b01c94bf01_50 : Rule := ⟨"公布法规、报送法规备案材料的具体工作", "常务委员会法制工作机构", .administer, "负责", false, false⟩
theorem rule_95b01c94bf01_50 (e : Evidence) :
    review check_95b01c94bf01_50 e = .missing ↔ gap check_95b01c94bf01_50 e :=
  gap_iff check_95b01c94bf01_50 e
example : tests check_95b01c94bf01_50 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
