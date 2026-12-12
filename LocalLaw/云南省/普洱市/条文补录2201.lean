import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第五十一条（节选）　地方性法规由常务委员会负责解释。
办理管理主体
-/
def check_d7c735d0cee7_51 : Rule := ⟨"地方性法规", "常务委员会", .administer, "负责解释", false, false⟩
theorem rule_d7c735d0cee7_51 (e : Evidence) :
    review check_d7c735d0cee7_51 e = .missing ↔ gap check_d7c735d0cee7_51 e :=
  gap_iff check_d7c735d0cee7_51 e
example : tests check_d7c735d0cee7_51 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文节选
第六条（节选）　文化景观保护区分为一级保护区和二级保护区，具体范围的实施由保护管理机构拟定，
制定编制主体
-/
def check_a29d372d04ca_6 : Rule := ⟨"文化景观保护区分为一级保护区和二级保护区，具体范围的实施", "保护管理机构", .prepare, "拟定", false, false⟩
theorem rule_a29d372d04ca_6 (e : Evidence) :
    review check_a29d372d04ca_6 e = .missing ↔ gap check_a29d372d04ca_6 e :=
  gap_iff check_a29d372d04ca_6 e
example : tests check_a29d372d04ca_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
