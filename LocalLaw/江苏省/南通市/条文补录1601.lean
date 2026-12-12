import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第四条（节选）　市、县（市、区）人民政府应当将人才发展工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_dc288d5eb02b_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "人才发展工作"⟩
theorem rule_dc288d5eb02b_4 (e : Evidence) :
    review check_dc288d5eb02b_4 e = .missing ↔ gap check_dc288d5eb02b_4 e :=
  gap_iff check_dc288d5eb02b_4 e
example : tests check_dc288d5eb02b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第十条（节选）　市、县（市、区）人民政府应当建立引进人才奖励补贴制度，
建立或设立事项
-/
def check_dc288d5eb02b_10 : Rule := ⟨.establish, "市、县（市、区）人民政府", "引进人才奖励补贴制度"⟩
theorem rule_dc288d5eb02b_10 (e : Evidence) :
    review check_dc288d5eb02b_10 e = .missing ↔ gap check_dc288d5eb02b_10 e :=
  gap_iff check_dc288d5eb02b_10 e
example : tests check_dc288d5eb02b_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第二十六条（节选）　市、县（市、区）人力资源行政主管部门应当建立高层次人才信息库，
建立或设立事项
-/
def check_dc288d5eb02b_26 : Rule := ⟨.establish, "市、县（市、区）人力资源行政主管部门", "高层次人才信息库"⟩
theorem rule_dc288d5eb02b_26 (e : Evidence) :
    review check_dc288d5eb02b_26 e = .missing ↔ gap check_dc288d5eb02b_26 e :=
  gap_iff check_dc288d5eb02b_26 e
example : tests check_dc288d5eb02b_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第十九条（节选）　承办单位应当制定办理方案，
制定文件
-/
def check_c2046ba81427_19 : Rule := ⟨.formulate, "承办单位", "办理方案"⟩
theorem rule_c2046ba81427_19 (e : Evidence) :
    review check_c2046ba81427_19 e = .missing ↔ gap check_c2046ba81427_19 e :=
  gap_iff check_c2046ba81427_19 e
example : tests check_c2046ba81427_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第十四条（节选）　有关部门应当完善容缺受理服务机制，
健全或完善事项
-/
def check_2def7840c361_14 : Rule := ⟨.improve, "有关部门", "容缺受理服务机制"⟩
theorem rule_2def7840c361_14 (e : Evidence) :
    review check_2def7840c361_14 e = .missing ↔ gap check_2def7840c361_14 e :=
  gap_iff check_2def7840c361_14 e
example : tests check_2def7840c361_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第二十条（节选）　市、县（市、区）人民政府以及有关部门应当建立高效、便利的市场主体退出机制，
建立或设立事项
-/
def check_2def7840c361_20 : Rule := ⟨.establish, "市、县（市、区）人民政府以及有关部门", "高效、便利的市场主体退出机制"⟩
theorem rule_2def7840c361_20 (e : Evidence) :
    review check_2def7840c361_20 e = .missing ↔ gap check_2def7840c361_20 e :=
  gap_iff check_2def7840c361_20 e
example : tests check_2def7840c361_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当健全政务服务督查考核机制，
健全或完善事项
-/
def check_2def7840c361_23 : Rule := ⟨.improve, "市、县（市、区）人民政府", "政务服务督查考核机制"⟩
theorem rule_2def7840c361_23 (e : Evidence) :
    review check_2def7840c361_23 e = .missing ↔ gap check_2def7840c361_23 e :=
  gap_iff check_2def7840c361_23 e
example : tests check_2def7840c361_23 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第二十四条（节选）　市、县（市、区）人民政府以及有关部门应当建立健全电子证照归集和应用机制，
建立与健全事项
-/
def check_2def7840c361_24 : Rule := ⟨.both, "市、县（市、区）人民政府以及有关部门", "电子证照归集和应用机制"⟩
theorem rule_2def7840c361_24 (e : Evidence) :
    review check_2def7840c361_24 e = .missing ↔ gap check_2def7840c361_24 e :=
  gap_iff check_2def7840c361_24 e
example : tests check_2def7840c361_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第四十条（节选）　海关、商务、交通、海事、边检等部门应当建立跨部门、跨区域的口岸管理协调机制，
建立或设立事项
-/
def check_2def7840c361_40 : Rule := ⟨.establish, "海关、商务、交通、海事、边检等部门", "跨部门、跨区域的口岸管理协调机制"⟩
theorem rule_2def7840c361_40 (e : Evidence) :
    review check_2def7840c361_40 e = .missing ↔ gap check_2def7840c361_40 e :=
  gap_iff check_2def7840c361_40 e
