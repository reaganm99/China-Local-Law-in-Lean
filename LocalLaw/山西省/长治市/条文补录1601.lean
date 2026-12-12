import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第四条（节选）　市、县（区）人民政府应当将中小学校、幼儿园规划建设纳入国民经济和社会发展规划、国土空间总体规划，
纳入或列入事项
-/
def check_0262f14c67f1_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间总体规划", "市、县（区）人民政府", "中小学校、幼儿园规划建设"⟩
theorem rule_0262f14c67f1_4 (e : Evidence) :
    review check_0262f14c67f1_4 e = .missing ↔ gap check_0262f14c67f1_4 e :=
  gap_iff check_0262f14c67f1_4 e
example : tests check_0262f14c67f1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第七条（节选）　市、县（区）人民政府应当将中小学校、幼儿园规划建设实施情况纳入政府履行教育职责评价体系，
纳入或列入事项
-/
def check_0262f14c67f1_7 : Rule := ⟨.includeIn "政府履行教育职责评价体系", "市、县（区）人民政府", "中小学校、幼儿园规划建设实施情况"⟩
theorem rule_0262f14c67f1_7 (e : Evidence) :
    review check_0262f14c67f1_7 e = .missing ↔ gap check_0262f14c67f1_7 e :=
  gap_iff check_0262f14c67f1_7 e
example : tests check_0262f14c67f1_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第十七条（节选）　市、县（区）人民政府应当健全基本养老服务体系，
健全或完善事项
-/
def check_2a31c16b0e0b_17 : Rule := ⟨.improve, "市、县（区）人民政府", "基本养老服务体系"⟩
theorem rule_2a31c16b0e0b_17 (e : Evidence) :
    review check_2a31c16b0e0b_17 e = .missing ↔ gap check_2a31c16b0e0b_17 e :=
  gap_iff check_2a31c16b0e0b_17 e
example : tests check_2a31c16b0e0b_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第五十二条（节选）　市、县（区）人民政府民政部门应当建立健全养老服务等级评定制度，
建立与健全事项
-/
def check_2a31c16b0e0b_52 : Rule := ⟨.both, "市、县（区）人民政府民政部门", "养老服务等级评定制度"⟩
theorem rule_2a31c16b0e0b_52 (e : Evidence) :
    review check_2a31c16b0e0b_52 e = .missing ↔ gap check_2a31c16b0e0b_52 e :=
  gap_iff check_2a31c16b0e0b_52 e
example : tests check_2a31c16b0e0b_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第五十五条（节选）　市、县（区）人民政府民政部门应当建立养老服务质量监督举报投诉制度，
建立或设立事项
-/
def check_2a31c16b0e0b_55 : Rule := ⟨.establish, "市、县（区）人民政府民政部门", "养老服务质量监督举报投诉制度"⟩
theorem rule_2a31c16b0e0b_55 (e : Evidence) :
    review check_2a31c16b0e0b_55 e = .missing ↔ gap check_2a31c16b0e0b_55 e :=
  gap_iff check_2a31c16b0e0b_55 e
example : tests check_2a31c16b0e0b_55 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
原文节选
第四条（节选）　市、国家湿地公园所在地县人民政府（以下简称县人民政府）应当将国家湿地公园保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_812771473c87_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、国家湿地公园所在地县人民政府（以下简称县人民政府）", "国家湿地公园保护"⟩
theorem rule_812771473c87_4 (e : Evidence) :
    review check_812771473c87_4 e = .missing ↔ gap check_812771473c87_4 e :=
  gap_iff check_812771473c87_4 e
example : tests check_812771473c87_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第十一条（节选）　市、县（区）人民政府应当建立大气污染防治网格化监督管理制度。
建立或设立事项
-/
def check_7d1c0d672e3e_11 : Rule := ⟨.establish, "市、县（区）人民政府", "大气污染防治网格化监督管理制度"⟩
theorem rule_7d1c0d672e3e_11 (e : Evidence) :
    review check_7d1c0d672e3e_11 e = .missing ↔ gap check_7d1c0d672e3e_11 e :=
  gap_iff check_7d1c0d672e3e_11 e
