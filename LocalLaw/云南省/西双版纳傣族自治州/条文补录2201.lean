import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《云南省西双版纳傣族自治州自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018194fe4dc1327d
原文节选
第十六条（节选）　在州、县（市）级自然保护区的实验区内开展参观、旅游活动的，由同级自然保护区管理机构编制方案，
制定编制主体
-/
def check_345e838f8ecd_16 : Rule := ⟨"在州、县（市）级自然保护区的实验区内开展参观、旅游活动的，", "同级自然保护区管理机构", .prepare, "编制方案", false, false⟩
theorem rule_345e838f8ecd_16 (e : Evidence) :
    review check_345e838f8ecd_16 e = .missing ↔ gap check_345e838f8ecd_16 e :=
  gap_iff check_345e838f8ecd_16 e
example : tests check_345e838f8ecd_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
