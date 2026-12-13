import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第二十条（节选）　县级以上人民政府生态环境主管部门会同发展改革、经济和信息化等有关部门，依照国家规定定期对土壤污染高风险行业企业实施清洁生产强制审核。
单类引用要求核对
-/
def check_b306c911ce54_20 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门会同发展改革、经济和信息化等有关部门，", "依照国家规定", .national, none, "定期对土壤污染高风险行业企业实施清洁生产强制审核"⟩
theorem rule_b306c911ce54_20 (e : Evidence) :
    review check_b306c911ce54_20 e = .conforms ↔ aligned check_b306c911ce54_20 e :=
  aligned_iff check_b306c911ce54_20 e
example : tests check_b306c911ce54_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
