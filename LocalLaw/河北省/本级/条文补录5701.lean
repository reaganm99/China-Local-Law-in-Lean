import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第十一条（节选）　居民会议每年至少召开一次，
分期最低次数核对
-/
def check_a2f8cfbacd3c_11 : Rule := ⟨"居民会议", .year, 1, "至少召开一次"⟩
theorem rule_a2f8cfbacd3c_11 (x : Record) :
    review check_a2f8cfbacd3c_11 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_a2f8cfbacd3c_11 x
example : tests check_a2f8cfbacd3c_11 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
原文节选
第二十三条（节选）　县、自治县、不设区的市、市辖区的人民政府民政部门和乡、民族乡、镇的人民政府负责制定和实施村民委员会成员的培训计划，每届村民委员会主任、副主任、委员任期内至少应当培训一次，
分期最低次数核对
-/
def check_63a381afcc3f_23 : Rule := ⟨"县、自治县、不设区的市、市辖区的人民政府民政部门和乡、民族乡、镇的人民政府负责制定和实施村民委员会成员的培训计划，", .term, 1, "村民委员会主任、副主任、委员任期内至少应当培训一次"⟩
theorem rule_63a381afcc3f_23 (x : Record) :
    review check_63a381afcc3f_23 x = .met ↔ x.period = .term ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_63a381afcc3f_23 x
example : tests check_63a381afcc3f_23 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .wrongPeriod] := by rfl

end LocalLaw.Supplement
