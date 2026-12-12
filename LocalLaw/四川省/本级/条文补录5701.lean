import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第二十四条（节选）　代表小组每半年至少开展一次活动。
分期最低次数核对
-/
def check_2b47bed82cb9_24 : Rule := ⟨"代表小组", .halfYear, 1, "至少开展一次活动"⟩
theorem rule_2b47bed82cb9_24 (x : Record) :
    review check_2b47bed82cb9_24 x = .met ↔ x.period = .halfYear ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_2b47bed82cb9_24 x
example : tests check_2b47bed82cb9_24 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .wrongPeriod] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第十一条（节选）　居民委员会主任、副主任和委员每届至少培训一次，
分期最低次数核对
-/
def check_28a1b24ab163_11 : Rule := ⟨"居民委员会主任、副主任和委员", .term, 1, "至少培训一次"⟩
theorem rule_28a1b24ab163_11 (x : Record) :
    review check_28a1b24ab163_11 x = .met ↔ x.period = .term ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_28a1b24ab163_11 x
example : tests check_28a1b24ab163_11 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .wrongPeriod] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第二十九条（节选）　居民会议每年至少召开一次。
分期最低次数核对
-/
def check_28a1b24ab163_29 : Rule := ⟨"居民会议", .year, 1, "至少召开一次"⟩
theorem rule_28a1b24ab163_29 (x : Record) :
    review check_28a1b24ab163_29 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_28a1b24ab163_29 x
example : tests check_28a1b24ab163_29 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第二十九条（节选）　村务监督机构向村民会议、村民代表会议负责，每季度至少召开一次会议，
分期最低次数核对
-/
def check_e485c6895669_29 : Rule := ⟨"村务监督机构向村民会议、村民代表会议负责，", .quarter, 1, "至少召开一次会议"⟩
theorem rule_e485c6895669_29 (x : Record) :
    review check_e485c6895669_29 x = .met ↔ x.period = .quarter ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_e485c6895669_29 x
example : tests check_e485c6895669_29 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .wrongPeriod] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第九十三条（节选）　省人民政府与相邻省、直辖市人民政府建立联合河湖长制，定期开展跨界河流联合巡河工作，省级河湖长每年至少开展一次联合巡河。
分期最低次数核对
-/
def check_2776517efd7d_93 : Rule := ⟨"省人民政府与相邻省、直辖市人民政府建立联合河湖长制，定期开展跨界河流联合巡河工作，省级河湖长", .year, 1, "至少开展一次联合巡河"⟩
theorem rule_2776517efd7d_93 (x : Record) :
    review check_2776517efd7d_93 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_2776517efd7d_93 x
example : tests check_2776517efd7d_93 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第三十条（节选）　业主大会每年至少召开一次定期会议，
分期最低次数核对
-/
def check_c3961b007c34_30 : Rule := ⟨"业主大会", .year, 1, "至少召开一次定期会议"⟩
theorem rule_c3961b007c34_30 (x : Record) :
    review check_c3961b007c34_30 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_c3961b007c34_30 x
example : tests check_c3961b007c34_30 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement
