import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第四条（节选）　市、区（县）人民政府应当将专利保护和促进工作列入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6ee21cddb671_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（县）人民政府", "专利保护和促进工作"⟩
theorem rule_6ee21cddb671_4 (e : Evidence) :
    review check_6ee21cddb671_4 e = .missing ↔ gap check_6ee21cddb671_4 e :=
  gap_iff check_6ee21cddb671_4 e
example : tests check_6ee21cddb671_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第五条（节选）　市、区（县）人民政府应当将城市供水事业纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_1483ca679844_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（县）人民政府", "城市供水事业"⟩
theorem rule_1483ca679844_5 (e : Evidence) :
    review check_1483ca679844_5 e = .missing ↔ gap check_1483ca679844_5 e :=
  gap_iff check_1483ca679844_5 e
example : tests check_1483ca679844_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第八条（节选）　城市供水行政主管部门应当建立城市供水用水投诉举报制度，
建立或设立事项
-/
def check_1483ca679844_8 : Rule := ⟨.establish, "城市供水行政主管部门", "城市供水用水投诉举报制度"⟩
theorem rule_1483ca679844_8 (e : Evidence) :
    review check_1483ca679844_8 e = .missing ↔ gap check_1483ca679844_8 e :=
  gap_iff check_1483ca679844_8 e
example : tests check_1483ca679844_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文节选
第三十三条（节选）　市、区（县）人民政府应当将市容环境卫生应急保障纳入本地区突发事件应急管理体系。
纳入或列入事项
-/
def check_e05c9160648f_33 : Rule := ⟨.includeIn "本地区突发事件应急管理体系", "市、区（县）人民政府", "市容环境卫生应急保障"⟩
theorem rule_e05c9160648f_33 (e : Evidence) :
    review check_e05c9160648f_33 e = .missing ↔ gap check_e05c9160648f_33 e :=
  gap_iff check_e05c9160648f_33 e
example : tests check_e05c9160648f_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第八条（节选）　市、区（县）人民政府应当设立教育专项资金，
建立或设立事项
-/
def check_807c81afc841_8 : Rule := ⟨.establish, "市、区（县）人民政府", "教育专项资金"⟩
theorem rule_807c81afc841_8 (e : Evidence) :
    review check_807c81afc841_8 e = .missing ↔ gap check_807c81afc841_8 e :=
  gap_iff check_807c81afc841_8 e
example : tests check_807c81afc841_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第六条（节选）　市政设施管理行政主管部门应当制定市政设施年度养护、维修、应急处置计划，
制定文件
-/
def check_cd6c3d1270a5_6 : Rule := ⟨.formulate, "市政设施管理行政主管部门", "市政设施年度养护、维修、应急处置计划"⟩
theorem rule_cd6c3d1270a5_6 (e : Evidence) :
    review check_cd6c3d1270a5_6 e = .missing ↔ gap check_cd6c3d1270a5_6 e :=
  gap_iff check_cd6c3d1270a5_6 e
example : tests check_cd6c3d1270a5_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第五条（节选）　市、区（县）人民政府应当将旅游资源的保护和开发纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_80080adb45c9_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（县）人民政府", "旅游资源的保护和开发"⟩
theorem rule_80080adb45c9_5 (e : Evidence) :
    review check_80080adb45c9_5 e = .missing ↔ gap check_80080adb45c9_5 e :=
  gap_iff check_80080adb45c9_5 e
example : tests check_80080adb45c9_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第二十二条（节选）　市、区（县）河长制工作机构和河长制工作责任单位应当建立涉河湖信息共享和沟通机制，
建立或设立事项
-/
def check_41ed45dc8920_22 : Rule := ⟨.establish, "市、区（县）河长制工作机构和河长制工作责任单位", "涉河湖信息共享和沟通机制"⟩
theorem rule_41ed45dc8920_22 (e : Evidence) :
    review check_41ed45dc8920_22 e = .missing ↔ gap check_41ed45dc8920_22 e :=
  gap_iff check_41ed45dc8920_22 e
example : tests check_41ed45dc8920_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第二十九条（节选）　地方各级人民政府应当建立健全社会评价机制，
建立与健全事项
-/
def check_41ed45dc8920_29 : Rule := ⟨.both, "地方各级人民政府", "社会评价机制"⟩
theorem rule_41ed45dc8920_29 (e : Evidence) :
    review check_41ed45dc8920_29 e = .missing ↔ gap check_41ed45dc8920_29 e :=
  gap_iff check_41ed45dc8920_29 e
example : tests check_41ed45dc8920_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第十七条（节选）　市、区（县）人民政府应当将潮剧演出纳入基本公共文化服务目录，
纳入或列入事项
-/
def check_9eb90714e863_17 : Rule := ⟨.includeIn "基本公共文化服务目录", "市、区（县）人民政府", "潮剧演出"⟩
theorem rule_9eb90714e863_17 (e : Evidence) :
    review check_9eb90714e863_17 e = .missing ↔ gap check_9eb90714e863_17 e :=
  gap_iff check_9eb90714e863_17 e
example : tests check_9eb90714e863_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第二十四条（节选）　练江流域内的区、镇人民政府（街道办事处）应当建立健全练江流域水面保洁长效机制，
建立与健全事项
-/
def check_1a86ba00de2b_24 : Rule := ⟨.both, "练江流域内的区、镇人民政府（街道办事处）", "练江流域水面保洁长效机制"⟩
theorem rule_1a86ba00de2b_24 (e : Evidence) :
    review check_1a86ba00de2b_24 e = .missing ↔ gap check_1a86ba00de2b_24 e :=
  gap_iff check_1a86ba00de2b_24 e
example : tests check_1a86ba00de2b_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第二十六条（节选）　市人民政府和练江流域内的区人民政府及其有关部门、存在水污染事故风险的企事业单位，应当建立完善相关应急方案，
建立与健全事项
-/
def check_1a86ba00de2b_26 : Rule := ⟨.both, "市人民政府和练江流域内的区人民政府及其有关部门、存在水污染事故风险的企事业单位，", "相关应急方案"⟩
theorem rule_1a86ba00de2b_26 (e : Evidence) :
    review check_1a86ba00de2b_26 e = .missing ↔ gap check_1a86ba00de2b_26 e :=
  gap_iff check_1a86ba00de2b_26 e
example : tests check_1a86ba00de2b_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
