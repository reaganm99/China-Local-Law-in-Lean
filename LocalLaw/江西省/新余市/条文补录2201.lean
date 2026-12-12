import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文节选
第三条（节选）　本市行政区域内的养犬管理按照重点管理区和一般管理区实行分区管理，具体范围由市、县（区）人民政府确定并向社会公布，
决定审批主体
-/
def check_c14790ea3bc6_3 : Rule := ⟨"本市行政区域内的养犬管理按照重点管理区和一般管理区实行分区管理，具体范围", "市、县（区）人民政府", .decide, "确定并向社会公布", false, false⟩
theorem rule_c14790ea3bc6_3 (e : Evidence) :
    review check_c14790ea3bc6_3 e = .missing ↔ gap check_c14790ea3bc6_3 e :=
  gap_iff check_c14790ea3bc6_3 e
example : tests check_c14790ea3bc6_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文节选
第十一条（节选）　具体办法由市人民政府制定并公布。
制定编制主体
-/
def check_c14790ea3bc6_11 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定并公布", false, false⟩
theorem rule_c14790ea3bc6_11 (e : Evidence) :
    review check_c14790ea3bc6_11 e = .missing ↔ gap check_c14790ea3bc6_11 e :=
  gap_iff check_c14790ea3bc6_11 e
example : tests check_c14790ea3bc6_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
