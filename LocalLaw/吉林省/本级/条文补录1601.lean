import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第四条（节选）　省、设区的市（自治州）、县（市、区）、乡（镇）应当建立乡村振兴工作第一责任人制度。
建立或设立事项
-/
def check_445e192f3103_4 : Rule := ⟨.establish, "省、设区的市（自治州）、县（市、区）、乡（镇）", "乡村振兴工作第一责任人制度"⟩
theorem rule_445e192f3103_4 (e : Evidence) :
    review check_445e192f3103_4 e = .missing ↔ gap check_445e192f3103_4 e :=
  gap_iff check_445e192f3103_4 e
example : tests check_445e192f3103_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第四十六条（节选）　县级以上人民政府应当建立有效激励机制，
建立或设立事项
-/
def check_445e192f3103_46 : Rule := ⟨.establish, "县级以上人民政府", "有效激励机制"⟩
theorem rule_445e192f3103_46 (e : Evidence) :
    review check_445e192f3103_46 e = .missing ↔ gap check_445e192f3103_46 e :=
  gap_iff check_445e192f3103_46 e
example : tests check_445e192f3103_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第八十二条（节选）　各级人民政府应当建立农村低收入人口、欠发达地区帮扶长效机制，
建立或设立事项
-/
def check_445e192f3103_82 : Rule := ⟨.establish, "各级人民政府", "农村低收入人口、欠发达地区帮扶长效机制"⟩
theorem rule_445e192f3103_82 (e : Evidence) :
    review check_445e192f3103_82 e = .missing ↔ gap check_445e192f3103_82 e :=
  gap_iff check_445e192f3103_82 e
example : tests check_445e192f3103_82 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第三十五条（节选）　乡镇人民政府和街道办事处应当建立健全行政执法与刑事司法双向衔接工作机制，
建立与健全事项
-/
def check_d04c90d55be5_35 : Rule := ⟨.both, "乡镇人民政府和街道办事处", "行政执法与刑事司法双向衔接工作机制"⟩
theorem rule_d04c90d55be5_35 (e : Evidence) :
    review check_d04c90d55be5_35 e = .missing ↔ gap check_d04c90d55be5_35 e :=
  gap_iff check_d04c90d55be5_35 e
example : tests check_d04c90d55be5_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第四十八条（节选）　县级人民政府应当建立健全乡镇和街道综合行政执法的评价考核制度，
建立与健全事项
-/
def check_d04c90d55be5_48 : Rule := ⟨.both, "县级人民政府", "乡镇和街道综合行政执法的评价考核制度"⟩
theorem rule_d04c90d55be5_48 (e : Evidence) :
    review check_d04c90d55be5_48 e = .missing ↔ gap check_d04c90d55be5_48 e :=
  gap_iff check_d04c90d55be5_48 e
example : tests check_d04c90d55be5_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第二十九条（节选）　省人民政府和有关的市（州）、县（市、区）人民政府农业农村、林业和草原、市场监督管理等部门应当建立统一的人参种植、加工、经营的全过程质量安全追溯制度和追溯协作机制。
建立或设立事项
-/
def check_2e4d9cf7473b_29 : Rule := ⟨.establish, "省人民政府和有关的市（州）、县（市、区）人民政府农业农村、林业和草原、市场监督管理等部门", "统一的人参种植、加工、经营的全过程质量安全追溯制度和追溯协作机制"⟩
theorem rule_2e4d9cf7473b_29 (e : Evidence) :
    review check_2e4d9cf7473b_29 e = .missing ↔ gap check_2e4d9cf7473b_29 e :=
  gap_iff check_2e4d9cf7473b_29 e
example : tests check_2e4d9cf7473b_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第三十七条（节选）　省人民政府和有关的市（州）、县（市、区）人民政府应当建立完善人参产业创新研发和技术推广体系，
建立与健全事项
-/
def check_2e4d9cf7473b_37 : Rule := ⟨.both, "省人民政府和有关的市（州）、县（市、区）人民政府", "人参产业创新研发和技术推广体系"⟩
theorem rule_2e4d9cf7473b_37 (e : Evidence) :
    review check_2e4d9cf7473b_37 e = .missing ↔ gap check_2e4d9cf7473b_37 e :=
  gap_iff check_2e4d9cf7473b_37 e
example : tests check_2e4d9cf7473b_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第三十二条（节选）　人才合作交流应当完善以市场为导向、企业为主体、高等学校和科研机构为依托的合作体系，
健全或完善事项
-/
def check_50c38a60dc92_32 : Rule := ⟨.improve, "人才合作交流", "以市场为导向、企业为主体、高等学校和科研机构为依托的合作体系"⟩
theorem rule_50c38a60dc92_32 (e : Evidence) :
    review check_50c38a60dc92_32 e = .missing ↔ gap check_50c38a60dc92_32 e :=
  gap_iff check_50c38a60dc92_32 e
example : tests check_50c38a60dc92_32 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第九十三条（节选）　人民法院、人民检察院应当建立公正高效的诉讼服务体系，
建立或设立事项
-/
def check_f3f86511181f_93 : Rule := ⟨.establish, "人民法院、人民检察院", "公正高效的诉讼服务体系"⟩
theorem rule_f3f86511181f_93 (e : Evidence) :
    review check_f3f86511181f_93 e = .missing ↔ gap check_f3f86511181f_93 e :=
  gap_iff check_f3f86511181f_93 e
example : tests check_f3f86511181f_93 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第三十九条（节选）　政府设立的研究开发机构、高等院校应当建立符合科技成果转化工作特点的岗位管理、人员选聘、职称评审和考核评价制度，
建立或设立事项
-/
def check_4624ad00a18e_39 : Rule := ⟨.establish, "政府设立的研究开发机构、高等院校", "符合科技成果转化工作特点的岗位管理、人员选聘、职称评审和考核评价制度"⟩
theorem rule_4624ad00a18e_39 (e : Evidence) :
    review check_4624ad00a18e_39 e = .missing ↔ gap check_4624ad00a18e_39 e :=
  gap_iff check_4624ad00a18e_39 e
example : tests check_4624ad00a18e_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第四十条（节选）　研究开发机构、高等院校应当建立完善职务科技成果披露制度，
建立与健全事项
-/
def check_4624ad00a18e_40 : Rule := ⟨.both, "研究开发机构、高等院校", "职务科技成果披露制度"⟩
theorem rule_4624ad00a18e_40 (e : Evidence) :
    review check_4624ad00a18e_40 e = .missing ↔ gap check_4624ad00a18e_40 e :=
  gap_iff check_4624ad00a18e_40 e
