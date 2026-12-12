import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《青海省人民代表大会常务委员会组成人员履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630a9fcc553ed2
原文节选
第十条（节选）　常委会组成人员每年至少应同联系对象联系一次。
分期最低次数核对
-/
def check_9617f1cc44be_10 : Rule := ⟨"常委会组成人员", .year, 1, "至少应同联系对象联系一次"⟩
theorem rule_9617f1cc44be_10 (x : Record) :
    review check_9617f1cc44be_10 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_9617f1cc44be_10 x
example : tests check_9617f1cc44be_10 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement
