import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第十三条（节选）　自贸试验区应当建立风险防控和预警体系，
建立或设立事项
-/
def check_717d784f77f3_13 : Rule := ⟨.establish, "自贸试验区", "风险防控和预警体系"⟩
theorem rule_717d784f77f3_13 (e : Evidence) :
    review check_717d784f77f3_13 e = .missing ↔ gap check_717d784f77f3_13 e :=
  gap_iff check_717d784f77f3_13 e
example : tests check_717d784f77f3_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第二十三条（节选）　在区内的海关特殊监管区域，应当建立货物按状态分类监管制度，
建立或设立事项
-/
def check_717d784f77f3_23 : Rule := ⟨.establish, "在区内的海关特殊监管区域，", "货物按状态分类监管制度"⟩
theorem rule_717d784f77f3_23 (e : Evidence) :
    review check_717d784f77f3_23 e = .missing ↔ gap check_717d784f77f3_23 e :=
  gap_iff check_717d784f77f3_23 e
example : tests check_717d784f77f3_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第三十九条（节选）　自贸试验区应当完善推动产业集群发展的体制机制，
健全或完善事项
-/
def check_717d784f77f3_39 : Rule := ⟨.improve, "自贸试验区", "推动产业集群发展的体制机制"⟩
theorem rule_717d784f77f3_39 (e : Evidence) :
    review check_717d784f77f3_39 e = .missing ↔ gap check_717d784f77f3_39 e :=
  gap_iff check_717d784f77f3_39 e
example : tests check_717d784f77f3_39 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第五条（节选）　省、市、县人民政府应当将专利工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c68baed0e66b_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省、市、县人民政府", "专利工作"⟩
theorem rule_c68baed0e66b_5 (e : Evidence) :
    review check_c68baed0e66b_5 e = .missing ↔ gap check_c68baed0e66b_5 e :=
  gap_iff check_c68baed0e66b_5 e
example : tests check_c68baed0e66b_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第七条（节选）　省、市、县人民政府应当设立专利专项资金，
建立或设立事项
-/
def check_c68baed0e66b_7 : Rule := ⟨.establish, "省、市、县人民政府", "专利专项资金"⟩
theorem rule_c68baed0e66b_7 (e : Evidence) :
    review check_c68baed0e66b_7 e = .missing ↔ gap check_c68baed0e66b_7 e :=
  gap_iff check_c68baed0e66b_7 e
example : tests check_c68baed0e66b_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第十四条（节选）　企业、科研机构、高等学校应当完善专利管理制度，
健全或完善事项
-/
def check_c68baed0e66b_14 : Rule := ⟨.improve, "企业、科研机构、高等学校", "专利管理制度"⟩
theorem rule_c68baed0e66b_14 (e : Evidence) :
    review check_c68baed0e66b_14 e = .missing ↔ gap check_c68baed0e66b_14 e :=
  gap_iff check_c68baed0e66b_14 e
example : tests check_c68baed0e66b_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第三条（节选）　省、市、县（含县级市、区，下同）人民政府应当将中医药事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_83c1cf6cfbdb_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省、市、县（含县级市、区，下同）人民政府", "中医药事业"⟩
theorem rule_83c1cf6cfbdb_3 (e : Evidence) :
    review check_83c1cf6cfbdb_3 e = .missing ↔ gap check_83c1cf6cfbdb_3 e :=
  gap_iff check_83c1cf6cfbdb_3 e
example : tests check_83c1cf6cfbdb_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第二十一条（节选）　中医医院应当将中医药信息化建设列入医院建设规划，
纳入或列入事项
-/
def check_83c1cf6cfbdb_21 : Rule := ⟨.includeIn "医院建设规划", "中医医院", "中医药信息化建设"⟩
theorem rule_83c1cf6cfbdb_21 (e : Evidence) :
    review check_83c1cf6cfbdb_21 e = .missing ↔ gap check_83c1cf6cfbdb_21 e :=
  gap_iff check_83c1cf6cfbdb_21 e
example : tests check_83c1cf6cfbdb_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第四十八条（节选）　人力资源和社会保障部门、中医药主管部门等应当完善职称评聘等制度，
健全或完善事项
-/
def check_83c1cf6cfbdb_48 : Rule := ⟨.improve, "人力资源和社会保障部门、中医药主管部门等", "职称评聘等制度"⟩
theorem rule_83c1cf6cfbdb_48 (e : Evidence) :
    review check_83c1cf6cfbdb_48 e = .missing ↔ gap check_83c1cf6cfbdb_48 e :=
  gap_iff check_83c1cf6cfbdb_48 e
example : tests check_83c1cf6cfbdb_48 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第四十九条（节选）　省人力资源和社会保障部门、教育部门、中医药主管部门等应当完善中医药专业技术人员引进机制，
健全或完善事项
-/
def check_83c1cf6cfbdb_49 : Rule := ⟨.improve, "省人力资源和社会保障部门、教育部门、中医药主管部门等", "中医药专业技术人员引进机制"⟩
theorem rule_83c1cf6cfbdb_49 (e : Evidence) :
    review check_83c1cf6cfbdb_49 e = .missing ↔ gap check_83c1cf6cfbdb_49 e :=
  gap_iff check_83c1cf6cfbdb_49 e
example : tests check_83c1cf6cfbdb_49 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第三十五条（节选）　村民委员会、农村集体经济组织应当完善民主决策、管理制度，
健全或完善事项
-/
def check_eb0bbe4c8b6d_35 : Rule := ⟨.improve, "村民委员会、农村集体经济组织", "民主决策、管理制度"⟩
theorem rule_eb0bbe4c8b6d_35 (e : Evidence) :
    review check_eb0bbe4c8b6d_35 e = .missing ↔ gap check_eb0bbe4c8b6d_35 e :=
  gap_iff check_eb0bbe4c8b6d_35 e
example : tests check_eb0bbe4c8b6d_35 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第十二条（节选）　省、市、县人民政府有关部门应当将人力资源服务纳入政府购买服务指导性目录，
纳入或列入事项
-/
def check_7dddee3249dd_12 : Rule := ⟨.includeIn "政府购买服务指导性目录", "省、市、县人民政府有关部门", "人力资源服务"⟩
theorem rule_7dddee3249dd_12 (e : Evidence) :
    review check_7dddee3249dd_12 e = .missing ↔ gap check_7dddee3249dd_12 e :=
  gap_iff check_7dddee3249dd_12 e
example : tests check_7dddee3249dd_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第三十二条（节选）　人力资源服务机构开展人力资源供求信息收集和发布的，应当建立健全信息发布审查和投诉处理机制，
建立与健全事项
-/
def check_7dddee3249dd_32 : Rule := ⟨.both, "人力资源服务机构开展人力资源供求信息收集和发布的，", "信息发布审查和投诉处理机制"⟩
theorem rule_7dddee3249dd_32 (e : Evidence) :
    review check_7dddee3249dd_32 e = .missing ↔ gap check_7dddee3249dd_32 e :=
  gap_iff check_7dddee3249dd_32 e
example : tests check_7dddee3249dd_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第十一条（节选）　国有独资公司、国有资本控股公司应当建立外部董事制度。
建立或设立事项
-/
def check_67cfe99e8bb9_11 : Rule := ⟨.establish, "国有独资公司、国有资本控股公司", "外部董事制度"⟩
theorem rule_67cfe99e8bb9_11 (e : Evidence) :
    review check_67cfe99e8bb9_11 e = .missing ↔ gap check_67cfe99e8bb9_11 e :=
  gap_iff check_67cfe99e8bb9_11 e
example : tests check_67cfe99e8bb9_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第十四条（节选）　国有独资企业、国有独资公司、国有资本控股公司应当建立和完善企业法律顾问制度，
建立与健全事项
-/
def check_67cfe99e8bb9_14 : Rule := ⟨.both, "国有独资企业、国有独资公司、国有资本控股公司", "企业法律顾问制度"⟩
theorem rule_67cfe99e8bb9_14 (e : Evidence) :
    review check_67cfe99e8bb9_14 e = .missing ↔ gap check_67cfe99e8bb9_14 e :=
  gap_iff check_67cfe99e8bb9_14 e
example : tests check_67cfe99e8bb9_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第二十六条（节选）　省、市、县人民政府应当建立和完善国有资本经营预算制度，
建立与健全事项
-/
def check_67cfe99e8bb9_26 : Rule := ⟨.both, "省、市、县人民政府", "国有资本经营预算制度"⟩
theorem rule_67cfe99e8bb9_26 (e : Evidence) :
    review check_67cfe99e8bb9_26 e = .missing ↔ gap check_67cfe99e8bb9_26 e :=
  gap_iff check_67cfe99e8bb9_26 e
example : tests check_67cfe99e8bb9_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第三十一条（节选）　省、市、县人民政府及其国有资产监督管理机构应当完善企业国有资产和国家出资企业信息公开制度，
健全或完善事项
-/
def check_67cfe99e8bb9_31 : Rule := ⟨.improve, "省、市、县人民政府及其国有资产监督管理机构", "企业国有资产和国家出资企业信息公开制度"⟩
theorem rule_67cfe99e8bb9_31 (e : Evidence) :
    review check_67cfe99e8bb9_31 e = .missing ↔ gap check_67cfe99e8bb9_31 e :=
  gap_iff check_67cfe99e8bb9_31 e
example : tests check_67cfe99e8bb9_31 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第九条（节选）　省、市、县人民政府应当将企业订立、履行工资专项集体合同情况列入企业信用监管体系。
纳入或列入事项
-/
def check_872e9c994410_9 : Rule := ⟨.includeIn "企业信用监管体系", "省、市、县人民政府", "企业订立、履行工资专项集体合同情况"⟩
theorem rule_872e9c994410_9 (e : Evidence) :
    review check_872e9c994410_9 e = .missing ↔ gap check_872e9c994410_9 e :=
  gap_iff check_872e9c994410_9 e
example : tests check_872e9c994410_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第四条（节选）　省、市、县（含县级市、区，下同）人民政府应当建立和完善企业合法权益保护工作联席会议制度，
建立与健全事项
-/
def check_53e4e1419acc_4 : Rule := ⟨.both, "省、市、县（含县级市、区，下同）人民政府", "企业合法权益保护工作联席会议制度"⟩
theorem rule_53e4e1419acc_4 (e : Evidence) :
    review check_53e4e1419acc_4 e = .missing ↔ gap check_53e4e1419acc_4 e :=
  gap_iff check_53e4e1419acc_4 e
example : tests check_53e4e1419acc_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第七条（节选）　省、市、县人民政府及其有关部门应当建立政企沟通机制，
建立或设立事项
-/
def check_53e4e1419acc_7 : Rule := ⟨.establish, "省、市、县人民政府及其有关部门", "政企沟通机制"⟩
theorem rule_53e4e1419acc_7 (e : Evidence) :
    review check_53e4e1419acc_7 e = .missing ↔ gap check_53e4e1419acc_7 e :=
  gap_iff check_53e4e1419acc_7 e
example : tests check_53e4e1419acc_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第三条（节选）　省、市、县（含县级市、区，下同）人民政府应当建立协调机制，
建立或设立事项
-/
def check_40647c718fb4_3 : Rule := ⟨.establish, "省、市、县（含县级市、区，下同）人民政府", "协调机制"⟩
theorem rule_40647c718fb4_3 (e : Evidence) :
    review check_40647c718fb4_3 e = .missing ↔ gap check_40647c718fb4_3 e :=
  gap_iff check_40647c718fb4_3 e
example : tests check_40647c718fb4_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第六条（节选）　省、市、县人民政府应当将优化营商环境工作纳入政府绩效考核。
纳入或列入事项
-/
def check_40647c718fb4_6 : Rule := ⟨.includeIn "政府绩效考核", "省、市、县人民政府", "优化营商环境工作"⟩
theorem rule_40647c718fb4_6 (e : Evidence) :
    review check_40647c718fb4_6 e = .missing ↔ gap check_40647c718fb4_6 e :=
  gap_iff check_40647c718fb4_6 e
example : tests check_40647c718fb4_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第五十五条（节选）　省、市、县人民政府及其有关部门应当建立人才培养开发、流动配置、激励保障机制，
建立或设立事项
-/
def check_40647c718fb4_55 : Rule := ⟨.establish, "省、市、县人民政府及其有关部门", "人才培养开发、流动配置、激励保障机制"⟩
theorem rule_40647c718fb4_55 (e : Evidence) :
    review check_40647c718fb4_55 e = .missing ↔ gap check_40647c718fb4_55 e :=
  gap_iff check_40647c718fb4_55 e
example : tests check_40647c718fb4_55 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第二十四条（节选）　全民健身设施管理单位应当建立服务制度，
建立或设立事项
-/
def check_8524f5f043c9_24 : Rule := ⟨.establish, "全民健身设施管理单位", "服务制度"⟩
theorem rule_8524f5f043c9_24 (e : Evidence) :
    review check_8524f5f043c9_24 e = .missing ↔ gap check_8524f5f043c9_24 e :=
  gap_iff check_8524f5f043c9_24 e
example : tests check_8524f5f043c9_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第十四条（节选）　省、市、县人民政府应当将义务兵服现役期间家庭优待和退役士兵经济补助所需经费列入年度财政预算。
纳入或列入事项
-/
def check_766e483c27e4_14 : Rule := ⟨.includeIn "年度财政预算", "省、市、县人民政府", "义务兵服现役期间家庭优待和退役士兵经济补助所需经费"⟩
theorem rule_766e483c27e4_14 (e : Evidence) :
    review check_766e483c27e4_14 e = .missing ↔ gap check_766e483c27e4_14 e :=
  gap_iff check_766e483c27e4_14 e
example : tests check_766e483c27e4_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第四条（节选）　省、市、县（含县级市、区，下同）人民政府应当将养老服务纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_a83ad8cdf931_4 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "省、市、县（含县级市、区，下同）人民政府", "养老服务"⟩
theorem rule_a83ad8cdf931_4 (e : Evidence) :
    review check_a83ad8cdf931_4 e = .missing ↔ gap check_a83ad8cdf931_4 e :=
  gap_iff check_a83ad8cdf931_4 e
example : tests check_a83ad8cdf931_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第十四条（节选）　省、市、县人民政府应当将社区养老服务设施建设纳入城市更新范围，
纳入或列入事项
-/
def check_a83ad8cdf931_14 : Rule := ⟨.includeIn "城市更新范围", "省、市、县人民政府", "社区养老服务设施建设"⟩
theorem rule_a83ad8cdf931_14 (e : Evidence) :
    review check_a83ad8cdf931_14 e = .missing ↔ gap check_a83ad8cdf931_14 e :=
  gap_iff check_a83ad8cdf931_14 e
example : tests check_a83ad8cdf931_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第二十九条（节选）　民政部门应当建立老年人入住兜底保障型养老机构评估和公示制度，
建立或设立事项
-/
def check_a83ad8cdf931_29 : Rule := ⟨.establish, "民政部门", "老年人入住兜底保障型养老机构评估和公示制度"⟩
theorem rule_a83ad8cdf931_29 (e : Evidence) :
    review check_a83ad8cdf931_29 e = .missing ↔ gap check_a83ad8cdf931_29 e :=
  gap_iff check_a83ad8cdf931_29 e
example : tests check_a83ad8cdf931_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第四十四条（节选）　省卫生健康、医疗保障等部门应当完善基层用药制度，
健全或完善事项
-/
def check_a83ad8cdf931_44 : Rule := ⟨.improve, "省卫生健康、医疗保障等部门", "基层用药制度"⟩
theorem rule_a83ad8cdf931_44 (e : Evidence) :
    review check_a83ad8cdf931_44 e = .missing ↔ gap check_a83ad8cdf931_44 e :=
  gap_iff check_a83ad8cdf931_44 e
example : tests check_a83ad8cdf931_44 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第四十六条（节选）　省、市、县人民政府应当建立健全养老服务人才培养、使用、评价和激励机制，
建立与健全事项
-/
def check_a83ad8cdf931_46 : Rule := ⟨.both, "省、市、县人民政府", "养老服务人才培养、使用、评价和激励机制"⟩
theorem rule_a83ad8cdf931_46 (e : Evidence) :
    review check_a83ad8cdf931_46 e = .missing ↔ gap check_a83ad8cdf931_46 e :=
  gap_iff check_a83ad8cdf931_46 e
example : tests check_a83ad8cdf931_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第七条（节选）　公安机关、司法行政部门、人民法院、人民检察院应当将预防和制止家庭暴力纳入业务培训和统计工作，
纳入或列入事项
-/
def check_d7cc887e46a1_7 : Rule := ⟨.includeIn "业务培训和统计工作", "公安机关、司法行政部门、人民法院、人民检察院", "预防和制止家庭暴力"⟩
theorem rule_d7cc887e46a1_7 (e : Evidence) :
    review check_d7cc887e46a1_7 e = .missing ↔ gap check_d7cc887e46a1_7 e :=
  gap_iff check_d7cc887e46a1_7 e
example : tests check_d7cc887e46a1_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文节选
第九条（节选）　沿海、沿边的市、县人民政府应当建立反走私巡防工作制度，
建立或设立事项
-/
def check_cbac84cf4eac_9 : Rule := ⟨.establish, "沿海、沿边的市、县人民政府", "反走私巡防工作制度"⟩
theorem rule_cbac84cf4eac_9 (e : Evidence) :
    review check_cbac84cf4eac_9 e = .missing ↔ gap check_cbac84cf4eac_9 e :=
  gap_iff check_cbac84cf4eac_9 e
example : tests check_cbac84cf4eac_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文节选
第二十条（节选）　省、市、县人民政府应当建立健全反走私综合治理监督员制度，
建立与健全事项
-/
def check_cbac84cf4eac_20 : Rule := ⟨.both, "省、市、县人民政府", "反走私综合治理监督员制度"⟩
theorem rule_cbac84cf4eac_20 (e : Evidence) :
    review check_cbac84cf4eac_20 e = .missing ↔ gap check_cbac84cf4eac_20 e :=
  gap_iff check_cbac84cf4eac_20 e
example : tests check_cbac84cf4eac_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第四十条（节选）　省、市司法行政部门应当建立司法鉴定监管信息化平台，
建立或设立事项
-/
def check_bd4bf52e716e_40 : Rule := ⟨.establish, "省、市司法行政部门", "司法鉴定监管信息化平台"⟩
theorem rule_bd4bf52e716e_40 (e : Evidence) :
    review check_bd4bf52e716e_40 e = .missing ↔ gap check_bd4bf52e716e_40 e :=
  gap_iff check_bd4bf52e716e_40 e
example : tests check_bd4bf52e716e_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第四十一条（节选）　省、市司法行政部门应当建立司法鉴定工作协调机制，
建立或设立事项
-/
def check_bd4bf52e716e_41 : Rule := ⟨.establish, "省、市司法行政部门", "司法鉴定工作协调机制"⟩
theorem rule_bd4bf52e716e_41 (e : Evidence) :
    review check_bd4bf52e716e_41 e = .missing ↔ gap check_bd4bf52e716e_41 e :=
  gap_iff check_bd4bf52e716e_41 e
