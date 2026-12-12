import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第四十六条（节选）　代表小组每半年至少开展一次活动。
分期最低次数核对
-/
def check_3763467d367c_46 : Rule := ⟨"代表小组", .halfYear, 1, "至少开展一次活动"⟩
theorem rule_3763467d367c_46 (x : Record) :
    review check_3763467d367c_46 x = .met ↔ x.period = .halfYear ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_3763467d367c_46 x
example : tests check_3763467d367c_46 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .wrongPeriod] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第二十四条（节选）　联席会议每年至少召开一次。
分期最低次数核对
-/
def check_b30070b3e33a_24 : Rule := ⟨"联席会议", .year, 1, "至少召开一次"⟩
theorem rule_b30070b3e33a_24 (x : Record) :
    review check_b30070b3e33a_24 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_b30070b3e33a_24 x
example : tests check_b30070b3e33a_24 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文节选
第十八条（节选）　总林长、林长每年应当至少主持召开一次会议，
分期最低次数核对
-/
def check_6da3d22aaf0e_18 : Rule := ⟨"总林长、林长", .year, 1, "应当至少主持召开一次会议"⟩
theorem rule_6da3d22aaf0e_18 (x : Record) :
    review check_6da3d22aaf0e_18 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_6da3d22aaf0e_18 x
example : tests check_6da3d22aaf0e_18 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement
