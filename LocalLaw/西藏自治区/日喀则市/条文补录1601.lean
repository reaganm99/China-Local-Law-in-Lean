import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第五条（节选）　市、县（区）人民政府应当将城镇供水用水事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_ce05725505c1_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（区）人民政府", "城镇供水用水事业"⟩
theorem rule_ce05725505c1_5 (e : Evidence) :
    review check_ce05725505c1_5 e = .missing ↔ gap check_ce05725505c1_5 e :=
  gap_iff check_ce05725505c1_5 e
example : tests check_ce05725505c1_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第二十六条（节选）　市、县（区）人民政府应当制定饮用水安全突发事件应急预案。
制定文件
-/
def check_ce05725505c1_26 : Rule := ⟨.formulate, "市、县（区）人民政府", "饮用水安全突发事件应急预案"⟩
theorem rule_ce05725505c1_26 (e : Evidence) :
    review check_ce05725505c1_26 e = .missing ↔ gap check_ce05725505c1_26 e :=
  gap_iff check_ce05725505c1_26 e
example : tests check_ce05725505c1_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第十条（节选）　窗口服务行业、单位应当完善服务办事流程，
健全或完善事项
-/
def check_70d7f58dc077_10 : Rule := ⟨.improve, "窗口服务行业、单位", "服务办事流程"⟩
theorem rule_70d7f58dc077_10 (e : Evidence) :
    review check_70d7f58dc077_10 e = .missing ↔ gap check_70d7f58dc077_10 e :=
  gap_iff check_70d7f58dc077_10 e
example : tests check_70d7f58dc077_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第八条（节选）　市、县（区）人民政府应当将河道采砂管理工作经费纳入本级财政预算。
纳入或列入事项
-/
def check_014df20eb905_8 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "河道采砂管理工作经费"⟩
theorem rule_014df20eb905_8 (e : Evidence) :
    review check_014df20eb905_8 e = .missing ↔ gap check_014df20eb905_8 e :=
  gap_iff check_014df20eb905_8 e
example : tests check_014df20eb905_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第三十二条（节选）　市、县（区）人民政府水行政主管部门应当建立河道采砂公示制度和违法行为举报制度，
建立或设立事项
-/
def check_014df20eb905_32 : Rule := ⟨.establish, "市、县（区）人民政府水行政主管部门", "河道采砂公示制度和违法行为举报制度"⟩
theorem rule_014df20eb905_32 (e : Evidence) :
    review check_014df20eb905_32 e = .missing ↔ gap check_014df20eb905_32 e :=
  gap_iff check_014df20eb905_32 e
example : tests check_014df20eb905_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第六条（节选）　市、县（区）人民政府应当将物业服务纳入现代服务业发展规划、社区建设和社区治理体系，
纳入或列入事项
-/
def check_b6f896f333dd_6 : Rule := ⟨.includeIn "现代服务业发展规划、社区建设和社区治理体系", "市、县（区）人民政府", "物业服务"⟩
theorem rule_b6f896f333dd_6 (e : Evidence) :
    review check_b6f896f333dd_6 e = .missing ↔ gap check_b6f896f333dd_6 e :=
  gap_iff check_b6f896f333dd_6 e
example : tests check_b6f896f333dd_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第十条（节选）　市、县（区）人民政府应当将犬只管理工作经费纳入财政预算，
纳入或列入事项
-/
def check_9595ac088bfd_10 : Rule := ⟨.includeIn "财政预算", "市、县（区）人民政府", "犬只管理工作经费"⟩
theorem rule_9595ac088bfd_10 (e : Evidence) :
    review check_9595ac088bfd_10 e = .missing ↔ gap check_9595ac088bfd_10 e :=
  gap_iff check_9595ac088bfd_10 e
example : tests check_9595ac088bfd_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第二十八条（节选）　市农业农村主管部门、林业和草原主管部门和县（区）人民政府应当制定雅鲁藏布江流域珍贵、濒危野生动植物保护计划，
制定文件
-/
def check_9b3688ca4533_28 : Rule := ⟨.formulate, "市农业农村主管部门、林业和草原主管部门和县（区）人民政府", "雅鲁藏布江流域珍贵、濒危野生动植物保护计划"⟩
theorem rule_9b3688ca4533_28 (e : Evidence) :
    review check_9b3688ca4533_28 e = .missing ↔ gap check_9b3688ca4533_28 e :=
  gap_iff check_9b3688ca4533_28 e
example : tests check_9b3688ca4533_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第三十条（节选）　市、雅鲁藏布江流域县（区）人民政府应当建立严格的生态保护管控制度，
建立或设立事项
-/
def check_9b3688ca4533_30 : Rule := ⟨.establish, "市、雅鲁藏布江流域县（区）人民政府", "严格的生态保护管控制度"⟩
theorem rule_9b3688ca4533_30 (e : Evidence) :
    review check_9b3688ca4533_30 e = .missing ↔ gap check_9b3688ca4533_30 e :=
  gap_iff check_9b3688ca4533_30 e
example : tests check_9b3688ca4533_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第十九条（节选）　市、县（区）人民政府应当建立非物质文化遗产代表性项目记忆名录。
建立或设立事项
-/
def check_42c965811658_19 : Rule := ⟨.establish, "市、县（区）人民政府", "非物质文化遗产代表性项目记忆名录"⟩
theorem rule_42c965811658_19 (e : Evidence) :
    review check_42c965811658_19 e = .missing ↔ gap check_42c965811658_19 e :=
  gap_iff check_42c965811658_19 e
example : tests check_42c965811658_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