example : tests check_bd4bf52e716e_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第十条（节选）　省、市、县人民政府应当将固体废物污染环境防治工作纳入国民经济和社会发展规划、生态环境保护规划，
纳入或列入事项
-/
def check_4ccffeecb6d9_10 : Rule := ⟨.includeIn "国民经济和社会发展规划、生态环境保护规划", "省、市、县人民政府", "固体废物污染环境防治工作"⟩
theorem rule_4ccffeecb6d9_10 (e : Evidence) :
    review check_4ccffeecb6d9_10 e = .missing ↔ gap check_4ccffeecb6d9_10 e :=
  gap_iff check_4ccffeecb6d9_10 e
example : tests check_4ccffeecb6d9_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第二十四条（节选）　市、县人民政府应当制定历史遗留工业固体废物消减计划，
制定文件
-/
def check_4ccffeecb6d9_24 : Rule := ⟨.formulate, "市、县人民政府", "历史遗留工业固体废物消减计划"⟩
theorem rule_4ccffeecb6d9_24 (e : Evidence) :
    review check_4ccffeecb6d9_24 e = .missing ↔ gap check_4ccffeecb6d9_24 e :=
  gap_iff check_4ccffeecb6d9_24 e
example : tests check_4ccffeecb6d9_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第四十五条（节选）　农药经营者和农药包装废弃物回收站（点）应当建立农药包装废弃物回收处理台账，
建立或设立事项
-/
def check_4ccffeecb6d9_45 : Rule := ⟨.establish, "农药经营者和农药包装废弃物回收站（点）", "农药包装废弃物回收处理台账"⟩
theorem rule_4ccffeecb6d9_45 (e : Evidence) :
    review check_4ccffeecb6d9_45 e = .missing ↔ gap check_4ccffeecb6d9_45 e :=
  gap_iff check_4ccffeecb6d9_45 e
example : tests check_4ccffeecb6d9_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第二十七条（节选）　对于城市低保户、低保边缘户和其他困难居民，市人民政府应当建立政府热费救助补贴制度。
建立或设立事项
-/
def check_0020b69fd860_27 : Rule := ⟨.establish, "对于城市低保户、低保边缘户和其他困难居民，市人民政府", "政府热费救助补贴制度"⟩
theorem rule_0020b69fd860_27 (e : Evidence) :
    review check_0020b69fd860_27 e = .missing ↔ gap check_0020b69fd860_27 e :=
  gap_iff check_0020b69fd860_27 e
example : tests check_0020b69fd860_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第三十八条（节选）　市、县人民政府及其有关部门应当建立供热燃煤供应工作保障机制，
建立或设立事项
-/
def check_0020b69fd860_38 : Rule := ⟨.establish, "市、县人民政府及其有关部门", "供热燃煤供应工作保障机制"⟩
theorem rule_0020b69fd860_38 (e : Evidence) :
    review check_0020b69fd860_38 e = .missing ↔ gap check_0020b69fd860_38 e :=
  gap_iff check_0020b69fd860_38 e
example : tests check_0020b69fd860_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第七条（节选）　实施城市更新项目建设，应当编制区域更新方案。
编制文件
-/
def check_5989b6e871b5_7 : Rule := ⟨.compile, "实施城市更新项目建设，", "区域更新方案"⟩
theorem rule_5989b6e871b5_7 (e : Evidence) :
    review check_5989b6e871b5_7 e = .missing ↔ gap check_5989b6e871b5_7 e :=
  gap_iff check_5989b6e871b5_7 e
example : tests check_5989b6e871b5_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第九条（节选）　市、县人民政府应当建立健全城市更新公众参与机制，
建立与健全事项
-/
def check_5989b6e871b5_9 : Rule := ⟨.both, "市、县人民政府", "城市更新公众参与机制"⟩
theorem rule_5989b6e871b5_9 (e : Evidence) :
    review check_5989b6e871b5_9 e = .missing ↔ gap check_5989b6e871b5_9 e :=
  gap_iff check_5989b6e871b5_9 e
example : tests check_5989b6e871b5_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第六条（节选）　单位燃气用户应当将燃气安全纳入本单位的安全生产管理工作目标。
纳入或列入事项
-/
def check_94644be9d427_6 : Rule := ⟨.includeIn "本单位的安全生产管理工作目标", "单位燃气用户", "燃气安全"⟩
theorem rule_94644be9d427_6 (e : Evidence) :
    review check_94644be9d427_6 e = .missing ↔ gap check_94644be9d427_6 e :=
  gap_iff check_94644be9d427_6 e
example : tests check_94644be9d427_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第三条（节选）　省、市、县（含县级市、区，下同）人民政府应当将城镇绿化建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6dc80aa549da_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省、市、县（含县级市、区，下同）人民政府", "城镇绿化建设"⟩
theorem rule_6dc80aa549da_3 (e : Evidence) :
    review check_6dc80aa549da_3 e = .missing ↔ gap check_6dc80aa549da_3 e :=
  gap_iff check_6dc80aa549da_3 e
example : tests check_6dc80aa549da_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第二十三条（节选）　水源所在地相关重点水污染物排放单位、供水单位应当编制本单位水源污染事故应急方案，
编制文件
-/
def check_0d76753d5ac8_23 : Rule := ⟨.compile, "水源所在地相关重点水污染物排放单位、供水单位", "本单位水源污染事故应急方案"⟩
theorem rule_0d76753d5ac8_23 (e : Evidence) :
    review check_0d76753d5ac8_23 e = .missing ↔ gap check_0d76753d5ac8_23 e :=
  gap_iff check_0d76753d5ac8_23 e
example : tests check_0d76753d5ac8_23 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第三条（节选）　省、市、县（含县级市、区，下同）人民政府应当建立跨部门、跨行业、跨区域的大数据发展协同推进机制，
建立或设立事项
-/
def check_7cf02a14d973_3 : Rule := ⟨.establish, "省、市、县（含县级市、区，下同）人民政府", "跨部门、跨行业、跨区域的大数据发展协同推进机制"⟩
theorem rule_7cf02a14d973_3 (e : Evidence) :
    review check_7cf02a14d973_3 e = .missing ↔ gap check_7cf02a14d973_3 e :=
  gap_iff check_7cf02a14d973_3 e
example : tests check_7cf02a14d973_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第二十九条（节选）　省、市、县人民政府及其有关部门应当建立支持工业大数据发展的政策体系，
建立或设立事项
-/
def check_7cf02a14d973_29 : Rule := ⟨.establish, "省、市、县人民政府及其有关部门", "支持工业大数据发展的政策体系"⟩
theorem rule_7cf02a14d973_29 (e : Evidence) :
    review check_7cf02a14d973_29 e = .missing ↔ gap check_7cf02a14d973_29 e :=
  gap_iff check_7cf02a14d973_29 e
example : tests check_7cf02a14d973_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第四十五条（节选）　省、市、县人民政府应当设立支持大数据发展专项资金，
建立或设立事项
-/
def check_7cf02a14d973_45 : Rule := ⟨.establish, "省、市、县人民政府", "支持大数据发展专项资金"⟩
theorem rule_7cf02a14d973_45 (e : Evidence) :
    review check_7cf02a14d973_45 e = .missing ↔ gap check_7cf02a14d973_45 e :=
  gap_iff check_7cf02a14d973_45 e
example : tests check_7cf02a14d973_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第二十九条（节选）　省、市人民政府应当制定推进清洁供热实施方案，
制定文件
-/
def check_c35d5f74b45e_29 : Rule := ⟨.formulate, "省、市人民政府", "推进清洁供热实施方案"⟩
theorem rule_c35d5f74b45e_29 (e : Evidence) :
    review check_c35d5f74b45e_29 e = .missing ↔ gap check_c35d5f74b45e_29 e :=
  gap_iff check_c35d5f74b45e_29 e
example : tests check_c35d5f74b45e_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第三十四条（节选）　石化、重点有机化工等工业企业应当建立泄漏检测与修复制度，
建立或设立事项
-/
def check_c35d5f74b45e_34 : Rule := ⟨.establish, "石化、重点有机化工等工业企业", "泄漏检测与修复制度"⟩
theorem rule_c35d5f74b45e_34 (e : Evidence) :
    review check_c35d5f74b45e_34 e = .missing ↔ gap check_c35d5f74b45e_34 e :=
  gap_iff check_c35d5f74b45e_34 e
example : tests check_c35d5f74b45e_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第四十八条（节选）　农业农村、林业草原等部门应当制定农药、化肥减量计划和措施，
制定文件
-/
def check_c35d5f74b45e_48 : Rule := ⟨.formulate, "农业农村、林业草原等部门", "农药、化肥减量计划和措施"⟩
theorem rule_c35d5f74b45e_48 (e : Evidence) :
    review check_c35d5f74b45e_48 e = .missing ↔ gap check_c35d5f74b45e_48 e :=
  gap_iff check_c35d5f74b45e_48 e
example : tests check_c35d5f74b45e_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第五十四条（节选）　省、市、县人民政府应当将重污染天气应对纳入突发事件应急管理体系。
纳入或列入事项
-/
def check_c35d5f74b45e_54 : Rule := ⟨.includeIn "突发事件应急管理体系", "省、市、县人民政府", "重污染天气应对"⟩
theorem rule_c35d5f74b45e_54 (e : Evidence) :
    review check_c35d5f74b45e_54 e = .missing ↔ gap check_c35d5f74b45e_54 e :=
  gap_iff check_c35d5f74b45e_54 e
