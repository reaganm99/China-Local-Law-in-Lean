import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第十一条（节选）　按照国家和省有关规定，优化市场主体登记办理流程，压缩办理时间，提高市场主体登记效率。
两类引用要求核对
-/
def check_fa8180bf238a_11 : Rule :=
  ⟨"", "按照国家和省有关规定", .national, (some .provincial), "优化市场主体登记办理流程，压缩办理时间，提高市场主体登记效率"⟩
theorem rule_fa8180bf238a_11 (e : Evidence) :
    review check_fa8180bf238a_11 e = .conforms ↔ aligned check_fa8180bf238a_11 e :=
  aligned_iff check_fa8180bf238a_11 e
example : tests check_fa8180bf238a_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
