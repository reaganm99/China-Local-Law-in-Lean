import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第十一条（节选）　首次业主大会会议筹备经费由建设单位承担。
办理管理主体
-/
def check_098003c0081d_11 : Rule := ⟨"首次业主大会会议筹备经费", "建设单位", .administer, "承担", false, false⟩
theorem rule_098003c0081d_11 (e : Evidence) :
    review check_098003c0081d_11 e = .missing ↔ gap check_098003c0081d_11 e :=
  gap_iff check_098003c0081d_11 e
example : tests check_098003c0081d_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