example : tests check_c35d5f74b45e_54 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第三条（节选）　省、市、县（含县级市、区，下同）人民政府应当将学前教育纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c9f258317277_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省、市、县（含县级市、区，下同）人民政府", "学前教育"⟩
theorem rule_c9f258317277_3 (e : Evidence) :
    review check_c9f258317277_3 e = .missing ↔ gap check_c9f258317277_3 e :=
  gap_iff check_c9f258317277_3 e
example : tests check_c9f258317277_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第三十一条（节选）　幼儿园应当建立家长委员会，
建立或设立事项
-/
def check_c9f258317277_31 : Rule := ⟨.establish, "幼儿园", "家长委员会"⟩
theorem rule_c9f258317277_31 (e : Evidence) :
    review check_c9f258317277_31 e = .missing ↔ gap check_c9f258317277_31 e :=
  gap_iff check_c9f258317277_31 e
example : tests check_c9f258317277_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第三十八条（节选）　省、市、县教育主管部门应当完善学前教育师资培养和培训体系，
健全或完善事项
-/
def check_c9f258317277_38 : Rule := ⟨.improve, "省、市、县教育主管部门", "学前教育师资培养和培训体系"⟩
theorem rule_c9f258317277_38 (e : Evidence) :
    review check_c9f258317277_38 e = .missing ↔ gap check_c9f258317277_38 e :=
  gap_iff check_c9f258317277_38 e
example : tests check_c9f258317277_38 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第四十七条（节选）　负有安全生产监督管理职责的部门，应当建立健全安全生产违法行为信息库，
建立与健全事项
-/
def check_bc112a34703f_47 : Rule := ⟨.both, "负有安全生产监督管理职责的部门，", "安全生产违法行为信息库"⟩
theorem rule_bc112a34703f_47 (e : Evidence) :
    review check_bc112a34703f_47 e = .missing ↔ gap check_bc112a34703f_47 e :=
  gap_iff check_bc112a34703f_47 e
example : tests check_bc112a34703f_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第二十二条（节选）　宗教活动场所应当制定安全事故处理和应急预案，
制定文件
-/
def check_882c7199b59d_22 : Rule := ⟨.formulate, "宗教活动场所", "安全事故处理和应急预案"⟩
theorem rule_882c7199b59d_22 (e : Evidence) :
    review check_882c7199b59d_22 e = .missing ↔ gap check_882c7199b59d_22 e :=
  gap_iff check_882c7199b59d_22 e
example : tests check_882c7199b59d_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第二十三条（节选）　宗教活动场所应当建立健全居住人员管理档案。
建立与健全事项
-/
def check_882c7199b59d_23 : Rule := ⟨.both, "宗教活动场所", "居住人员管理档案"⟩
theorem rule_882c7199b59d_23 (e : Evidence) :
    review check_882c7199b59d_23 e = .missing ↔ gap check_882c7199b59d_23 e :=
  gap_iff check_882c7199b59d_23 e
example : tests check_882c7199b59d_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第二十四条（节选）　县级以上人民政府有关部门应当建立规章制度，
建立或设立事项
-/
def check_2b8f86fdb8d7_24 : Rule := ⟨.establish, "县级以上人民政府有关部门", "规章制度"⟩
theorem rule_2b8f86fdb8d7_24 (e : Evidence) :
    review check_2b8f86fdb8d7_24 e = .missing ↔ gap check_2b8f86fdb8d7_24 e :=
  gap_iff check_2b8f86fdb8d7_24 e
example : tests check_2b8f86fdb8d7_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第二十三条（节选）　县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团应当建立健全代表履职档案，
建立与健全事项
-/
def check_fb49ccef8641_23 : Rule := ⟨.both, "县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团", "代表履职档案"⟩
theorem rule_fb49ccef8641_23 (e : Evidence) :
    review check_fb49ccef8641_23 e = .missing ↔ gap check_fb49ccef8641_23 e :=
  gap_iff check_fb49ccef8641_23 e
example : tests check_fb49ccef8641_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第五十条（节选）　开展专题询问应当制定专题询问方案，
制定文件
-/
def check_2f9819b82902_50 : Rule := ⟨.formulate, "开展专题询问", "专题询问方案"⟩
theorem rule_2f9819b82902_50 (e : Evidence) :
    review check_2f9819b82902_50 e = .missing ↔ gap check_2f9819b82902_50 e :=
  gap_iff check_2f9819b82902_50 e
example : tests check_2f9819b82902_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第三条（节选）　省、市、县人民政府应当将未成年人保护工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_af323d6bc0c2_3 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "省、市、县人民政府", "未成年人保护工作"⟩
theorem rule_af323d6bc0c2_3 (e : Evidence) :
    review check_af323d6bc0c2_3 e = .missing ↔ gap check_af323d6bc0c2_3 e :=
  gap_iff check_af323d6bc0c2_3 e
example : tests check_af323d6bc0c2_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第十条（节选）　市、县人民政府应当建立残疾儿童康复救助制度。
建立或设立事项
-/
def check_2bc7a145b9b5_10 : Rule := ⟨.establish, "市、县人民政府", "残疾儿童康复救助制度"⟩
theorem rule_2bc7a145b9b5_10 (e : Evidence) :
    review check_2bc7a145b9b5_10 e = .missing ↔ gap check_2bc7a145b9b5_10 e :=
  gap_iff check_2bc7a145b9b5_10 e
example : tests check_2bc7a145b9b5_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第二十二条（节选）　文化、体育部门应当将残疾人的文体比赛纳入全民文体活动计划，
纳入或列入事项
-/
def check_2bc7a145b9b5_22 : Rule := ⟨.includeIn "全民文体活动计划", "文化、体育部门", "残疾人的文体比赛"⟩
theorem rule_2bc7a145b9b5_22 (e : Evidence) :
    review check_2bc7a145b9b5_22 e = .missing ↔ gap check_2bc7a145b9b5_22 e :=
  gap_iff check_2bc7a145b9b5_22 e
example : tests check_2bc7a145b9b5_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第四条（节选）　省、市、自治县人民政府应当将《民族区域自治法》和有关法律、法规纳入全民普法教育规划，
纳入或列入事项
-/
def check_4d8ffbd0de34_4 : Rule := ⟨.includeIn "全民普法教育规划", "省、市、自治县人民政府", "《民族区域自治法》和有关法律、法规"⟩
theorem rule_4d8ffbd0de34_4 (e : Evidence) :
    review check_4d8ffbd0de34_4 e = .missing ↔ gap check_4d8ffbd0de34_4 e :=
  gap_iff check_4d8ffbd0de34_4 e
example : tests check_4d8ffbd0de34_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第二十一条（节选）　省、市有关部门应当制定优惠政策，
制定文件
-/
def check_4d8ffbd0de34_21 : Rule := ⟨.formulate, "省、市有关部门", "优惠政策"⟩
theorem rule_4d8ffbd0de34_21 (e : Evidence) :
    review check_4d8ffbd0de34_21 e = .missing ↔ gap check_4d8ffbd0de34_21 e :=
  gap_iff check_4d8ffbd0de34_21 e
example : tests check_4d8ffbd0de34_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第二十五条（节选）　供水单位应当编制供水计划，
编制文件
-/
def check_4f3523a4c652_25 : Rule := ⟨.compile, "供水单位", "供水计划"⟩
theorem rule_4f3523a4c652_25 (e : Evidence) :
    review check_4f3523a4c652_25 e = .missing ↔ gap check_4f3523a4c652_25 e :=
  gap_iff check_4f3523a4c652_25 e
example : tests check_4f3523a4c652_25 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第十六条（节选）　矿山开采必须编制作业规程，
编制文件
-/
def check_8b7aaf407bf8_16 : Rule := ⟨.compile, "矿山开采", "作业规程"⟩
theorem rule_8b7aaf407bf8_16 (e : Evidence) :
    review check_8b7aaf407bf8_16 e = .missing ↔ gap check_8b7aaf407bf8_16 e :=
  gap_iff check_8b7aaf407bf8_16 e
example : tests check_8b7aaf407bf8_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第三十三条（节选）　矿山企业对地表陷落区、排土场、矸石山、尾矿库必须建立检查、维护制度。
建立或设立事项
-/
def check_8b7aaf407bf8_33 : Rule := ⟨.establish, "矿山企业对地表陷落区、排土场、矸石山、尾矿库", "检查、维护制度"⟩
theorem rule_8b7aaf407bf8_33 (e : Evidence) :
    review check_8b7aaf407bf8_33 e = .missing ↔ gap check_8b7aaf407bf8_33 e :=
  gap_iff check_8b7aaf407bf8_33 e
example : tests check_8b7aaf407bf8_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第十四条（节选）　有条件的企业应当建立自己的研究开发机构。
建立或设立事项
-/
def check_6624395082bc_14 : Rule := ⟨.establish, "有条件的企业", "自己的研究开发机构"⟩
theorem rule_6624395082bc_14 (e : Evidence) :
    review check_6624395082bc_14 e = .missing ↔ gap check_6624395082bc_14 e :=
  gap_iff check_6624395082bc_14 e
example : tests check_6624395082bc_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第八条（节选）　沿海地区的县以上人民政府，应当把防御风暴潮纳入本地区的防洪规划，
纳入或列入事项
-/
def check_74cae7631d21_8 : Rule := ⟨.includeIn "本地区的防洪规划", "沿海地区的县以上人民政府，", "防御风暴潮"⟩
theorem rule_74cae7631d21_8 (e : Evidence) :
    review check_74cae7631d21_8 e = .missing ↔ gap check_74cae7631d21_8 e :=
  gap_iff check_74cae7631d21_8 e
