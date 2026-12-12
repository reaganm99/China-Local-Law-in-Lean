import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第四条（节选）　市、县（市、区）人民政府应当将养老服务发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_76b65bc62918_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "养老服务发展"⟩
theorem rule_76b65bc62918_4 (e : Evidence) :
    review check_76b65bc62918_4 e = .missing ↔ gap check_76b65bc62918_4 e :=
  gap_iff check_76b65bc62918_4 e
example : tests check_76b65bc62918_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第二十条（节选）　市、县（市、区）人民政府应当建立健全老年人养老服务统计调查制度，
建立与健全事项
-/
def check_76b65bc62918_20 : Rule := ⟨.both, "市、县（市、区）人民政府", "老年人养老服务统计调查制度"⟩
theorem rule_76b65bc62918_20 (e : Evidence) :
    review check_76b65bc62918_20 e = .missing ↔ gap check_76b65bc62918_20 e :=
  gap_iff check_76b65bc62918_20 e
example : tests check_76b65bc62918_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第四十六条（节选）　市、县（市、区）人民政府应当建立稳定的经费保障机制，
建立或设立事项
-/
def check_76b65bc62918_46 : Rule := ⟨.establish, "市、县（市、区）人民政府", "稳定的经费保障机制"⟩
theorem rule_76b65bc62918_46 (e : Evidence) :
    review check_76b65bc62918_46 e = .missing ↔ gap check_76b65bc62918_46 e :=
  gap_iff check_76b65bc62918_46 e
example : tests check_76b65bc62918_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第四十九条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全养老服务补贴制度，
建立与健全事项
-/
def check_76b65bc62918_49 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门", "养老服务补贴制度"⟩
theorem rule_76b65bc62918_49 (e : Evidence) :
    review check_76b65bc62918_49 e = .missing ↔ gap check_76b65bc62918_49 e :=
  gap_iff check_76b65bc62918_49 e
example : tests check_76b65bc62918_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第六十二条（节选）　市、县（市、区）人民政府应当建立养老服务信用评价体系，
建立或设立事项
-/
def check_76b65bc62918_62 : Rule := ⟨.establish, "市、县（市、区）人民政府", "养老服务信用评价体系"⟩
theorem rule_76b65bc62918_62 (e : Evidence) :
    review check_76b65bc62918_62 e = .missing ↔ gap check_76b65bc62918_62 e :=
  gap_iff check_76b65bc62918_62 e
example : tests check_76b65bc62918_62 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第六条（节选）　市、县（市、区）人民政府应当将农村垃圾管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_78f27b9850b9_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "农村垃圾管理工作"⟩
theorem rule_78f27b9850b9_6 (e : Evidence) :
    review check_78f27b9850b9_6 e = .missing ↔ gap check_78f27b9850b9_6 e :=
  gap_iff check_78f27b9850b9_6 e
example : tests check_78f27b9850b9_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第十一条（节选）　前两款规定以外的乡和村庄应当编制乡规划和村庄规划。
编制文件
-/
def check_afed4ad3c930_11 : Rule := ⟨.compile, "前两款规定以外的乡和村庄", "乡规划和村庄规划"⟩
theorem rule_afed4ad3c930_11 (e : Evidence) :
    review check_afed4ad3c930_11 e = .missing ↔ gap check_afed4ad3c930_11 e :=
  gap_iff check_afed4ad3c930_11 e
example : tests check_afed4ad3c930_11 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第四十七条（节选）　市、县（市）人民政府应当建立和完善城乡规划联动执法和协查机制。
建立与健全事项
-/
def check_afed4ad3c930_47 : Rule := ⟨.both, "市、县（市）人民政府", "城乡规划联动执法和协查机制"⟩
theorem rule_afed4ad3c930_47 (e : Evidence) :
    review check_afed4ad3c930_47 e = .missing ↔ gap check_afed4ad3c930_47 e :=
  gap_iff check_afed4ad3c930_47 e
