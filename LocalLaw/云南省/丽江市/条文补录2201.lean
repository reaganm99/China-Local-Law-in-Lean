import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第二条（节选）　本市城市生活垃圾分类管理的具体区域由市、县（区）人民政府确定，
决定审批主体
-/
def check_8aaffd0a314c_2 : Rule := ⟨"本市城市生活垃圾分类管理的具体区域", "市、县（区）人民政府", .decide, "确定", false, false⟩
theorem rule_8aaffd0a314c_2 (e : Evidence) :
    review check_8aaffd0a314c_2 e = .missing ↔ gap check_8aaffd0a314c_2 e :=
  gap_iff check_8aaffd0a314c_2 e
example : tests check_8aaffd0a314c_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
