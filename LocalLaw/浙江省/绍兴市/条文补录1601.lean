import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第四条（节选）　市、县（市、区）人民政府应当将人才工作所需经费纳入本级财政预算，
纳入或列入事项
-/
def check_cfb2d66d102a_4 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "人才工作所需经费"⟩
theorem rule_cfb2d66d102a_4 (e : Evidence) :
    review check_cfb2d66d102a_4 e = .missing ↔ gap check_cfb2d66d102a_4 e :=
  gap_iff check_cfb2d66d102a_4 e
example : tests check_cfb2d66d102a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第十三条（节选）　人才引进应当完善市场化引才机制，
健全或完善事项
-/
def check_cfb2d66d102a_13 : Rule := ⟨.improve, "人才引进", "市场化引才机制"⟩
theorem rule_cfb2d66d102a_13 (e : Evidence) :
    review check_cfb2d66d102a_13 e = .missing ↔ gap check_cfb2d66d102a_13 e :=
  gap_iff check_cfb2d66d102a_13 e
example : tests check_cfb2d66d102a_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第十四条（节选）　市、县（市、区）人才工作综合主管部门应当编制发布、定期更新高层次人才分类目录，
编制文件
-/
def check_cfb2d66d102a_14 : Rule := ⟨.compile, "市、县（市、区）人才工作综合主管部门", "发布、定期更新高层次人才分类目录"⟩
theorem rule_cfb2d66d102a_14 (e : Evidence) :
    review check_cfb2d66d102a_14 e = .missing ↔ gap check_cfb2d66d102a_14 e :=
  gap_iff check_cfb2d66d102a_14 e
example : tests check_cfb2d66d102a_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第二十二条（节选）　用人单位应当建立职工培训制度，
建立或设立事项
-/
def check_cfb2d66d102a_22 : Rule := ⟨.establish, "用人单位", "职工培训制度"⟩
theorem rule_cfb2d66d102a_22 (e : Evidence) :
    review check_cfb2d66d102a_22 e = .missing ↔ gap check_cfb2d66d102a_22 e :=
  gap_iff check_cfb2d66d102a_22 e
example : tests check_cfb2d66d102a_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当建立以创新价值、能力、贡献为导向的人才评价体系，
建立或设立事项
-/
def check_cfb2d66d102a_29 : Rule := ⟨.establish, "市、县（市、区）人民政府", "以创新价值、能力、贡献为导向的人才评价体系"⟩
theorem rule_cfb2d66d102a_29 (e : Evidence) :
    review check_cfb2d66d102a_29 e = .missing ↔ gap check_cfb2d66d102a_29 e :=
  gap_iff check_cfb2d66d102a_29 e
example : tests check_cfb2d66d102a_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当建立完善人才激励体系，
建立与健全事项
-/
def check_cfb2d66d102a_36 : Rule := ⟨.both, "市、县（市、区）人民政府", "人才激励体系"⟩
theorem rule_cfb2d66d102a_36 (e : Evidence) :
    review check_cfb2d66d102a_36 e = .missing ↔ gap check_cfb2d66d102a_36 e :=
  gap_iff check_cfb2d66d102a_36 e
example : tests check_cfb2d66d102a_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当健全以政府奖励为导向、用人单位和社会力量奖励为主体的人才奖励体系，
健全或完善事项
-/
def check_cfb2d66d102a_39 : Rule := ⟨.improve, "市、县（市、区）人民政府", "以政府奖励为导向、用人单位和社会力量奖励为主体的人才奖励体系"⟩
theorem rule_cfb2d66d102a_39 (e : Evidence) :
    review check_cfb2d66d102a_39 e = .missing ↔ gap check_cfb2d66d102a_39 e :=
  gap_iff check_cfb2d66d102a_39 e
example : tests check_cfb2d66d102a_39 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当建立符合人才创新规律的科研经费管理办法，
建立或设立事项
-/
def check_cfb2d66d102a_41 : Rule := ⟨.establish, "市、县（市、区）人民政府", "符合人才创新规律的科研经费管理办法"⟩
theorem rule_cfb2d66d102a_41 (e : Evidence) :
    review check_cfb2d66d102a_41 e = .missing ↔ gap check_cfb2d66d102a_41 e :=
  gap_iff check_cfb2d66d102a_41 e
example : tests check_cfb2d66d102a_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第四十六条（节选）　市、县（市、区）人民政府应当建立健全人才守信激励和失信惩戒机制，
建立与健全事项
-/
def check_cfb2d66d102a_46 : Rule := ⟨.both, "市、县（市、区）人民政府", "人才守信激励和失信惩戒机制"⟩
theorem rule_cfb2d66d102a_46 (e : Evidence) :
    review check_cfb2d66d102a_46 e = .missing ↔ gap check_cfb2d66d102a_46 e :=
  gap_iff check_cfb2d66d102a_46 e
