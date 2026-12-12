import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《定西市元明汪氏家族墓地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948
原文节选
第五条（节选）　需要调整汪氏家族墓地保护范围和建设控制地带的，依照有关法律、法规规定办理。
两类引用要求核对
-/
def check_cc4364dfccc8_5 : Rule :=
  ⟨"需要调整汪氏家族墓地保护范围和建设控制地带的，", "依照有关法律、法规规定", .laws, (some .regulations), "办理"⟩
theorem rule_cc4364dfccc8_5 (e : Evidence) :
    review check_cc4364dfccc8_5 e = .conforms ↔ aligned check_cc4364dfccc8_5 e :=
  aligned_iff check_cc4364dfccc8_5 e
example : tests check_cc4364dfccc8_5 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
