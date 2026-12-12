import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第四条（节选）　市、县（市）人民政府应当将供热事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_baf467034e26_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）人民政府", "供热事业"⟩
theorem rule_baf467034e26_4 (e : Evidence) :
    review check_baf467034e26_4 e = .missing ↔ gap check_baf467034e26_4 e :=
  gap_iff check_baf467034e26_4 e
example : tests check_baf467034e26_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第三十八条（节选）　供热企业、热源企业应当建立健全安全生产责任制，
建立与健全事项
-/
def check_baf467034e26_38 : Rule := ⟨.both, "供热企业、热源企业", "安全生产责任制"⟩
theorem rule_baf467034e26_38 (e : Evidence) :
    review check_baf467034e26_38 e = .missing ↔ gap check_baf467034e26_38 e :=
  gap_iff check_baf467034e26_38 e
example : tests check_baf467034e26_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第四条（节选）　市、县（市、区）人民政府应当把城市绿化纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b2c5ca888163_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "城市绿化"⟩
theorem rule_b2c5ca888163_4 (e : Evidence) :
    review check_b2c5ca888163_4 e = .missing ↔ gap check_b2c5ca888163_4 e :=
  gap_iff check_b2c5ca888163_4 e
example : tests check_b2c5ca888163_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第十二条（节选）　市、县（市、区）人民政府应当建立健全大气污染防治长效机制，
建立与健全事项
-/
def check_0e8a7e200f7a_12 : Rule := ⟨.both, "市、县（市、区）人民政府", "大气污染防治长效机制"⟩
theorem rule_0e8a7e200f7a_12 (e : Evidence) :
    review check_0e8a7e200f7a_12 e = .missing ↔ gap check_0e8a7e200f7a_12 e :=
  gap_iff check_0e8a7e200f7a_12 e
example : tests check_0e8a7e200f7a_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第十六条（节选）　市、县（市、区）人民政府应当制定锅炉整治计划，
制定文件
-/
def check_0e8a7e200f7a_16 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "锅炉整治计划"⟩
theorem rule_0e8a7e200f7a_16 (e : Evidence) :
    review check_0e8a7e200f7a_16 e = .missing ↔ gap check_0e8a7e200f7a_16 e :=
  gap_iff check_0e8a7e200f7a_16 e
example : tests check_0e8a7e200f7a_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当建立健全长效监管机制，
建立与健全事项
-/
def check_0e8a7e200f7a_31 : Rule := ⟨.both, "市、县（市、区）人民政府", "长效监管机制"⟩
theorem rule_0e8a7e200f7a_31 (e : Evidence) :
    review check_0e8a7e200f7a_31 e = .missing ↔ gap check_0e8a7e200f7a_31 e :=
  gap_iff check_0e8a7e200f7a_31 e
example : tests check_0e8a7e200f7a_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第四条（节选）　市、大运河沿线县（区）人民政府应当将大运河文化遗产保护工作纳入国民经济和社会发展规划、国土空间规划，
纳入或列入事项
-/
def check_ac8b46ac042b_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划", "市、大运河沿线县（区）人民政府", "大运河文化遗产保护工作"⟩
theorem rule_ac8b46ac042b_4 (e : Evidence) :
    review check_ac8b46ac042b_4 e = .missing ↔ gap check_ac8b46ac042b_4 e :=
  gap_iff check_ac8b46ac042b_4 e
example : tests check_ac8b46ac042b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第七条（节选）　按照财政事权和支出责任相统一的原则，市、大运河沿线县（区）人民政府应当将大运河文化遗产保护经费纳入本级财政预算，
纳入或列入事项
-/
def check_ac8b46ac042b_7 : Rule := ⟨.includeIn "本级财政预算", "按照财政事权和支出责任相统一的原则，市、大运河沿线县（区）人民政府", "大运河文化遗产保护经费"⟩
theorem rule_ac8b46ac042b_7 (e : Evidence) :
    review check_ac8b46ac042b_7 e = .missing ↔ gap check_ac8b46ac042b_7 e :=
  gap_iff check_ac8b46ac042b_7 e
example : tests check_ac8b46ac042b_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当建立健全养老服务从业人员激励褒扬机制，
建立与健全事项
-/
def check_640fdb30557a_37 : Rule := ⟨.both, "市、县（市、区）人民政府", "养老服务从业人员激励褒扬机制"⟩
theorem rule_640fdb30557a_37 (e : Evidence) :
    review check_640fdb30557a_37 e = .missing ↔ gap check_640fdb30557a_37 e :=
  gap_iff check_640fdb30557a_37 e
example : tests check_640fdb30557a_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第六条（节选）　市、县（市、区）精神文明建设指导机构应当建立志愿服务工作协调机制，
建立或设立事项
-/
def check_bac16612ad55_6 : Rule := ⟨.establish, "市、县（市、区）精神文明建设指导机构", "志愿服务工作协调机制"⟩
theorem rule_bac16612ad55_6 (e : Evidence) :
    review check_bac16612ad55_6 e = .missing ↔ gap check_bac16612ad55_6 e :=
  gap_iff check_bac16612ad55_6 e