example : tests check_7d1c0d672e3e_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第十五条（节选）　市、县（区）人民政府应当将重污染天气应对纳入突发事件应急管理体系。
纳入或列入事项
-/
def check_7d1c0d672e3e_15 : Rule := ⟨.includeIn "突发事件应急管理体系", "市、县（区）人民政府", "重污染天气应对"⟩
theorem rule_7d1c0d672e3e_15 (e : Evidence) :
    review check_7d1c0d672e3e_15 e = .missing ↔ gap check_7d1c0d672e3e_15 e :=
  gap_iff check_7d1c0d672e3e_15 e
example : tests check_7d1c0d672e3e_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第三十条（节选）　机动车排放检验机构，应当建立检验数据传输网络，
建立或设立事项
-/
def check_7d1c0d672e3e_30 : Rule := ⟨.establish, "机动车排放检验机构，", "检验数据传输网络"⟩
theorem rule_7d1c0d672e3e_30 (e : Evidence) :
    review check_7d1c0d672e3e_30 e = .missing ↔ gap check_7d1c0d672e3e_30 e :=
  gap_iff check_7d1c0d672e3e_30 e
example : tests check_7d1c0d672e3e_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第六条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_44829883b391_6 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_44829883b391_6 (e : Evidence) :
    review check_44829883b391_6 e = .missing ↔ gap check_44829883b391_6 e :=
  gap_iff check_44829883b391_6 e
example : tests check_44829883b391_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第六条（节选）　市、县（区）人民政府应当将市政公用海绵城市建设及运行维护费用纳入本级财政预算，
纳入或列入事项
-/
def check_f0ec535b201b_6 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "市政公用海绵城市建设及运行维护费用"⟩
theorem rule_f0ec535b201b_6 (e : Evidence) :
    review check_f0ec535b201b_6 e = .missing ↔ gap check_f0ec535b201b_6 e :=
  gap_iff check_f0ec535b201b_6 e
example : tests check_f0ec535b201b_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第四条（节选）　市、县（区）人民政府应当将流域生态修复与保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c4f8107887d8_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "流域生态修复与保护工作"⟩
theorem rule_c4f8107887d8_4 (e : Evidence) :
    review check_c4f8107887d8_4 e = .missing ↔ gap check_c4f8107887d8_4 e :=
  gap_iff check_c4f8107887d8_4 e
example : tests check_c4f8107887d8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第四十条（节选）　市、县（区）人民政府应当建立生态补偿机制，
建立或设立事项
-/
def check_c4f8107887d8_40 : Rule := ⟨.establish, "市、县（区）人民政府", "生态补偿机制"⟩
theorem rule_c4f8107887d8_40 (e : Evidence) :
    review check_c4f8107887d8_40 e = .missing ↔ gap check_c4f8107887d8_40 e :=
  gap_iff check_c4f8107887d8_40 e
example : tests check_c4f8107887d8_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第四十七条（节选）　市、县（区）生活垃圾分类管理部门应当建立统一的生活垃圾分类管理信息系统，
建立或设立事项
-/
def check_49cfae28f287_47 : Rule := ⟨.establish, "市、县（区）生活垃圾分类管理部门", "统一的生活垃圾分类管理信息系统"⟩
theorem rule_49cfae28f287_47 (e : Evidence) :
    review check_49cfae28f287_47 e = .missing ↔ gap check_49cfae28f287_47 e :=
  gap_iff check_49cfae28f287_47 e
example : tests check_49cfae28f287_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第五十一条（节选）　市、县（区）人民政府应当建立生活垃圾分类激励机制，
建立或设立事项
-/
def check_49cfae28f287_51 : Rule := ⟨.establish, "市、县（区）人民政府", "生活垃圾分类激励机制"⟩
theorem rule_49cfae28f287_51 (e : Evidence) :
    review check_49cfae28f287_51 e = .missing ↔ gap check_49cfae28f287_51 e :=
  gap_iff check_49cfae28f287_51 e
