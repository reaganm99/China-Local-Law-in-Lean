import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第五十三条（节选）　任何单位和个人都有权向规划行政管理部门或者其他有关部门举报或者控告违反城乡规划的行为。
并列主体权利核对
-/
def check_f9563f9fdfd6_53 : Rule := ⟨"任何单位和个人都有权", .unit, .right, "向规划行政管理部门或者其他有关部门举报或者控告违反城乡规划的行为"⟩
theorem rule_f9563f9fdfd6_53 (e : Evidence) (p : Party) :
    review check_f9563f9fdfd6_53 e p = .excepted ↔ named check_f9563f9fdfd6_53 p ∧
      (e check_f9563f9fdfd6_53).scope = .yes ∧ (e check_f9563f9fdfd6_53).exception p = .yes :=
  exception_iff check_f9563f9fdfd6_53 e p
example : tests check_f9563f9fdfd6_53 =
    [.right, .right, .differentParty, .right, .right, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第十五条（节选）　单位和个人应当自觉维护市容环境卫生；
并列主体义务核对
-/
def check_99d08ad3a950_15 : Rule := ⟨"单位和个人应当", .unit, .duty, "自觉维护市容环境卫生"⟩
theorem rule_99d08ad3a950_15 (e : Evidence) (p : Party) :
    review check_99d08ad3a950_15 e p = .excepted ↔ named check_99d08ad3a950_15 p ∧
      (e check_99d08ad3a950_15).scope = .yes ∧ (e check_99d08ad3a950_15).exception p = .yes :=
  exception_iff check_99d08ad3a950_15 e p
example : tests check_99d08ad3a950_15 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第三十六条（节选）　任何单位和个人都有保护永久性测量标志和临时性测量标志的义务，
并列主体义务核对
-/
def check_8babb139263a_36 : Rule := ⟨"任何单位和个人都有", .unit, .duty, "保护永久性测量标志和临时性测量标志"⟩
theorem rule_8babb139263a_36 (e : Evidence) (p : Party) :
    review check_8babb139263a_36 e p = .excepted ↔ named check_8babb139263a_36 p ∧
      (e check_8babb139263a_36).scope = .yes ∧ (e check_8babb139263a_36).exception p = .yes :=
  exception_iff check_8babb139263a_36 e p
example : tests check_8babb139263a_36 =
    [.performed, .missing, .differentParty, .pending, .missing, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