example : tests check_2def7840c361_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第六十五条（节选）　市、县（市、区）人民政府以及有关部门对营商环境的投诉举报，应当建立统一的调查、处理和反馈闭环工作制度。
建立或设立事项
-/
def check_2def7840c361_65 : Rule := ⟨.establish, "市、县（市、区）人民政府以及有关部门对营商环境的投诉举报，", "统一的调查、处理和反馈闭环工作制度"⟩
theorem rule_2def7840c361_65 (e : Evidence) :
    review check_2def7840c361_65 e = .missing ↔ gap check_2def7840c361_65 e :=
  gap_iff check_2def7840c361_65 e
example : tests check_2def7840c361_65 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第四十条（节选）　市、县级人民政府应当完善旅游基础设施和公共服务体系。
健全或完善事项
-/
def check_b5ae21e98051_40 : Rule := ⟨.improve, "市、县级人民政府", "旅游基础设施和公共服务体系"⟩
theorem rule_b5ae21e98051_40 (e : Evidence) :
    review check_b5ae21e98051_40 e = .missing ↔ gap check_b5ae21e98051_40 e :=
  gap_iff check_b5ae21e98051_40 e
example : tests check_b5ae21e98051_40 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第四十八条（节选）　市、县级人民政府应当健全旅游安全工作责任制，
健全或完善事项
-/
def check_b5ae21e98051_48 : Rule := ⟨.improve, "市、县级人民政府", "旅游安全工作责任制"⟩
theorem rule_b5ae21e98051_48 (e : Evidence) :
    review check_b5ae21e98051_48 e = .missing ↔ gap check_b5ae21e98051_48 e :=
  gap_iff check_b5ae21e98051_48 e
example : tests check_b5ae21e98051_48 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第五十条（节选）　市、县级人民政府应当建立旅游安全预警制度和旅游安全警示信息发布制度。
建立或设立事项
-/
def check_b5ae21e98051_50 : Rule := ⟨.establish, "市、县级人民政府", "旅游安全预警制度和旅游安全警示信息发布制度"⟩
theorem rule_b5ae21e98051_50 (e : Evidence) :
    review check_b5ae21e98051_50 e = .missing ↔ gap check_b5ae21e98051_50 e :=
  gap_iff check_b5ae21e98051_50 e
example : tests check_b5ae21e98051_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第十九条（节选）　市、县级人民政府应当将农村基本养老服务设施和能力建设纳入乡村全面振兴战略规划，
纳入或列入事项
-/
def check_0b0128ef2a8e_19 : Rule := ⟨.includeIn "乡村全面振兴战略规划", "市、县级人民政府", "农村基本养老服务设施和能力建设"⟩
theorem rule_0b0128ef2a8e_19 (e : Evidence) :
    review check_0b0128ef2a8e_19 e = .missing ↔ gap check_0b0128ef2a8e_19 e :=
  gap_iff check_0b0128ef2a8e_19 e
example : tests check_0b0128ef2a8e_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第二十条（节选）　市、县级人民政府应当完善居家社区养老服务政策和基本公共服务体系，
健全或完善事项
-/
def check_0b0128ef2a8e_20 : Rule := ⟨.improve, "市、县级人民政府", "居家社区养老服务政策和基本公共服务体系"⟩
theorem rule_0b0128ef2a8e_20 (e : Evidence) :
    review check_0b0128ef2a8e_20 e = .missing ↔ gap check_0b0128ef2a8e_20 e :=
  gap_iff check_0b0128ef2a8e_20 e
example : tests check_0b0128ef2a8e_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文节选
第三条（节选）　镇人民政府（街道办事处）、开发区（园区）管理机构应当建立房屋安全常态化巡查制度，
建立或设立事项
-/
def check_e2a012d66b7d_3 : Rule := ⟨.establish, "镇人民政府（街道办事处）、开发区（园区）管理机构", "房屋安全常态化巡查制度"⟩
theorem rule_e2a012d66b7d_3 (e : Evidence) :
    review check_e2a012d66b7d_3 e = .missing ↔ gap check_e2a012d66b7d_3 e :=
  gap_iff check_e2a012d66b7d_3 e
example : tests check_e2a012d66b7d_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第二十条（节选）　市、县（市、区）人民政府及其有关部门，精神文明建设指导委员会及其工作机构，应当建立健全工作联动机制，
建立与健全事项
-/
def check_1aff33edb91e_20 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门，精神文明建设指导委员会及其工作机构，", "工作联动机制"⟩
theorem rule_1aff33edb91e_20 (e : Evidence) :
    review check_1aff33edb91e_20 e = .missing ↔ gap check_1aff33edb91e_20 e :=
  gap_iff check_1aff33edb91e_20 e
example : tests check_1aff33edb91e_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第二十八条（节选）　教育主管部门和各级各类学校应当将文明行为教育纳入校本课程体系，
纳入或列入事项
-/
def check_1aff33edb91e_28 : Rule := ⟨.includeIn "校本课程体系", "教育主管部门和各级各类学校", "文明行为教育"⟩
theorem rule_1aff33edb91e_28 (e : Evidence) :
    review check_1aff33edb91e_28 e = .missing ↔ gap check_1aff33edb91e_28 e :=
  gap_iff check_1aff33edb91e_28 e