example : tests check_4624ad00a18e_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文节选
第十八条（节选）　省、设区的市、自治州公共图书馆、博物馆、文化馆、美术馆、科技馆等公共文化设施管理单位应当建立健全法人治理机构，
建立与健全事项
-/
def check_46c110c3a547_18 : Rule := ⟨.both, "省、设区的市、自治州公共图书馆、博物馆、文化馆、美术馆、科技馆等公共文化设施管理单位", "法人治理机构"⟩
theorem rule_46c110c3a547_18 (e : Evidence) :
    review check_46c110c3a547_18 e = .missing ↔ gap check_46c110c3a547_18 e :=
  gap_iff check_46c110c3a547_18 e
example : tests check_46c110c3a547_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第五十条（节选）　交通运输主管部门应当建立公路水运工程质量和安全生产违法行为信息库，
建立或设立事项
-/
def check_67bb7440d11e_50 : Rule := ⟨.establish, "交通运输主管部门", "公路水运工程质量和安全生产违法行为信息库"⟩
theorem rule_67bb7440d11e_50 (e : Evidence) :
    review check_67bb7440d11e_50 e = .missing ↔ gap check_67bb7440d11e_50 e :=
  gap_iff check_67bb7440d11e_50 e
example : tests check_67bb7440d11e_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第十八条（节选）　当地人民政府对自谋职业者，给予一次性经济补助和政策上的优惠，并应当制定具体办法。
制定文件
-/
def check_d11e8bc92dbf_18 : Rule := ⟨.formulate, "当地人民政府对自谋职业者，给予一次性经济补助和政策上的优惠，并", "具体办法"⟩
theorem rule_d11e8bc92dbf_18 (e : Evidence) :
    review check_d11e8bc92dbf_18 e = .missing ↔ gap check_d11e8bc92dbf_18 e :=
  gap_iff check_d11e8bc92dbf_18 e
example : tests check_d11e8bc92dbf_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第九条（节选）　省和设区的市、自治州人民政府有关行政主管部门应当建立健全养老服务标准体系，
建立与健全事项
-/
def check_7b8e5a0b6768_9 : Rule := ⟨.both, "省和设区的市、自治州人民政府有关行政主管部门", "养老服务标准体系"⟩
theorem rule_7b8e5a0b6768_9 (e : Evidence) :
    review check_7b8e5a0b6768_9 e = .missing ↔ gap check_7b8e5a0b6768_9 e :=
  gap_iff check_7b8e5a0b6768_9 e
example : tests check_7b8e5a0b6768_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第四十四条（节选）　符合条件的相关机构应当建立健全养老床位和医疗床位规范转换机制。
建立与健全事项
-/
def check_7b8e5a0b6768_44 : Rule := ⟨.both, "符合条件的相关机构", "养老床位和医疗床位规范转换机制"⟩
theorem rule_7b8e5a0b6768_44 (e : Evidence) :
    review check_7b8e5a0b6768_44 e = .missing ↔ gap check_7b8e5a0b6768_44 e :=
  gap_iff check_7b8e5a0b6768_44 e
example : tests check_7b8e5a0b6768_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第十四条（节选）　县级以上人民政府农村扶贫开发行政主管部门应当建立、完善农村扶贫开发建档立卡信息管理系统，
建立与健全事项
-/
def check_60469e0e59da_14 : Rule := ⟨.both, "县级以上人民政府农村扶贫开发行政主管部门", "农村扶贫开发建档立卡信息管理系统"⟩
theorem rule_60469e0e59da_14 (e : Evidence) :
    review check_60469e0e59da_14 e = .missing ↔ gap check_60469e0e59da_14 e :=
  gap_iff check_60469e0e59da_14 e
example : tests check_60469e0e59da_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第二十七条（节选）　农民专业合作社联合社应当建立财务管理制度，
建立或设立事项
-/
def check_9b3e29d2d188_27 : Rule := ⟨.establish, "农民专业合作社联合社", "财务管理制度"⟩
theorem rule_9b3e29d2d188_27 (e : Evidence) :
    review check_9b3e29d2d188_27 e = .missing ↔ gap check_9b3e29d2d188_27 e :=
  gap_iff check_9b3e29d2d188_27 e
example : tests check_9b3e29d2d188_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第十三条（节选）　劳动保障主管部门应当建立举报制度，
建立或设立事项
-/
def check_83574a9fca6b_13 : Rule := ⟨.establish, "劳动保障主管部门", "举报制度"⟩
theorem rule_83574a9fca6b_13 (e : Evidence) :
    review check_83574a9fca6b_13 e = .missing ↔ gap check_83574a9fca6b_13 e :=
  gap_iff check_83574a9fca6b_13 e
example : tests check_83574a9fca6b_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第五十条（节选）　博物馆应当建立健全志愿服务机制，
建立与健全事项
-/
def check_c585ace03d55_50 : Rule := ⟨.both, "博物馆", "志愿服务机制"⟩
theorem rule_c585ace03d55_50 (e : Evidence) :
    review check_c585ace03d55_50 e = .missing ↔ gap check_c585ace03d55_50 e :=
  gap_iff check_c585ace03d55_50 e
example : tests check_c585ace03d55_50 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第六条（节选）　人大常委会应当建立健全备案审查衔接联动机制，
建立与健全事项
-/
def check_cb0b626188a9_6 : Rule := ⟨.both, "人大常委会", "备案审查衔接联动机制"⟩
theorem rule_cb0b626188a9_6 (e : Evidence) :
    review check_cb0b626188a9_6 e = .missing ↔ gap check_cb0b626188a9_6 e :=
  gap_iff check_cb0b626188a9_6 e
example : tests check_cb0b626188a9_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第二十七条（节选）　县级以上人民政府应当将哲学社会科学普及场所、场馆、设施建设纳入国土空间规划，
纳入或列入事项
-/
def check_1496b6826732_27 : Rule := ⟨.includeIn "国土空间规划", "县级以上人民政府", "哲学社会科学普及场所、场馆、设施建设"⟩
theorem rule_1496b6826732_27 (e : Evidence) :
    review check_1496b6826732_27 e = .missing ↔ gap check_1496b6826732_27 e :=
  gap_iff check_1496b6826732_27 e
example : tests check_1496b6826732_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第十六条（节选）　各类学校应当将国防教育列入教育教学计划，
纳入或列入事项
-/
def check_d7341324dec9_16 : Rule := ⟨.includeIn "教育教学计划", "各类学校", "国防教育"⟩
theorem rule_d7341324dec9_16 (e : Evidence) :
    review check_d7341324dec9_16 e = .missing ↔ gap check_d7341324dec9_16 e :=
  gap_iff check_d7341324dec9_16 e
example : tests check_d7341324dec9_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第二十条（节选）　社区居民委员会、村民委员会应当把国防教育纳入社会主义精神文明建设内容，
纳入或列入事项
-/
def check_d7341324dec9_20 : Rule := ⟨.includeIn "社会主义精神文明建设内容", "社区居民委员会、村民委员会", "国防教育"⟩
theorem rule_d7341324dec9_20 (e : Evidence) :
    review check_d7341324dec9_20 e = .missing ↔ gap check_d7341324dec9_20 e :=
  gap_iff check_d7341324dec9_20 e
example : tests check_d7341324dec9_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第二十三条（节选）　因挖损、塌陷、压占等造成土地破坏，用地单位和个人依法承担复垦义务，复垦应当编制土地复垦方案，
编制文件
-/
def check_818527fe48c0_23 : Rule := ⟨.compile, "因挖损、塌陷、压占等造成土地破坏，用地单位和个人依法承担复垦义务，复垦", "土地复垦方案"⟩
theorem rule_818527fe48c0_23 (e : Evidence) :
    review check_818527fe48c0_23 e = .missing ↔ gap check_818527fe48c0_23 e :=
  gap_iff check_818527fe48c0_23 e
example : tests check_818527fe48c0_23 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第七条（节选）　省、市（州）、县（市）人民政府应当设立城乡规划委员会，
建立或设立事项
-/
def check_65f2c8c814b3_7 : Rule := ⟨.establish, "省、市（州）、县（市）人民政府", "城乡规划委员会"⟩
theorem rule_65f2c8c814b3_7 (e : Evidence) :
    review check_65f2c8c814b3_7 e = .missing ↔ gap check_65f2c8c814b3_7 e :=
  gap_iff check_65f2c8c814b3_7 e
example : tests check_65f2c8c814b3_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第六十五条（节选）　省、市（州）人民政府应当建立城乡规划督察员制度，
建立或设立事项
-/
def check_65f2c8c814b3_65 : Rule := ⟨.establish, "省、市（州）人民政府", "城乡规划督察员制度"⟩
theorem rule_65f2c8c814b3_65 (e : Evidence) :
    review check_65f2c8c814b3_65 e = .missing ↔ gap check_65f2c8c814b3_65 e :=
  gap_iff check_65f2c8c814b3_65 e
example : tests check_65f2c8c814b3_65 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第二十七条（节选）　城市交通运输主管部门和城市公共汽电车经营者应当制定城市公共汽电车客运突发事件应急预案，
制定文件
-/
def check_4f7b9d5e80c3_27 : Rule := ⟨.formulate, "城市交通运输主管部门和城市公共汽电车经营者", "城市公共汽电车客运突发事件应急预案"⟩
theorem rule_4f7b9d5e80c3_27 (e : Evidence) :
    review check_4f7b9d5e80c3_27 e = .missing ↔ gap check_4f7b9d5e80c3_27 e :=
  gap_iff check_4f7b9d5e80c3_27 e
example : tests check_4f7b9d5e80c3_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第五条（节选）　市（州）、县（市）人民政府城市市容和环境卫生主管部门应当将城市市容、环境卫生专项规划纳入国土空间规划，
纳入或列入事项
-/
def check_fc175734a1ee_5 : Rule := ⟨.includeIn "国土空间规划", "市（州）、县（市）人民政府城市市容和环境卫生主管部门", "城市市容、环境卫生专项规划"⟩
theorem rule_fc175734a1ee_5 (e : Evidence) :
    review check_fc175734a1ee_5 e = .missing ↔ gap check_fc175734a1ee_5 e :=
  gap_iff check_fc175734a1ee_5 e
example : tests check_fc175734a1ee_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第六条（节选）　市（州）、县（市）人民政府应当将城市市容、环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_fc175734a1ee_6 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市（州）、县（市）人民政府", "城市市容、环境卫生事业"⟩
theorem rule_fc175734a1ee_6 (e : Evidence) :
    review check_fc175734a1ee_6 e = .missing ↔ gap check_fc175734a1ee_6 e :=
  gap_iff check_fc175734a1ee_6 e
example : tests check_fc175734a1ee_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第四十五条（节选）　各县（市、区）应当建立健全相关部门一体联动的纠纷多元化解工作平台，
建立与健全事项
-/
def check_7e9aa5386f95_45 : Rule := ⟨.both, "各县（市、区）", "相关部门一体联动的纠纷多元化解工作平台"⟩
theorem rule_7e9aa5386f95_45 (e : Evidence) :
    review check_7e9aa5386f95_45 e = .missing ↔ gap check_7e9aa5386f95_45 e :=
  gap_iff check_7e9aa5386f95_45 e
example : tests check_7e9aa5386f95_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第五十一条（节选）　各纠纷化解组织的主管部门或业务指导部门，应当建立健全纠纷化解组织人员的履职保护等相关机制，
建立与健全事项
-/
def check_7e9aa5386f95_51 : Rule := ⟨.both, "各纠纷化解组织的主管部门或业务指导部门，", "纠纷化解组织人员的履职保护等相关机制"⟩
theorem rule_7e9aa5386f95_51 (e : Evidence) :
    review check_7e9aa5386f95_51 e = .missing ↔ gap check_7e9aa5386f95_51 e :=
  gap_iff check_7e9aa5386f95_51 e
example : tests check_7e9aa5386f95_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第八十三条（节选）　有关行业组织应当建立健全本行业的数据安全保护规范和协作机制，
建立与健全事项
-/
def check_d64efb7df639_83 : Rule := ⟨.both, "有关行业组织", "本行业的数据安全保护规范和协作机制"⟩
theorem rule_d64efb7df639_83 (e : Evidence) :
    review check_d64efb7df639_83 e = .missing ↔ gap check_d64efb7df639_83 e :=
  gap_iff check_d64efb7df639_83 e
