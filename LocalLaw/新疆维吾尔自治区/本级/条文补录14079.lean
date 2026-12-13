import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《新疆维吾尔自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71d00c1f6265
原文节选
第七条（节选）　地区人大工作委员会每年至少与地区行政公署、地区中级人民法院、人民检察院地区分院召开一次负责人联席会议，
分期最低次数核对
-/
def check_949dfec127d7_7 : Rule := ⟨"地区人大工作委员会", .year, 1, "至少与地区行政公署、地区中级人民法院、人民检察院地区分院召开一次负责人联席会议"⟩
theorem rule_949dfec127d7_7 (x : Record) :
    review check_949dfec127d7_7 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_949dfec127d7_7 x
example : tests check_949dfec127d7_7 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第十四条（节选）　从事接触直接入口食品工作的食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营人员，每年至少进行一次健康检查，
分期最低次数核对
-/
def check_60dd0b435128_14 : Rule := ⟨"从事接触直接入口食品工作的食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营人员，", .year, 1, "至少进行一次健康检查"⟩
theorem rule_60dd0b435128_14 (x : Record) :
    review check_60dd0b435128_14 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_60dd0b435128_14 x
example : tests check_60dd0b435128_14 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement
