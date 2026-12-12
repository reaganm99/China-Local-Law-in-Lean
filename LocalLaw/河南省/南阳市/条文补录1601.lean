import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第六条（节选）　市、县（市、区）人民政府教育督导机构应当将中小学校、幼儿园布局规划和建设执行情况纳入教育督导范围。
纳入或列入事项
-/
def check_190ef75e96d2_6 : Rule := ⟨.includeIn "教育督导范围", "市、县（市、区）人民政府教育督导机构", "中小学校、幼儿园布局规划和建设执行情况"⟩
theorem rule_190ef75e96d2_6 (e : Evidence) :
    review check_190ef75e96d2_6 e = .missing ↔ gap check_190ef75e96d2_6 e :=
  gap_iff check_190ef75e96d2_6 e
example : tests check_190ef75e96d2_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市中心城区工业用地控制线管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078
原文节选
第十三条（节选）　市、区人民政府及有关部门应当制定低效工业用地认定标准，
制定文件
-/
def check_e2f170ec8502_13 : Rule := ⟨.formulate, "市、区人民政府及有关部门", "低效工业用地认定标准"⟩
theorem rule_e2f170ec8502_13 (e : Evidence) :
    review check_e2f170ec8502_13 e = .missing ↔ gap check_e2f170ec8502_13 e :=
  gap_iff check_e2f170ec8502_13 e
example : tests check_e2f170ec8502_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第十五条（节选）　教育、公安、人力资源社会保障、住房城乡建设、卫生健康等部门应当制定人才引进支持政策，
制定文件
-/
def check_17ce3eecf48b_15 : Rule := ⟨.formulate, "教育、公安、人力资源社会保障、住房城乡建设、卫生健康等部门", "人才引进支持政策"⟩
theorem rule_17ce3eecf48b_15 (e : Evidence) :
    review check_17ce3eecf48b_15 e = .missing ↔ gap check_17ce3eecf48b_15 e :=
  gap_iff check_17ce3eecf48b_15 e
example : tests check_17ce3eecf48b_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第十七条（节选）　工业和信息化、住房城乡建设、城市管理、市场监管、邮政管理等部门应当建立健全监督机制，
建立与健全事项
-/
def check_17ce3eecf48b_17 : Rule := ⟨.both, "工业和信息化、住房城乡建设、城市管理、市场监管、邮政管理等部门", "监督机制"⟩
theorem rule_17ce3eecf48b_17 (e : Evidence) :
    review check_17ce3eecf48b_17 e = .missing ↔ gap check_17ce3eecf48b_17 e :=
  gap_iff check_17ce3eecf48b_17 e
example : tests check_17ce3eecf48b_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第十八条（节选）　发展改革、工业和信息化、民政、住房城乡建设、商务、市场监管等部门应当建立健全政企沟通机制，
建立与健全事项
-/
def check_17ce3eecf48b_18 : Rule := ⟨.both, "发展改革、工业和信息化、民政、住房城乡建设、商务、市场监管等部门", "政企沟通机制"⟩
theorem rule_17ce3eecf48b_18 (e : Evidence) :
    review check_17ce3eecf48b_18 e = .missing ↔ gap check_17ce3eecf48b_18 e :=
  gap_iff check_17ce3eecf48b_18 e
example : tests check_17ce3eecf48b_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第二十条（节选）　金融监管部门应当完善金融监管、考核和激励机制，
健全或完善事项
-/
def check_17ce3eecf48b_20 : Rule := ⟨.improve, "金融监管部门", "金融监管、考核和激励机制"⟩
theorem rule_17ce3eecf48b_20 (e : Evidence) :
    review check_17ce3eecf48b_20 e = .missing ↔ gap check_17ce3eecf48b_20 e :=
  gap_iff check_17ce3eecf48b_20 e
example : tests check_17ce3eecf48b_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第十三条（节选）　城市建设工程项目应当将附属绿化工程费用纳入投资预算。
纳入或列入事项
-/
def check_2aa627e0ad32_13 : Rule := ⟨.includeIn "投资预算", "城市建设工程项目", "附属绿化工程费用"⟩
theorem rule_2aa627e0ad32_13 (e : Evidence) :
    review check_2aa627e0ad32_13 e = .missing ↔ gap check_2aa627e0ad32_13 e :=
  gap_iff check_2aa627e0ad32_13 e
example : tests check_2aa627e0ad32_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当制定鼓励政策，
制定文件
-/
def check_3c1549533e0f_29 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "鼓励政策"⟩
theorem rule_3c1549533e0f_29 (e : Evidence) :
    review check_3c1549533e0f_29 e = .missing ↔ gap check_3c1549533e0f_29 e :=
  gap_iff check_3c1549533e0f_29 e
example : tests check_3c1549533e0f_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0
原文节选
第十六条（节选）　中小学校、幼儿园应当建立集中用餐陪餐制度，
建立或设立事项
-/
def check_8770546c87ce_16 : Rule := ⟨.establish, "中小学校、幼儿园", "集中用餐陪餐制度"⟩
theorem rule_8770546c87ce_16 (e : Evidence) :
    review check_8770546c87ce_16 e = .missing ↔ gap check_8770546c87ce_16 e :=
  gap_iff check_8770546c87ce_16 e
