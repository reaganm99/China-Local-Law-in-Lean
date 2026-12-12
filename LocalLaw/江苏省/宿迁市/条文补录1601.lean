import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《宿迁市优化涉企行政检查条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4
原文节选
第七条（节选）　行政检查主体应当制定涉企行政检查年度计划，
制定文件
-/
def check_a7fbb1ecba24_7 : Rule := ⟨.formulate, "行政检查主体", "涉企行政检查年度计划"⟩
theorem rule_a7fbb1ecba24_7 (e : Evidence) :
    review check_a7fbb1ecba24_7 e = .missing ↔ gap check_a7fbb1ecba24_7 e :=
  gap_iff check_a7fbb1ecba24_7 e
example : tests check_a7fbb1ecba24_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第十六条（节选）　市、县物业管理行政主管部门应当建立电子信息平台，
建立或设立事项
-/
def check_9df7081475d8_16 : Rule := ⟨.establish, "市、县物业管理行政主管部门", "电子信息平台"⟩
theorem rule_9df7081475d8_16 (e : Evidence) :
    review check_9df7081475d8_16 e = .missing ↔ gap check_9df7081475d8_16 e :=
  gap_iff check_9df7081475d8_16 e
example : tests check_9df7081475d8_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第四条（节选）　市、县（区）人民政府应当将农村公路发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0bdce701464a_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "农村公路发展"⟩
theorem rule_0bdce701464a_4 (e : Evidence) :
    review check_0bdce701464a_4 e = .missing ↔ gap check_0bdce701464a_4 e :=
  gap_iff check_0bdce701464a_4 e
example : tests check_0bdce701464a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第七条（节选）　市、县（区）人民政府应当将农村公路工作纳入政府年度目标考核。
纳入或列入事项
-/
def check_0bdce701464a_7 : Rule := ⟨.includeIn "政府年度目标考核", "市、县（区）人民政府", "农村公路工作"⟩
theorem rule_0bdce701464a_7 (e : Evidence) :
    review check_0bdce701464a_7 e = .missing ↔ gap check_0bdce701464a_7 e :=
  gap_iff check_0bdce701464a_7 e
example : tests check_0bdce701464a_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第四条（节选）　市、县（区）人民政府应当将城市绿地规划、建设和保护工作纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_bd5ad874cf01_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（区）人民政府", "城市绿地规划、建设和保护工作"⟩
theorem rule_bd5ad874cf01_4 (e : Evidence) :
    review check_bd5ad874cf01_4 e = .missing ↔ gap check_bd5ad874cf01_4 e :=
  gap_iff check_bd5ad874cf01_4 e
example : tests check_bd5ad874cf01_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第三十五条（节选）　市、县（区）人民政府应当制定主要负责人、分管安全生产的负责人和其他负责人年度安全生产重点工作任务清单，
制定文件
-/
def check_e7605cb52c4c_35 : Rule := ⟨.formulate, "市、县（区）人民政府", "主要负责人、分管安全生产的负责人和其他负责人年度安全生产重点工作任务清单"⟩
theorem rule_e7605cb52c4c_35 (e : Evidence) :
    review check_e7605cb52c4c_35 e = .missing ↔ gap check_e7605cb52c4c_35 e :=
  gap_iff check_e7605cb52c4c_35 e
example : tests check_e7605cb52c4c_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第三十六条（节选）　市、县（区）人民政府应当健全安全生产巡查制度，
健全或完善事项
-/
def check_e7605cb52c4c_36 : Rule := ⟨.improve, "市、县（区）人民政府", "安全生产巡查制度"⟩
theorem rule_e7605cb52c4c_36 (e : Evidence) :
    review check_e7605cb52c4c_36 e = .missing ↔ gap check_e7605cb52c4c_36 e :=
  gap_iff check_e7605cb52c4c_36 e
example : tests check_e7605cb52c4c_36 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第九条（节选）　监理单位应当将扬尘污染防治纳入工程监理范围，
纳入或列入事项
-/
def check_b1c05b6a9296_9 : Rule := ⟨.includeIn "工程监理范围", "监理单位", "扬尘污染防治"⟩
theorem rule_b1c05b6a9296_9 (e : Evidence) :
    review check_b1c05b6a9296_9 e = .missing ↔ gap check_b1c05b6a9296_9 e :=
  gap_iff check_b1c05b6a9296_9 e
example : tests check_b1c05b6a9296_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第二十二条（节选）　市人民政府应当将扬尘污染防治纳入大气环境质量改善目标，
纳入或列入事项
-/
def check_b1c05b6a9296_22 : Rule := ⟨.includeIn "大气环境质量改善目标", "市人民政府", "扬尘污染防治"⟩
theorem rule_b1c05b6a9296_22 (e : Evidence) :
    review check_b1c05b6a9296_22 e = .missing ↔ gap check_b1c05b6a9296_22 e :=
  gap_iff check_b1c05b6a9296_22 e
example : tests check_b1c05b6a9296_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第十八条（节选）　市、县（区）人民政府应当建立健全文明行为促进工作长效机制，
建立与健全事项
-/
def check_8c9cd573149f_18 : Rule := ⟨.both, "市、县（区）人民政府", "文明行为促进工作长效机制"⟩
theorem rule_8c9cd573149f_18 (e : Evidence) :
    review check_8c9cd573149f_18 e = .missing ↔ gap check_8c9cd573149f_18 e :=
  gap_iff check_8c9cd573149f_18 e
