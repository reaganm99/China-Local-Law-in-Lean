import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第三十六条（节选）　养老服务机构按照国家和省的有关规定享受税收优惠和行政事业性收费减免政策。
两类引用要求核对
-/
def check_a71f237d9f2d_36 : Rule :=
  ⟨"养老服务机构", "按照国家和省的有关规定", .national, (some .provincial), "享受税收优惠和行政事业性收费减免政策"⟩
theorem rule_a71f237d9f2d_36 (e : Evidence) :
    review check_a71f237d9f2d_36 e = .conforms ↔ aligned check_a71f237d9f2d_36 e :=
  aligned_iff check_a71f237d9f2d_36 e
example : tests check_a71f237d9f2d_36 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
