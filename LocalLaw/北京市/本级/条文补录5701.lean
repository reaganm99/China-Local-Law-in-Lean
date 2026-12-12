import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第三十条（节选）　民主评议以居民满意度为主要衡量标准，由居务监督委员会主持并公布评议结果，每年至少进行一次。
分期最低次数核对
-/
def check_d951e40849cc_30 : Rule := ⟨"民主评议以居民满意度为主要衡量标准，由居务监督委员会主持并公布评议结果，", .year, 1, "至少进行一次"⟩
theorem rule_d951e40849cc_30 (x : Record) :
    review check_d951e40849cc_30 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_d951e40849cc_30 x
example : tests check_d951e40849cc_30 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第二十二条（节选）　村民代表会议每季度至少召开一次，
分期最低次数核对
-/
def check_7a1c3c943ebe_22 : Rule := ⟨"村民代表会议", .quarter, 1, "至少召开一次"⟩
theorem rule_7a1c3c943ebe_22 (x : Record) :
    review check_7a1c3c943ebe_22 x = .met ↔ x.period = .quarter ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_7a1c3c943ebe_22 x
example : tests check_7a1c3c943ebe_22 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .wrongPeriod] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第三十二条（节选）　民主评议以村民满意度为主要衡量标准，由村务监督委员会主持并公布评议结果，每年至少进行一次。
分期最低次数核对
-/
def check_7a1c3c943ebe_32 : Rule := ⟨"民主评议以村民满意度为主要衡量标准，由村务监督委员会主持并公布评议结果，", .year, 1, "至少进行一次"⟩
theorem rule_7a1c3c943ebe_32 (x : Record) :
    review check_7a1c3c943ebe_32 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_7a1c3c943ebe_32 x
example : tests check_7a1c3c943ebe_32 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement
