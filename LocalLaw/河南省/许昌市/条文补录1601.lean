import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第五条（节选）　市、县（市）城乡规划主管部门应当建立城乡规划信息资源数据库，
建立或设立事项
-/
def check_751fefcb07a5_5 : Rule := ⟨.establish, "市、县（市）城乡规划主管部门", "城乡规划信息资源数据库"⟩
theorem rule_751fefcb07a5_5 (e : Evidence) :
    review check_751fefcb07a5_5 e = .missing ↔ gap check_751fefcb07a5_5 e :=
  gap_iff check_751fefcb07a5_5 e
example : tests check_751fefcb07a5_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第五条（节选）　市、县（市）、区人民政府应当将市容和环境卫生事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9835f3a0e0aa_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）、区人民政府", "市容和环境卫生事业"⟩
theorem rule_9835f3a0e0aa_5 (e : Evidence) :
    review check_9835f3a0e0aa_5 e = .missing ↔ gap check_9835f3a0e0aa_5 e :=
  gap_iff check_9835f3a0e0aa_5 e
example : tests check_9835f3a0e0aa_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第五条（节选）　市、县（市、区）人民政府应当将建筑垃圾管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_8a509f1694d2_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "建筑垃圾管理"⟩
theorem rule_8a509f1694d2_5 (e : Evidence) :
    review check_8a509f1694d2_5 e = .missing ↔ gap check_8a509f1694d2_5 e :=
  gap_iff check_8a509f1694d2_5 e
example : tests check_8a509f1694d2_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第十七条（节选）　市、县（市、区）人民政府应当将建筑垃圾综合利用项目列入科技发展规划和产业发展规划，
纳入或列入事项
-/
def check_8a509f1694d2_17 : Rule := ⟨.includeIn "科技发展规划和产业发展规划", "市、县（市、区）人民政府", "建筑垃圾综合利用项目"⟩
theorem rule_8a509f1694d2_17 (e : Evidence) :
    review check_8a509f1694d2_17 e = .missing ↔ gap check_8a509f1694d2_17 e :=
  gap_iff check_8a509f1694d2_17 e
example : tests check_8a509f1694d2_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第四条（节选）　市、县（市、区）人民政府应当将城市绿化建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a4212af67cb9_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "城市绿化建设"⟩
theorem rule_a4212af67cb9_4 (e : Evidence) :
    review check_a4212af67cb9_4 e = .missing ↔ gap check_a4212af67cb9_4 e :=
  gap_iff check_a4212af67cb9_4 e
example : tests check_a4212af67cb9_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第二十六条（节选）　市、县（市、区）城市绿化行政主管部门，应当建立古树名木和古树后备资源档案，
建立或设立事项
-/
def check_a4212af67cb9_26 : Rule := ⟨.establish, "市、县（市、区）城市绿化行政主管部门，", "古树名木和古树后备资源档案"⟩
theorem rule_a4212af67cb9_26 (e : Evidence) :
    review check_a4212af67cb9_26 e = .missing ↔ gap check_a4212af67cb9_26 e :=
  gap_iff check_a4212af67cb9_26 e
example : tests check_a4212af67cb9_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第二十五条（节选）　市、县（市）、区人民政府、精神文明建设指导委员会及其办事机构应当建立健全文明行为表彰奖励制度，
建立与健全事项
-/
def check_f5baf8e9b95c_25 : Rule := ⟨.both, "市、县（市）、区人民政府、精神文明建设指导委员会及其办事机构", "文明行为表彰奖励制度"⟩
theorem rule_f5baf8e9b95c_25 (e : Evidence) :
    review check_f5baf8e9b95c_25 e = .missing ↔ gap check_f5baf8e9b95c_25 e :=
  gap_iff check_f5baf8e9b95c_25 e
example : tests check_f5baf8e9b95c_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第五条（节选）　市、县（市、区）人民政府应当将机动车和非道路移动机械排气污染防治纳入生态环境保护规划，
纳入或列入事项
-/
def check_52e7d72d2274_5 : Rule := ⟨.includeIn "生态环境保护规划", "市、县（市、区）人民政府", "机动车和非道路移动机械排气污染防治"⟩
theorem rule_52e7d72d2274_5 (e : Evidence) :
    review check_52e7d72d2274_5 e = .missing ↔ gap check_52e7d72d2274_5 e :=
  gap_iff check_52e7d72d2274_5 e
