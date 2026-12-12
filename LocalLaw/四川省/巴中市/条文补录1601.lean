import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第三十四条（节选）　市、县级人民政府和乡镇人民政府（街道办事处）应当建立乡村清洁督查考核机制，
建立或设立事项
-/
def check_d3b3ec594ca7_34 : Rule := ⟨.establish, "市、县级人民政府和乡镇人民政府（街道办事处）", "乡村清洁督查考核机制"⟩
theorem rule_d3b3ec594ca7_34 (e : Evidence) :
    review check_d3b3ec594ca7_34 e = .missing ↔ gap check_d3b3ec594ca7_34 e :=
  gap_iff check_d3b3ec594ca7_34 e
example : tests check_d3b3ec594ca7_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第二十二条（节选）　市、县（区）人民政府应当建立突发涉企应急救助机制，
建立或设立事项
-/
def check_d43d648e1cc1_22 : Rule := ⟨.establish, "市、县（区）人民政府", "突发涉企应急救助机制"⟩
theorem rule_d43d648e1cc1_22 (e : Evidence) :
    review check_d43d648e1cc1_22 e = .missing ↔ gap check_d43d648e1cc1_22 e :=
  gap_iff check_d43d648e1cc1_22 e
example : tests check_d43d648e1cc1_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第三十一条（节选）　市、县级人民政府应当建立保障城乡污水集中处理设施正常运营的财政补贴机制。
建立或设立事项
-/
def check_fde7b61664bb_31 : Rule := ⟨.establish, "市、县级人民政府", "保障城乡污水集中处理设施正常运营的财政补贴机制"⟩
theorem rule_fde7b61664bb_31 (e : Evidence) :
    review check_fde7b61664bb_31 e = .missing ↔ gap check_fde7b61664bb_31 e :=
  gap_iff check_fde7b61664bb_31 e
example : tests check_fde7b61664bb_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第三十七条（节选）　市、县级人民政府公安机关交通管理部门应当建立城市道路交通通行状况实时监测机制和停车信息共享机制，
建立或设立事项
-/
def check_489506208185_37 : Rule := ⟨.establish, "市、县级人民政府公安机关交通管理部门", "城市道路交通通行状况实时监测机制和停车信息共享机制"⟩
theorem rule_489506208185_37 (e : Evidence) :
    review check_489506208185_37 e = .missing ↔ gap check_489506208185_37 e :=
  gap_iff check_489506208185_37 e
example : tests check_489506208185_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第四十条（节选）　市、县级人民政府公安机关交通管理部门应当建立城市道路交通事故快速处置机制。
建立或设立事项
-/
def check_489506208185_40 : Rule := ⟨.establish, "市、县级人民政府公安机关交通管理部门", "城市道路交通事故快速处置机制"⟩
theorem rule_489506208185_40 (e : Evidence) :
    review check_489506208185_40 e = .missing ↔ gap check_489506208185_40 e :=
  gap_iff check_489506208185_40 e
example : tests check_489506208185_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第四十四条（节选）　学校应当将交通安全教育纳入法制教育内容。
纳入或列入事项
-/
def check_489506208185_44 : Rule := ⟨.includeIn "法制教育内容", "学校", "交通安全教育"⟩
theorem rule_489506208185_44 (e : Evidence) :
    review check_489506208185_44 e = .missing ↔ gap check_489506208185_44 e :=
  gap_iff check_489506208185_44 e
example : tests check_489506208185_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第五条（节选）　市、县级人民政府负责本行政区域内的城市饮用水水源的保护和管理工作，应当将饮用水水源保护纳入当地国民经济和社会发展规划、国土空间规划、水资源综合规划和旅游发展规划，
纳入或列入事项
-/
def check_c5f5dd99b720_5 : Rule := ⟨.includeIn "当地国民经济和社会发展规划、国土空间规划、水资源综合规划和旅游发展规划", "市、县级人民政府负责本行政区域内的城市饮用水水源的保护和管理工作，", "饮用水水源保护"⟩
theorem rule_c5f5dd99b720_5 (e : Evidence) :
    review check_c5f5dd99b720_5 e = .missing ↔ gap check_c5f5dd99b720_5 e :=
  gap_iff check_c5f5dd99b720_5 e
example : tests check_c5f5dd99b720_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第二十六条（节选）　教育主管部门和教育机构应当将文明行为规范列入教育教学内容，
纳入或列入事项
-/
def check_fcefaa2f431f_26 : Rule := ⟨.includeIn "教育教学内容", "教育主管部门和教育机构", "文明行为规范"⟩
theorem rule_fcefaa2f431f_26 (e : Evidence) :
    review check_fcefaa2f431f_26 e = .missing ↔ gap check_fcefaa2f431f_26 e :=
  gap_iff check_fcefaa2f431f_26 e
example : tests check_fcefaa2f431f_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第二十七条（节选）　报刊、广播、电视、网络等公共媒体应当将文明行为促进工作纳入公益宣传内容，
纳入或列入事项
-/
def check_fcefaa2f431f_27 : Rule := ⟨.includeIn "公益宣传内容", "报刊、广播、电视、网络等公共媒体", "文明行为促进工作"⟩
theorem rule_fcefaa2f431f_27 (e : Evidence) :
    review check_fcefaa2f431f_27 e = .missing ↔ gap check_fcefaa2f431f_27 e :=
  gap_iff check_fcefaa2f431f_27 e
