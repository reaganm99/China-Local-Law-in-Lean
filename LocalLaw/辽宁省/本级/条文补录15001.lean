import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第七条（节选）　中央垂直管理的电力、气象、铁路、民航、邮政等部门，按照法律、法规的规定，负责有关行业、领域的安全生产监督管理工作。
两类引用要求核对
-/
def check_bc112a34703f_7 : Rule :=
  ⟨"中央垂直管理的电力、气象、铁路、民航、邮政等部门，", "按照法律、法规的规定", .laws, (some .regulations), "负责有关行业、领域的安全生产监督管理工作"⟩
theorem rule_bc112a34703f_7 (e : Evidence) :
    review check_bc112a34703f_7 e = .conforms ↔ aligned check_bc112a34703f_7 e :=
  aligned_iff check_bc112a34703f_7 e
example : tests check_bc112a34703f_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
