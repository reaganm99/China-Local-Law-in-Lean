import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第九条（节选）　河道名录的编制和公布，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_6dc159cc91c3_9 : Rule :=
  ⟨"河道名录的编制和公布，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_6dc159cc91c3_9 (e : Evidence) :
    review check_6dc159cc91c3_9 e = .conforms ↔ aligned check_6dc159cc91c3_9 e :=
  aligned_iff check_6dc159cc91c3_9 e
example : tests check_6dc159cc91c3_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
