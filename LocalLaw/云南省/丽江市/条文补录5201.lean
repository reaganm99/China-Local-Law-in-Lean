import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第二十五条（节选）　从事道路旅游客运的经营者应当按照法律、法规的规定，在旅游客运车辆显著位置明示旅游客运专用标识和道路运输管理机构监督电话；
两类引用要求核对
-/
def check_d62a4ddcdbe3_25 : Rule :=
  ⟨"从事道路旅游客运的经营者应当", "按照法律、法规的规定", .laws, (some .regulations), "在旅游客运车辆显著位置明示旅游客运专用标识和道路运输管理机构监督电话"⟩
theorem rule_d62a4ddcdbe3_25 (e : Evidence) :
    review check_d62a4ddcdbe3_25 e = .conforms ↔ aligned check_d62a4ddcdbe3_25 e :=
  aligned_iff check_d62a4ddcdbe3_25 e
example : tests check_d62a4ddcdbe3_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
