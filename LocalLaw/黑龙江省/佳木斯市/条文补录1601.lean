import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第四条（节选）　市、县（市、区）人民政府应当将市容和环境卫生事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a084b2183d8e_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "市容和环境卫生事业"⟩
theorem rule_a084b2183d8e_4 (e : Evidence) :
    review check_a084b2183d8e_4 e = .missing ↔ gap check_a084b2183d8e_4 e :=
  gap_iff check_a084b2183d8e_4 e
example : tests check_a084b2183d8e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第二十一条（节选）　公安机关交通管理部门应当制定活动举办场所及其周边区域的交通疏导方案，
制定文件
-/
def check_8f469c6285a3_21 : Rule := ⟨.formulate, "公安机关交通管理部门", "活动举办场所及其周边区域的交通疏导方案"⟩
theorem rule_8f469c6285a3_21 (e : Evidence) :
    review check_8f469c6285a3_21 e = .missing ↔ gap check_8f469c6285a3_21 e :=
  gap_iff check_8f469c6285a3_21 e
example : tests check_8f469c6285a3_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第二十七条（节选）　市、县（市、区）人民政府及有关部门应当建立文明行为记录制度，
建立或设立事项
-/
def check_13543cb89a2a_27 : Rule := ⟨.establish, "市、县（市、区）人民政府及有关部门", "文明行为记录制度"⟩
theorem rule_13543cb89a2a_27 (e : Evidence) :
    review check_13543cb89a2a_27 e = .missing ↔ gap check_13543cb89a2a_27 e :=
  gap_iff check_13543cb89a2a_27 e
example : tests check_13543cb89a2a_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第三条（节选）　市、县（市）区人民政府应当将物业服务纳入现代服务业发展规划、社区建设和社区治理体系，
纳入或列入事项
-/
def check_1e496df3e292_3 : Rule := ⟨.includeIn "现代服务业发展规划、社区建设和社区治理体系", "市、县（市）区人民政府", "物业服务"⟩
theorem rule_1e496df3e292_3 (e : Evidence) :
    review check_1e496df3e292_3 e = .missing ↔ gap check_1e496df3e292_3 e :=
  gap_iff check_1e496df3e292_3 e
example : tests check_1e496df3e292_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第五十九条（节选）　市、县（市）区人民政府应当制定老旧小区改造提升计划和后期管理办法，
制定文件
-/
def check_1e496df3e292_59 : Rule := ⟨.formulate, "市、县（市）区人民政府", "老旧小区改造提升计划和后期管理办法"⟩
theorem rule_1e496df3e292_59 (e : Evidence) :
    review check_1e496df3e292_59 e = .missing ↔ gap check_1e496df3e292_59 e :=
  gap_iff check_1e496df3e292_59 e
example : tests check_1e496df3e292_59 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当建立电梯应急处置平台，
建立或设立事项
-/
def check_f9bdb0fbea7b_24 : Rule := ⟨.establish, "市、县（市、区）人民政府", "电梯应急处置平台"⟩
theorem rule_f9bdb0fbea7b_24 (e : Evidence) :
    review check_f9bdb0fbea7b_24 e = .missing ↔ gap check_f9bdb0fbea7b_24 e :=
  gap_iff check_f9bdb0fbea7b_24 e
example : tests check_f9bdb0fbea7b_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第五条（节选）　市、县（市、区）人民政府应当将红色文化资源保护利用工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1215724c5a0a_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "红色文化资源保护利用工作"⟩
theorem rule_1215724c5a0a_5 (e : Evidence) :
    review check_1215724c5a0a_5 e = .missing ↔ gap check_1215724c5a0a_5 e :=
  gap_iff check_1215724c5a0a_5 e
example : tests check_1215724c5a0a_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
