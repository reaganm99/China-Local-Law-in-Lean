import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第八条（节选）　市、县（区）人民政府应当将传统村落保护纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_26db3c0682d0_8 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（区）人民政府", "传统村落保护"⟩
theorem rule_26db3c0682d0_8 (e : Evidence) :
    review check_26db3c0682d0_8 e = .missing ↔ gap check_26db3c0682d0_8 e :=
  gap_iff check_26db3c0682d0_8 e
example : tests check_26db3c0682d0_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第五条（节选）　市、县（区）人民政府应当将公园广场事业列入国民经济和社会发展规划，
纳入或列入事项
-/
def check_fdcc39418e9d_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "公园广场事业"⟩
theorem rule_fdcc39418e9d_5 (e : Evidence) :
    review check_fdcc39418e9d_5 e = .missing ↔ gap check_fdcc39418e9d_5 e :=
  gap_iff check_fdcc39418e9d_5 e
example : tests check_fdcc39418e9d_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第十三条（节选）　因涉及公共利益的建设项目确需改变公园广场用地使用性质的，建设单位应当制定用地补偿方案，
制定文件
-/
def check_fdcc39418e9d_13 : Rule := ⟨.formulate, "因涉及公共利益的建设项目确需改变公园广场用地使用性质的，建设单位", "用地补偿方案"⟩
theorem rule_fdcc39418e9d_13 (e : Evidence) :
    review check_fdcc39418e9d_13 e = .missing ↔ gap check_fdcc39418e9d_13 e :=
  gap_iff check_fdcc39418e9d_13 e
example : tests check_fdcc39418e9d_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第七条（节选）　市、区人民政府应当将历史文化名城的保护工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_9134ee6f3886_7 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、区人民政府", "历史文化名城的保护工作"⟩
theorem rule_9134ee6f3886_7 (e : Evidence) :
    review check_9134ee6f3886_7 e = .missing ↔ gap check_9134ee6f3886_7 e :=
  gap_iff check_9134ee6f3886_7 e
example : tests check_9134ee6f3886_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第三十条（节选）　市、区住房和城乡建设主管部门应当建立历史建筑结构和质量安全年度核查制度，
建立或设立事项
-/
def check_9134ee6f3886_30 : Rule := ⟨.establish, "市、区住房和城乡建设主管部门", "历史建筑结构和质量安全年度核查制度"⟩
theorem rule_9134ee6f3886_30 (e : Evidence) :
    review check_9134ee6f3886_30 e = .missing ↔ gap check_9134ee6f3886_30 e :=
  gap_iff check_9134ee6f3886_30 e
example : tests check_9134ee6f3886_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第五条（节选）　市、城区人民政府应当将城市绿化纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_ee089d6b8452_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、城区人民政府", "城市绿化"⟩
theorem rule_ee089d6b8452_5 (e : Evidence) :
    review check_ee089d6b8452_5 e = .missing ↔ gap check_ee089d6b8452_5 e :=
  gap_iff check_ee089d6b8452_5 e
example : tests check_ee089d6b8452_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第七条（节选）　市、县（区）人民政府应当将充电基础设施建设等所需工作经费列入本级预算。
纳入或列入事项
-/
def check_3d6189a46710_7 : Rule := ⟨.includeIn "本级预算", "市、县（区）人民政府", "充电基础设施建设等所需工作经费"⟩
theorem rule_3d6189a46710_7 (e : Evidence) :
    review check_3d6189a46710_7 e = .missing ↔ gap check_3d6189a46710_7 e :=
  gap_iff check_3d6189a46710_7 e
example : tests check_3d6189a46710_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文节选
第二条（节选）　木结构房屋连片的村寨（以下简称村寨）所在地的县人民政府应当建立村寨名录，
建立或设立事项
-/
def check_adef084d0f67_2 : Rule := ⟨.establish, "木结构房屋连片的村寨（以下简称村寨）所在地的县人民政府", "村寨名录"⟩
theorem rule_adef084d0f67_2 (e : Evidence) :
    review check_adef084d0f67_2 e = .missing ↔ gap check_adef084d0f67_2 e :=
  gap_iff check_adef084d0f67_2 e
example : tests check_adef084d0f67_2 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文节选
第三条（节选）　市、村寨所在地的县人民政府应当将村寨消防经费纳入本级预算，
纳入或列入事项
-/
def check_adef084d0f67_3 : Rule := ⟨.includeIn "本级预算", "市、村寨所在地的县人民政府", "村寨消防经费"⟩
theorem rule_adef084d0f67_3 (e : Evidence) :
    review check_adef084d0f67_3 e = .missing ↔ gap check_adef084d0f67_3 e :=
  gap_iff check_adef084d0f67_3 e
