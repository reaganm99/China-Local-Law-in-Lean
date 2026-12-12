import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第六十三条（节选）　区人民政府和市级负有安全生产监督管理职责的部门每季度至少召开一次安全生产工作会议，
分期最低次数核对
-/
def check_52431c4bad2c_63 : Rule := ⟨"区人民政府和市级负有安全生产监督管理职责的部门", .quarter, 1, "至少召开一次安全生产工作会议"⟩
theorem rule_52431c4bad2c_63 (x : Record) :
    review check_52431c4bad2c_63 x = .met ↔ x.period = .quarter ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_52431c4bad2c_63 x
example : tests check_52431c4bad2c_63 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .wrongPeriod] := by rfl

end LocalLaw.Supplement
