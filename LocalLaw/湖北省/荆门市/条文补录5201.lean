import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第二十三条（节选）　向污水集中处理设施排放工业废水的，应当按照国家规定进行预处理，达到集中处理设施处理工艺要求后，方可排放。
单类引用要求核对
-/
def check_ba0116bd5c90_23 : Rule :=
  ⟨"向污水集中处理设施排放工业废水的，应当", "按照国家规定", .national, none, "进行预处理，达到集中处理设施处理工艺要求后，方可排放"⟩
theorem rule_ba0116bd5c90_23 (e : Evidence) :
    review check_ba0116bd5c90_23 e = .conforms ↔ aligned check_ba0116bd5c90_23 e :=
  aligned_iff check_ba0116bd5c90_23 e
example : tests check_ba0116bd5c90_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
