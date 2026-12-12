import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第十八条（节选）　必要时，依法予以拆除、迁移，并按照国家有关规定给予补助或者安置补偿。
单类引用要求核对
-/
def check_e57a31b82af3_18 : Rule :=
  ⟨"必要时，依法予以拆除、迁移，并", "按照国家有关规定", .national, none, "给予补助或者安置补偿"⟩
theorem rule_e57a31b82af3_18 (e : Evidence) :
    review check_e57a31b82af3_18 e = .conforms ↔ aligned check_e57a31b82af3_18 e :=
  aligned_iff check_e57a31b82af3_18 e
example : tests check_e57a31b82af3_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