example : tests check_74cae7631d21_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第三十三条（节选）　气象站、水文站、雨量站、海洋站及水利工程管理单位，应当建立并完善洪涝灾害监测、预报系统，
建立与健全事项
-/
def check_74cae7631d21_33 : Rule := ⟨.both, "气象站、水文站、雨量站、海洋站及水利工程管理单位，", "洪涝灾害监测、预报系统"⟩
theorem rule_74cae7631d21_33 (e : Evidence) :
    review check_74cae7631d21_33 e = .missing ↔ gap check_74cae7631d21_33 e :=
  gap_iff check_74cae7631d21_33 e
example : tests check_74cae7631d21_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施资源税法授权事项的方案》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e50b04a0e50
原文节选
第九条（节选）　税务机关与自然资源、应急管理、水利等部门应当建立工作配合机制。
建立或设立事项
-/
def check_b2a3ffcb0c1a_9 : Rule := ⟨.establish, "税务机关与自然资源、应急管理、水利等部门", "工作配合机制"⟩
theorem rule_b2a3ffcb0c1a_9 (e : Evidence) :
    review check_b2a3ffcb0c1a_9 e = .missing ↔ gap check_b2a3ffcb0c1a_9 e :=
  gap_iff check_b2a3ffcb0c1a_9 e
example : tests check_b2a3ffcb0c1a_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第四十条（节选）　市、县人民政府应当建立交通、公安、工商等部门联合执法协作机制，
建立或设立事项
-/
def check_88b55be550a7_40 : Rule := ⟨.establish, "市、县人民政府", "交通、公安、工商等部门联合执法协作机制"⟩
theorem rule_88b55be550a7_40 (e : Evidence) :
    review check_88b55be550a7_40 e = .missing ↔ gap check_88b55be550a7_40 e :=
  gap_iff check_88b55be550a7_40 e
example : tests check_88b55be550a7_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第四条（节选）　省、设区的市（以下简称市）、县（含县级市、区，下同）人民政府应当建立促进和规范中介组织发展的管理机制。
建立或设立事项
-/
def check_08781e342b86_4 : Rule := ⟨.establish, "省、设区的市（以下简称市）、县（含县级市、区，下同）人民政府", "促进和规范中介组织发展的管理机制"⟩
theorem rule_08781e342b86_4 (e : Evidence) :
    review check_08781e342b86_4 e = .missing ↔ gap check_08781e342b86_4 e :=
  gap_iff check_08781e342b86_4 e
example : tests check_08781e342b86_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第五条（节选）　开发区应当设立管理机构，
建立或设立事项
-/
def check_520b224087ac_5 : Rule := ⟨.establish, "开发区", "管理机构"⟩
theorem rule_520b224087ac_5 (e : Evidence) :
    review check_520b224087ac_5 e = .missing ↔ gap check_520b224087ac_5 e :=
  gap_iff check_520b224087ac_5 e
example : tests check_520b224087ac_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第十六条（节选）　开发区应当编制权责清单，
编制文件
-/
def check_520b224087ac_16 : Rule := ⟨.compile, "开发区", "权责清单"⟩
theorem rule_520b224087ac_16 (e : Evidence) :
    review check_520b224087ac_16 e = .missing ↔ gap check_520b224087ac_16 e :=
  gap_iff check_520b224087ac_16 e
example : tests check_520b224087ac_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第十七条（节选）　开发区应当建立和完善投资主体多元化、融资渠道多样化、资本管理市场化的运营管理机制。
建立与健全事项
-/
def check_520b224087ac_17 : Rule := ⟨.both, "开发区", "投资主体多元化、融资渠道多样化、资本管理市场化的运营管理机制"⟩
theorem rule_520b224087ac_17 (e : Evidence) :
    review check_520b224087ac_17 e = .missing ↔ gap check_520b224087ac_17 e :=
  gap_iff check_520b224087ac_17 e
example : tests check_520b224087ac_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第三十四条（节选）　开发区应当建立健全投诉协调机制，
建立与健全事项
-/
def check_520b224087ac_34 : Rule := ⟨.both, "开发区", "投诉协调机制"⟩
theorem rule_520b224087ac_34 (e : Evidence) :
    review check_520b224087ac_34 e = .missing ↔ gap check_520b224087ac_34 e :=
  gap_iff check_520b224087ac_34 e
example : tests check_520b224087ac_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第三条（节选）　省、市、县（含县级市、区，下同）人民政府应当将志愿服务事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_64cbf5323ab4_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省、市、县（含县级市、区，下同）人民政府", "志愿服务事业"⟩
theorem rule_64cbf5323ab4_3 (e : Evidence) :
    review check_64cbf5323ab4_3 e = .missing ↔ gap check_64cbf5323ab4_3 e :=
  gap_iff check_64cbf5323ab4_3 e
example : tests check_64cbf5323ab4_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省惩戒严重失信行为规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e00eb5c2c2c
原文节选
第十一条（节选）　省人民政府、省人民检察院、省人民法院应当制定联合惩戒实施办法，
制定文件
-/
def check_57b5101e62f8_11 : Rule := ⟨.formulate, "省人民政府、省人民检察院、省人民法院", "联合惩戒实施办法"⟩
theorem rule_57b5101e62f8_11 (e : Evidence) :
    review check_57b5101e62f8_11 e = .missing ↔ gap check_57b5101e62f8_11 e :=
  gap_iff check_57b5101e62f8_11 e
example : tests check_57b5101e62f8_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第十三条（节选）　从事公共客运、道路运输经营的单位以及大型厂矿，应当建立机动车维修保养制度，
建立或设立事项
-/
def check_0d77b392756f_13 : Rule := ⟨.establish, "从事公共客运、道路运输经营的单位以及大型厂矿，", "机动车维修保养制度"⟩
theorem rule_0d77b392756f_13 (e : Evidence) :
    review check_0d77b392756f_13 e = .missing ↔ gap check_0d77b392756f_13 e :=
  gap_iff check_0d77b392756f_13 e
example : tests check_0d77b392756f_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第二十六条（节选）　县级以上林业行政主管部门应当建立群众举报制度，
建立或设立事项
-/
def check_ad0f5e45c51b_26 : Rule := ⟨.establish, "县级以上林业行政主管部门", "群众举报制度"⟩
theorem rule_ad0f5e45c51b_26 (e : Evidence) :
    review check_ad0f5e45c51b_26 e = .missing ↔ gap check_ad0f5e45c51b_26 e :=
  gap_iff check_ad0f5e45c51b_26 e
example : tests check_ad0f5e45c51b_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第三十二条（节选）　档案馆应当建立馆藏档案数字资源备份制度，
建立或设立事项
-/
def check_d721387f8041_32 : Rule := ⟨.establish, "档案馆", "馆藏档案数字资源备份制度"⟩
theorem rule_d721387f8041_32 (e : Evidence) :
    review check_d721387f8041_32 e = .missing ↔ gap check_d721387f8041_32 e :=
  gap_iff check_d721387f8041_32 e
example : tests check_d721387f8041_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第三十六条（节选）　省、市、县档案主管部门与其他相关部门应当建立执法协作机制，
建立或设立事项
-/
def check_d721387f8041_36 : Rule := ⟨.establish, "省、市、县档案主管部门与其他相关部门", "执法协作机制"⟩
theorem rule_d721387f8041_36 (e : Evidence) :
    review check_d721387f8041_36 e = .missing ↔ gap check_d721387f8041_36 e :=
  gap_iff check_d721387f8041_36 e
example : tests check_d721387f8041_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第三十五条（节选）　教育、科技行政部门应当制定母婴保健教育、科学研究以及科研成果推广计划。
制定文件
-/
def check_e4c371b8f299_35 : Rule := ⟨.formulate, "教育、科技行政部门", "母婴保健教育、科学研究以及科研成果推广计划"⟩
theorem rule_e4c371b8f299_35 (e : Evidence) :
    review check_e4c371b8f299_35 e = .missing ↔ gap check_e4c371b8f299_35 e :=
  gap_iff check_e4c371b8f299_35 e
example : tests check_e4c371b8f299_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第二十条（节选）　教育行政部门、人力资源社会保障部门以及其他有关部门应当建立健全监督管理制度，
建立与健全事项
-/
def check_91b213a26f54_20 : Rule := ⟨.both, "教育行政部门、人力资源社会保障部门以及其他有关部门", "监督管理制度"⟩
theorem rule_91b213a26f54_20 (e : Evidence) :
    review check_91b213a26f54_20 e = .missing ↔ gap check_91b213a26f54_20 e :=
  gap_iff check_91b213a26f54_20 e
example : tests check_91b213a26f54_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文节选
第二十二条（节选）　县级以上渔业行政主管部门应当建立举报制度，
建立或设立事项
-/
def check_24cfc3f36006_22 : Rule := ⟨.establish, "县级以上渔业行政主管部门", "举报制度"⟩
theorem rule_24cfc3f36006_22 (e : Evidence) :
    review check_24cfc3f36006_22 e = .missing ↔ gap check_24cfc3f36006_22 e :=
  gap_iff check_24cfc3f36006_22 e
example : tests check_24cfc3f36006_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第十五条（节选）　水行政主管部门应当建立水利工程勘察、设计、施工、监理等市场主体的信用档案，
建立或设立事项
-/
def check_9e757a629462_15 : Rule := ⟨.establish, "水行政主管部门", "水利工程勘察、设计、施工、监理等市场主体的信用档案"⟩
theorem rule_9e757a629462_15 (e : Evidence) :
    review check_9e757a629462_15 e = .missing ↔ gap check_9e757a629462_15 e :=
  gap_iff check_9e757a629462_15 e
