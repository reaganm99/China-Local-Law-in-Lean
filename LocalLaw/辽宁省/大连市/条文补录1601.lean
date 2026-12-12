import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《大连保税区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e
原文节选
第四条（节选）　管委会应当建立工作人员市场化选聘机制和薪酬分配机制。
建立或设立事项
-/
def check_4b01f9299330_4 : Rule := ⟨.establish, "管委会", "工作人员市场化选聘机制和薪酬分配机制"⟩
theorem rule_4b01f9299330_4 (e : Evidence) :
    review check_4b01f9299330_4 e = .missing ↔ gap check_4b01f9299330_4 e :=
  gap_iff check_4b01f9299330_4 e
example : tests check_4b01f9299330_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连保税区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e
原文节选
第十七条（节选）　保税区应当建立健全适应企业国际化发展需要的创新人才服务体系和国际人才流动制度，
建立与健全事项
-/
def check_4b01f9299330_17 : Rule := ⟨.both, "保税区", "适应企业国际化发展需要的创新人才服务体系和国际人才流动制度"⟩
theorem rule_4b01f9299330_17 (e : Evidence) :
    review check_4b01f9299330_17 e = .missing ↔ gap check_4b01f9299330_17 e :=
  gap_iff check_4b01f9299330_17 e
example : tests check_4b01f9299330_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大连保税区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e
原文节选
第十八条（节选）　保税区应当建立健全改革创新的激励机制、容错纠错机制和考核评价机制。
建立与健全事项
-/
def check_4b01f9299330_18 : Rule := ⟨.both, "保税区", "改革创新的激励机制、容错纠错机制和考核评价机制"⟩
theorem rule_4b01f9299330_18 (e : Evidence) :
    review check_4b01f9299330_18 e = .missing ↔ gap check_4b01f9299330_18 e :=
  gap_iff check_4b01f9299330_18 e
example : tests check_4b01f9299330_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第八条（节选）　管委会应当建立工作人员市场化选聘机制和薪酬分配机制。
建立或设立事项
-/
def check_45c98f39f27d_8 : Rule := ⟨.establish, "管委会", "工作人员市场化选聘机制和薪酬分配机制"⟩
theorem rule_45c98f39f27d_8 (e : Evidence) :
    review check_45c98f39f27d_8 e = .missing ↔ gap check_45c98f39f27d_8 e :=
  gap_iff check_45c98f39f27d_8 e
example : tests check_45c98f39f27d_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第十二条（节选）　管委会应当制定合作创新区发展制造业和服务业的具体指导目录，
制定文件
-/
def check_45c98f39f27d_12 : Rule := ⟨.formulate, "管委会", "合作创新区发展制造业和服务业的具体指导目录"⟩
theorem rule_45c98f39f27d_12 (e : Evidence) :
    review check_45c98f39f27d_12 e = .missing ↔ gap check_45c98f39f27d_12 e :=
  gap_iff check_45c98f39f27d_12 e
example : tests check_45c98f39f27d_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第十三条（节选）　合作创新区应当建立健全绿色低碳发展机制，
建立与健全事项
-/
def check_45c98f39f27d_13 : Rule := ⟨.both, "合作创新区", "绿色低碳发展机制"⟩
theorem rule_45c98f39f27d_13 (e : Evidence) :
    review check_45c98f39f27d_13 e = .missing ↔ gap check_45c98f39f27d_13 e :=
  gap_iff check_45c98f39f27d_13 e
example : tests check_45c98f39f27d_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第二十五条（节选）　合作创新区应当建立改革创新的激励机制、容错纠错机制和考核评价机制。
建立或设立事项
-/
def check_45c98f39f27d_25 : Rule := ⟨.establish, "合作创新区", "改革创新的激励机制、容错纠错机制和考核评价机制"⟩
theorem rule_45c98f39f27d_25 (e : Evidence) :
    review check_45c98f39f27d_25 e = .missing ↔ gap check_45c98f39f27d_25 e :=
  gap_iff check_45c98f39f27d_25 e