example : tests check_bac16612ad55_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第二十八条（节选）　城市管理、行政审批服务、市场监督管理等相关行政主管部门应当建立户外广告设施和招牌设置管理信息互通机制，
建立或设立事项
-/
def check_95b86cd61084_28 : Rule := ⟨.establish, "城市管理、行政审批服务、市场监督管理等相关行政主管部门", "户外广告设施和招牌设置管理信息互通机制"⟩
theorem rule_95b86cd61084_28 (e : Evidence) :
    review check_95b86cd61084_28 e = .missing ↔ gap check_95b86cd61084_28 e :=
  gap_iff check_95b86cd61084_28 e
example : tests check_95b86cd61084_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第七条（节选）　市、县（市、区）人民政府及有关部门应当建立正面宣传、鼓励引导制度，
建立或设立事项
-/
def check_b547e52de0d2_7 : Rule := ⟨.establish, "市、县（市、区）人民政府及有关部门", "正面宣传、鼓励引导制度"⟩
theorem rule_b547e52de0d2_7 (e : Evidence) :
    review check_b547e52de0d2_7 e = .missing ↔ gap check_b547e52de0d2_7 e :=
  gap_iff check_b547e52de0d2_7 e
example : tests check_b547e52de0d2_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第三十三条（节选）　市、县（市、区）人民政府和有关部门应当建立图书捐赠制度，
建立或设立事项
-/
def check_b547e52de0d2_33 : Rule := ⟨.establish, "市、县（市、区）人民政府和有关部门", "图书捐赠制度"⟩
theorem rule_b547e52de0d2_33 (e : Evidence) :
    review check_b547e52de0d2_33 e = .missing ↔ gap check_b547e52de0d2_33 e :=
  gap_iff check_b547e52de0d2_33 e
example : tests check_b547e52de0d2_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第四十一条（节选）　市、县（市、区）人民政府和有关部门应当建立道德模范、身边好人、文明市民等关爱、表扬制度，
建立或设立事项
-/
def check_b547e52de0d2_41 : Rule := ⟨.establish, "市、县（市、区）人民政府和有关部门", "道德模范、身边好人、文明市民等关爱、表扬制度"⟩
theorem rule_b547e52de0d2_41 (e : Evidence) :
    review check_b547e52de0d2_41 e = .missing ↔ gap check_b547e52de0d2_41 e :=
  gap_iff check_b547e52de0d2_41 e
example : tests check_b547e52de0d2_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第五条（节选）　市、县（市、区）人民政府应当将新型工业化发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_54774c10cd03_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "新型工业化发展"⟩
theorem rule_54774c10cd03_5 (e : Evidence) :
    review check_54774c10cd03_5 e = .missing ↔ gap check_54774c10cd03_5 e :=
  gap_iff check_54774c10cd03_5 e
example : tests check_54774c10cd03_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第十八条（节选）　各级人民政府及其有关部门应当健全完善公职人员工业素养提升机制，
健全或完善事项
-/
def check_54774c10cd03_18 : Rule := ⟨.improve, "各级人民政府及其有关部门", "完善公职人员工业素养提升机制"⟩
theorem rule_54774c10cd03_18 (e : Evidence) :
    review check_54774c10cd03_18 e = .missing ↔ gap check_54774c10cd03_18 e :=
  gap_iff check_54774c10cd03_18 e
example : tests check_54774c10cd03_18 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第二十九条（节选）　市、县（市、区）人民政府水利、发展和改革、工业和信息化等部门应当建立新型工业化项目用水保障机制，
建立或设立事项
-/
def check_54774c10cd03_29 : Rule := ⟨.establish, "市、县（市、区）人民政府水利、发展和改革、工业和信息化等部门", "新型工业化项目用水保障机制"⟩
theorem rule_54774c10cd03_29 (e : Evidence) :
    review check_54774c10cd03_29 e = .missing ↔ gap check_54774c10cd03_29 e :=
  gap_iff check_54774c10cd03_29 e
example : tests check_54774c10cd03_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第六条（节选）　市、县（市、区）人民政府以及乡镇人民政府应当设立防汛指挥机构，
建立或设立事项
-/
def check_64e73dee8304_6 : Rule := ⟨.establish, "市、县（市、区）人民政府以及乡镇人民政府", "防汛指挥机构"⟩
theorem rule_64e73dee8304_6 (e : Evidence) :
    review check_64e73dee8304_6 e = .missing ↔ gap check_64e73dee8304_6 e :=
  gap_iff check_64e73dee8304_6 e
example : tests check_64e73dee8304_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第八条（节选）　学校应当将暴雨及其次生灾害应对知识纳入安全教育内容，
纳入或列入事项
-/
def check_64e73dee8304_8 : Rule := ⟨.includeIn "安全教育内容", "学校", "暴雨及其次生灾害应对知识"⟩
theorem rule_64e73dee8304_8 (e : Evidence) :
    review check_64e73dee8304_8 e = .missing ↔ gap check_64e73dee8304_8 e :=
  gap_iff check_64e73dee8304_8 e
