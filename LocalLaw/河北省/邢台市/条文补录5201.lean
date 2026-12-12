import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第四十一条（节选）　失信被执行人和市场信用信息的救济途径，依照有关法律、行政法规的规定办理。
两类引用要求核对
-/
def check_14e16e130e0d_41 : Rule :=
  ⟨"失信被执行人和市场信用信息的救济途径，", "依照有关法律、行政法规的规定", .laws, (some .administrative), "办理"⟩
theorem rule_14e16e130e0d_41 (e : Evidence) :
    review check_14e16e130e0d_41 e = .conforms ↔ aligned check_14e16e130e0d_41 e :=
  aligned_iff check_14e16e130e0d_41 e
example : tests check_14e16e130e0d_41 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