example : tests check_45c98f39f27d_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第十五条（节选）　供热单位应当设立用户服务机构，
建立或设立事项
-/
def check_374104cb7bb5_15 : Rule := ⟨.establish, "供热单位", "用户服务机构"⟩
theorem rule_374104cb7bb5_15 (e : Evidence) :
    review check_374104cb7bb5_15 e = .missing ↔ gap check_374104cb7bb5_15 e :=
  gap_iff check_374104cb7bb5_15 e
example : tests check_374104cb7bb5_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第十四条（节选）　本市应当建立历史文化名城保护名录，
建立或设立事项
-/
def check_2028b2c6187d_14 : Rule := ⟨.establish, "本市", "历史文化名城保护名录"⟩
theorem rule_2028b2c6187d_14 (e : Evidence) :
    review check_2028b2c6187d_14 e = .missing ↔ gap check_2028b2c6187d_14 e :=
  gap_iff check_2028b2c6187d_14 e
example : tests check_2028b2c6187d_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第十八条（节选）　历史文化名城、历史文化名镇、历史文化名村、历史文化街区、历史文化风貌区和历史建筑应当编制保护规划，
编制文件
-/
def check_2028b2c6187d_18 : Rule := ⟨.compile, "历史文化名城、历史文化名镇、历史文化名村、历史文化街区、历史文化风貌区和历史建筑", "保护规划"⟩
theorem rule_2028b2c6187d_18 (e : Evidence) :
    review check_2028b2c6187d_18 e = .missing ↔ gap check_2028b2c6187d_18 e :=
  gap_iff check_2028b2c6187d_18 e
example : tests check_2028b2c6187d_18 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第十条（节选）　市、县（市）人民政府自然资源主管部门应当建立并完善国土空间基础信息平台，
建立与健全事项
-/
def check_a10de80f26eb_10 : Rule := ⟨.both, "市、县（市）人民政府自然资源主管部门", "国土空间基础信息平台"⟩
theorem rule_a10de80f26eb_10 (e : Evidence) :
    review check_a10de80f26eb_10 e = .missing ↔ gap check_a10de80f26eb_10 e :=
  gap_iff check_a10de80f26eb_10 e
example : tests check_a10de80f26eb_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第十九条（节选）　本市应当建立国土空间规划动态监测评估预警机制。
建立或设立事项
-/
def check_a10de80f26eb_19 : Rule := ⟨.establish, "本市", "国土空间规划动态监测评估预警机制"⟩
theorem rule_a10de80f26eb_19 (e : Evidence) :
    review check_a10de80f26eb_19 e = .missing ↔ gap check_a10de80f26eb_19 e :=
  gap_iff check_a10de80f26eb_19 e
example : tests check_a10de80f26eb_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第二十九条（节选）　应当建立专用台账，
建立或设立事项
-/
def check_48e1b85af5a7_29 : Rule := ⟨.establish, "", "专用台账"⟩
theorem rule_48e1b85af5a7_29 (e : Evidence) :
    review check_48e1b85af5a7_29 e = .missing ↔ gap check_48e1b85af5a7_29 e :=
  gap_iff check_48e1b85af5a7_29 e
example : tests check_48e1b85af5a7_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第三十九条（节选）　环境卫生主管部门和环境卫生管理机构，应当建立健全环境卫生设施档案制度，
建立与健全事项
-/
def check_48e1b85af5a7_39 : Rule := ⟨.both, "环境卫生主管部门和环境卫生管理机构，", "环境卫生设施档案制度"⟩
theorem rule_48e1b85af5a7_39 (e : Evidence) :
    review check_48e1b85af5a7_39 e = .missing ↔ gap check_48e1b85af5a7_39 e :=
  gap_iff check_48e1b85af5a7_39 e
example : tests check_48e1b85af5a7_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第四十五条（节选）　环境卫生主管部门应当建立健全环境卫生监督管理制度，
建立与健全事项
-/
def check_48e1b85af5a7_45 : Rule := ⟨.both, "环境卫生主管部门", "环境卫生监督管理制度"⟩
theorem rule_48e1b85af5a7_45 (e : Evidence) :
    review check_48e1b85af5a7_45 e = .missing ↔ gap check_48e1b85af5a7_45 e :=
  gap_iff check_48e1b85af5a7_45 e
