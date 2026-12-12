import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第二十条（节选）　市、县（市、区）人民政府政务服务中心应当设立统一的工程建设项目审批综合服务窗口。
建立或设立事项
-/
def check_6712f5221ae7_20 : Rule := ⟨.establish, "市、县（市、区）人民政府政务服务中心", "统一的工程建设项目审批综合服务窗口"⟩
theorem rule_6712f5221ae7_20 (e : Evidence) :
    review check_6712f5221ae7_20 e = .missing ↔ gap check_6712f5221ae7_20 e :=
  gap_iff check_6712f5221ae7_20 e
example : tests check_6712f5221ae7_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第十九条（节选）　市、县（市、区）人民政府民政部门、乡镇人民政府、街道办事处应当建立特殊困难老年人巡访制度。
建立或设立事项
-/
def check_f491f052fffd_19 : Rule := ⟨.establish, "市、县（市、区）人民政府民政部门、乡镇人民政府、街道办事处", "特殊困难老年人巡访制度"⟩
theorem rule_f491f052fffd_19 (e : Evidence) :
    review check_f491f052fffd_19 e = .missing ↔ gap check_f491f052fffd_19 e :=
  gap_iff check_f491f052fffd_19 e
example : tests check_f491f052fffd_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第二十四条（节选）　县（市、区）人民政府和有关部门应当将失能老年人家庭成员照护培训纳入政府购买养老服务目录，
纳入或列入事项
-/
def check_f491f052fffd_24 : Rule := ⟨.includeIn "政府购买养老服务目录", "县（市、区）人民政府和有关部门", "失能老年人家庭成员照护培训"⟩
theorem rule_f491f052fffd_24 (e : Evidence) :
    review check_f491f052fffd_24 e = .missing ↔ gap check_f491f052fffd_24 e :=
  gap_iff check_f491f052fffd_24 e
example : tests check_f491f052fffd_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当建立健全老年教育网络，
建立与健全事项
-/
def check_f491f052fffd_38 : Rule := ⟨.both, "市、县（市、区）人民政府", "老年教育网络"⟩
theorem rule_f491f052fffd_38 (e : Evidence) :
    review check_f491f052fffd_38 e = .missing ↔ gap check_f491f052fffd_38 e :=
  gap_iff check_f491f052fffd_38 e
example : tests check_f491f052fffd_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第四十条（节选）　市人民政府民政部门应当建立全市统一的智慧养老服务平台，
建立或设立事项
-/
def check_f491f052fffd_40 : Rule := ⟨.establish, "市人民政府民政部门", "全市统一的智慧养老服务平台"⟩
theorem rule_f491f052fffd_40 (e : Evidence) :
    review check_f491f052fffd_40 e = .missing ↔ gap check_f491f052fffd_40 e :=
  gap_iff check_f491f052fffd_40 e
example : tests check_f491f052fffd_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第四十四条（节选）　市、县（市、区）人民政府民政部门、卫生健康部门应当将医养结合服务纳入医疗卫生行业、养老服务行业综合监管和质量工作考核内容，
纳入或列入事项
-/
def check_f491f052fffd_44 : Rule := ⟨.includeIn "医疗卫生行业、养老服务行业综合监管和质量工作考核内容", "市、县（市、区）人民政府民政部门、卫生健康部门", "医养结合服务"⟩
theorem rule_f491f052fffd_44 (e : Evidence) :
    review check_f491f052fffd_44 e = .missing ↔ gap check_f491f052fffd_44 e :=
  gap_iff check_f491f052fffd_44 e
example : tests check_f491f052fffd_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第四十八条（节选）　市、县（市、区）人民政府民政部门应当建立养老服务举报投诉制度，
建立或设立事项
-/
def check_f491f052fffd_48 : Rule := ⟨.establish, "市、县（市、区）人民政府民政部门", "养老服务举报投诉制度"⟩
theorem rule_f491f052fffd_48 (e : Evidence) :
    review check_f491f052fffd_48 e = .missing ↔ gap check_f491f052fffd_48 e :=
  gap_iff check_f491f052fffd_48 e
