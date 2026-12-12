import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文节选
第十二条（节选）　具体办法由市、县（市、区）人民政府制定。
制定编制主体
-/
def check_fa5b38d0eb39_12 : Rule := ⟨"具体办法", "市、县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_fa5b38d0eb39_12 (e : Evidence) :
    review check_fa5b38d0eb39_12 e = .missing ↔ gap check_fa5b38d0eb39_12 e :=
  gap_iff check_fa5b38d0eb39_12 e
example : tests check_fa5b38d0eb39_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《嘉兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
原文节选
第二十条（节选）　行政处罚工作由有关主管部门依法实施。
组织实施主体
-/
def check_0731239c3c7e_20 : Rule := ⟨"行政处罚工作", "有关主管部门", .organize, "实施", true, false⟩
theorem rule_0731239c3c7e_20 (e : Evidence) :
    review check_0731239c3c7e_20 e = .missing ↔ gap check_0731239c3c7e_20 e :=
  gap_iff check_0731239c3c7e_20 e
example : tests check_0731239c3c7e_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文节选
第二十四条（节选）　社会服务的具体办法，由市人民政府制定。
制定编制主体
-/
def check_93a09c89a283_24 : Rule := ⟨"社会服务的具体办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_93a09c89a283_24 (e : Evidence) :
    review check_93a09c89a283_24 e = .missing ↔ gap check_93a09c89a283_24 e :=
  gap_iff check_93a09c89a283_24 e
example : tests check_93a09c89a283_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
