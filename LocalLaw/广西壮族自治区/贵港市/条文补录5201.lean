import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《贵港市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
原文节选
第三条（节选）　乡镇人民政府、街道办事处，按照法律、法规的规定组织开展本辖区的扬尘污染防治工作。
两类引用要求核对
-/
def check_796a87682c36_3 : Rule :=
  ⟨"乡镇人民政府、街道办事处，", "按照法律、法规的规定", .laws, (some .regulations), "组织开展本辖区的扬尘污染防治工作"⟩
theorem rule_796a87682c36_3 (e : Evidence) :
    review check_796a87682c36_3 e = .conforms ↔ aligned check_796a87682c36_3 e :=
  aligned_iff check_796a87682c36_3 e
example : tests check_796a87682c36_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