example : tests check_52e7d72d2274_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第四条（节选）　市、县（市、区）人民政府应当将科技创新促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_feeca2d03bf8_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "科技创新促进工作"⟩
theorem rule_feeca2d03bf8_4 (e : Evidence) :
    review check_feeca2d03bf8_4 e = .missing ↔ gap check_feeca2d03bf8_4 e :=
  gap_iff check_feeca2d03bf8_4 e
example : tests check_feeca2d03bf8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立健全科技创新容错和尽职免责机制，
建立与健全事项
-/
def check_feeca2d03bf8_7 : Rule := ⟨.both, "市、县（市、区）人民政府", "科技创新容错和尽职免责机制"⟩
theorem rule_feeca2d03bf8_7 (e : Evidence) :
    review check_feeca2d03bf8_7 e = .missing ↔ gap check_feeca2d03bf8_7 e :=
  gap_iff check_feeca2d03bf8_7 e
example : tests check_feeca2d03bf8_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第二十条（节选）　市、县（市、区）人民政府应当建立科技创新财政投入的持续稳定增长机制，
建立或设立事项
-/
def check_feeca2d03bf8_20 : Rule := ⟨.establish, "市、县（市、区）人民政府", "科技创新财政投入的持续稳定增长机制"⟩
theorem rule_feeca2d03bf8_20 (e : Evidence) :
    review check_feeca2d03bf8_20 e = .missing ↔ gap check_feeca2d03bf8_20 e :=
  gap_iff check_feeca2d03bf8_20 e
example : tests check_feeca2d03bf8_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当建立健全财政奖励补助资金保障机制，
建立与健全事项
-/
def check_feeca2d03bf8_21 : Rule := ⟨.both, "市、县（市、区）人民政府", "财政奖励补助资金保障机制"⟩
theorem rule_feeca2d03bf8_21 (e : Evidence) :
    review check_feeca2d03bf8_21 e = .missing ↔ gap check_feeca2d03bf8_21 e :=
  gap_iff check_feeca2d03bf8_21 e
example : tests check_feeca2d03bf8_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第七条（节选）　教育部门、学校应当将水生态保护知识纳入学校教育内容，
纳入或列入事项
-/
def check_603d82e533de_7 : Rule := ⟨.includeIn "学校教育内容", "教育部门、学校", "水生态保护知识"⟩
theorem rule_603d82e533de_7 (e : Evidence) :
    review check_603d82e533de_7 e = .missing ↔ gap check_603d82e533de_7 e :=
  gap_iff check_603d82e533de_7 e
example : tests check_603d82e533de_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第十四条（节选）　列入保护名录的钧瓷文化资源仍在生产、使用的，其所有人、管理人、使用人应当建立生产、使用档案，
建立或设立事项
-/
def check_947351cf4aa2_14 : Rule := ⟨.establish, "列入保护名录的钧瓷文化资源仍在生产、使用的，其所有人、管理人、使用人", "生产、使用档案"⟩
theorem rule_947351cf4aa2_14 (e : Evidence) :
    review check_947351cf4aa2_14 e = .missing ↔ gap check_947351cf4aa2_14 e :=
  gap_iff check_947351cf4aa2_14 e
example : tests check_947351cf4aa2_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第三十四条（节选）　市、县（市）、区人民政府应当建立完善集中供热风险防范和应急保障制度，
建立与健全事项
-/
def check_c1de39ad20a4_34 : Rule := ⟨.both, "市、县（市）、区人民政府", "集中供热风险防范和应急保障制度"⟩
theorem rule_c1de39ad20a4_34 (e : Evidence) :
    review check_c1de39ad20a4_34 e = .missing ↔ gap check_c1de39ad20a4_34 e :=
  gap_iff check_c1de39ad20a4_34 e
example : tests check_c1de39ad20a4_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
