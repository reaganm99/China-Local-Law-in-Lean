import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第二十五条（节选）　具体办法由市、县（市）人民政府另行制定。
制定编制主体
-/
def check_baf467034e26_25 : Rule := ⟨"具体办法", "市、县（市）人民政府", .prepare, "制定", false, true⟩
theorem rule_baf467034e26_25 (e : Evidence) :
    review check_baf467034e26_25 e = .missing ↔ gap check_baf467034e26_25 e :=
  gap_iff check_baf467034e26_25 e
example : tests check_baf467034e26_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第二十五条（节选）　管理责任不明确的城市绿地，由城市绿化行政主管部门提出意见，
制定编制主体
-/
def check_b2c5ca888163_25 : Rule := ⟨"管理责任不明确的城市绿地，", "城市绿化行政主管部门", .prepare, "提出意见", false, false⟩
theorem rule_b2c5ca888163_25 (e : Evidence) :
    review check_b2c5ca888163_25 e = .missing ↔ gap check_b2c5ca888163_25 e :=
  gap_iff check_b2c5ca888163_25 e
example : tests check_b2c5ca888163_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第三十条（节选）　承担修剪费用的办法，由市人民政府规定。
制定编制主体
-/
def check_b2c5ca888163_30 : Rule := ⟨"承担修剪费用的办法，", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_b2c5ca888163_30 (e : Evidence) :
    review check_b2c5ca888163_30 e = .missing ↔ gap check_b2c5ca888163_30 e :=
  gap_iff check_b2c5ca888163_30 e
example : tests check_b2c5ca888163_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
