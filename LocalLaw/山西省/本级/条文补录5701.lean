import LocalLaw.MinimumFrequency

/- 按原文指定单位逐期核对最低次数。只计算同一主体已核实符合要求的活动。
具体主体、分期起止、例外、特别召集情形和其他要求另核。期间之间不得用总数或平均数抵扣。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MinimumFrequency

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第三十三条（节选）　在乡镇人民代表大会闭会期间，主席团会议每季度至少召开一次，
分期最低次数核对
-/
def check_adb3eff7335a_33 : Rule := ⟨"在乡镇人民代表大会闭会期间，主席团会议", .quarter, 1, "至少召开一次"⟩
theorem rule_adb3eff7335a_33 (x : Record) :
    review check_adb3eff7335a_33 x = .met ↔ x.period = .quarter ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_adb3eff7335a_33 x
example : tests check_adb3eff7335a_33 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .wrongPeriod] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第三十七条（节选）　主任会议由常务委员会主任或主任委托的副主任主持，每月至少召开一次。
分期最低次数核对
-/
def check_091aa65d4696_37 : Rule := ⟨"主任会议由常务委员会主任或主任委托的副主任主持，", .month, 1, "至少召开一次"⟩
theorem rule_091aa65d4696_37 (x : Record) :
    review check_091aa65d4696_37 x = .met ↔ x.period = .month ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_091aa65d4696_37 x
example : tests check_091aa65d4696_37 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .met] := by rfl

/- 《山西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec56893d6295b
原文节选
第十六条（节选）　常委会组成人员每年至少与联系的代表联系2次。
分期最低次数核对
-/
def check_a752b9a72230_16 : Rule := ⟨"常委会组成人员", .year, 2, "至少与联系的代表联系2次"⟩
theorem rule_a752b9a72230_16 (x : Record) :
    review check_a752b9a72230_16 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 2 k := met_iff check_a752b9a72230_16 x
example : tests check_a752b9a72230_16 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

/- 《山西省各级人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edff742dc2
原文节选
第五条（节选）　专题询问每年至少进行一次。
分期最低次数核对
-/
def check_a3aa5fcbd6a6_5 : Rule := ⟨"专题询问", .year, 1, "至少进行一次"⟩
theorem rule_a3aa5fcbd6a6_5 (x : Record) :
    review check_a3aa5fcbd6a6_5 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_a3aa5fcbd6a6_5 x
example : tests check_a3aa5fcbd6a6_5 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第十八条（节选）　居民委员会主任、副主任和委员每届至少培训一次，
分期最低次数核对
-/
def check_01a905e14c02_18 : Rule := ⟨"居民委员会主任、副主任和委员", .term, 1, "至少培训一次"⟩
theorem rule_01a905e14c02_18 (x : Record) :
    review check_01a905e14c02_18 x = .met ↔ x.period = .term ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_01a905e14c02_18 x
example : tests check_01a905e14c02_18 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .wrongPeriod, .wrongPeriod] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第二十二条（节选）　省、设区的市人民政府每年应当至少听取一次生态环境损害赔偿工作情况的汇报，
分期最低次数核对
-/
def check_56943767deaf_22 : Rule := ⟨"省、设区的市人民政府", .year, 1, "应当至少听取一次生态环境损害赔偿工作情况的汇报"⟩
theorem rule_56943767deaf_22 (x : Record) :
    review check_56943767deaf_22 x = .met ↔ x.period = .year ∧ x.counts ≠ [] ∧
      ∀ k ∈ x.counts, enough 1 k := met_iff check_56943767deaf_22 x
example : tests check_56943767deaf_22 =
    [.shortfall, .met, .met, .shortfall, .shortfall, .met, .pending, .pending,
     .shortfall, .pending, .met, .wrongPeriod] := by rfl

end LocalLaw.Supplement