example : tests check_fcefaa2f431f_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第五条（节选）　市、县级人民政府应当将石窟保护工作纳入国民经济和社会发展规划、文化（文物）事业发展规划，
纳入或列入事项
-/
def check_8a715ae5fc2c_5 : Rule := ⟨.includeIn "国民经济和社会发展规划、文化（文物）事业发展规划", "市、县级人民政府", "石窟保护工作"⟩
theorem rule_8a715ae5fc2c_5 (e : Evidence) :
    review check_8a715ae5fc2c_5 e = .missing ↔ gap check_8a715ae5fc2c_5 e :=
  gap_iff check_8a715ae5fc2c_5 e
example : tests check_8a715ae5fc2c_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第五条（节选）　市、县级人民政府负责本行政区域内的红军文物保护工作，应当将红军文物保护纳入国民经济和社会发展规划、土地利用总体规划、城乡规划，
纳入或列入事项
-/
def check_05d6aa0fa83f_5 : Rule := ⟨.includeIn "国民经济和社会发展规划、土地利用总体规划、城乡规划", "市、县级人民政府负责本行政区域内的红军文物保护工作，", "红军文物保护"⟩
theorem rule_05d6aa0fa83f_5 (e : Evidence) :
    review check_05d6aa0fa83f_5 e = .missing ↔ gap check_05d6aa0fa83f_5 e :=
  gap_iff check_05d6aa0fa83f_5 e
example : tests check_05d6aa0fa83f_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第九条（节选）　市、县级人民政府文物行政主管部门应当制定相应的红军文物修缮、保养、研究和利用计划。
制定文件
-/
def check_05d6aa0fa83f_9 : Rule := ⟨.formulate, "市、县级人民政府文物行政主管部门", "相应的红军文物修缮、保养、研究和利用计划"⟩
theorem rule_05d6aa0fa83f_9 (e : Evidence) :
    review check_05d6aa0fa83f_9 e = .missing ↔ gap check_05d6aa0fa83f_9 e :=
  gap_iff check_05d6aa0fa83f_9 e
example : tests check_05d6aa0fa83f_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第十一条（节选）　市、县级人民政府应当建立红军文物普查制度，
建立或设立事项
-/
def check_05d6aa0fa83f_11 : Rule := ⟨.establish, "市、县级人民政府", "红军文物普查制度"⟩
theorem rule_05d6aa0fa83f_11 (e : Evidence) :
    review check_05d6aa0fa83f_11 e = .missing ↔ gap check_05d6aa0fa83f_11 e :=
  gap_iff check_05d6aa0fa83f_11 e
example : tests check_05d6aa0fa83f_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第二十四条（节选）　在红军文物保护单位的保护范围内实施文物保护工程，应当制定文物保护工程方案，
制定文件
-/
def check_05d6aa0fa83f_24 : Rule := ⟨.formulate, "在红军文物保护单位的保护范围内实施文物保护工程，", "文物保护工程方案"⟩
theorem rule_05d6aa0fa83f_24 (e : Evidence) :
    review check_05d6aa0fa83f_24 e = .missing ↔ gap check_05d6aa0fa83f_24 e :=
  gap_iff check_05d6aa0fa83f_24 e
example : tests check_05d6aa0fa83f_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第三十三条（节选）　市、县级人民政府应当建立健全红军文物安全责任制。
建立与健全事项
-/
def check_05d6aa0fa83f_33 : Rule := ⟨.both, "市、县级人民政府", "红军文物安全责任制"⟩
theorem rule_05d6aa0fa83f_33 (e : Evidence) :
    review check_05d6aa0fa83f_33 e = .missing ↔ gap check_05d6aa0fa83f_33 e :=
  gap_iff check_05d6aa0fa83f_33 e
example : tests check_05d6aa0fa83f_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第四十二条（节选）　市、县级人民政府教育行政主管部门应当将红军文物知识列入中小学教育内容，
纳入或列入事项
-/
def check_05d6aa0fa83f_42 : Rule := ⟨.includeIn "中小学教育内容", "市、县级人民政府教育行政主管部门", "红军文物知识"⟩
theorem rule_05d6aa0fa83f_42 (e : Evidence) :
    review check_05d6aa0fa83f_42 e = .missing ↔ gap check_05d6aa0fa83f_42 e :=
  gap_iff check_05d6aa0fa83f_42 e
example : tests check_05d6aa0fa83f_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第四十六条（节选）　市、县级人民政府文物行政主管部门应当建立国有可移动红军文物共享机制，
建立或设立事项
-/
def check_05d6aa0fa83f_46 : Rule := ⟨.establish, "市、县级人民政府文物行政主管部门", "国有可移动红军文物共享机制"⟩
theorem rule_05d6aa0fa83f_46 (e : Evidence) :
    review check_05d6aa0fa83f_46 e = .missing ↔ gap check_05d6aa0fa83f_46 e :=
  gap_iff check_05d6aa0fa83f_46 e
example : tests check_05d6aa0fa83f_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
