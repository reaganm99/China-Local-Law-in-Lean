import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第十六条（节选）　工业固定资产投资项目节能评估由项目建设单位负责组织，
办理管理主体
-/
def check_0939d49d0a2d_16 : Rule := ⟨"工业固定资产投资项目节能评估", "项目建设单位", .administer, "负责组织", false, false⟩
theorem rule_0939d49d0a2d_16 (e : Evidence) :
    review check_0939d49d0a2d_16 e = .missing ↔ gap check_0939d49d0a2d_16 e :=
  gap_iff check_0939d49d0a2d_16 e
example : tests check_0939d49d0a2d_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