example : tests check_f491f052fffd_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市农业水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
原文节选
第十一条（节选）　水产养殖经营者应当建立生产记录、用药记录，
建立或设立事项
-/
def check_9a6424013e15_11 : Rule := ⟨.establish, "水产养殖经营者", "生产记录、用药记录"⟩
theorem rule_9a6424013e15_11 (e : Evidence) :
    review check_9a6424013e15_11 e = .missing ↔ gap check_9a6424013e15_11 e :=
  gap_iff check_9a6424013e15_11 e
example : tests check_9a6424013e15_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第四十四条（节选）　市人民政府应当完善农村公路管理养护补助机制，
健全或完善事项
-/
def check_2049b3595901_44 : Rule := ⟨.improve, "市人民政府", "农村公路管理养护补助机制"⟩
theorem rule_2049b3595901_44 (e : Evidence) :
    review check_2049b3595901_44 e = .missing ↔ gap check_2049b3595901_44 e :=
  gap_iff check_2049b3595901_44 e
example : tests check_2049b3595901_44 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第五十一条（节选）　乡镇人民政府（街道办事处）应当建立农村人居环境重点治理清单制度。
建立或设立事项
-/
def check_2049b3595901_51 : Rule := ⟨.establish, "乡镇人民政府（街道办事处）", "农村人居环境重点治理清单制度"⟩
theorem rule_2049b3595901_51 (e : Evidence) :
    review check_2049b3595901_51 e = .missing ↔ gap check_2049b3595901_51 e :=
  gap_iff check_2049b3595901_51 e
example : tests check_2049b3595901_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第五十二条（节选）　市、县（市、区）人民政府应当将农村人居环境治理纳入网格化管理体系，
纳入或列入事项
-/
def check_2049b3595901_52 : Rule := ⟨.includeIn "网格化管理体系", "市、县（市、区）人民政府", "农村人居环境治理"⟩
theorem rule_2049b3595901_52 (e : Evidence) :
    review check_2049b3595901_52 e = .missing ↔ gap check_2049b3595901_52 e :=
  gap_iff check_2049b3595901_52 e
example : tests check_2049b3595901_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第五十三条（节选）　农村人居环境治理相关部门应当建立义务监督员制度。
建立或设立事项
-/
def check_2049b3595901_53 : Rule := ⟨.establish, "农村人居环境治理相关部门", "义务监督员制度"⟩
theorem rule_2049b3595901_53 (e : Evidence) :
    review check_2049b3595901_53 e = .missing ↔ gap check_2049b3595901_53 e :=
  gap_iff check_2049b3595901_53 e
example : tests check_2049b3595901_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第五十四条（节选）　市、县（市、区）人民政府应当将农村人居环境治理工作情况纳入本级人民政府有关部门和下级人民政府综合考核内容。
纳入或列入事项
-/
def check_2049b3595901_54 : Rule := ⟨.includeIn "本级人民政府有关部门和下级人民政府综合考核内容", "市、县（市、区）人民政府", "农村人居环境治理工作情况"⟩
theorem rule_2049b3595901_54 (e : Evidence) :
    review check_2049b3595901_54 e = .missing ↔ gap check_2049b3595901_54 e :=
  gap_iff check_2049b3595901_54 e
example : tests check_2049b3595901_54 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当将历史文化名城保护利用资金列入本级财政预算，
纳入或列入事项
-/
def check_89a2459f3a48_22 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "历史文化名城保护利用资金"⟩
theorem rule_89a2459f3a48_22 (e : Evidence) :
    review check_89a2459f3a48_22 e = .missing ↔ gap check_89a2459f3a48_22 e :=
  gap_iff check_89a2459f3a48_22 e
