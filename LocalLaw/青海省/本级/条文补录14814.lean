import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第三条（节选）　本省义务教育由省人民政府统筹规划，
组织实施主体
-/
def check_824ff4829c3a_3 : Rule := ⟨"本省义务教育", "省人民政府", .organize, "统筹规划", false, false⟩
theorem rule_824ff4829c3a_3 (e : Evidence) :
    review check_824ff4829c3a_3 e = .missing ↔ gap check_824ff4829c3a_3 e :=
  gap_iff check_824ff4829c3a_3 e
example : tests check_824ff4829c3a_3 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