example : tests check_9e757a629462_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第十六条（节选）　省、市、县水行政主管部门应当建立健全监督检查制度，
建立与健全事项
-/
def check_9e757a629462_16 : Rule := ⟨.both, "省、市、县水行政主管部门", "监督检查制度"⟩
theorem rule_9e757a629462_16 (e : Evidence) :
    review check_9e757a629462_16 e = .missing ↔ gap check_9e757a629462_16 e :=
  gap_iff check_9e757a629462_16 e
example : tests check_9e757a629462_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第二十九条（节选）　省、市、县人民政府应当将水土保持生态补偿纳入生态效益补偿制度，
纳入或列入事项
-/
def check_f7223c0aa50d_29 : Rule := ⟨.includeIn "生态效益补偿制度", "省、市、县人民政府", "水土保持生态补偿"⟩
theorem rule_f7223c0aa50d_29 (e : Evidence) :
    review check_f7223c0aa50d_29 e = .missing ↔ gap check_f7223c0aa50d_29 e :=
  gap_iff check_f7223c0aa50d_29 e
example : tests check_f7223c0aa50d_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第三条（节选）　省人民政府应当将水文事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_5448d1d67fce_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省人民政府", "水文事业"⟩
theorem rule_5448d1d67fce_3 (e : Evidence) :
    review check_5448d1d67fce_3 e = .missing ↔ gap check_5448d1d67fce_3 e :=
  gap_iff check_5448d1d67fce_3 e
example : tests check_5448d1d67fce_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第十条（节选）　省、市、县人民政府及其负有水污染防治监督管理职责的部门应当建立完善排污单位环境信用评价制度，
建立与健全事项
-/
def check_759fe2726129_10 : Rule := ⟨.both, "省、市、县人民政府及其负有水污染防治监督管理职责的部门", "排污单位环境信用评价制度"⟩
theorem rule_759fe2726129_10 (e : Evidence) :
    review check_759fe2726129_10 e = .missing ↔ gap check_759fe2726129_10 e :=
  gap_iff check_759fe2726129_10 e
example : tests check_759fe2726129_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第十二条（节选）　教育行政部门应当将水环境保护知识纳入学校教育内容；
纳入或列入事项
-/
def check_759fe2726129_12 : Rule := ⟨.includeIn "学校教育内容", "教育行政部门", "水环境保护知识"⟩
theorem rule_759fe2726129_12 (e : Evidence) :
    review check_759fe2726129_12 e = .missing ↔ gap check_759fe2726129_12 e :=
  gap_iff check_759fe2726129_12 e
example : tests check_759fe2726129_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第四十条（节选）　省、市、县人民政府及其有关部门和可能发生水污染事故的企业事业单位，应当制定水污染事故的应急预案，
制定文件
-/
def check_759fe2726129_40 : Rule := ⟨.formulate, "省、市、县人民政府及其有关部门和可能发生水污染事故的企业事业单位，", "水污染事故的应急预案"⟩
theorem rule_759fe2726129_40 (e : Evidence) :
    review check_759fe2726129_40 e = .missing ↔ gap check_759fe2726129_40 e :=
  gap_iff check_759fe2726129_40 e
example : tests check_759fe2726129_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文节选
第五条（节选）　省、市、县人民政府应当将河长湖长制工作专项经费纳入年度财政预算，
纳入或列入事项
-/
def check_a4039624d036_5 : Rule := ⟨.includeIn "年度财政预算", "省、市、县人民政府", "河长湖长制工作专项经费"⟩
theorem rule_a4039624d036_5 (e : Evidence) :
    review check_a4039624d036_5 e = .missing ↔ gap check_a4039624d036_5 e :=
  gap_iff check_a4039624d036_5 e
example : tests check_a4039624d036_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文节选
第十七条（节选）　省、市、县人民政府应当建立河湖巡查保洁机制，
建立或设立事项
-/
def check_a4039624d036_17 : Rule := ⟨.establish, "省、市、县人民政府", "河湖巡查保洁机制"⟩
theorem rule_a4039624d036_17 (e : Evidence) :
    review check_a4039624d036_17 e = .missing ↔ gap check_a4039624d036_17 e :=
  gap_iff check_a4039624d036_17 e
example : tests check_a4039624d036_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文节选
第二十二条（节选）　省、市、县人民政府应当建立河长湖长制工作考核机制，
建立或设立事项
-/
def check_a4039624d036_22 : Rule := ⟨.establish, "省、市、县人民政府", "河长湖长制工作考核机制"⟩
theorem rule_a4039624d036_22 (e : Evidence) :
    review check_a4039624d036_22 e = .missing ↔ gap check_a4039624d036_22 e :=
  gap_iff check_a4039624d036_22 e
example : tests check_a4039624d036_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第二十四条（节选）　具备条件的法律援助机构应当建立法律援助人员信息库，
建立或设立事项
-/
def check_0d78b7c20544_24 : Rule := ⟨.establish, "具备条件的法律援助机构", "法律援助人员信息库"⟩
theorem rule_0d78b7c20544_24 (e : Evidence) :
    review check_0d78b7c20544_24 e = .missing ↔ gap check_0d78b7c20544_24 e :=
  gap_iff check_0d78b7c20544_24 e
example : tests check_0d78b7c20544_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第十二条（节选）　司法机关、行政执法机关应当建立健全典型案例收集、整理、发布机制，
建立与健全事项
-/
def check_5723ff26baf8_12 : Rule := ⟨.both, "司法机关、行政执法机关", "典型案例收集、整理、发布机制"⟩
theorem rule_5723ff26baf8_12 (e : Evidence) :
    review check_5723ff26baf8_12 e = .missing ↔ gap check_5723ff26baf8_12 e :=
  gap_iff check_5723ff26baf8_12 e
example : tests check_5723ff26baf8_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第二十六条（节选）　文化和旅游、广播电视等部门应当把法治文化建设纳入现代公共文化服务体系，
纳入或列入事项
-/
def check_5723ff26baf8_26 : Rule := ⟨.includeIn "现代公共文化服务体系", "文化和旅游、广播电视等部门", "法治文化建设"⟩
theorem rule_5723ff26baf8_26 (e : Evidence) :
    review check_5723ff26baf8_26 e = .missing ↔ gap check_5723ff26baf8_26 e :=
  gap_iff check_5723ff26baf8_26 e
example : tests check_5723ff26baf8_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第三十二条（节选）　省、市、县人民政府及有关部门应当把法治宣传教育纳入法治政府绩效考核以及精神文明建设、平安辽宁建设考核。
纳入或列入事项
-/
def check_5723ff26baf8_32 : Rule := ⟨.includeIn "法治政府绩效考核以及精神文明建设、平安辽宁建设考核", "省、市、县人民政府及有关部门", "法治宣传教育"⟩
theorem rule_5723ff26baf8_32 (e : Evidence) :
    review check_5723ff26baf8_32 e = .missing ↔ gap check_5723ff26baf8_32 e :=
  gap_iff check_5723ff26baf8_32 e
example : tests check_5723ff26baf8_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第十五条（节选）　经营者应当建立商品进货索证索票制度，
建立或设立事项
-/
def check_7a9adcfda7c8_15 : Rule := ⟨.establish, "经营者", "商品进货索证索票制度"⟩
theorem rule_7a9adcfda7c8_15 (e : Evidence) :
    review check_7a9adcfda7c8_15 e = .missing ↔ gap check_7a9adcfda7c8_15 e :=
  gap_iff check_7a9adcfda7c8_15 e
example : tests check_7a9adcfda7c8_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第十九条（节选）　经营者应当建立消费者个人信息的保密和管理制度，
建立或设立事项
-/
def check_7a9adcfda7c8_19 : Rule := ⟨.establish, "经营者", "消费者个人信息的保密和管理制度"⟩
theorem rule_7a9adcfda7c8_19 (e : Evidence) :
    review check_7a9adcfda7c8_19 e = .missing ↔ gap check_7a9adcfda7c8_19 e :=
  gap_iff check_7a9adcfda7c8_19 e
example : tests check_7a9adcfda7c8_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第三十七条（节选）　省、市、县人民政府应当将湿地保护情况纳入本级人民政府综合绩效评价内容，
纳入或列入事项
-/
def check_bf7631348d3d_37 : Rule := ⟨.includeIn "本级人民政府综合绩效评价内容", "省、市、县人民政府", "湿地保护情况"⟩
theorem rule_bf7631348d3d_37 (e : Evidence) :
    review check_bf7631348d3d_37 e = .missing ↔ gap check_bf7631348d3d_37 e :=
  gap_iff check_bf7631348d3d_37 e
example : tests check_bf7631348d3d_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省牛河梁遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b341cc2086fa9
原文节选
第五条（节选）　省、朝阳市和牛河梁遗址所在地县级人民政府应当将牛河梁遗址的保护纳入国民经济和社会发展规划、国土空间规划。
纳入或列入事项
-/
def check_0d324779ffc9_5 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划", "省、朝阳市和牛河梁遗址所在地县级人民政府", "牛河梁遗址的保护"⟩
theorem rule_0d324779ffc9_5 (e : Evidence) :
    review check_0d324779ffc9_5 e = .missing ↔ gap check_0d324779ffc9_5 e :=
  gap_iff check_0d324779ffc9_5 e