example : tests check_89a2459f3a48_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当建立共享交通工具监管平台，
建立或设立事项
-/
def check_6d9a4a2ff15a_27 : Rule := ⟨.establish, "市、县（市、区）人民政府", "共享交通工具监管平台"⟩
theorem rule_6d9a4a2ff15a_27 (e : Evidence) :
    review check_6d9a4a2ff15a_27 e = .missing ↔ gap check_6d9a4a2ff15a_27 e :=
  gap_iff check_6d9a4a2ff15a_27 e
example : tests check_6d9a4a2ff15a_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第三十七条（节选）　集贸市场和其他商品交易市场的开办者、经营管理者应当建立健全环境卫生制度，
建立与健全事项
-/
def check_6d9a4a2ff15a_37 : Rule := ⟨.both, "集贸市场和其他商品交易市场的开办者、经营管理者", "环境卫生制度"⟩
theorem rule_6d9a4a2ff15a_37 (e : Evidence) :
    review check_6d9a4a2ff15a_37 e = .missing ↔ gap check_6d9a4a2ff15a_37 e :=
  gap_iff check_6d9a4a2ff15a_37 e
example : tests check_6d9a4a2ff15a_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第三十五条（节选）　市、县（市、区）人民政府环境卫生主管部门及相关管理部门应当健全城市生活垃圾分类管理信息共享机制，
健全或完善事项
-/
def check_6b16d6615c3e_35 : Rule := ⟨.improve, "市、县（市、区）人民政府环境卫生主管部门及相关管理部门", "城市生活垃圾分类管理信息共享机制"⟩
theorem rule_6b16d6615c3e_35 (e : Evidence) :
    review check_6b16d6615c3e_35 e = .missing ↔ gap check_6b16d6615c3e_35 e :=
  gap_iff check_6b16d6615c3e_35 e
example : tests check_6b16d6615c3e_35 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第三十六条（节选）　街道办事处、乡镇人民政府应当将城市生活垃圾分类管理工作纳入基层社会治理体系，
纳入或列入事项
-/
def check_6b16d6615c3e_36 : Rule := ⟨.includeIn "基层社会治理体系", "街道办事处、乡镇人民政府", "城市生活垃圾分类管理工作"⟩
theorem rule_6b16d6615c3e_36 (e : Evidence) :
    review check_6b16d6615c3e_36 e = .missing ↔ gap check_6b16d6615c3e_36 e :=
  gap_iff check_6b16d6615c3e_36 e
example : tests check_6b16d6615c3e_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第十八条（节选）　各级人民政府和有关行政主管部门应当将扬尘污染违法行为的不良记录纳入信用管理体系，
纳入或列入事项
-/
def check_7915c59f7f4d_18 : Rule := ⟨.includeIn "信用管理体系", "各级人民政府和有关行政主管部门", "扬尘污染违法行为的不良记录"⟩
theorem rule_7915c59f7f4d_18 (e : Evidence) :
    review check_7915c59f7f4d_18 e = .missing ↔ gap check_7915c59f7f4d_18 e :=
  gap_iff check_7915c59f7f4d_18 e
example : tests check_7915c59f7f4d_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第五条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_72aa8655c830_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_72aa8655c830_5 (e : Evidence) :
    review check_72aa8655c830_5 e = .missing ↔ gap check_72aa8655c830_5 e :=
  gap_iff check_72aa8655c830_5 e
example : tests check_72aa8655c830_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当建立文明行为记录制度。
建立或设立事项
-/
def check_72aa8655c830_31 : Rule := ⟨.establish, "市、县（市、区）人民政府", "文明行为记录制度"⟩
theorem rule_72aa8655c830_31 (e : Evidence) :
    review check_72aa8655c830_31 e = .missing ↔ gap check_72aa8655c830_31 e :=
  gap_iff check_72aa8655c830_31 e
