import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文节选
第十七条（节选）　向污水集中处理设施排放工业废水的，应当按照国家有关规定进行预处理，达到集中处理设施处理工艺要求后方可排放。
单类引用要求核对
-/
def check_219fd1f3191a_17 : Rule :=
  ⟨"向污水集中处理设施排放工业废水的，应当", "按照国家有关规定", .national, none, "进行预处理，达到集中处理设施处理工艺要求后方可排放"⟩
theorem rule_219fd1f3191a_17 (e : Evidence) :
    review check_219fd1f3191a_17 e = .conforms ↔ aligned check_219fd1f3191a_17 e :=
  aligned_iff check_219fd1f3191a_17 e
example : tests check_219fd1f3191a_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
