import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
原文节选
第十四条（节选）　乡、民族乡、镇人民大表大会闭会期间，主席团每季度至少召开一次会议，
分期最低次数核对
-/
def check_97138df545c7_14 : Rule := ⟨"乡、民族乡、镇人民大表大会闭会期间，主席团", .quarter, 1, "至少召开一次会议"⟩
theorem rule_97138df545c7_14 (x : Record) :
    review check_97138df545c7_14 x = .met ↔ x.period = .quarter ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_97138df545c7_14 x
example : tests check_97138df545c7_14 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .wrongPeriod] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第二十三条（节选）　村民委员会成员在任期内每年至少接受培训一次。
分期最低次数核对
-/
def check_0cb8576f97a7_23 : Rule := ⟨"村民委员会成员在任期内", .year, 1, "至少接受培训一次"⟩
theorem rule_0cb8576f97a7_23 (x : Record) :
    review check_0cb8576f97a7_23 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_0cb8576f97a7_23 x
example : tests check_0cb8576f97a7_23 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement
