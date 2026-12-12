import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第二十五条（节选）　市、旗县区人民政府应当组织生态环境、供水、卫生健康等有关部门，按照国家、自治区有关要求定期监测、评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况，至少每季度向社会公开一次饮用水安全状况信息。
分期最低次数核对
-/
def check_53f7e8d3f7b3_25 : Rule := ⟨"市、旗县区人民政府应当组织生态环境、供水、卫生健康等有关部门，按照国家、自治区有关要求定期监测、评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况，", .quarter, 1, "向社会公开一次饮用水安全状况信息"⟩
theorem rule_53f7e8d3f7b3_25 (x : Record) :
    review check_53f7e8d3f7b3_25 x = .met ↔ x.period = .quarter ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_53f7e8d3f7b3_25 x
example : tests check_53f7e8d3f7b3_25 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .wrongPeriod] := by rfl

end LocalLaw.Supplement
