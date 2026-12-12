import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第七条（节选）　鼓励公民、企业事业单位和社会团体参与大运河文化遗产的保护、传承和利用工作。
单项政策用词核对
-/
def check_1f90e138c4ab_7 : Rule :=
  ⟨"", "公民、企业事业单位和社会团体参与大运河文化遗产的保护、传承和利用工作", .encourage, none⟩
theorem rule_1f90e138c4ab_7 (e : Evidence) (t : Term) :
    review check_1f90e138c4ab_7 e t = .stated ↔
    e.applies check_1f90e138c4ab_7 = .yes ∧ e.matchesTopic check_1f90e138c4ab_7 = .yes ∧
    (t = check_1f90e138c4ab_7.main ∨ check_1f90e138c4ab_7.paired = some t) :=
  stated_iff check_1f90e138c4ab_7 e t
example : tests check_1f90e138c4ab_7 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第二十五条（节选）　鼓励业主中符合条件的中共党员、人大代表、政协委员、网格长、楼栋长等参选业主委员会成员。
单项政策用词核对
-/
def check_c8b7975faa86_25 : Rule :=
  ⟨"", "业主中符合条件的中共党员、人大代表、政协委员、网格长、楼栋长等参选业主委员会成员", .encourage, none⟩
theorem rule_c8b7975faa86_25 (e : Evidence) (t : Term) :
    review check_c8b7975faa86_25 e t = .stated ↔
    e.applies check_c8b7975faa86_25 = .yes ∧ e.matchesTopic check_c8b7975faa86_25 = .yes ∧
    (t = check_c8b7975faa86_25.main ∨ check_c8b7975faa86_25.paired = some t) :=
  stated_iff check_c8b7975faa86_25 e t
example : tests check_c8b7975faa86_25 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