example : tests check_adef084d0f67_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市木结构房屋连片村寨消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e6a2ef6d65
原文节选
第十三条（节选）　在村寨开设旅游、餐饮、娱乐、住宿等经营场所的单位和个人，应当建立消防安全管理制度，
建立或设立事项
-/
def check_adef084d0f67_13 : Rule := ⟨.establish, "在村寨开设旅游、餐饮、娱乐、住宿等经营场所的单位和个人，", "消防安全管理制度"⟩
theorem rule_adef084d0f67_13 (e : Evidence) :
    review check_adef084d0f67_13 e = .missing ↔ gap check_adef084d0f67_13 e :=
  gap_iff check_adef084d0f67_13 e
example : tests check_adef084d0f67_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第七条（节选）　市、县（区）人民政府应当将政府建设和管理停车场、扶持社会力量建设公共停车场、停车信息化建设及维护等所需经费列入本级预算。
纳入或列入事项
-/
def check_892e1d1ea7c3_7 : Rule := ⟨.includeIn "本级预算", "市、县（区）人民政府", "政府建设和管理停车场、扶持社会力量建设公共停车场、停车信息化建设及维护等所需经费"⟩
theorem rule_892e1d1ea7c3_7 (e : Evidence) :
    review check_892e1d1ea7c3_7 e = .missing ↔ gap check_892e1d1ea7c3_7 e :=
  gap_iff check_892e1d1ea7c3_7 e
example : tests check_892e1d1ea7c3_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第二十三条（节选）　公安机关交通管理部门应当制定活动举办场所及其周边区域的交通疏导方案，
制定文件
-/
def check_892e1d1ea7c3_23 : Rule := ⟨.formulate, "公安机关交通管理部门", "活动举办场所及其周边区域的交通疏导方案"⟩
theorem rule_892e1d1ea7c3_23 (e : Evidence) :
    review check_892e1d1ea7c3_23 e = .missing ↔ gap check_892e1d1ea7c3_23 e :=
  gap_iff check_892e1d1ea7c3_23 e
example : tests check_892e1d1ea7c3_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第六条（节选）　市、县（区）人民政府应当将柳州螺蛳粉产业发展资金列入本级预算，
纳入或列入事项
-/
def check_5515cb2c5de3_6 : Rule := ⟨.includeIn "本级预算", "市、县（区）人民政府", "柳州螺蛳粉产业发展资金"⟩
theorem rule_5515cb2c5de3_6 (e : Evidence) :
    review check_5515cb2c5de3_6 e = .missing ↔ gap check_5515cb2c5de3_6 e :=
  gap_iff check_5515cb2c5de3_6 e
example : tests check_5515cb2c5de3_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第十五条（节选）　市、县（区）人民政府应当建立柳江流域生态环境保护目标责任制和考核评价制度，
建立或设立事项
-/
def check_ced97e37df00_15 : Rule := ⟨.establish, "市、县（区）人民政府", "柳江流域生态环境保护目标责任制和考核评价制度"⟩
theorem rule_ced97e37df00_15 (e : Evidence) :
    review check_ced97e37df00_15 e = .missing ↔ gap check_ced97e37df00_15 e :=
  gap_iff check_ced97e37df00_15 e
example : tests check_ced97e37df00_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第四十五条（节选）　市、县（区）人民政府应当建立联合执法机制，
建立或设立事项
-/
def check_ced97e37df00_45 : Rule := ⟨.establish, "市、县（区）人民政府", "联合执法机制"⟩
theorem rule_ced97e37df00_45 (e : Evidence) :
    review check_ced97e37df00_45 e = .missing ↔ gap check_ced97e37df00_45 e :=
  gap_iff check_ced97e37df00_45 e
example : tests check_ced97e37df00_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第六条（节选）　市、县（区）人民政府应当将职业教育产教融合工作所需经费列入本级预算。
纳入或列入事项
-/
def check_e7f245f3fbe7_6 : Rule := ⟨.includeIn "本级预算", "市、县（区）人民政府", "职业教育产教融合工作所需经费"⟩
theorem rule_e7f245f3fbe7_6 (e : Evidence) :
    review check_e7f245f3fbe7_6 e = .missing ↔ gap check_e7f245f3fbe7_6 e :=
  gap_iff check_e7f245f3fbe7_6 e
example : tests check_e7f245f3fbe7_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
