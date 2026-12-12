import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第五条（节选）　水力发电企业以及其他组织兴建的水库，由自治州、县人民政府牵头组建库区管理单位，
组织实施主体
-/
def check_cc3f7da3c0f6_5 : Rule := ⟨"水力发电企业以及其他组织兴建的水库，", "自治州、县人民政府", .organize, "牵头组建库区管理单位", false, false⟩
theorem rule_cc3f7da3c0f6_5 (e : Evidence) :
    review check_cc3f7da3c0f6_5 e = .missing ↔ gap check_cc3f7da3c0f6_5 e :=
  gap_iff check_cc3f7da3c0f6_5 e
example : tests check_cc3f7da3c0f6_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