example : tests check_d64efb7df639_83 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第八十六条（节选）　行政机关、公共企事业单位以及其他数据处理者应当建立健全重要系统、重要数据容灾备份制度，
建立与健全事项
-/
def check_d64efb7df639_86 : Rule := ⟨.both, "行政机关、公共企事业单位以及其他数据处理者", "重要系统、重要数据容灾备份制度"⟩
theorem rule_d64efb7df639_86 (e : Evidence) :
    review check_d64efb7df639_86 e = .missing ↔ gap check_d64efb7df639_86 e :=
  gap_iff check_d64efb7df639_86 e
example : tests check_d64efb7df639_86 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第二十二条（节选）　石油、化工以及其他生产和使用有机溶剂的企业，应当建立泄漏检测与修复制度，
建立或设立事项
-/
def check_0ca52f429a69_22 : Rule := ⟨.establish, "石油、化工以及其他生产和使用有机溶剂的企业，", "泄漏检测与修复制度"⟩
theorem rule_0ca52f429a69_22 (e : Evidence) :
    review check_0ca52f429a69_22 e = .missing ↔ gap check_0ca52f429a69_22 e :=
  gap_iff check_0ca52f429a69_22 e
example : tests check_0ca52f429a69_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第八条（节选）　省宗教事务部门应当建立全省统一的宗教工作信息化平台，
建立或设立事项
-/
def check_60fdad97aa85_8 : Rule := ⟨.establish, "省宗教事务部门", "全省统一的宗教工作信息化平台"⟩
theorem rule_60fdad97aa85_8 (e : Evidence) :
    review check_60fdad97aa85_8 e = .missing ↔ gap check_60fdad97aa85_8 e :=
  gap_iff check_60fdad97aa85_8 e
example : tests check_60fdad97aa85_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第四十四条（节选）　县级以上地方各级人民代表大会或其常务委员会应当设立代表联络机构，
建立或设立事项
-/
def check_1ff4c66268bc_44 : Rule := ⟨.establish, "县级以上地方各级人民代表大会或其常务委员会", "代表联络机构"⟩
theorem rule_1ff4c66268bc_44 (e : Evidence) :
    review check_1ff4c66268bc_44 e = .missing ↔ gap check_1ff4c66268bc_44 e :=
  gap_iff check_1ff4c66268bc_44 e
example : tests check_1ff4c66268bc_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第二十三条（节选）　县级以上地方总工会应当建立健全法律援助工作机制，
建立与健全事项
-/
def check_bef7a32f49c4_23 : Rule := ⟨.both, "县级以上地方总工会", "法律援助工作机制"⟩
theorem rule_bef7a32f49c4_23 (e : Evidence) :
    review check_bef7a32f49c4_23 e = .missing ↔ gap check_bef7a32f49c4_23 e :=
  gap_iff check_bef7a32f49c4_23 e
example : tests check_bef7a32f49c4_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第十八条（节选）　省、辖有自治县的市人民政府应当将民族自治地方的旅游业发展纳入旅游总体规划，
纳入或列入事项
-/
def check_a412bed22c86_18 : Rule := ⟨.includeIn "旅游总体规划", "省、辖有自治县的市人民政府", "民族自治地方的旅游业发展"⟩
theorem rule_a412bed22c86_18 (e : Evidence) :
    review check_a412bed22c86_18 e = .missing ↔ gap check_a412bed22c86_18 e :=
  gap_iff check_a412bed22c86_18 e
example : tests check_a412bed22c86_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第三十条（节选）　省人民政府有关部门、辖有自治县的市人民政府应当制定实施本办法的具体措施。
制定文件
-/
def check_a412bed22c86_30 : Rule := ⟨.formulate, "省人民政府有关部门、辖有自治县的市人民政府", "实施本办法的具体措施"⟩
theorem rule_a412bed22c86_30 (e : Evidence) :
    review check_a412bed22c86_30 e = .missing ↔ gap check_a412bed22c86_30 e :=
  gap_iff check_a412bed22c86_30 e
example : tests check_a412bed22c86_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第十二条（节选）　机关、部队、企业事业单位、社会团体以及其他组织，应当建立对本单位机动车驾驶人进行道路交通安全教育、培训、考核的制度，
建立或设立事项
-/
def check_cf489207f45e_12 : Rule := ⟨.establish, "机关、部队、企业事业单位、社会团体以及其他组织，", "对本单位机动车驾驶人进行道路交通安全教育、培训、考核的制度"⟩
theorem rule_cf489207f45e_12 (e : Evidence) :
    review check_cf489207f45e_12 e = .missing ↔ gap check_cf489207f45e_12 e :=
  gap_iff check_cf489207f45e_12 e
example : tests check_cf489207f45e_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第十二条（节选）　住房和城乡建设主管部门应当建立健全招标代理机构专业能力评价机制，
建立与健全事项
-/
def check_251b2e9bf458_12 : Rule := ⟨.both, "住房和城乡建设主管部门", "招标代理机构专业能力评价机制"⟩
theorem rule_251b2e9bf458_12 (e : Evidence) :
    review check_251b2e9bf458_12 e = .missing ↔ gap check_251b2e9bf458_12 e :=
  gap_iff check_251b2e9bf458_12 e
example : tests check_251b2e9bf458_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第十四条（节选）　省公共资源交易公共服务平台与省建筑市场监管公共服务平台应当建立招标投标信息和数据共享机制。
建立或设立事项
-/
def check_251b2e9bf458_14 : Rule := ⟨.establish, "省公共资源交易公共服务平台与省建筑市场监管公共服务平台", "招标投标信息和数据共享机制"⟩
theorem rule_251b2e9bf458_14 (e : Evidence) :
    review check_251b2e9bf458_14 e = .missing ↔ gap check_251b2e9bf458_14 e :=
  gap_iff check_251b2e9bf458_14 e
example : tests check_251b2e9bf458_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第三十三条（节选）　工程建设标准设计中应用的新技术、新工艺、新设备、新材料，应当制定地方标准。
制定文件
-/
def check_35b941641280_33 : Rule := ⟨.formulate, "工程建设标准设计中应用的新技术、新工艺、新设备、新材料，", "地方标准"⟩
theorem rule_35b941641280_33 (e : Evidence) :
    review check_35b941641280_33 e = .missing ↔ gap check_35b941641280_33 e :=
  gap_iff check_35b941641280_33 e