example : tests check_cfb2d66d102a_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第十四条（节选）　城市轨道交通建设工程对城市交通可能造成影响的，公安机关交通管理部门应当制定交通疏解方案，
制定文件
-/
def check_1cd8e404c84f_14 : Rule := ⟨.formulate, "城市轨道交通建设工程对城市交通可能造成影响的，公安机关交通管理部门", "交通疏解方案"⟩
theorem rule_1cd8e404c84f_14 (e : Evidence) :
    review check_1cd8e404c84f_14 e = .missing ↔ gap check_1cd8e404c84f_14 e :=
  gap_iff check_1cd8e404c84f_14 e
example : tests check_1cd8e404c84f_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第十九条（节选）　市和区、县（市）人民政府应当制定推广使用清洁能源车辆计划，
制定文件
-/
def check_94a8a79196ed_19 : Rule := ⟨.formulate, "市和区、县（市）人民政府", "推广使用清洁能源车辆计划"⟩
theorem rule_94a8a79196ed_19 (e : Evidence) :
    review check_94a8a79196ed_19 e = .missing ↔ gap check_94a8a79196ed_19 e :=
  gap_iff check_94a8a79196ed_19 e
example : tests check_94a8a79196ed_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第三十条（节选）　市和区、县（市）人民政府应当制定重污染天气应对预案，
制定文件
-/
def check_94a8a79196ed_30 : Rule := ⟨.formulate, "市和区、县（市）人民政府", "重污染天气应对预案"⟩
theorem rule_94a8a79196ed_30 (e : Evidence) :
    review check_94a8a79196ed_30 e = .missing ↔ gap check_94a8a79196ed_30 e :=
  gap_iff check_94a8a79196ed_30 e
example : tests check_94a8a79196ed_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第二十七条（节选）　市和县（市、区）人民政府应当健全养老服务人才引进、激励评价机制，
健全或完善事项
-/
def check_289913d1a614_27 : Rule := ⟨.improve, "市和县（市、区）人民政府", "养老服务人才引进、激励评价机制"⟩
theorem rule_289913d1a614_27 (e : Evidence) :
    review check_289913d1a614_27 e = .missing ↔ gap check_289913d1a614_27 e :=
  gap_iff check_289913d1a614_27 e
example : tests check_289913d1a614_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《绍兴市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b38189b0f90
原文节选
第二十五条（节选）　市和区、县（市）人民政府应当建立健全涵盖生产、流通、消费等领域的各类废弃物源头减量工作机制，
建立与健全事项
-/
def check_a1d6f6b3aecc_25 : Rule := ⟨.both, "市和区、县（市）人民政府", "涵盖生产、流通、消费等领域的各类废弃物源头减量工作机制"⟩
theorem rule_a1d6f6b3aecc_25 (e : Evidence) :
    review check_a1d6f6b3aecc_25 e = .missing ↔ gap check_a1d6f6b3aecc_25 e :=
  gap_iff check_a1d6f6b3aecc_25 e
example : tests check_a1d6f6b3aecc_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第二十一条（节选）　市和区、县（市）人民政府及有关行政主管部门应当建立文明行为表彰奖励制度，
建立或设立事项
-/
def check_77715e9478cf_21 : Rule := ⟨.establish, "市和区、县（市）人民政府及有关行政主管部门", "文明行为表彰奖励制度"⟩
theorem rule_77715e9478cf_21 (e : Evidence) :
    review check_77715e9478cf_21 e = .missing ↔ gap check_77715e9478cf_21 e :=
  gap_iff check_77715e9478cf_21 e
example : tests check_77715e9478cf_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第二十七条（节选）　国家机关、企事业单位、社会团体应当将文明行为规范纳入本单位职业规范要求和岗位培训内容。
纳入或列入事项
-/
def check_77715e9478cf_27 : Rule := ⟨.includeIn "本单位职业规范要求和岗位培训内容", "国家机关、企事业单位、社会团体", "文明行为规范"⟩
theorem rule_77715e9478cf_27 (e : Evidence) :
    review check_77715e9478cf_27 e = .missing ↔ gap check_77715e9478cf_27 e :=
  gap_iff check_77715e9478cf_27 e
example : tests check_77715e9478cf_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第十五条（节选）　市和县（市、区）人民政府应当建立健全饮用水水源生态保护补偿机制，
建立与健全事项
-/
def check_28af1bb4ab61_15 : Rule := ⟨.both, "市和县（市、区）人民政府", "饮用水水源生态保护补偿机制"⟩
theorem rule_28af1bb4ab61_15 (e : Evidence) :
    review check_28af1bb4ab61_15 e = .missing ↔ gap check_28af1bb4ab61_15 e :=
  gap_iff check_28af1bb4ab61_15 e
