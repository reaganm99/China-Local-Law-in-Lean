import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第十六条（节选）　市、县（市、区）人民政府根据有关法律、法规的规定，依法采取应急处置措施。
两类引用要求核对
-/
def check_a57559c58517_16 : Rule :=
  ⟨"市、县（市、区）人民政府", "根据有关法律、法规的规定", .laws, (some .regulations), "依法采取应急处置措施"⟩
theorem rule_a57559c58517_16 (e : Evidence) :
    review check_a57559c58517_16 e = .conforms ↔ aligned check_a57559c58517_16 e :=
  aligned_iff check_a57559c58517_16 e
example : tests check_a57559c58517_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