example : tests check_35b941641280_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第三十六条（节选）　政府设立的研究开发机构、高等院校应当建立科技成果转化相关的职称评定、岗位管理和考核评价制度。
建立或设立事项
-/
def check_aa89eb196cb2_36 : Rule := ⟨.establish, "政府设立的研究开发机构、高等院校", "科技成果转化相关的职称评定、岗位管理和考核评价制度"⟩
theorem rule_aa89eb196cb2_36 (e : Evidence) :
    review check_aa89eb196cb2_36 e = .missing ↔ gap check_aa89eb196cb2_36 e :=
  gap_iff check_aa89eb196cb2_36 e
example : tests check_aa89eb196cb2_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第二十七条（节选）　销售可能严重影响电磁环境的无线电发射设备，销售者应当建立销售台账。
建立或设立事项
-/
def check_f7d5f7ad694b_27 : Rule := ⟨.establish, "销售可能严重影响电磁环境的无线电发射设备，销售者", "销售台账"⟩
theorem rule_f7d5f7ad694b_27 (e : Evidence) :
    review check_f7d5f7ad694b_27 e = .missing ↔ gap check_f7d5f7ad694b_27 e :=
  gap_iff check_f7d5f7ad694b_27 e
example : tests check_f7d5f7ad694b_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第十八条（节选）　学校、幼儿园以及婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等应当建立以主要负责人为第一责任人的未成年人保护工作制度，
建立或设立事项
-/
def check_b606c4ec4455_18 : Rule := ⟨.establish, "学校、幼儿园以及婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等", "以主要负责人为第一责任人的未成年人保护工作制度"⟩
theorem rule_b606c4ec4455_18 (e : Evidence) :
    review check_b606c4ec4455_18 e = .missing ↔ gap check_b606c4ec4455_18 e :=
  gap_iff check_b606c4ec4455_18 e
example : tests check_b606c4ec4455_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第二十二条（节选）　学校、幼儿园应当建立食品安全管理制度，
建立或设立事项
-/
def check_b606c4ec4455_22 : Rule := ⟨.establish, "学校、幼儿园", "食品安全管理制度"⟩
theorem rule_b606c4ec4455_22 (e : Evidence) :
    review check_b606c4ec4455_22 e = .missing ↔ gap check_b606c4ec4455_22 e :=
  gap_iff check_b606c4ec4455_22 e
example : tests check_b606c4ec4455_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第二十六条（节选）　学校、幼儿园应当建立预防性侵害、性骚扰未成年人工作制度，
建立或设立事项
-/
def check_b606c4ec4455_26 : Rule := ⟨.establish, "学校、幼儿园", "预防性侵害、性骚扰未成年人工作制度"⟩
theorem rule_b606c4ec4455_26 (e : Evidence) :
    review check_b606c4ec4455_26 e = .missing ↔ gap check_b606c4ec4455_26 e :=
  gap_iff check_b606c4ec4455_26 e
example : tests check_b606c4ec4455_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第三十二条（节选）　对汇入松花江直接造成三湖泥沙淤积、水质污染的辉发河、拉法河等非保护区之内的河流，当地县级人民政府必须制定治理规划，
制定文件
-/
def check_bed2be018281_32 : Rule := ⟨.formulate, "对汇入松花江直接造成三湖泥沙淤积、水质污染的辉发河、拉法河等非保护区之内的河流，当地县级人民政府", "治理规划"⟩
theorem rule_bed2be018281_32 (e : Evidence) :
    review check_bed2be018281_32 e = .missing ↔ gap check_bed2be018281_32 e :=
  gap_iff check_bed2be018281_32 e
example : tests check_bed2be018281_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第六条（节选）　省人民政府应当建立林木种子储备制度，
建立或设立事项
-/
def check_5ef15016643f_6 : Rule := ⟨.establish, "省人民政府", "林木种子储备制度"⟩
theorem rule_5ef15016643f_6 (e : Evidence) :
    review check_5ef15016643f_6 e = .missing ↔ gap check_5ef15016643f_6 e :=
  gap_iff check_5ef15016643f_6 e
example : tests check_5ef15016643f_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第十一条（节选）　重点林区的县级以上人民政府森林防火指挥机构应当建立森林防火专职指挥制度。
建立或设立事项
-/
def check_016e878c4211_11 : Rule := ⟨.establish, "重点林区的县级以上人民政府森林防火指挥机构", "森林防火专职指挥制度"⟩
theorem rule_016e878c4211_11 (e : Evidence) :
    review check_016e878c4211_11 e = .missing ↔ gap check_016e878c4211_11 e :=
  gap_iff check_016e878c4211_11 e
example : tests check_016e878c4211_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第十五条（节选）　有直属林场的市（州）人民政府、林区的县级人民政府和国有林管理机构应当建立森林火灾专业扑救队伍。
建立或设立事项
-/
def check_016e878c4211_15 : Rule := ⟨.establish, "有直属林场的市（州）人民政府、林区的县级人民政府和国有林管理机构", "森林火灾专业扑救队伍"⟩
theorem rule_016e878c4211_15 (e : Evidence) :
    review check_016e878c4211_15 e = .missing ↔ gap check_016e878c4211_15 e :=
  gap_iff check_016e878c4211_15 e
example : tests check_016e878c4211_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第二十条（节选）　各级人民政府森林防火指挥机构、林业主管部门和森林、林木、林地的经营管理单位应当制定森林火险预警响应预案，
制定文件
-/
def check_016e878c4211_20 : Rule := ⟨.formulate, "各级人民政府森林防火指挥机构、林业主管部门和森林、林木、林地的经营管理单位", "森林火险预警响应预案"⟩
theorem rule_016e878c4211_20 (e : Evidence) :
    review check_016e878c4211_20 e = .missing ↔ gap check_016e878c4211_20 e :=
  gap_iff check_016e878c4211_20 e
example : tests check_016e878c4211_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第二十八条（节选）　森林防火期内，各级森林防火指挥机构及其森林防火组织应当建立值班值守制度，
建立或设立事项
-/
def check_016e878c4211_28 : Rule := ⟨.establish, "森林防火期内，各级森林防火指挥机构及其森林防火组织", "值班值守制度"⟩
theorem rule_016e878c4211_28 (e : Evidence) :
    review check_016e878c4211_28 e = .missing ↔ gap check_016e878c4211_28 e :=
  gap_iff check_016e878c4211_28 e
