import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文节选
第四条（节选）　市、县、区人民政府应当将公园事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_5c0c15245c16_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县、区人民政府", "公园事业"⟩
theorem rule_5c0c15245c16_4 (e : Evidence) :
    review check_5c0c15245c16_4 e = .missing ↔ gap check_5c0c15245c16_4 e :=
  gap_iff check_5c0c15245c16_4 e
example : tests check_5c0c15245c16_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第十八条（节选）　市、县（区）人民政府水行政主管部门应当制定自备地下水取水工程关闭计划和方案，
制定文件
-/
def check_dbaa281283b3_18 : Rule := ⟨.formulate, "市、县（区）人民政府水行政主管部门", "自备地下水取水工程关闭计划和方案"⟩
theorem rule_dbaa281283b3_18 (e : Evidence) :
    review check_dbaa281283b3_18 e = .missing ↔ gap check_dbaa281283b3_18 e :=
  gap_iff check_dbaa281283b3_18 e
example : tests check_dbaa281283b3_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第四条（节选）　市、县（区）人民政府应当将城市市容和环境卫生事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c9df224107f8_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城市市容和环境卫生事业"⟩
theorem rule_c9df224107f8_4 (e : Evidence) :
    review check_c9df224107f8_4 e = .missing ↔ gap check_c9df224107f8_4 e :=
  gap_iff check_c9df224107f8_4 e
example : tests check_c9df224107f8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第二十一条（节选）　市、县（区）人民政府应当建立地下管线综合信息系统。
建立或设立事项
-/
def check_c9df224107f8_21 : Rule := ⟨.establish, "市、县（区）人民政府", "地下管线综合信息系统"⟩
theorem rule_c9df224107f8_21 (e : Evidence) :
    review check_c9df224107f8_21 e = .missing ↔ gap check_c9df224107f8_21 e :=
  gap_iff check_c9df224107f8_21 e
example : tests check_c9df224107f8_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文节选
第四条（节选）　市、县、区人民政府应当将生活垃圾分类管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_2c08dbbbb647_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县、区人民政府", "生活垃圾分类管理工作"⟩
theorem rule_2c08dbbbb647_4 (e : Evidence) :
    review check_2c08dbbbb647_4 e = .missing ↔ gap check_2c08dbbbb647_4 e :=
  gap_iff check_2c08dbbbb647_4 e
example : tests check_2c08dbbbb647_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文节选
第九条（节选）　市、县、区人民政府应当建立生产、流通、消费等领域的城市生活垃圾源头减量工作机制，
建立或设立事项
-/
def check_2c08dbbbb647_9 : Rule := ⟨.establish, "市、县、区人民政府", "生产、流通、消费等领域的城市生活垃圾源头减量工作机制"⟩
theorem rule_2c08dbbbb647_9 (e : Evidence) :
    review check_2c08dbbbb647_9 e = .missing ↔ gap check_2c08dbbbb647_9 e :=
  gap_iff check_2c08dbbbb647_9 e
example : tests check_2c08dbbbb647_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第四条（节选）　市、县、区人民政府应当将居家社区养老服务事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_cf4b205d10d3_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县、区人民政府", "居家社区养老服务事业"⟩
theorem rule_cf4b205d10d3_4 (e : Evidence) :
    review check_cf4b205d10d3_4 e = .missing ↔ gap check_cf4b205d10d3_4 e :=
  gap_iff check_cf4b205d10d3_4 e
example : tests check_cf4b205d10d3_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第四十条（节选）　市、县（区）人民政府应当设立循环经济生态城市建设专项资金，
建立或设立事项
-/
def check_815670e9a2aa_40 : Rule := ⟨.establish, "市、县（区）人民政府", "循环经济生态城市建设专项资金"⟩
theorem rule_815670e9a2aa_40 (e : Evidence) :
    review check_815670e9a2aa_40 e = .missing ↔ gap check_815670e9a2aa_40 e :=
  gap_iff check_815670e9a2aa_40 e
