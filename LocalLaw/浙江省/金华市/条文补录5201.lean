import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第八条（节选）　申报国家级、省级传统村落的，按照国家、省的有关规定执行。
两类引用要求核对
-/
def check_caf39de3900f_8 : Rule :=
  ⟨"申报国家级、省级传统村落的，", "按照国家、省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_caf39de3900f_8 (e : Evidence) :
    review check_caf39de3900f_8 e = .conforms ↔ aligned check_caf39de3900f_8 e :=
  aligned_iff check_caf39de3900f_8 e
example : tests check_caf39de3900f_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
