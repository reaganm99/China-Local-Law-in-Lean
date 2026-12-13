import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第二十五条（节选）　行政、司法机关对企业采取查封、扣押、冻结等强制措施，应当依照法律、行政法规的规定进行。
两类引用要求核对
-/
def check_ee848b5b04cf_25 : Rule :=
  ⟨"行政、司法机关对企业采取查封、扣押、冻结等强制措施，应当", "依照法律、行政法规的规定", .laws, (some .administrative), "进行"⟩
theorem rule_ee848b5b04cf_25 (e : Evidence) :
    review check_ee848b5b04cf_25 e = .conforms ↔ aligned check_ee848b5b04cf_25 e :=
  aligned_iff check_ee848b5b04cf_25 e
example : tests check_ee848b5b04cf_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