example : tests check_8c9cd573149f_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第三十五条（节选）　市、县（区）人民政府应当将旅游应急管理纳入政府应急管理体系，
纳入或列入事项
-/
def check_7bd1d74e24e6_35 : Rule := ⟨.includeIn "政府应急管理体系", "市、县（区）人民政府", "旅游应急管理"⟩
theorem rule_7bd1d74e24e6_35 (e : Evidence) :
    review check_7bd1d74e24e6_35 e = .missing ↔ gap check_7bd1d74e24e6_35 e :=
  gap_iff check_7bd1d74e24e6_35 e
example : tests check_7bd1d74e24e6_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第五条（节选）　市、县（区）人民政府应当将海绵城市建设工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_2e2b94654fd9_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "海绵城市建设工作"⟩
theorem rule_2e2b94654fd9_5 (e : Evidence) :
    review check_2e2b94654fd9_5 e = .missing ↔ gap check_2e2b94654fd9_5 e :=
  gap_iff check_2e2b94654fd9_5 e
example : tests check_2e2b94654fd9_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第十五条（节选）　市、县（区）人民政府应当将消防站、消防供水、消防通信、消防车通道等公共消防设施的建设纳入国土空间规划，
纳入或列入事项
-/
def check_f98c956b8467_15 : Rule := ⟨.includeIn "国土空间规划", "市、县（区）人民政府", "消防站、消防供水、消防通信、消防车通道等公共消防设施的建设"⟩
theorem rule_f98c956b8467_15 (e : Evidence) :
    review check_f98c956b8467_15 e = .missing ↔ gap check_f98c956b8467_15 e :=
  gap_iff check_f98c956b8467_15 e
example : tests check_f98c956b8467_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第二十八条（节选）　市、县（区）人民政府应当建立湿地保护目标责任制，
建立或设立事项
-/
def check_9c2b30aeec61_28 : Rule := ⟨.establish, "市、县（区）人民政府", "湿地保护目标责任制"⟩
theorem rule_9c2b30aeec61_28 (e : Evidence) :
    review check_9c2b30aeec61_28 e = .missing ↔ gap check_9c2b30aeec61_28 e :=
  gap_iff check_9c2b30aeec61_28 e
example : tests check_9c2b30aeec61_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第三十四条（节选）　国家机关、事业单位、企业、社会团体和其他组织，应当把学习掌握生活垃圾分类知识和履行分类投放义务等内容纳入日常教育、管理内容。
纳入或列入事项
-/
def check_3d363891cc18_34 : Rule := ⟨.includeIn "日常教育、管理内容", "国家机关、事业单位、企业、社会团体和其他组织，", "学习掌握生活垃圾分类知识和履行分类投放义务等内容"⟩
theorem rule_3d363891cc18_34 (e : Evidence) :
    review check_3d363891cc18_34 e = .missing ↔ gap check_3d363891cc18_34 e :=
  gap_iff check_3d363891cc18_34 e
example : tests check_3d363891cc18_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第九条（节选）　市、县人民政府应当将电子商务基础设施的建设和布局纳入国土空间规划，
纳入或列入事项
-/
def check_6b46de890ed9_9 : Rule := ⟨.includeIn "国土空间规划", "市、县人民政府", "电子商务基础设施的建设和布局"⟩
theorem rule_6b46de890ed9_9 (e : Evidence) :
    review check_6b46de890ed9_9 e = .missing ↔ gap check_6b46de890ed9_9 e :=
  gap_iff check_6b46de890ed9_9 e
example : tests check_6b46de890ed9_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第七条（节选）　教育、人力资源社会保障、公务员管理、社会信用综合管理等部门以及学校、有关职业培训机构，应当将诚信教育和信用知识纳入教学、培训的内容。
纳入或列入事项
-/
def check_5079ded6f420_7 : Rule := ⟨.includeIn "教学、培训的内容", "教育、人力资源社会保障、公务员管理、社会信用综合管理等部门以及学校、有关职业培训机构，", "诚信教育和信用知识"⟩
theorem rule_5079ded6f420_7 (e : Evidence) :
    review check_5079ded6f420_7 e = .missing ↔ gap check_5079ded6f420_7 e :=
  gap_iff check_5079ded6f420_7 e
example : tests check_5079ded6f420_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第三十八条（节选）　社会信用综合管理部门、行业领域信用管理部门、公共信用信息工作机构以及信用服务机构、行业协会商会等，应当建立健全社会信用信息异议处理、信用修复、投诉举报、责任追究等制度，
建立与健全事项
-/
def check_5079ded6f420_38 : Rule := ⟨.both, "社会信用综合管理部门、行业领域信用管理部门、公共信用信息工作机构以及信用服务机构、行业协会商会等，", "社会信用信息异议处理、信用修复、投诉举报、责任追究等制度"⟩
theorem rule_5079ded6f420_38 (e : Evidence) :
    review check_5079ded6f420_38 e = .missing ↔ gap check_5079ded6f420_38 e :=
  gap_iff check_5079ded6f420_38 e
example : tests check_5079ded6f420_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文节选
第六条（节选）　市、县（区）人民政府应当将窨井盖安全管理工作相关经费纳入本级财政预算。
纳入或列入事项
-/
def check_80136d626bf8_6 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "窨井盖安全管理工作相关经费"⟩
theorem rule_80136d626bf8_6 (e : Evidence) :
    review check_80136d626bf8_6 e = .missing ↔ gap check_80136d626bf8_6 e :=
  gap_iff check_80136d626bf8_6 e
example : tests check_80136d626bf8_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