example : tests check_28af1bb4ab61_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第三十条（节选）　市和县（市、区）人民政府应当将涉及水资源保护的主要指标和措施纳入经济社会发展综合评价体系和各级生态建设考核体系。
纳入或列入事项
-/
def check_28af1bb4ab61_30 : Rule := ⟨.includeIn "经济社会发展综合评价体系和各级生态建设考核体系", "市和县（市、区）人民政府", "涉及水资源保护的主要指标和措施"⟩
theorem rule_28af1bb4ab61_30 (e : Evidence) :
    review check_28af1bb4ab61_30 e = .missing ↔ gap check_28af1bb4ab61_30 e :=
  gap_iff check_28af1bb4ab61_30 e
example : tests check_28af1bb4ab61_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第九条（节选）　市、县（市、区）人民政府应当建立健全浙东唐诗之路文化资源数字化管理机制，
建立与健全事项
-/
def check_4f57cfc90048_9 : Rule := ⟨.both, "市、县（市、区）人民政府", "浙东唐诗之路文化资源数字化管理机制"⟩
theorem rule_4f57cfc90048_9 (e : Evidence) :
    review check_4f57cfc90048_9 e = .missing ↔ gap check_4f57cfc90048_9 e :=
  gap_iff check_4f57cfc90048_9 e
example : tests check_4f57cfc90048_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第四条（节选）　市和县（市、区）人民政府应当将物业管理纳入现代服务业发展规划、社区建设规划和基层治理体系，
纳入或列入事项
-/
def check_c234ef54cf3c_4 : Rule := ⟨.includeIn "现代服务业发展规划、社区建设规划和基层治理体系", "市和县（市、区）人民政府", "物业管理"⟩
theorem rule_c234ef54cf3c_4 (e : Evidence) :
    review check_c234ef54cf3c_4 e = .missing ↔ gap check_c234ef54cf3c_4 e :=
  gap_iff check_c234ef54cf3c_4 e
example : tests check_c234ef54cf3c_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立健全知识产权工作协调机制和责任落实机制，
建立与健全事项
-/
def check_aeebc9a1b2d1_4 : Rule := ⟨.both, "市、县（市、区）人民政府", "知识产权工作协调机制和责任落实机制"⟩
theorem rule_aeebc9a1b2d1_4 (e : Evidence) :
    review check_aeebc9a1b2d1_4 e = .missing ↔ gap check_aeebc9a1b2d1_4 e :=
  gap_iff check_aeebc9a1b2d1_4 e
example : tests check_aeebc9a1b2d1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当建立健全知识产权人才引进和培养机制，
建立与健全事项
-/
def check_aeebc9a1b2d1_32 : Rule := ⟨.both, "市、县（市、区）人民政府", "知识产权人才引进和培养机制"⟩
theorem rule_aeebc9a1b2d1_32 (e : Evidence) :
    review check_aeebc9a1b2d1_32 e = .missing ↔ gap check_aeebc9a1b2d1_32 e :=
  gap_iff check_aeebc9a1b2d1_32 e
example : tests check_aeebc9a1b2d1_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第十二条（节选）　市、县（市、区）人民政府应当将越剧基础设施建设纳入公共文化设施建设规划，
纳入或列入事项
-/
def check_da67583dbcee_12 : Rule := ⟨.includeIn "公共文化设施建设规划", "市、县（市、区）人民政府", "越剧基础设施建设"⟩
theorem rule_da67583dbcee_12 (e : Evidence) :
    review check_da67583dbcee_12 e = .missing ↔ gap check_da67583dbcee_12 e :=
  gap_iff check_da67583dbcee_12 e
example : tests check_da67583dbcee_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当设立越剧保护传承发展专项资金，
建立或设立事项
-/
def check_da67583dbcee_24 : Rule := ⟨.establish, "市、县（市、区）人民政府", "越剧保护传承发展专项资金"⟩
theorem rule_da67583dbcee_24 (e : Evidence) :
    review check_da67583dbcee_24 e = .missing ↔ gap check_da67583dbcee_24 e :=
  gap_iff check_da67583dbcee_24 e
example : tests check_da67583dbcee_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
原文节选
第二十六条（节选）　发展和改革、经济和信息化、公安、生态环境、农业农村、市场监督管理、海关等部门应当建立联动协作机制，
建立或设立事项
-/
def check_6d4f9e0783da_26 : Rule := ⟨.establish, "发展和改革、经济和信息化、公安、生态环境、农业农村、市场监督管理、海关等部门", "联动协作机制"⟩
theorem rule_6d4f9e0783da_26 (e : Evidence) :
    review check_6d4f9e0783da_26 e = .missing ↔ gap check_6d4f9e0783da_26 e :=
  gap_iff check_6d4f9e0783da_26 e
example : tests check_6d4f9e0783da_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