example : tests check_48e1b85af5a7_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第七条（节选）　各类城市绿地的规划、建设和管理，应当建立完整的城市绿化档案。
建立或设立事项
-/
def check_a3e1d093d421_7 : Rule := ⟨.establish, "各类城市绿地的规划、建设和管理，", "完整的城市绿化档案"⟩
theorem rule_a3e1d093d421_7 (e : Evidence) :
    review check_a3e1d093d421_7 e = .missing ↔ gap check_a3e1d093d421_7 e :=
  gap_iff check_a3e1d093d421_7 e
example : tests check_a3e1d093d421_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第二十九条（节选）　管道和瓶装燃气经营者应当建立燃气用户信息化档案，
建立或设立事项
-/
def check_5f04f24adbbb_29 : Rule := ⟨.establish, "管道和瓶装燃气经营者", "燃气用户信息化档案"⟩
theorem rule_5f04f24adbbb_29 (e : Evidence) :
    review check_5f04f24adbbb_29 e = .missing ↔ gap check_5f04f24adbbb_29 e :=
  gap_iff check_5f04f24adbbb_29 e
example : tests check_5f04f24adbbb_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第三十一条（节选）　使用燃气的企业、单位应当建立健全安全管理制度，
建立与健全事项
-/
def check_5f04f24adbbb_31 : Rule := ⟨.both, "使用燃气的企业、单位", "安全管理制度"⟩
theorem rule_5f04f24adbbb_31 (e : Evidence) :
    review check_5f04f24adbbb_31 e = .missing ↔ gap check_5f04f24adbbb_31 e :=
  gap_iff check_5f04f24adbbb_31 e
example : tests check_5f04f24adbbb_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第十八条（节选）　乡镇人民政府、街道办事处应当健全基层应急管理组织体系，
健全或完善事项
-/
def check_39094a5725f9_18 : Rule := ⟨.improve, "乡镇人民政府、街道办事处", "基层应急管理组织体系"⟩
theorem rule_39094a5725f9_18 (e : Evidence) :
    review check_39094a5725f9_18 e = .missing ↔ gap check_39094a5725f9_18 e :=
  gap_iff check_39094a5725f9_18 e
example : tests check_39094a5725f9_18 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第二十二条（节选）　市及区（市）县人民政府、乡镇人民政府、街道办事处应当建立健全网格化管理服务事项运行机制，
建立与健全事项
-/
def check_39094a5725f9_22 : Rule := ⟨.both, "市及区（市）县人民政府、乡镇人民政府、街道办事处", "网格化管理服务事项运行机制"⟩
theorem rule_39094a5725f9_22 (e : Evidence) :
    review check_39094a5725f9_22 e = .missing ↔ gap check_39094a5725f9_22 e :=
  gap_iff check_39094a5725f9_22 e
example : tests check_39094a5725f9_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第三十七条（节选）　本市应当建立基层社会治理专家库制度，
建立或设立事项
-/
def check_39094a5725f9_37 : Rule := ⟨.establish, "本市", "基层社会治理专家库制度"⟩
theorem rule_39094a5725f9_37 (e : Evidence) :
    review check_39094a5725f9_37 e = .missing ↔ gap check_39094a5725f9_37 e :=
  gap_iff check_39094a5725f9_37 e
example : tests check_39094a5725f9_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第十六条（节选）　生产经营单位应当将安全生产费用纳入年度生产经营计划和财务预算，
纳入或列入事项
-/
def check_a35407d43299_16 : Rule := ⟨.includeIn "年度生产经营计划和财务预算", "生产经营单位", "安全生产费用"⟩
theorem rule_a35407d43299_16 (e : Evidence) :
    review check_a35407d43299_16 e = .missing ↔ gap check_a35407d43299_16 e :=
  gap_iff check_a35407d43299_16 e
example : tests check_a35407d43299_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第十条（节选）　各类产业园区及其他产业聚集区（以下简称产业聚集区）应当制定循环经济发展规划。
制定文件
-/
def check_97356cbeecd9_10 : Rule := ⟨.formulate, "各类产业园区及其他产业聚集区（以下简称产业聚集区）", "循环经济发展规划"⟩
theorem rule_97356cbeecd9_10 (e : Evidence) :
    review check_97356cbeecd9_10 e = .missing ↔ gap check_97356cbeecd9_10 e :=
  gap_iff check_97356cbeecd9_10 e