example : tests check_49cfae28f287_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第五十三条（节选）　市、县（区）生活垃圾分类管理部门应当建立生活垃圾分类收集、运输和处理单位的信用信息档案，
建立或设立事项
-/
def check_49cfae28f287_53 : Rule := ⟨.establish, "市、县（区）生活垃圾分类管理部门", "生活垃圾分类收集、运输和处理单位的信用信息档案"⟩
theorem rule_49cfae28f287_53 (e : Evidence) :
    review check_49cfae28f287_53 e = .missing ↔ gap check_49cfae28f287_53 e :=
  gap_iff check_49cfae28f287_53 e
example : tests check_49cfae28f287_53 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第七条（节选）　公安、工业和信息化、市场监管、交通运输、商务、行政审批、城管执法等部门以及邮政管理、消防救援等机构应当建立信息共享和执法协作机制，
建立或设立事项
-/
def check_f3ddab4cf500_7 : Rule := ⟨.establish, "公安、工业和信息化、市场监管、交通运输、商务、行政审批、城管执法等部门以及邮政管理、消防救援等机构", "信息共享和执法协作机制"⟩
theorem rule_f3ddab4cf500_7 (e : Evidence) :
    review check_f3ddab4cf500_7 e = .missing ↔ gap check_f3ddab4cf500_7 e :=
  gap_iff check_f3ddab4cf500_7 e
example : tests check_f3ddab4cf500_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第八条（节选）　教育行政部门、学校应当将电动车道路交通安全和消防安全教育纳入法制教育内容。
纳入或列入事项
-/
def check_f3ddab4cf500_8 : Rule := ⟨.includeIn "法制教育内容", "教育行政部门、学校", "电动车道路交通安全和消防安全教育"⟩
theorem rule_f3ddab4cf500_8 (e : Evidence) :
    review check_f3ddab4cf500_8 e = .missing ↔ gap check_f3ddab4cf500_8 e :=
  gap_iff check_f3ddab4cf500_8 e
example : tests check_f3ddab4cf500_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第十四条（节选）　电动车维修者应当建立维修台账，
建立或设立事项
-/
def check_f3ddab4cf500_14 : Rule := ⟨.establish, "电动车维修者", "维修台账"⟩
theorem rule_f3ddab4cf500_14 (e : Evidence) :
    review check_f3ddab4cf500_14 e = .missing ↔ gap check_f3ddab4cf500_14 e :=
  gap_iff check_f3ddab4cf500_14 e
example : tests check_f3ddab4cf500_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第二十条（节选）　市、县（区）人民政府应当设立见义勇为专项资金，
建立或设立事项
-/
def check_510a1c28f8af_20 : Rule := ⟨.establish, "市、县（区）人民政府", "见义勇为专项资金"⟩
theorem rule_510a1c28f8af_20 (e : Evidence) :
    review check_510a1c28f8af_20 e = .missing ↔ gap check_510a1c28f8af_20 e :=
  gap_iff check_510a1c28f8af_20 e
example : tests check_510a1c28f8af_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第三十八条（节选）　市、县（区）人民政府、见义勇为协会应当建立见义勇为人身意外伤害无记名保险和大病医疗保险等制度。
建立或设立事项
-/
def check_510a1c28f8af_38 : Rule := ⟨.establish, "市、县（区）人民政府、见义勇为协会", "见义勇为人身意外伤害无记名保险和大病医疗保险等制度"⟩
theorem rule_510a1c28f8af_38 (e : Evidence) :
    review check_510a1c28f8af_38 e = .missing ↔ gap check_510a1c28f8af_38 e :=
  gap_iff check_510a1c28f8af_38 e
example : tests check_510a1c28f8af_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第五条（节选）　市、县（区）人民政府对本行政区域内的饮用水水源质量负责，应当将饮用水水源地保护工作纳入国民经济和社会发展规划、国土空间总体规划，
纳入或列入事项
-/
def check_2d76088cec0c_5 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间总体规划", "市、县（区）人民政府对本行政区域内的饮用水水源质量负责，", "饮用水水源地保护工作"⟩
theorem rule_2d76088cec0c_5 (e : Evidence) :
    review check_2d76088cec0c_5 e = .missing ↔ gap check_2d76088cec0c_5 e :=
  gap_iff check_2d76088cec0c_5 e
example : tests check_2d76088cec0c_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