example : tests check_1aff33edb91e_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当建立文明行为记录制度和激励机制，
建立或设立事项
-/
def check_1aff33edb91e_34 : Rule := ⟨.establish, "市、县（市、区）人民政府", "文明行为记录制度和激励机制"⟩
theorem rule_1aff33edb91e_34 (e : Evidence) :
    review check_1aff33edb91e_34 e = .missing ↔ gap check_1aff33edb91e_34 e :=
  gap_iff check_1aff33edb91e_34 e
example : tests check_1aff33edb91e_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第五十四条（节选）　城市管理、公安机关交通管理等部门应当建立健全信息共享和协作配合机制，
建立与健全事项
-/
def check_ce0b4a0c23b1_54 : Rule := ⟨.both, "城市管理、公安机关交通管理等部门", "信息共享和协作配合机制"⟩
theorem rule_ce0b4a0c23b1_54 (e : Evidence) :
    review check_ce0b4a0c23b1_54 e = .missing ↔ gap check_ce0b4a0c23b1_54 e :=
  gap_iff check_ce0b4a0c23b1_54 e
example : tests check_ce0b4a0c23b1_54 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第三十三条（节选）　市、县级人民政府应当完善社会保障资源应急筹措和联勤联动保障机制，
健全或完善事项
-/
def check_499aab650e6e_33 : Rule := ⟨.improve, "市、县级人民政府", "社会保障资源应急筹措和联勤联动保障机制"⟩
theorem rule_499aab650e6e_33 (e : Evidence) :
    review check_499aab650e6e_33 e = .missing ↔ gap check_499aab650e6e_33 e :=
  gap_iff check_499aab650e6e_33 e
example : tests check_499aab650e6e_33 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第十四条（节选）　市、县级人民政府及其有关部门应当建立优质地理标志培育机制，
建立或设立事项
-/
def check_6d630212b1b1_14 : Rule := ⟨.establish, "市、县级人民政府及其有关部门", "优质地理标志培育机制"⟩
theorem rule_6d630212b1b1_14 (e : Evidence) :
    review check_6d630212b1b1_14 e = .missing ↔ gap check_6d630212b1b1_14 e :=
  gap_iff check_6d630212b1b1_14 e
example : tests check_6d630212b1b1_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第四十七条（节选）　市、县级人民政府及其有关部门应当完善知识产权人才引进、培养、评价、激励机制，
健全或完善事项
-/
def check_6d630212b1b1_47 : Rule := ⟨.improve, "市、县级人民政府及其有关部门", "知识产权人才引进、培养、评价、激励机制"⟩
theorem rule_6d630212b1b1_47 (e : Evidence) :
    review check_6d630212b1b1_47 e = .missing ↔ gap check_6d630212b1b1_47 e :=
  gap_iff check_6d630212b1b1_47 e
example : tests check_6d630212b1b1_47 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当建立创新型企业梯次培育机制，
建立或设立事项
-/
def check_84f95c50e780_34 : Rule := ⟨.establish, "市、县（市、区）人民政府", "创新型企业梯次培育机制"⟩
theorem rule_84f95c50e780_34 (e : Evidence) :
    review check_84f95c50e780_34 e = .missing ↔ gap check_84f95c50e780_34 e :=
  gap_iff check_84f95c50e780_34 e
example : tests check_84f95c50e780_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第四条（节选）　市、县级人民政府应当将质量促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e331550be6ae_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "质量促进工作"⟩
theorem rule_e331550be6ae_4 (e : Evidence) :
    review check_e331550be6ae_4 e = .missing ↔ gap check_e331550be6ae_4 e :=
  gap_iff check_e331550be6ae_4 e
example : tests check_e331550be6ae_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第三十五条（节选）　市、县级人民政府应当建立完善质量督察考核机制，
建立与健全事项
-/
def check_e331550be6ae_35 : Rule := ⟨.both, "市、县级人民政府", "质量督察考核机制"⟩
theorem rule_e331550be6ae_35 (e : Evidence) :
    review check_e331550be6ae_35 e = .missing ↔ gap check_e331550be6ae_35 e :=
  gap_iff check_e331550be6ae_35 e
example : tests check_e331550be6ae_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第二十五条（节选）　在控制保护区内进行第二十四条所列活动，轨道交通经营单位认为可能危害轨道交通设施安全的，建设（作业）单位应当制定轨道交通设施保护方案，
制定文件
-/
def check_512384e65fdf_25 : Rule := ⟨.formulate, "在控制保护区内进行第二十四条所列活动，轨道交通经营单位认为可能危害轨道交通设施安全的，建设（作业）单位", "轨道交通设施保护方案"⟩
theorem rule_512384e65fdf_25 (e : Evidence) :
    review check_512384e65fdf_25 e = .missing ↔ gap check_512384e65fdf_25 e :=
  gap_iff check_512384e65fdf_25 e
example : tests check_512384e65fdf_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
