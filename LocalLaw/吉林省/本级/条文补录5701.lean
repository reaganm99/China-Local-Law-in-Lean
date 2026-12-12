import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第十二条（节选）　常务理事会会议每年至少召开一次。
分期最低次数核对
-/
def check_bdbe34b4f9a2_12 : Rule := ⟨"常务理事会会议", .year, 1, "至少召开一次"⟩
theorem rule_bdbe34b4f9a2_12 (x : Record) :
    review check_bdbe34b4f9a2_12 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_bdbe34b4f9a2_12 x
example : tests check_bdbe34b4f9a2_12 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第十三条（节选）　监事会会议每年至少召开一次。
分期最低次数核对
-/
def check_bdbe34b4f9a2_13 : Rule := ⟨"监事会会议", .year, 1, "至少召开一次"⟩
theorem rule_bdbe34b4f9a2_13 (x : Record) :
    review check_bdbe34b4f9a2_13 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_bdbe34b4f9a2_13 x
example : tests check_bdbe34b4f9a2_13 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement
