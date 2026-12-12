import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第十条（节选）　饮用水水源地应当按照国家有关规定划定饮用水水源保护区。
单类引用要求核对
-/
def check_a55d12502045_10 : Rule :=
  ⟨"饮用水水源地应当", "按照国家有关规定", .national, none, "划定饮用水水源保护区"⟩
theorem rule_a55d12502045_10 (e : Evidence) :
    review check_a55d12502045_10 e = .conforms ↔ aligned check_a55d12502045_10 e :=
  aligned_iff check_a55d12502045_10 e
example : tests check_a55d12502045_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