example : tests check_815670e9a2aa_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第三十一条（节选）　行政执法部门之间应当建立信息共享和执法合作机制。
建立或设立事项
-/
def check_7ba15b4c85b7_31 : Rule := ⟨.establish, "行政执法部门之间", "信息共享和执法合作机制"⟩
theorem rule_7ba15b4c85b7_31 (e : Evidence) :
    review check_7ba15b4c85b7_31 e = .missing ↔ gap check_7ba15b4c85b7_31 e :=
  gap_iff check_7ba15b4c85b7_31 e
example : tests check_7ba15b4c85b7_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第三十四条（节选）　窗口单位和服务行业应当将文明行为规范纳入职业规范要求和岗位培训内容，
纳入或列入事项
-/
def check_7ba15b4c85b7_34 : Rule := ⟨.includeIn "职业规范要求和岗位培训内容", "窗口单位和服务行业", "文明行为规范"⟩
theorem rule_7ba15b4c85b7_34 (e : Evidence) :
    review check_7ba15b4c85b7_34 e = .missing ↔ gap check_7ba15b4c85b7_34 e :=
  gap_iff check_7ba15b4c85b7_34 e
example : tests check_7ba15b4c85b7_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第十二条（节选）　市、县、区人民政府及其有关部门应当制定人才扶持政策，
制定文件
-/
def check_ca5b4197d59e_12 : Rule := ⟨.formulate, "市、县、区人民政府及其有关部门", "人才扶持政策"⟩
theorem rule_ca5b4197d59e_12 (e : Evidence) :
    review check_ca5b4197d59e_12 e = .missing ↔ gap check_ca5b4197d59e_12 e :=
  gap_iff check_ca5b4197d59e_12 e
example : tests check_ca5b4197d59e_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第十四条（节选）　市、县、区人民政府应当完善支持政策直达快享机制，
健全或完善事项
-/
def check_ca5b4197d59e_14 : Rule := ⟨.improve, "市、县、区人民政府", "支持政策直达快享机制"⟩
theorem rule_ca5b4197d59e_14 (e : Evidence) :
    review check_ca5b4197d59e_14 e = .missing ↔ gap check_ca5b4197d59e_14 e :=
  gap_iff check_ca5b4197d59e_14 e
example : tests check_ca5b4197d59e_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第八条（节选）　市人民政府、浚县人民政府应当将浚县古城保护工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_a41118621cb2_8 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市人民政府、浚县人民政府", "浚县古城保护工作"⟩
theorem rule_a41118621cb2_8 (e : Evidence) :
    review check_a41118621cb2_8 e = .missing ↔ gap check_a41118621cb2_8 e :=
  gap_iff check_a41118621cb2_8 e
example : tests check_a41118621cb2_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第六条（节选）　市、县（区）人民政府应当将淇河保护工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_b57c8a14ed80_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "淇河保护工作"⟩
theorem rule_b57c8a14ed80_6 (e : Evidence) :
    review check_b57c8a14ed80_6 e = .missing ↔ gap check_b57c8a14ed80_6 e :=
  gap_iff check_b57c8a14ed80_6 e
example : tests check_b57c8a14ed80_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d508af1500b2f
原文节选
第七条（节选）　社会治安综合治理机构、公安机关以及其他有关部门应当健全社会治安形势分析研判制度，
健全或完善事项
-/
def check_5b8ddd52f0e3_7 : Rule := ⟨.improve, "社会治安综合治理机构、公安机关以及其他有关部门", "社会治安形势分析研判制度"⟩
theorem rule_5b8ddd52f0e3_7 (e : Evidence) :
    review check_5b8ddd52f0e3_7 e = .missing ↔ gap check_5b8ddd52f0e3_7 e :=
  gap_iff check_5b8ddd52f0e3_7 e
example : tests check_5b8ddd52f0e3_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