example : tests check_97356cbeecd9_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第二十一条（节选）　洗车业应当建立水循环利用系统。
建立或设立事项
-/
def check_97356cbeecd9_21 : Rule := ⟨.establish, "洗车业", "水循环利用系统"⟩
theorem rule_97356cbeecd9_21 (e : Evidence) :
    review check_97356cbeecd9_21 e = .missing ↔ gap check_97356cbeecd9_21 e :=
  gap_iff check_97356cbeecd9_21 e
example : tests check_97356cbeecd9_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第三十条（节选）　有关区（市）县人民政府应当建立农村废物回收利用体系，
建立或设立事项
-/
def check_97356cbeecd9_30 : Rule := ⟨.establish, "有关区（市）县人民政府", "农村废物回收利用体系"⟩
theorem rule_97356cbeecd9_30 (e : Evidence) :
    review check_97356cbeecd9_30 e = .missing ↔ gap check_97356cbeecd9_30 e :=
  gap_iff check_97356cbeecd9_30 e
example : tests check_97356cbeecd9_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第十九条（节选）　银行、邮政、通信、医院、公共交通等窗口服务行业应当制定优质服务标准。
制定文件
-/
def check_32261f92ae51_19 : Rule := ⟨.formulate, "银行、邮政、通信、医院、公共交通等窗口服务行业", "优质服务标准"⟩
theorem rule_32261f92ae51_19 (e : Evidence) :
    review check_32261f92ae51_19 e = .missing ↔ gap check_32261f92ae51_19 e :=
  gap_iff check_32261f92ae51_19 e
example : tests check_32261f92ae51_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第三十四条（节选）　国家机关、企业事业单位以及其他社会组织应当将社会文明规范纳入本单位入职培训、岗位培训内容。
纳入或列入事项
-/
def check_32261f92ae51_34 : Rule := ⟨.includeIn "本单位入职培训、岗位培训内容", "国家机关、企业事业单位以及其他社会组织", "社会文明规范"⟩
theorem rule_32261f92ae51_34 (e : Evidence) :
    review check_32261f92ae51_34 e = .missing ↔ gap check_32261f92ae51_34 e :=
  gap_iff check_32261f92ae51_34 e
example : tests check_32261f92ae51_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第十三条（节选）　市及区（市）县旅游主管部门应当制定本行政区域旅游宣传计划，
制定文件
-/
def check_fbac4d2b03b2_13 : Rule := ⟨.formulate, "市及区（市）县旅游主管部门", "本行政区域旅游宣传计划"⟩
theorem rule_fbac4d2b03b2_13 (e : Evidence) :
    review check_fbac4d2b03b2_13 e = .missing ↔ gap check_fbac4d2b03b2_13 e :=
  gap_iff check_fbac4d2b03b2_13 e
example : tests check_fbac4d2b03b2_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第九条（节选）　市及区（市）县应当建立社区、康复机构、残疾人家庭相结合的残疾人康复服务体系，
建立或设立事项
-/
def check_074fdcd7c4ad_9 : Rule := ⟨.establish, "市及区（市）县", "社区、康复机构、残疾人家庭相结合的残疾人康复服务体系"⟩
theorem rule_074fdcd7c4ad_9 (e : Evidence) :
    review check_074fdcd7c4ad_9 e = .missing ↔ gap check_074fdcd7c4ad_9 e :=
  gap_iff check_074fdcd7c4ad_9 e
example : tests check_074fdcd7c4ad_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第三十一条（节选）　市及有关区（市）县人民政府水行政主管部门应当建立水资源承载能力监测预警机制，
建立或设立事项
-/
def check_0e48293ea89e_31 : Rule := ⟨.establish, "市及有关区（市）县人民政府水行政主管部门", "水资源承载能力监测预警机制"⟩
theorem rule_0e48293ea89e_31 (e : Evidence) :
    review check_0e48293ea89e_31 e = .missing ↔ gap check_0e48293ea89e_31 e :=
  gap_iff check_0e48293ea89e_31 e