example : tests check_72aa8655c830_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第九条（节选）　市、县（市、区）人民政府应当建立健全城区水系、排水管网与周边河湖、水库等联排联调运行管理模式，
建立与健全事项
-/
def check_05738ec084b0_9 : Rule := ⟨.both, "市、县（市、区）人民政府", "城区水系、排水管网与周边河湖、水库等联排联调运行管理模式"⟩
theorem rule_05738ec084b0_9 (e : Evidence) :
    review check_05738ec084b0_9 e = .missing ↔ gap check_05738ec084b0_9 e :=
  gap_iff check_05738ec084b0_9 e
example : tests check_05738ec084b0_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第十四条（节选）　市、县（市、区）气象主管机构应当建立信息共享机制，
建立或设立事项
-/
def check_05738ec084b0_14 : Rule := ⟨.establish, "市、县（市、区）气象主管机构", "信息共享机制"⟩
theorem rule_05738ec084b0_14 (e : Evidence) :
    review check_05738ec084b0_14 e = .missing ↔ gap check_05738ec084b0_14 e :=
  gap_iff check_05738ec084b0_14 e
example : tests check_05738ec084b0_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第三十二条（节选）　广播电视、报纸、网络等媒体和通信运营单位应当建立健全暴雨预警信号快速传播工作机制，
建立与健全事项
-/
def check_05738ec084b0_32 : Rule := ⟨.both, "广播电视、报纸、网络等媒体和通信运营单位", "暴雨预警信号快速传播工作机制"⟩
theorem rule_05738ec084b0_32 (e : Evidence) :
    review check_05738ec084b0_32 e = .missing ↔ gap check_05738ec084b0_32 e :=
  gap_iff check_05738ec084b0_32 e
example : tests check_05738ec084b0_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当建立暴雨灾害预警与应急处置复盘、评估总结、预案调整工作机制。
建立或设立事项
-/
def check_05738ec084b0_44 : Rule := ⟨.establish, "市、县（市、区）人民政府", "暴雨灾害预警与应急处置复盘、评估总结、预案调整工作机制"⟩
theorem rule_05738ec084b0_44 (e : Evidence) :
    review check_05738ec084b0_44 e = .missing ↔ gap check_05738ec084b0_44 e :=
  gap_iff check_05738ec084b0_44 e
example : tests check_05738ec084b0_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立燃气应急储备制度，
建立或设立事项
-/
def check_bffdb70d1a41_7 : Rule := ⟨.establish, "市、县（市、区）人民政府", "燃气应急储备制度"⟩
theorem rule_bffdb70d1a41_7 (e : Evidence) :
    review check_bffdb70d1a41_7 e = .missing ↔ gap check_bffdb70d1a41_7 e :=
  gap_iff check_bffdb70d1a41_7 e
example : tests check_bffdb70d1a41_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第三十八条（节选）　市、县（市、区）燃气主管部门应当建立燃气经营企业和燃气燃烧器具安装维修企业的信用管理制度，
建立或设立事项
-/
def check_bffdb70d1a41_38 : Rule := ⟨.establish, "市、县（市、区）燃气主管部门", "燃气经营企业和燃气燃烧器具安装维修企业的信用管理制度"⟩
theorem rule_bffdb70d1a41_38 (e : Evidence) :
    review check_bffdb70d1a41_38 e = .missing ↔ gap check_bffdb70d1a41_38 e :=
  gap_iff check_bffdb70d1a41_38 e
example : tests check_bffdb70d1a41_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第四十一条（节选）　燃气主管部门与其他负有燃气管理职责的部门应当建立健全燃气执法协作和安全信息通报机制，
建立与健全事项
-/
def check_bffdb70d1a41_41 : Rule := ⟨.both, "燃气主管部门与其他负有燃气管理职责的部门", "燃气执法协作和安全信息通报机制"⟩
theorem rule_bffdb70d1a41_41 (e : Evidence) :
    review check_bffdb70d1a41_41 e = .missing ↔ gap check_bffdb70d1a41_41 e :=
  gap_iff check_bffdb70d1a41_41 e
example : tests check_bffdb70d1a41_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
