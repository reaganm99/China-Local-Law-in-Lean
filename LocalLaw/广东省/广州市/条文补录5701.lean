import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第十八条（节选）　生产经营单位的安全生产委员会每半年至少召开一次会议，
分期最低次数核对
-/
def check_bf01e52da037_18 : Rule := ⟨"生产经营单位的安全生产委员会", .halfYear, 1, "至少召开一次会议"⟩
theorem rule_bf01e52da037_18 (x : Record) :
    review check_bf01e52da037_18 x = .met ↔ x.period = .halfYear ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_bf01e52da037_18 x
example : tests check_bf01e52da037_18 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .wrongPeriod] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第四十四条（节选）　市、区人民政府应当每半年组织有关部门按照职责分工对本行政区域内的安全生产情况至少进行一次检查，
分期最低次数核对
-/
def check_bf01e52da037_44 : Rule := ⟨"市、区人民政府应当", .halfYear, 1, "组织有关部门按照职责分工对本行政区域内的安全生产情况至少进行一次检查"⟩
theorem rule_bf01e52da037_44 (x : Record) :
    review check_bf01e52da037_44 x = .met ↔ x.period = .halfYear ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_bf01e52da037_44 x
example : tests check_bf01e52da037_44 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .wrongPeriod] := by rfl

end LocalLaw.Supplement
