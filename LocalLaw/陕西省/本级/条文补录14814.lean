import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第三十九条（节选）　二类及以上机动船舶船员的考试、发证由省交通运输主管部门负责；
办理管理主体
-/
def check_6a6d80b280cc_39 : Rule := ⟨"二类及以上机动船舶船员的考试、发证", "省交通运输主管部门", .administer, "负责", false, false⟩
theorem rule_6a6d80b280cc_39 (e : Evidence) :
    review check_6a6d80b280cc_39 e = .missing ↔ gap check_6a6d80b280cc_39 e :=
  gap_iff check_6a6d80b280cc_39 e
example : tests check_6a6d80b280cc_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