example : tests check_016e878c4211_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第二十八条（节选）　省人民政府及其有关部门应当建立健全科技资源开放共享机制，
建立与健全事项
-/
def check_18a634f3a76b_28 : Rule := ⟨.both, "省人民政府及其有关部门", "科技资源开放共享机制"⟩
theorem rule_18a634f3a76b_28 (e : Evidence) :
    review check_18a634f3a76b_28 e = .missing ↔ gap check_18a634f3a76b_28 e :=
  gap_iff check_18a634f3a76b_28 e
example : tests check_18a634f3a76b_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第四十七条（节选）　县级以上人民政府及其有关部门、工商业联合会应当建立健全民营经济组织经营者教育培训机制，
建立与健全事项
-/
def check_18a634f3a76b_47 : Rule := ⟨.both, "县级以上人民政府及其有关部门、工商业联合会", "民营经济组织经营者教育培训机制"⟩
theorem rule_18a634f3a76b_47 (e : Evidence) :
    review check_18a634f3a76b_47 e = .missing ↔ gap check_18a634f3a76b_47 e :=
  gap_iff check_18a634f3a76b_47 e
example : tests check_18a634f3a76b_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第五十条（节选）　人力资源和社会保障部门应当完善人力资源服务机制，
健全或完善事项
-/
def check_18a634f3a76b_50 : Rule := ⟨.improve, "人力资源和社会保障部门", "人力资源服务机制"⟩
theorem rule_18a634f3a76b_50 (e : Evidence) :
    review check_18a634f3a76b_50 e = .missing ↔ gap check_18a634f3a76b_50 e :=
  gap_iff check_18a634f3a76b_50 e
example : tests check_18a634f3a76b_50 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第八条（节选）　县级以上人民政府、有关部门应当完善农业气象防灾减灾综合协调机制，
健全或完善事项
-/
def check_fa80754e2ce7_8 : Rule := ⟨.improve, "县级以上人民政府、有关部门", "农业气象防灾减灾综合协调机制"⟩
theorem rule_fa80754e2ce7_8 (e : Evidence) :
    review check_fa80754e2ce7_8 e = .missing ↔ gap check_fa80754e2ce7_8 e :=
  gap_iff check_fa80754e2ce7_8 e
example : tests check_fa80754e2ce7_8 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第二十七条（节选）　凡开办扰动地表、损坏地貌植被并进行土石方开挖、填筑、转运、堆存的生产建设项目（含城镇基础设施建设、公共服务设施建设、房地产开发、使用采伐迹地种植人参等），生产建设单位和个人应当编制水土保持方案，
编制文件
-/
def check_090c60e210c8_27 : Rule := ⟨.compile, "凡开办扰动地表、损坏地貌植被并进行土石方开挖、填筑、转运、堆存的生产建设项目（含城镇基础设施建设、公共服务设施建设、房地产开发、使用采伐迹地种植人参等），生产建设单位和个人", "水土保持方案"⟩
theorem rule_090c60e210c8_27 (e : Evidence) :
    review check_090c60e210c8_27 e = .missing ↔ gap check_090c60e210c8_27 e :=
  gap_iff check_090c60e210c8_27 e
example : tests check_090c60e210c8_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第三条（节选）　省人民政府应当将水文事业纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_fdf66984b7a3_3 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "省人民政府", "水文事业"⟩
theorem rule_fdf66984b7a3_3 (e : Evidence) :
    review check_fdf66984b7a3_3 e = .missing ↔ gap check_fdf66984b7a3_3 e :=
  gap_iff check_fdf66984b7a3_3 e
example : tests check_fdf66984b7a3_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第四十三条（节选）　经营者应当制定突发事件应急预案，
制定文件
-/
def check_e9cd50e8c94a_43 : Rule := ⟨.formulate, "经营者", "突发事件应急预案"⟩
theorem rule_e9cd50e8c94a_43 (e : Evidence) :
    review check_e9cd50e8c94a_43 e = .missing ↔ gap check_e9cd50e8c94a_43 e :=
  gap_iff check_e9cd50e8c94a_43 e
example : tests check_e9cd50e8c94a_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第四十条（节选）　联防队、巡防队和保安组织应当将消防工作纳入职责范围，
纳入或列入事项
-/
def check_25a3e998ed82_40 : Rule := ⟨.includeIn "职责范围", "联防队、巡防队和保安组织", "消防工作"⟩
theorem rule_25a3e998ed82_40 (e : Evidence) :
    review check_25a3e998ed82_40 e = .missing ↔ gap check_25a3e998ed82_40 e :=
  gap_iff check_25a3e998ed82_40 e
example : tests check_25a3e998ed82_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第四十二条（节选）　重要渔业水域，应当设立公安派出机构，
建立或设立事项
-/
def check_cd30c5ab4628_42 : Rule := ⟨.establish, "重要渔业水域，", "公安派出机构"⟩
theorem rule_cd30c5ab4628_42 (e : Evidence) :
    review check_cd30c5ab4628_42 e = .missing ↔ gap check_cd30c5ab4628_42 e :=
  gap_iff check_cd30c5ab4628_42 e
example : tests check_cd30c5ab4628_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第四条（节选）　县级以上人民政府对本行政区域内的湿地保护负责，应当将湿地保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_09d8848d4898_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府对本行政区域内的湿地保护负责，", "湿地保护"⟩
theorem rule_09d8848d4898_4 (e : Evidence) :
    review check_09d8848d4898_4 e = .missing ↔ gap check_09d8848d4898_4 e :=
  gap_iff check_09d8848d4898_4 e
example : tests check_09d8848d4898_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第四条（节选）　县级以上人民政府应当将生态环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e8d0998cc9fc_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府", "生态环境保护工作"⟩
theorem rule_e8d0998cc9fc_4 (e : Evidence) :
    review check_e8d0998cc9fc_4 e = .missing ↔ gap check_e8d0998cc9fc_4 e :=
  gap_iff check_e8d0998cc9fc_4 e
example : tests check_e8d0998cc9fc_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第十八条（节选）　集中式供水单位、二次供水单位应当建立饮用水卫生管理制度，
建立或设立事项
-/
def check_b95ea75c776f_18 : Rule := ⟨.establish, "集中式供水单位、二次供水单位", "饮用水卫生管理制度"⟩
theorem rule_b95ea75c776f_18 (e : Evidence) :
    review check_b95ea75c776f_18 e = .missing ↔ gap check_b95ea75c776f_18 e :=
  gap_iff check_b95ea75c776f_18 e