example : tests check_0d324779ffc9_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第四条（节选）　省、市、县（含县级市、区，下同）人民政府应当将物业服务纳入本地区现代服务业发展规划、社区建设和社区治理体系，
纳入或列入事项
-/
def check_c717c743a0b1_4 : Rule := ⟨.includeIn "本地区现代服务业发展规划、社区建设和社区治理体系", "省、市、县（含县级市、区，下同）人民政府", "物业服务"⟩
theorem rule_c717c743a0b1_4 (e : Evidence) :
    review check_c717c743a0b1_4 e = .missing ↔ gap check_c717c743a0b1_4 e :=
  gap_iff check_c717c743a0b1_4 e
example : tests check_c717c743a0b1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第三条（节选）　省、市、县人民政府（含县级市、区，下同）应当将生活饮用水基础设施建设纳入国民经济社会发展规划和城乡规划，
纳入或列入事项
-/
def check_cbdfd8f27e8b_3 : Rule := ⟨.includeIn "国民经济社会发展规划和城乡规划", "省、市、县人民政府（含县级市、区，下同）", "生活饮用水基础设施建设"⟩
theorem rule_cbdfd8f27e8b_3 (e : Evidence) :
    review check_cbdfd8f27e8b_3 e = .missing ↔ gap check_cbdfd8f27e8b_3 e :=
  gap_iff check_cbdfd8f27e8b_3 e
example : tests check_cbdfd8f27e8b_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第七条（节选）　电信业务经营者所设立的互联互通工作机构，应当建立正常的工作联系制度，
建立或设立事项
-/
def check_d7c453eee350_7 : Rule := ⟨.establish, "电信业务经营者所设立的互联互通工作机构，", "正常的工作联系制度"⟩
theorem rule_d7c453eee350_7 (e : Evidence) :
    review check_d7c453eee350_7 e = .missing ↔ gap check_d7c453eee350_7 e :=
  gap_iff check_d7c453eee350_7 e
example : tests check_d7c453eee350_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第二十一条（节选）　县以上人民政府应当将电信设施建设和发展纳入本行政区域国民经济和社会发展规划、城乡规划、土地利用总体规划。
纳入或列入事项
-/
def check_d7c453eee350_21 : Rule := ⟨.includeIn "本行政区域国民经济和社会发展规划、城乡规划、土地利用总体规划", "县以上人民政府", "电信设施建设和发展"⟩
theorem rule_d7c453eee350_21 (e : Evidence) :
    review check_d7c453eee350_21 e = .missing ↔ gap check_d7c453eee350_21 e :=
  gap_iff check_d7c453eee350_21 e
example : tests check_d7c453eee350_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第三十七条（节选）　省、市、县人民政府应当建立健全电梯重大事故隐患督办制度，
建立与健全事项
-/
def check_e5f1bc90fe6c_37 : Rule := ⟨.both, "省、市、县人民政府", "电梯重大事故隐患督办制度"⟩
theorem rule_e5f1bc90fe6c_37 (e : Evidence) :
    review check_e5f1bc90fe6c_37 e = .missing ↔ gap check_e5f1bc90fe6c_37 e :=
  gap_iff check_e5f1bc90fe6c_37 e
example : tests check_e5f1bc90fe6c_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第三十八条（节选）　省、市、县人民政府应当将电梯应急救援纳入本级政府突发事件应急救援体系，
纳入或列入事项
-/
def check_e5f1bc90fe6c_38 : Rule := ⟨.includeIn "本级政府突发事件应急救援体系", "省、市、县人民政府", "电梯应急救援"⟩
theorem rule_e5f1bc90fe6c_38 (e : Evidence) :
    review check_e5f1bc90fe6c_38 e = .missing ↔ gap check_e5f1bc90fe6c_38 e :=
  gap_iff check_e5f1bc90fe6c_38 e
example : tests check_e5f1bc90fe6c_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第二十二条（节选）　畜禽屠宰厂（点）应当建立畜禽产品召回制度，
建立或设立事项
-/
def check_95a90ad40c50_22 : Rule := ⟨.establish, "畜禽屠宰厂（点）", "畜禽产品召回制度"⟩
theorem rule_95a90ad40c50_22 (e : Evidence) :
    review check_95a90ad40c50_22 e = .missing ↔ gap check_95a90ad40c50_22 e :=
  gap_iff check_95a90ad40c50_22 e
example : tests check_95a90ad40c50_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第三十二条（节选）　省、市、县人民政府应当建立畜禽产品质量安全有奖举报制度。
建立或设立事项
-/
def check_95a90ad40c50_32 : Rule := ⟨.establish, "省、市、县人民政府", "畜禽产品质量安全有奖举报制度"⟩
theorem rule_95a90ad40c50_32 (e : Evidence) :
    review check_95a90ad40c50_32 e = .missing ↔ gap check_95a90ad40c50_32 e :=
  gap_iff check_95a90ad40c50_32 e
example : tests check_95a90ad40c50_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第二十七条（节选）　畜禽定点屠宰厂、点应当建立产品召回制度，
建立或设立事项
-/
def check_c7178334f4ab_27 : Rule := ⟨.establish, "畜禽定点屠宰厂、点", "产品召回制度"⟩
theorem rule_c7178334f4ab_27 (e : Evidence) :
    review check_c7178334f4ab_27 e = .missing ↔ gap check_c7178334f4ab_27 e :=
  gap_iff check_c7178334f4ab_27 e
example : tests check_c7178334f4ab_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第二十九条（节选）　畜禽定点屠宰厂、点应当建立信息报送制度，
建立或设立事项
-/
def check_c7178334f4ab_29 : Rule := ⟨.establish, "畜禽定点屠宰厂、点", "信息报送制度"⟩
theorem rule_c7178334f4ab_29 (e : Evidence) :
    review check_c7178334f4ab_29 e = .missing ↔ gap check_c7178334f4ab_29 e :=
  gap_iff check_c7178334f4ab_29 e
example : tests check_c7178334f4ab_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第六条（节选）　省、市、县人民政府应当将矛盾纠纷多元预防化解工作纳入法治政府建设规划，
纳入或列入事项
-/
def check_6eb7027b236e_6 : Rule := ⟨.includeIn "法治政府建设规划", "省、市、县人民政府", "矛盾纠纷多元预防化解工作"⟩
theorem rule_6eb7027b236e_6 (e : Evidence) :
    review check_6eb7027b236e_6 e = .missing ↔ gap check_6eb7027b236e_6 e :=
  gap_iff check_6eb7027b236e_6 e
example : tests check_6eb7027b236e_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第十三条（节选）　市、县人民政府及其发展改革、市场监管、地方金融监管、驻辽金融机构等部门应当完善社会信用体系，
健全或完善事项
-/
def check_6eb7027b236e_13 : Rule := ⟨.improve, "市、县人民政府及其发展改革、市场监管、地方金融监管、驻辽金融机构等部门", "社会信用体系"⟩
theorem rule_6eb7027b236e_13 (e : Evidence) :
    review check_6eb7027b236e_13 e = .missing ↔ gap check_6eb7027b236e_13 e :=
  gap_iff check_6eb7027b236e_13 e
example : tests check_6eb7027b236e_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第二十六条（节选）　市、县人民政府应当建立矛盾纠纷集中排查、专项排查和经常性排查相结合的排查预警工作制度。
建立或设立事项
-/
def check_6eb7027b236e_26 : Rule := ⟨.establish, "市、县人民政府", "矛盾纠纷集中排查、专项排查和经常性排查相结合的排查预警工作制度"⟩
theorem rule_6eb7027b236e_26 (e : Evidence) :
    review check_6eb7027b236e_26 e = .missing ↔ gap check_6eb7027b236e_26 e :=
  gap_iff check_6eb7027b236e_26 e
example : tests check_6eb7027b236e_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第三十八条（节选）　人民法院应当建立诉讼与非诉讼对接平台，
建立或设立事项
-/
def check_6eb7027b236e_38 : Rule := ⟨.establish, "人民法院", "诉讼与非诉讼对接平台"⟩
theorem rule_6eb7027b236e_38 (e : Evidence) :
    review check_6eb7027b236e_38 e = .missing ↔ gap check_6eb7027b236e_38 e :=
  gap_iff check_6eb7027b236e_38 e
example : tests check_6eb7027b236e_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第二十五条（节选）　企业、高等院校、科研机构应当建立健全知识产权保护机制，
建立与健全事项
-/
def check_250f920bf3a6_25 : Rule := ⟨.both, "企业、高等院校、科研机构", "知识产权保护机制"⟩
theorem rule_250f920bf3a6_25 (e : Evidence) :
    review check_250f920bf3a6_25 e = .missing ↔ gap check_250f920bf3a6_25 e :=
  gap_iff check_250f920bf3a6_25 e
example : tests check_250f920bf3a6_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第三十一条（节选）　商业秘密权利人应当建立健全商业秘密管理制度，
建立与健全事项
-/
def check_250f920bf3a6_31 : Rule := ⟨.both, "商业秘密权利人", "商业秘密管理制度"⟩
theorem rule_250f920bf3a6_31 (e : Evidence) :
    review check_250f920bf3a6_31 e = .missing ↔ gap check_250f920bf3a6_31 e :=
  gap_iff check_250f920bf3a6_31 e
example : tests check_250f920bf3a6_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第五条（节选）　省、市、县人民政府有关部门应当将矿山企业履行生态环境恢复治理义务的情况纳入企业信用评价体系。
纳入或列入事项
-/
def check_df5549b40c7b_5 : Rule := ⟨.includeIn "企业信用评价体系", "省、市、县人民政府有关部门", "矿山企业履行生态环境恢复治理义务的情况"⟩
theorem rule_df5549b40c7b_5 (e : Evidence) :
    review check_df5549b40c7b_5 e = .missing ↔ gap check_df5549b40c7b_5 e :=
  gap_iff check_df5549b40c7b_5 e
