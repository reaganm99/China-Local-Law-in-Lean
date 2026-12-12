import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第十四条（节选）　生态安葬的管理实施办法由市、县（市、区）人民政府制定。
制定编制主体
-/
def check_2015f1aeed8e_14 : Rule := ⟨"生态安葬的管理实施办法", "市、县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_2015f1aeed8e_14 (e : Evidence) :
    review check_2015f1aeed8e_14 e = .missing ↔ gap check_2015f1aeed8e_14 e :=
  gap_iff check_2015f1aeed8e_14 e
example : tests check_2015f1aeed8e_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