example : tests check_b95ea75c776f_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第十八条（节选）　畜禽屠宰厂应当建立健全畜禽屠宰质量安全管理制度，
建立与健全事项
-/
def check_4345d502c9a6_18 : Rule := ⟨.both, "畜禽屠宰厂", "畜禽屠宰质量安全管理制度"⟩
theorem rule_4345d502c9a6_18 (e : Evidence) :
    review check_4345d502c9a6_18 e = .missing ↔ gap check_4345d502c9a6_18 e :=
  gap_iff check_4345d502c9a6_18 e
example : tests check_4345d502c9a6_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第四十一条（节选）　县级以上人民政府畜禽屠宰主管部门应当建立举报制度，
建立或设立事项
-/
def check_4345d502c9a6_41 : Rule := ⟨.establish, "县级以上人民政府畜禽屠宰主管部门", "举报制度"⟩
theorem rule_4345d502c9a6_41 (e : Evidence) :
    review check_4345d502c9a6_41 e = .missing ↔ gap check_4345d502c9a6_41 e :=
  gap_iff check_4345d502c9a6_41 e
example : tests check_4345d502c9a6_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第五十一条（节选）　省和市、州人民政府应当建立健全知识产权分析评议机制。
建立与健全事项
-/
def check_ac3a896e93af_51 : Rule := ⟨.both, "省和市、州人民政府", "知识产权分析评议机制"⟩
theorem rule_ac3a896e93af_51 (e : Evidence) :
    review check_ac3a896e93af_51 e = .missing ↔ gap check_ac3a896e93af_51 e :=
  gap_iff check_ac3a896e93af_51 e
example : tests check_ac3a896e93af_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第五十四条（节选）　省和市、州知识产权管理部门应当建立健全知识产权维权援助制度，
建立与健全事项
-/
def check_ac3a896e93af_54 : Rule := ⟨.both, "省和市、州知识产权管理部门", "知识产权维权援助制度"⟩
theorem rule_ac3a896e93af_54 (e : Evidence) :
    review check_ac3a896e93af_54 e = .missing ↔ gap check_ac3a896e93af_54 e :=
  gap_iff check_ac3a896e93af_54 e
example : tests check_ac3a896e93af_54 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第四十条（节选）　利用财政性资金设立的科学技术研究开发机构，应当制定创新发展规划，
制定文件
-/
def check_513a1b55672b_40 : Rule := ⟨.formulate, "利用财政性资金设立的科学技术研究开发机构，", "创新发展规划"⟩
theorem rule_513a1b55672b_40 (e : Evidence) :
    review check_513a1b55672b_40 e = .missing ↔ gap check_513a1b55672b_40 e :=
  gap_iff check_513a1b55672b_40 e
example : tests check_513a1b55672b_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第四十一条（节选）　利用财政性资金设立的科学技术研究开发机构，应当建立健全科学技术资源开放共享机制，
建立与健全事项
-/
def check_513a1b55672b_41 : Rule := ⟨.both, "利用财政性资金设立的科学技术研究开发机构，", "科学技术资源开放共享机制"⟩
theorem rule_513a1b55672b_41 (e : Evidence) :
    review check_513a1b55672b_41 e = .missing ↔ gap check_513a1b55672b_41 e :=
  gap_iff check_513a1b55672b_41 e
example : tests check_513a1b55672b_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第十八条（节选）　县级以上红十字会应当建立红十字应急救护培训机制，
建立或设立事项
-/
def check_bdbe34b4f9a2_18 : Rule := ⟨.establish, "县级以上红十字会", "红十字应急救护培训机制"⟩
theorem rule_bdbe34b4f9a2_18 (e : Evidence) :
    review check_bdbe34b4f9a2_18 e = .missing ↔ gap check_bdbe34b4f9a2_18 e :=
  gap_iff check_bdbe34b4f9a2_18 e
example : tests check_bdbe34b4f9a2_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第十九条（节选）　县级以上红十字会应当建立人道救助机制，
建立或设立事项
-/
def check_bdbe34b4f9a2_19 : Rule := ⟨.establish, "县级以上红十字会", "人道救助机制"⟩
theorem rule_bdbe34b4f9a2_19 (e : Evidence) :
    review check_bdbe34b4f9a2_19 e = .missing ↔ gap check_bdbe34b4f9a2_19 e :=
  gap_iff check_bdbe34b4f9a2_19 e
example : tests check_bdbe34b4f9a2_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第五条（节选）　省、市州、县（市、区）应当建立红色资源保护传承联席会议制度，
建立或设立事项
-/
def check_72d025b3457e_5 : Rule := ⟨.establish, "省、市州、县（市、区）", "红色资源保护传承联席会议制度"⟩
theorem rule_72d025b3457e_5 (e : Evidence) :
    review check_72d025b3457e_5 e = .missing ↔ gap check_72d025b3457e_5 e :=
  gap_iff check_72d025b3457e_5 e
example : tests check_72d025b3457e_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第十四条（节选）　省、市（州）人民政府节能主管部门应当将绿色建筑要求纳入固定资产投资项目节能审查范围。
纳入或列入事项
-/
def check_f4c0d6af6ef0_14 : Rule := ⟨.includeIn "固定资产投资项目节能审查范围", "省、市（州）人民政府节能主管部门", "绿色建筑要求"⟩
theorem rule_f4c0d6af6ef0_14 (e : Evidence) :
    review check_f4c0d6af6ef0_14 e = .missing ↔ gap check_f4c0d6af6ef0_14 e :=
  gap_iff check_f4c0d6af6ef0_14 e
example : tests check_f4c0d6af6ef0_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第三条（节选）　县级以上人民政府应当制定本行政区域的老龄事业发展规划和年度计划，
制定文件
-/
def check_d20e77ef9e0b_3 : Rule := ⟨.formulate, "县级以上人民政府", "本行政区域的老龄事业发展规划和年度计划"⟩
theorem rule_d20e77ef9e0b_3 (e : Evidence) :
    review check_d20e77ef9e0b_3 e = .missing ↔ gap check_d20e77ef9e0b_3 e :=
  gap_iff check_d20e77ef9e0b_3 e
example : tests check_d20e77ef9e0b_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第六条（节选）　县级以上人民政府应当将促进校企合作纳入国民经济和社会发展规划以及产业发展规划，
纳入或列入事项
-/
def check_0cf2fb8e93ea_6 : Rule := ⟨.includeIn "国民经济和社会发展规划以及产业发展规划", "县级以上人民政府", "促进校企合作"⟩
theorem rule_0cf2fb8e93ea_6 (e : Evidence) :
    review check_0cf2fb8e93ea_6 e = .missing ↔ gap check_0cf2fb8e93ea_6 e :=
  gap_iff check_0cf2fb8e93ea_6 e