example : tests check_afed4ad3c930_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第六条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_2de90f02b8fc_6 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_2de90f02b8fc_6 (e : Evidence) :
    review check_2de90f02b8fc_6 e = .missing ↔ gap check_2de90f02b8fc_6 e :=
  gap_iff check_2de90f02b8fc_6 e
example : tests check_2de90f02b8fc_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第二十五条（节选）　市、县（市、区）人民政府和精神文明建设指导委员会应当建立健全工作联动机制，
建立与健全事项
-/
def check_2de90f02b8fc_25 : Rule := ⟨.both, "市、县（市、区）人民政府和精神文明建设指导委员会", "工作联动机制"⟩
theorem rule_2de90f02b8fc_25 (e : Evidence) :
    review check_2de90f02b8fc_25 e = .missing ↔ gap check_2de90f02b8fc_25 e :=
  gap_iff check_2de90f02b8fc_25 e
example : tests check_2de90f02b8fc_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第三十一条（节选）　精神文明建设工作机构应当将文明行为促进工作纳入文明城市动态管理考核和文明单位评选内容，
纳入或列入事项
-/
def check_2de90f02b8fc_31 : Rule := ⟨.includeIn "文明城市动态管理考核和文明单位评选内容", "精神文明建设工作机构", "文明行为促进工作"⟩
theorem rule_2de90f02b8fc_31 (e : Evidence) :
    review check_2de90f02b8fc_31 e = .missing ↔ gap check_2de90f02b8fc_31 e :=
  gap_iff check_2de90f02b8fc_31 e
example : tests check_2de90f02b8fc_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第三十六条（节选）　国家机关、企业事业单位以及其他社会组织应当将社会文明规范纳入本单位入职培训、岗位培训内容。
纳入或列入事项
-/
def check_2de90f02b8fc_36 : Rule := ⟨.includeIn "本单位入职培训、岗位培训内容", "国家机关、企业事业单位以及其他社会组织", "社会文明规范"⟩
theorem rule_2de90f02b8fc_36 (e : Evidence) :
    review check_2de90f02b8fc_36 e = .missing ↔ gap check_2de90f02b8fc_36 e :=
  gap_iff check_2de90f02b8fc_36 e
example : tests check_2de90f02b8fc_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第十七条（节选）　市、县人民政府应当建立河道巡查保洁机制，
建立或设立事项
-/
def check_094012389146_17 : Rule := ⟨.establish, "市、县人民政府", "河道巡查保洁机制"⟩
theorem rule_094012389146_17 (e : Evidence) :
    review check_094012389146_17 e = .missing ↔ gap check_094012389146_17 e :=
  gap_iff check_094012389146_17 e
example : tests check_094012389146_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第三十四条（节选）　市、县人民政府应当将河道采砂管理成效纳入河长湖长制考核体系。
纳入或列入事项
-/
def check_094012389146_34 : Rule := ⟨.includeIn "河长湖长制考核体系", "市、县人民政府", "河道采砂管理成效"⟩
theorem rule_094012389146_34 (e : Evidence) :
    review check_094012389146_34 e = .missing ↔ gap check_094012389146_34 e :=
  gap_iff check_094012389146_34 e
example : tests check_094012389146_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第二十五条（节选）　相关行业主管部门应当建立完善红色主题展陈内容和解说词研究审查机制，
建立与健全事项
-/
def check_c4f8dae6f95c_25 : Rule := ⟨.both, "相关行业主管部门", "红色主题展陈内容和解说词研究审查机制"⟩
theorem rule_c4f8dae6f95c_25 (e : Evidence) :
    review check_c4f8dae6f95c_25 e = .missing ↔ gap check_c4f8dae6f95c_25 e :=
  gap_iff check_c4f8dae6f95c_25 e
example : tests check_c4f8dae6f95c_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
