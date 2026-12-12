import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第九条（节选）　市、县（区）、乡（镇）人民政府引导、支持和鼓励社会力量参与留守儿童关爱保护工作，对有显著成绩的组织或者个人按照国家有关规定予以表彰、奖励。
单类引用要求核对
-/
def check_6181c52bb955_9 : Rule :=
  ⟨"市、县（区）、乡（镇）人民政府引导、支持和鼓励社会力量参与留守儿童关爱保护工作，对有显著成绩的组织或者个人", "按照国家有关规定", .national, none, "予以表彰、奖励"⟩
theorem rule_6181c52bb955_9 (e : Evidence) :
    review check_6181c52bb955_9 e = .conforms ↔ aligned check_6181c52bb955_9 e :=
  aligned_iff check_6181c52bb955_9 e
example : tests check_6181c52bb955_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