example : tests check_df5549b40c7b_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第二十三条（节选）　矿山企业应当建立生态环境保护管理台账，
建立或设立事项
-/
def check_df5549b40c7b_23 : Rule := ⟨.establish, "矿山企业", "生态环境保护管理台账"⟩
theorem rule_df5549b40c7b_23 (e : Evidence) :
    review check_df5549b40c7b_23 e = .missing ↔ gap check_df5549b40c7b_23 e :=
  gap_iff check_df5549b40c7b_23 e
example : tests check_df5549b40c7b_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第二十六条（节选）　矿山企业应当建立生态环境保护责任制度，
建立或设立事项
-/
def check_df5549b40c7b_26 : Rule := ⟨.establish, "矿山企业", "生态环境保护责任制度"⟩
theorem rule_df5549b40c7b_26 (e : Evidence) :
    review check_df5549b40c7b_26 e = .missing ↔ gap check_df5549b40c7b_26 e :=
  gap_iff check_df5549b40c7b_26 e
example : tests check_df5549b40c7b_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第二十条（节选）　有关部门和单位应当建立健全本系统、本行业信用分级分类管理制度，
建立与健全事项
-/
def check_3605e77d032a_20 : Rule := ⟨.both, "有关部门和单位", "本系统、本行业信用分级分类管理制度"⟩
theorem rule_3605e77d032a_20 (e : Evidence) :
    review check_3605e77d032a_20 e = .missing ↔ gap check_3605e77d032a_20 e :=
  gap_iff check_3605e77d032a_20 e
example : tests check_3605e77d032a_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第四十八条（节选）　省、市、县人民政府和司法机关应当建立政务失信、司法领域失信行为责任追究制度。
建立或设立事项
-/
def check_3605e77d032a_48 : Rule := ⟨.establish, "省、市、县人民政府和司法机关", "政务失信、司法领域失信行为责任追究制度"⟩
theorem rule_3605e77d032a_48 (e : Evidence) :
    review check_3605e77d032a_48 e = .missing ↔ gap check_3605e77d032a_48 e :=
  gap_iff check_3605e77d032a_48 e
example : tests check_3605e77d032a_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第四十条（节选）　省、市、县人民政府和有关部门应当建立禁毒举报奖励和保护制度，
建立或设立事项
-/
def check_cb6b65fc9be5_40 : Rule := ⟨.establish, "省、市、县人民政府和有关部门", "禁毒举报奖励和保护制度"⟩
theorem rule_cb6b65fc9be5_40 (e : Evidence) :
    review check_cb6b65fc9be5_40 e = .missing ↔ gap check_cb6b65fc9be5_40 e :=
  gap_iff check_cb6b65fc9be5_40 e
example : tests check_cb6b65fc9be5_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第五条（节选）　省、市、县人民政府应当将科协工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a273af02f0cb_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省、市、县人民政府", "科协工作"⟩
theorem rule_a273af02f0cb_5 (e : Evidence) :
    review check_a273af02f0cb_5 e = .missing ↔ gap check_a273af02f0cb_5 e :=
  gap_iff check_a273af02f0cb_5 e
example : tests check_a273af02f0cb_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第九条（节选）　省、市、县人民政府应当制定预防与处置突发事件的总体应急预案、专项应急预案，
制定文件
-/
def check_d8ce8b1f2201_9 : Rule := ⟨.formulate, "省、市、县人民政府", "预防与处置突发事件的总体应急预案、专项应急预案"⟩
theorem rule_d8ce8b1f2201_9 (e : Evidence) :
    review check_d8ce8b1f2201_9 e = .missing ↔ gap check_d8ce8b1f2201_9 e :=
  gap_iff check_d8ce8b1f2201_9 e
example : tests check_d8ce8b1f2201_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第十三条（节选）　省、市、县人民政府应当建立突发事件信息收集、识别、评估和突发事件预防、控制、督查等制度。
建立或设立事项
-/
def check_d8ce8b1f2201_13 : Rule := ⟨.establish, "省、市、县人民政府", "突发事件信息收集、识别、评估和突发事件预防、控制、督查等制度"⟩
theorem rule_d8ce8b1f2201_13 (e : Evidence) :
    review check_d8ce8b1f2201_13 e = .missing ↔ gap check_d8ce8b1f2201_13 e :=
  gap_iff check_d8ce8b1f2201_13 e
example : tests check_d8ce8b1f2201_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第二十二条（节选）　省、市、县人民政府应当将应急资金列入本级财政预算，
纳入或列入事项
-/
def check_d8ce8b1f2201_22 : Rule := ⟨.includeIn "本级财政预算", "省、市、县人民政府", "应急资金"⟩
theorem rule_d8ce8b1f2201_22 (e : Evidence) :
    review check_d8ce8b1f2201_22 e = .missing ↔ gap check_d8ce8b1f2201_22 e :=
  gap_iff check_d8ce8b1f2201_22 e
example : tests check_d8ce8b1f2201_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
原文节选
第三条（节选）　财政部门应当将精神卫生专项资金列入本级财政预算，
纳入或列入事项
-/
def check_d502d5820df7_3 : Rule := ⟨.includeIn "本级财政预算", "财政部门", "精神卫生专项资金"⟩
theorem rule_d502d5820df7_3 (e : Evidence) :
    review check_d502d5820df7_3 e = .missing ↔ gap check_d502d5820df7_3 e :=
  gap_iff check_d502d5820df7_3 e
example : tests check_d502d5820df7_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
原文节选
第五条（节选）　卫生健康部门应当将精神障碍预防、诊断、治疗、康复知识教育纳入全科医师培养大纲和非精神科执业医师继续教育内容，
纳入或列入事项
-/
def check_d502d5820df7_5 : Rule := ⟨.includeIn "全科医师培养大纲和非精神科执业医师继续教育内容", "卫生健康部门", "精神障碍预防、诊断、治疗、康复知识教育"⟩
theorem rule_d502d5820df7_5 (e : Evidence) :
    review check_d502d5820df7_5 e = .missing ↔ gap check_d502d5820df7_5 e :=
  gap_iff check_d502d5820df7_5 e
example : tests check_d502d5820df7_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第五条（节选）　省、市、县人民政府应当将绿色建筑监督管理工作经费纳入本级财政预算。
纳入或列入事项
-/
def check_bed2fa4b6c06_5 : Rule := ⟨.includeIn "本级财政预算", "省、市、县人民政府", "绿色建筑监督管理工作经费"⟩
theorem rule_bed2fa4b6c06_5 (e : Evidence) :
    review check_bed2fa4b6c06_5 e = .missing ↔ gap check_bed2fa4b6c06_5 e :=
  gap_iff check_bed2fa4b6c06_5 e
example : tests check_bed2fa4b6c06_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第十五条（节选）　施工单位应当编制绿色建筑专项施工方案，
编制文件
-/
def check_bed2fa4b6c06_15 : Rule := ⟨.compile, "施工单位", "绿色建筑专项施工方案"⟩
theorem rule_bed2fa4b6c06_15 (e : Evidence) :
    review check_bed2fa4b6c06_15 e = .missing ↔ gap check_bed2fa4b6c06_15 e :=
  gap_iff check_bed2fa4b6c06_15 e
example : tests check_bed2fa4b6c06_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第五条（节选）　省、市、县（含县级市、区，下同）人民政府应当建立健全保障老年人权益的各项制度，
建立与健全事项
-/
def check_02b3454c6206_5 : Rule := ⟨.both, "省、市、县（含县级市、区，下同）人民政府", "保障老年人权益的各项制度"⟩
theorem rule_02b3454c6206_5 (e : Evidence) :
    review check_02b3454c6206_5 e = .missing ↔ gap check_02b3454c6206_5 e :=
  gap_iff check_02b3454c6206_5 e
example : tests check_02b3454c6206_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第六条（节选）　省、市、县人民政府应当将老龄事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_02b3454c6206_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省、市、县人民政府", "老龄事业"⟩
theorem rule_02b3454c6206_6 (e : Evidence) :
    review check_02b3454c6206_6 e = .missing ↔ gap check_02b3454c6206_6 e :=
  gap_iff check_02b3454c6206_6 e
example : tests check_02b3454c6206_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第二十三条（节选）　省、市、县人民政府应当建立和完善计划生育家庭老年人扶助制度。
建立与健全事项
-/
def check_02b3454c6206_23 : Rule := ⟨.both, "省、市、县人民政府", "计划生育家庭老年人扶助制度"⟩
theorem rule_02b3454c6206_23 (e : Evidence) :
    review check_02b3454c6206_23 e = .missing ↔ gap check_02b3454c6206_23 e :=
  gap_iff check_02b3454c6206_23 e
example : tests check_02b3454c6206_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第三十三条（节选）　省、市、县人民政府应当将老年医疗保健纳入基层医疗卫生服务体系。
纳入或列入事项
-/
def check_02b3454c6206_33 : Rule := ⟨.includeIn "基层医疗卫生服务体系", "省、市、县人民政府", "老年医疗保健"⟩
theorem rule_02b3454c6206_33 (e : Evidence) :
    review check_02b3454c6206_33 e = .missing ↔ gap check_02b3454c6206_33 e :=
  gap_iff check_02b3454c6206_33 e
example : tests check_02b3454c6206_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
