import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第二十七条（节选）　专门学校由教育行政部门管理，
办理管理主体
-/
def check_b7d1c1323c52_27 : Rule := ⟨"专门学校", "教育行政部门", .administer, "管理", false, false⟩
theorem rule_b7d1c1323c52_27 (e : Evidence) :
    review check_b7d1c1323c52_27 e = .missing ↔ gap check_b7d1c1323c52_27 e :=
  gap_iff check_b7d1c1323c52_27 e
example : tests check_b7d1c1323c52_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
