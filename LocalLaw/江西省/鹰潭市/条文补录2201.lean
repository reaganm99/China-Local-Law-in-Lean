import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《鹰潭市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
原文节选
第十一条（节选）　采取政府购买服务等模式建设的海绵城市设施，由合同约定的单位负责运行维护。
办理管理主体
-/
def check_d0f5bd8db979_11 : Rule := ⟨"采取政府购买服务等模式建设的海绵城市设施，", "合同约定的单位", .administer, "负责运行维护", false, false⟩
theorem rule_d0f5bd8db979_11 (e : Evidence) :
    review check_d0f5bd8db979_11 e = .missing ↔ gap check_d0f5bd8db979_11 e :=
  gap_iff check_d0f5bd8db979_11 e
example : tests check_d0f5bd8db979_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第四十八条（节选）　搁置审议和暂不付表决的法规案，由主任会议决定，
决定审批主体
-/
def check_ac889c8e4b5b_48 : Rule := ⟨"搁置审议和暂不付表决的法规案，", "主任会议", .decide, "决定", false, false⟩
theorem rule_ac889c8e4b5b_48 (e : Evidence) :
    review check_ac889c8e4b5b_48 e = .missing ↔ gap check_ac889c8e4b5b_48 e :=
  gap_iff check_ac889c8e4b5b_48 e
example : tests check_ac889c8e4b5b_48 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
