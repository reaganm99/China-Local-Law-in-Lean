import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第二十五条（节选）　因特殊情况不能避开的，应当制定相应保护措施。
制定文件
-/
def check_1df13cb0f7ea_25 : Rule := ⟨.formulate, "因特殊情况不能避开的，", "相应保护措施"⟩
theorem rule_1df13cb0f7ea_25 (e : Evidence) :
    review check_1df13cb0f7ea_25 e = .missing ↔ gap check_1df13cb0f7ea_25 e :=
  gap_iff check_1df13cb0f7ea_25 e
example : tests check_1df13cb0f7ea_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第三条（节选）　市、县（市、区）人民政府应当将噪声污染防治工作纳入本行政区域国民经济和社会发展规划、生态环境保护规划，
纳入或列入事项
-/
def check_8a2ee72a6d2a_3 : Rule := ⟨.includeIn "本行政区域国民经济和社会发展规划、生态环境保护规划", "市、县（市、区）人民政府", "噪声污染防治工作"⟩
theorem rule_8a2ee72a6d2a_3 (e : Evidence) :
    review check_8a2ee72a6d2a_3 e = .missing ↔ gap check_8a2ee72a6d2a_3 e :=
  gap_iff check_8a2ee72a6d2a_3 e
example : tests check_8a2ee72a6d2a_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第五十四条（节选）　县级以上人民政府以及城市管理有关部门，应当制定相应的城市管理突发事件应急预案。
制定文件
-/
def check_b173d151d448_54 : Rule := ⟨.formulate, "县级以上人民政府以及城市管理有关部门，", "相应的城市管理突发事件应急预案"⟩
theorem rule_b173d151d448_54 (e : Evidence) :
    review check_b173d151d448_54 e = .missing ↔ gap check_b173d151d448_54 e :=
  gap_iff check_b173d151d448_54 e
example : tests check_b173d151d448_54 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第四条（节选）　市、县（市、区）人民政府应当制定道路交通安全管理规划，
制定文件
-/
def check_5d7f81370d13_4 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "道路交通安全管理规划"⟩
theorem rule_5d7f81370d13_4 (e : Evidence) :
    review check_5d7f81370d13_4 e = .missing ↔ gap check_5d7f81370d13_4 e :=
  gap_iff check_5d7f81370d13_4 e
example : tests check_5d7f81370d13_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