example : tests check_0cf2fb8e93ea_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第八条（节选）　宣传、新闻出版、广播电视、卫生等部门应当将艾滋病防治宣传列入日常工作计划，
纳入或列入事项
-/
def check_5bf8b144e547_8 : Rule := ⟨.includeIn "日常工作计划", "宣传、新闻出版、广播电视、卫生等部门", "艾滋病防治宣传"⟩
theorem rule_5bf8b144e547_8 (e : Evidence) :
    review check_5bf8b144e547_8 e = .missing ↔ gap check_5bf8b144e547_8 e :=
  gap_iff check_5bf8b144e547_8 e
example : tests check_5bf8b144e547_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第十一条（节选）　各级党校、行政学院应当将艾滋病综合防治知识和政策纳入培训课程。
纳入或列入事项
-/
def check_5bf8b144e547_11 : Rule := ⟨.includeIn "培训课程", "各级党校、行政学院", "艾滋病综合防治知识和政策"⟩
theorem rule_5bf8b144e547_11 (e : Evidence) :
    review check_5bf8b144e547_11 e = .missing ↔ gap check_5bf8b144e547_11 e :=
  gap_iff check_5bf8b144e547_11 e
example : tests check_5bf8b144e547_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第十七条（节选）　机关、团体、企业事业单位、个体经济组织应当将艾滋病防治知识纳入岗位培训和安全教育内容，
纳入或列入事项
-/
def check_5bf8b144e547_17 : Rule := ⟨.includeIn "岗位培训和安全教育内容", "机关、团体、企业事业单位、个体经济组织", "艾滋病防治知识"⟩
theorem rule_5bf8b144e547_17 (e : Evidence) :
    review check_5bf8b144e547_17 e = .missing ↔ gap check_5bf8b144e547_17 e :=
  gap_iff check_5bf8b144e547_17 e
example : tests check_5bf8b144e547_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第二十八条（节选）　见义勇为基金会应当建立健全基金管理制度，
建立与健全事项
-/
def check_3fee857051a3_28 : Rule := ⟨.both, "见义勇为基金会", "基金管理制度"⟩
theorem rule_3fee857051a3_28 (e : Evidence) :
    review check_3fee857051a3_28 e = .missing ↔ gap check_3fee857051a3_28 e :=
  gap_iff check_3fee857051a3_28 e
example : tests check_3fee857051a3_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第九条（节选）　县级以上人民政府应当建立举报制度，
建立或设立事项
-/
def check_219ff7648ca9_9 : Rule := ⟨.establish, "县级以上人民政府", "举报制度"⟩
theorem rule_219ff7648ca9_9 (e : Evidence) :
    review check_219ff7648ca9_9 e = .missing ↔ gap check_219ff7648ca9_9 e :=
  gap_iff check_219ff7648ca9_9 e
example : tests check_219ff7648ca9_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第五十二条（节选）　市、县级人民政府应当建立生活垃圾收集、处理一体化治理体系，
建立或设立事项
-/
def check_219ff7648ca9_52 : Rule := ⟨.establish, "市、县级人民政府", "生活垃圾收集、处理一体化治理体系"⟩
theorem rule_219ff7648ca9_52 (e : Evidence) :
    review check_219ff7648ca9_52 e = .missing ↔ gap check_219ff7648ca9_52 e :=
  gap_iff check_219ff7648ca9_52 e
example : tests check_219ff7648ca9_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第九条（节选）　交通、邮电、石油、电力、铁路、在矿以及贸易、物资、供销等有防汛任务的部门和单位，汛期应当设立防汛机构，
建立或设立事项
-/
def check_b7f3355d82a7_9 : Rule := ⟨.establish, "交通、邮电、石油、电力、铁路、在矿以及贸易、物资、供销等有防汛任务的部门和单位，汛期", "防汛机构"⟩
theorem rule_b7f3355d82a7_9 (e : Evidence) :
    review check_b7f3355d82a7_9 e = .missing ↔ gap check_b7f3355d82a7_9 e :=
  gap_iff check_b7f3355d82a7_9 e
example : tests check_b7f3355d82a7_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第十五条（节选）　省及市（州）人民政府应当建立健全地震烈度速报系统，
建立与健全事项
-/
def check_2d817a16367d_15 : Rule := ⟨.both, "省及市（州）人民政府", "地震烈度速报系统"⟩
theorem rule_2d817a16367d_15 (e : Evidence) :
    review check_2d817a16367d_15 e = .missing ↔ gap check_2d817a16367d_15 e :=
  gap_iff check_2d817a16367d_15 e
example : tests check_2d817a16367d_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第十五条（节选）　县级以上人民政府文化主管部门对濒临消失的非物质文化遗产项目，应当建立非物质文化遗产濒危项目目录，
建立或设立事项
-/
def check_fbe185460fad_15 : Rule := ⟨.establish, "县级以上人民政府文化主管部门对濒临消失的非物质文化遗产项目，", "非物质文化遗产濒危项目目录"⟩
theorem rule_fbe185460fad_15 (e : Evidence) :
    review check_fbe185460fad_15 e = .missing ↔ gap check_fbe185460fad_15 e :=
  gap_iff check_fbe185460fad_15 e
example : tests check_fbe185460fad_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第二十九条（节选）　省人民政府交通运输主管部门、高速公路经营管理单位应当制定高速公路应急预案，
制定文件
-/
def check_b7611b55c640_29 : Rule := ⟨.formulate, "省人民政府交通运输主管部门、高速公路经营管理单位", "高速公路应急预案"⟩
theorem rule_b7611b55c640_29 (e : Evidence) :
    review check_b7611b55c640_29 e = .missing ↔ gap check_b7611b55c640_29 e :=
  gap_iff check_b7611b55c640_29 e
example : tests check_b7611b55c640_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第三十二条（节选）　高速公路经营管理单位应当建立快速清障救援机制，
建立或设立事项
-/
def check_b7611b55c640_32 : Rule := ⟨.establish, "高速公路经营管理单位", "快速清障救援机制"⟩
theorem rule_b7611b55c640_32 (e : Evidence) :
    review check_b7611b55c640_32 e = .missing ↔ gap check_b7611b55c640_32 e :=
  gap_iff check_b7611b55c640_32 e
example : tests check_b7611b55c640_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