example : tests check_0e48293ea89e_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文节选
第三条（节选）　法律援助是政府的责任，市及区（市）县人民政府应当将法律援助纳入经济社会发展规划和社会保障体系，
纳入或列入事项
-/
def check_ba7f9f4980ba_3 : Rule := ⟨.includeIn "经济社会发展规划和社会保障体系", "法律援助是政府的责任，市及区（市）县人民政府", "法律援助"⟩
theorem rule_ba7f9f4980ba_3 (e : Evidence) :
    review check_ba7f9f4980ba_3 e = .missing ↔ gap check_ba7f9f4980ba_3 e :=
  gap_iff check_ba7f9f4980ba_3 e
example : tests check_ba7f9f4980ba_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第六十三条（节选）　市物业主管部门应当建立物业服务企业及物业服务项目负责人信用管理制度，
建立或设立事项
-/
def check_588eaf6617b7_63 : Rule := ⟨.establish, "市物业主管部门", "物业服务企业及物业服务项目负责人信用管理制度"⟩
theorem rule_588eaf6617b7_63 (e : Evidence) :
    review check_588eaf6617b7_63 e = .missing ↔ gap check_588eaf6617b7_63 e :=
  gap_iff check_588eaf6617b7_63 e
example : tests check_588eaf6617b7_63 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第三十二条（节选）　市人民政府生活垃圾分类管理主管部门应当制定生活垃圾分类指导目录以及分类投放指南，
制定文件
-/
def check_4f9a76a581cd_32 : Rule := ⟨.formulate, "市人民政府生活垃圾分类管理主管部门", "生活垃圾分类指导目录以及分类投放指南"⟩
theorem rule_4f9a76a581cd_32 (e : Evidence) :
    review check_4f9a76a581cd_32 e = .missing ↔ gap check_4f9a76a581cd_32 e :=
  gap_iff check_4f9a76a581cd_32 e
example : tests check_4f9a76a581cd_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第十九条（节选）　畜禽养殖场、养殖小区、养殖专业户、养殖散户应当建立畜禽养殖污染防治台账。
建立或设立事项
-/
def check_2ee7efad73e6_19 : Rule := ⟨.establish, "畜禽养殖场、养殖小区、养殖专业户、养殖散户", "畜禽养殖污染防治台账"⟩
theorem rule_2ee7efad73e6_19 (e : Evidence) :
    review check_2ee7efad73e6_19 e = .missing ↔ gap check_2ee7efad73e6_19 e :=
  gap_iff check_2ee7efad73e6_19 e
example : tests check_2ee7efad73e6_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第五十五条（节选）　食品药品、安全生产、交通运输、生态环境、产品质量、医疗卫生、劳动保障、工程建设等领域的主管部门应当建立和完善相关从业人员社会信用档案，
建立与健全事项
-/
def check_d15e3820234d_55 : Rule := ⟨.both, "食品药品、安全生产、交通运输、生态环境、产品质量、医疗卫生、劳动保障、工程建设等领域的主管部门", "相关从业人员社会信用档案"⟩
theorem rule_d15e3820234d_55 (e : Evidence) :
    review check_d15e3820234d_55 e = .missing ↔ gap check_d15e3820234d_55 e :=
  gap_iff check_d15e3820234d_55 e
example : tests check_d15e3820234d_55 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第十五条（节选）　市及区（市）县人民政府应当建立助企纾困工作机制，
建立或设立事项
-/
def check_7ac28435bc4a_15 : Rule := ⟨.establish, "市及区（市）县人民政府", "助企纾困工作机制"⟩
theorem rule_7ac28435bc4a_15 (e : Evidence) :
    review check_7ac28435bc4a_15 e = .missing ↔ gap check_7ac28435bc4a_15 e :=
  gap_iff check_7ac28435bc4a_15 e
example : tests check_7ac28435bc4a_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第二十六条（节选）　高新区应当建立项目信息、中介服务信息、统计数据信息等公共信息库，
建立或设立事项
-/
def check_6a15cea3ea74_26 : Rule := ⟨.establish, "高新区", "项目信息、中介服务信息、统计数据信息等公共信息库"⟩
theorem rule_6a15cea3ea74_26 (e : Evidence) :
    review check_6a15cea3ea74_26 e = .missing ↔ gap check_6a15cea3ea74_26 e :=
  gap_iff check_6a15cea3ea74_26 e
example : tests check_6a15cea3ea74_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
