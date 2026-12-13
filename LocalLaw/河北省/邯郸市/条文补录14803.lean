import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第三十条（节选）　结算水表的正常检修、更换由城市供水企业负责，
办理管理主体
-/
def check_fa176c358cbc_30 : Rule := ⟨"结算水表的正常检修、更换", "城市供水企业", .administer, "负责", false, false⟩
theorem rule_fa176c358cbc_30 (e : Evidence) :
    review check_fa176c358cbc_30 e = .missing ↔ gap check_fa176c358cbc_30 e :=
  gap_iff check_fa176c358cbc_30 e
example : tests check_fa176c358cbc_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
