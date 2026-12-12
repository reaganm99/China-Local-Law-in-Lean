import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文节选
第十七条（节选）　南明湖范围内的文物古迹、古树名木等，按照有关法律、法规规定予以保护。
两类引用要求核对
-/
def check_2e6147f04e90_17 : Rule :=
  ⟨"南明湖范围内的文物古迹、古树名木等，", "按照有关法律、法规规定", .laws, (some .regulations), "予以保护"⟩
theorem rule_2e6147f04e90_17 (e : Evidence) :
    review check_2e6147f04e90_17 e = .conforms ↔ aligned check_2e6147f04e90_17 e :=
  aligned_iff check_2e6147f04e90_17 e
example : tests check_2e6147f04e90_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