example : tests check_64e73dee8304_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第二十条（节选）　市、县（市、区）人民政府及有关部门应当建立健全应急通信保障体系，
建立与健全事项
-/
def check_64e73dee8304_20 : Rule := ⟨.both, "市、县（市、区）人民政府及有关部门", "应急通信保障体系"⟩
theorem rule_64e73dee8304_20 (e : Evidence) :
    review check_64e73dee8304_20 e = .missing ↔ gap check_64e73dee8304_20 e :=
  gap_iff check_64e73dee8304_20 e
example : tests check_64e73dee8304_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当建立健全汶阳田保护利用长效监管机制，
建立与健全事项
-/
def check_cc68abffa4dd_23 : Rule := ⟨.both, "市、县（市、区）人民政府", "汶阳田保护利用长效监管机制"⟩
theorem rule_cc68abffa4dd_23 (e : Evidence) :
    review check_cc68abffa4dd_23 e = .missing ↔ gap check_cc68abffa4dd_23 e :=
  gap_iff check_cc68abffa4dd_23 e
example : tests check_cc68abffa4dd_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38
原文节选
第七条（节选）　红十字会应当将无偿献血纳入日常工作，
纳入或列入事项
-/
def check_9d554cd35a04_7 : Rule := ⟨.includeIn "日常工作", "红十字会", "无偿献血"⟩
theorem rule_9d554cd35a04_7 (e : Evidence) :
    review check_9d554cd35a04_7 e = .missing ↔ gap check_9d554cd35a04_7 e :=
  gap_iff check_9d554cd35a04_7 e
example : tests check_9d554cd35a04_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当建立覆盖生产、流通、消费、使用等领域的生活垃圾源头减量工作机制，
建立或设立事项
-/
def check_0b36fc171dda_21 : Rule := ⟨.establish, "市、县（市、区）人民政府", "覆盖生产、流通、消费、使用等领域的生活垃圾源头减量工作机制"⟩
theorem rule_0b36fc171dda_21 (e : Evidence) :
    review check_0b36fc171dda_21 e = .missing ↔ gap check_0b36fc171dda_21 e :=
  gap_iff check_0b36fc171dda_21 e
example : tests check_0b36fc171dda_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第四条（节选）　泰安市人民政府（以下简称市人民政府）应当建立协商协调机制，
建立或设立事项
-/
def check_5d28ef99fd9b_4 : Rule := ⟨.establish, "泰安市人民政府（以下简称市人民政府）", "协商协调机制"⟩
theorem rule_5d28ef99fd9b_4 (e : Evidence) :
    review check_5d28ef99fd9b_4 e = .missing ↔ gap check_5d28ef99fd9b_4 e :=
  gap_iff check_5d28ef99fd9b_4 e
example : tests check_5d28ef99fd9b_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第七条（节选）　市人民政府应当建立泰山景区生态补偿机制，
建立或设立事项
-/
def check_5d28ef99fd9b_7 : Rule := ⟨.establish, "市人民政府", "泰山景区生态补偿机制"⟩
theorem rule_5d28ef99fd9b_7 (e : Evidence) :
    review check_5d28ef99fd9b_7 e = .missing ↔ gap check_5d28ef99fd9b_7 e :=
  gap_iff check_5d28ef99fd9b_7 e
example : tests check_5d28ef99fd9b_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第十条（节选）　泰山景区管委会应当建立生态损害赔偿制度，
建立或设立事项
-/
def check_5d28ef99fd9b_10 : Rule := ⟨.establish, "泰山景区管委会", "生态损害赔偿制度"⟩
theorem rule_5d28ef99fd9b_10 (e : Evidence) :
    review check_5d28ef99fd9b_10 e = .missing ↔ gap check_5d28ef99fd9b_10 e :=
  gap_iff check_5d28ef99fd9b_10 e
example : tests check_5d28ef99fd9b_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第十五条（节选）　泰山景区管委会应当建立生物多样性的信息监测网络，
建立或设立事项
-/
def check_5d28ef99fd9b_15 : Rule := ⟨.establish, "泰山景区管委会", "生物多样性的信息监测网络"⟩
theorem rule_5d28ef99fd9b_15 (e : Evidence) :
    review check_5d28ef99fd9b_15 e = .missing ↔ gap check_5d28ef99fd9b_15 e :=
  gap_iff check_5d28ef99fd9b_15 e
example : tests check_5d28ef99fd9b_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第二十九条（节选）　泰山景区管委会应当建立突发事件、气象灾害等预防机制，
建立或设立事项
-/
def check_5d28ef99fd9b_29 : Rule := ⟨.establish, "泰山景区管委会", "突发事件、气象灾害等预防机制"⟩
theorem rule_5d28ef99fd9b_29 (e : Evidence) :
    review check_5d28ef99fd9b_29 e = .missing ↔ gap check_5d28ef99fd9b_29 e :=
  gap_iff check_5d28ef99fd9b_29 e
example : tests check_5d28ef99fd9b_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
