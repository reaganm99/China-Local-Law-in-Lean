import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第三十二条（节选）　列入代表大会会议议程的法规草案经过各代表团审议，由法制委员会负责收集、整理、汇总审议意见。
办理管理主体
-/
def check_820c4fada633_32 : Rule := ⟨"列入代表大会会议议程的法规草案经过各代表团审议，", "法制委员会", .administer, "负责收集、整理、汇总审议意见", false, false⟩
theorem rule_820c4fada633_32 (e : Evidence) :
    review check_820c4fada633_32 e = .missing ↔ gap check_820c4fada633_32 e :=
  gap_iff check_820c4fada633_32 e
example : tests check_820c4fada633_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