example : tests check_8770546c87ce_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第六条（节选）　中小学校、幼儿园应当将消防知识纳入教育教学内容，
纳入或列入事项
-/
def check_70fb1203820c_6 : Rule := ⟨.includeIn "教育教学内容", "中小学校、幼儿园", "消防知识"⟩
theorem rule_70fb1203820c_6 (e : Evidence) :
    review check_70fb1203820c_6 e = .missing ↔ gap check_70fb1203820c_6 e :=
  gap_iff check_70fb1203820c_6 e
example : tests check_70fb1203820c_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当建立健全消防安全组织，
建立与健全事项
-/
def check_70fb1203820c_11 : Rule := ⟨.both, "乡镇人民政府、街道办事处", "消防安全组织"⟩
theorem rule_70fb1203820c_11 (e : Evidence) :
    review check_70fb1203820c_11 e = .missing ↔ gap check_70fb1203820c_11 e :=
  gap_iff check_70fb1203820c_11 e
example : tests check_70fb1203820c_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第三十三条（节选）　市、县（市、区）精神文明建设指导委员会应当建立健全文明行为促进工作目标责任制和考评制度。
建立与健全事项
-/
def check_8f3d0a0a6e65_33 : Rule := ⟨.both, "市、县（市、区）精神文明建设指导委员会", "文明行为促进工作目标责任制和考评制度"⟩
theorem rule_8f3d0a0a6e65_33 (e : Evidence) :
    review check_8f3d0a0a6e65_33 e = .missing ↔ gap check_8f3d0a0a6e65_33 e :=
  gap_iff check_8f3d0a0a6e65_33 e
example : tests check_8f3d0a0a6e65_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立文物保护信息共享机制。
建立或设立事项
-/
def check_c1b4f83ac9bc_7 : Rule := ⟨.establish, "市、县（市、区）人民政府", "文物保护信息共享机制"⟩
theorem rule_c1b4f83ac9bc_7 (e : Evidence) :
    review check_c1b4f83ac9bc_7 e = .missing ↔ gap check_c1b4f83ac9bc_7 e :=
  gap_iff check_c1b4f83ac9bc_7 e
example : tests check_c1b4f83ac9bc_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第二十五条（节选）　县（市）、区人民政府应当建立河湖日常保洁、养护管理和常态化巡查制度，
建立或设立事项
-/
def check_3ecf2e2ebba4_25 : Rule := ⟨.establish, "县（市）、区人民政府", "河湖日常保洁、养护管理和常态化巡查制度"⟩
theorem rule_3ecf2e2ebba4_25 (e : Evidence) :
    review check_3ecf2e2ebba4_25 e = .missing ↔ gap check_3ecf2e2ebba4_25 e :=
  gap_iff check_3ecf2e2ebba4_25 e
example : tests check_3ecf2e2ebba4_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当建立健全危险废物全过程环境监督管理体系，
建立与健全事项
-/
def check_1626f539fee1_34 : Rule := ⟨.both, "市、县（市、区）人民政府", "危险废物全过程环境监督管理体系"⟩
theorem rule_1626f539fee1_34 (e : Evidence) :
    review check_1626f539fee1_34 e = .missing ↔ gap check_1626f539fee1_34 e :=
  gap_iff check_1626f539fee1_34 e
example : tests check_1626f539fee1_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当建立噪声污染和光污染防治体系，
建立或设立事项
-/
def check_1626f539fee1_35 : Rule := ⟨.establish, "市、县（市、区）人民政府", "噪声污染和光污染防治体系"⟩
theorem rule_1626f539fee1_35 (e : Evidence) :
    review check_1626f539fee1_35 e = .missing ↔ gap check_1626f539fee1_35 e :=
  gap_iff check_1626f539fee1_35 e
example : tests check_1626f539fee1_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第三十八条（节选）　市人民政府应当建立健全生态环境损害赔偿制度，
建立与健全事项
-/
def check_1626f539fee1_38 : Rule := ⟨.both, "市人民政府", "生态环境损害赔偿制度"⟩
theorem rule_1626f539fee1_38 (e : Evidence) :
    review check_1626f539fee1_38 e = .missing ↔ gap check_1626f539fee1_38 e :=
  gap_iff check_1626f539fee1_38 e
example : tests check_1626f539fee1_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第六条（节选）　市、县（市）、区人民政府应当将白河水系水环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_041fa2996583_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）、区人民政府", "白河水系水环境保护工作"⟩
theorem rule_041fa2996583_6 (e : Evidence) :
    review check_041fa2996583_6 e = .missing ↔ gap check_041fa2996583_6 e :=
  gap_iff check_041fa2996583_6 e
example : tests check_041fa2996583_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第二十一条（节选）　市、县（市）、区人民政府应当建立节水减污机制，
建立或设立事项
-/
def check_041fa2996583_21 : Rule := ⟨.establish, "市、县（市）、区人民政府", "节水减污机制"⟩
theorem rule_041fa2996583_21 (e : Evidence) :
    review check_041fa2996583_21 e = .missing ↔ gap check_041fa2996583_21 e :=
  gap_iff check_041fa2996583_21 e
example : tests check_041fa2996583_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
