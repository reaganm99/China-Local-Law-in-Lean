import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文节选
第十条（节选）　市、区人民政府应当建立中国国际消费品博览会（以下简称消博会）城市服务保障机制，
建立或设立事项
-/
def check_a0e81457488b_10 : Rule := ⟨.establish, "市、区人民政府", "中国国际消费品博览会（以下简称消博会）城市服务保障机制"⟩
theorem rule_a0e81457488b_10 (e : Evidence) :
    review check_a0e81457488b_10 e = .missing ↔ gap check_a0e81457488b_10 e :=
  gap_iff check_a0e81457488b_10 e
example : tests check_a0e81457488b_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第五条（节选）　市、区人民政府应当将公园事业的发展列入国民经济和社会发展计划，
纳入或列入事项
-/
def check_91a3e2e534f7_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区人民政府", "公园事业的发展"⟩
theorem rule_91a3e2e534f7_5 (e : Evidence) :
    review check_91a3e2e534f7_5 e = .missing ↔ gap check_91a3e2e534f7_5 e :=
  gap_iff check_91a3e2e534f7_5 e
example : tests check_91a3e2e534f7_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文节选
第七条（节选）　市、区人民政府应当将农村人居环境整治经费纳入本级财政预算，
纳入或列入事项
-/
def check_11d69a996a9d_7 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府", "农村人居环境整治经费"⟩
theorem rule_11d69a996a9d_7 (e : Evidence) :
    review check_11d69a996a9d_7 e = .missing ↔ gap check_11d69a996a9d_7 e :=
  gap_iff check_11d69a996a9d_7 e
example : tests check_11d69a996a9d_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文节选
第二十二条（节选）　市、区人民政府应当建立农村人居环境整治工作目标责任制，
建立或设立事项
-/
def check_11d69a996a9d_22 : Rule := ⟨.establish, "市、区人民政府", "农村人居环境整治工作目标责任制"⟩
theorem rule_11d69a996a9d_22 (e : Evidence) :
    review check_11d69a996a9d_22 e = .missing ↔ gap check_11d69a996a9d_22 e :=
  gap_iff check_11d69a996a9d_22 e
example : tests check_11d69a996a9d_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第六条（节选）　市人民政府应当将发展出租汽车客运行业列入城市公共交通客运专项规划和城市综合交通体系规划。
纳入或列入事项
-/
def check_eb2336caf7cb_6 : Rule := ⟨.includeIn "城市公共交通客运专项规划和城市综合交通体系规划", "市人民政府", "发展出租汽车客运行业"⟩
theorem rule_eb2336caf7cb_6 (e : Evidence) :
    review check_eb2336caf7cb_6 e = .missing ↔ gap check_eb2336caf7cb_6 e :=
  gap_iff check_eb2336caf7cb_6 e
example : tests check_eb2336caf7cb_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第十条（节选）　制定地方性法规应当编制立法规划和年度立法计划。
编制文件
-/
def check_8857ef91bd5b_10 : Rule := ⟨.compile, "制定地方性法规", "立法规划和年度立法计划"⟩
theorem rule_8857ef91bd5b_10 (e : Evidence) :
    review check_8857ef91bd5b_10 e = .missing ↔ gap check_8857ef91bd5b_10 e :=
  gap_iff check_8857ef91bd5b_10 e
example : tests check_8857ef91bd5b_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第四十一条（节选）　市、区人民政府应当建立本级非物质文化遗产代表性项目名录。
建立或设立事项
-/
def check_606fdc3be4c2_41 : Rule := ⟨.establish, "市、区人民政府", "本级非物质文化遗产代表性项目名录"⟩
theorem rule_606fdc3be4c2_41 (e : Evidence) :
    review check_606fdc3be4c2_41 e = .missing ↔ gap check_606fdc3be4c2_41 e :=
  gap_iff check_606fdc3be4c2_41 e
example : tests check_606fdc3be4c2_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第三条（节选）　市、区人民政府应当将噪声污染防治工作纳入国民经济和社会发展规划、生态环境保护规划，
纳入或列入事项
-/
def check_c6b1965e2153_3 : Rule := ⟨.includeIn "国民经济和社会发展规划、生态环境保护规划", "市、区人民政府", "噪声污染防治工作"⟩
theorem rule_c6b1965e2153_3 (e : Evidence) :
    review check_c6b1965e2153_3 e = .missing ↔ gap check_c6b1965e2153_3 e :=
  gap_iff check_c6b1965e2153_3 e
example : tests check_c6b1965e2153_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第五条（节选）　市、区人民政府应当将城乡规划的编制、管理、科研等经费纳入本级财政预算。
纳入或列入事项
-/
def check_bfbbf9ab7d58_5 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府", "城乡规划的编制、管理、科研等经费"⟩
theorem rule_bfbbf9ab7d58_5 (e : Evidence) :
    review check_bfbbf9ab7d58_5 e = .missing ↔ gap check_bfbbf9ab7d58_5 e :=
  gap_iff check_bfbbf9ab7d58_5 e
example : tests check_bfbbf9ab7d58_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第六条（节选）　市人民政府应当建立健全公共交通财政补贴、补偿制度，
建立与健全事项
-/
def check_11d0d8697cc2_6 : Rule := ⟨.both, "市人民政府", "公共交通财政补贴、补偿制度"⟩
theorem rule_11d0d8697cc2_6 (e : Evidence) :
    review check_11d0d8697cc2_6 e = .missing ↔ gap check_11d0d8697cc2_6 e :=
  gap_iff check_11d0d8697cc2_6 e
example : tests check_11d0d8697cc2_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文节选
第三条（节选）　市、区人民政府应当将城市容貌管理纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_383742da7f32_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区人民政府", "城市容貌管理"⟩
theorem rule_383742da7f32_3 (e : Evidence) :
    review check_383742da7f32_3 e = .missing ↔ gap check_383742da7f32_3 e :=
  gap_iff check_383742da7f32_3 e
example : tests check_383742da7f32_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第三十一条（节选）　市、区人民政府应当建立综合执法部门与有关行政管理部门的执法联动机制。
建立或设立事项
-/
def check_d98fb19957b8_31 : Rule := ⟨.establish, "市、区人民政府", "综合执法部门与有关行政管理部门的执法联动机制"⟩
theorem rule_d98fb19957b8_31 (e : Evidence) :
    review check_d98fb19957b8_31 e = .missing ↔ gap check_d98fb19957b8_31 e :=
  gap_iff check_d98fb19957b8_31 e
example : tests check_d98fb19957b8_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第四条（节选）　市、区人民政府应当将园林绿化建设纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_3b0caa63b752_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区人民政府", "园林绿化建设"⟩
theorem rule_3b0caa63b752_4 (e : Evidence) :
    review check_3b0caa63b752_4 e = .missing ↔ gap check_3b0caa63b752_4 e :=
  gap_iff check_3b0caa63b752_4 e
example : tests check_3b0caa63b752_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第十四条（节选）　市、区园林绿化行政主管部门应当建立覆盖本行政区域的园林绿化信息管理系统，
建立或设立事项
-/
def check_3b0caa63b752_14 : Rule := ⟨.establish, "市、区园林绿化行政主管部门", "覆盖本行政区域的园林绿化信息管理系统"⟩
theorem rule_3b0caa63b752_14 (e : Evidence) :
    review check_3b0caa63b752_14 e = .missing ↔ gap check_3b0caa63b752_14 e :=
  gap_iff check_3b0caa63b752_14 e
example : tests check_3b0caa63b752_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第三十四条（节选）　市、区园林绿化行政主管部门、镇人民政府、街道办事处和绿地养护管理单位应当建立、健全管理制度，
建立与健全事项
-/
def check_3b0caa63b752_34 : Rule := ⟨.both, "市、区园林绿化行政主管部门、镇人民政府、街道办事处和绿地养护管理单位", "管理制度"⟩
theorem rule_3b0caa63b752_34 (e : Evidence) :
    review check_3b0caa63b752_34 e = .missing ↔ gap check_3b0caa63b752_34 e :=
  gap_iff check_3b0caa63b752_34 e
example : tests check_3b0caa63b752_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第三十五条（节选）　市、区园林绿化行政主管部门应当制定台风应急预案，
制定文件
-/
def check_3b0caa63b752_35 : Rule := ⟨.formulate, "市、区园林绿化行政主管部门", "台风应急预案"⟩
theorem rule_3b0caa63b752_35 (e : Evidence) :
    review check_3b0caa63b752_35 e = .missing ↔ gap check_3b0caa63b752_35 e :=
  gap_iff check_3b0caa63b752_35 e
example : tests check_3b0caa63b752_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第十一条（节选）　住房和城乡建设行政主管部门、城市管理部门及其他有关部门应当建立健全信息公开制度，
建立与健全事项
-/
def check_49e1a0e23cd7_11 : Rule := ⟨.both, "住房和城乡建设行政主管部门、城市管理部门及其他有关部门", "信息公开制度"⟩
theorem rule_49e1a0e23cd7_11 (e : Evidence) :
    review check_49e1a0e23cd7_11 e = .missing ↔ gap check_49e1a0e23cd7_11 e :=
  gap_iff check_49e1a0e23cd7_11 e
example : tests check_49e1a0e23cd7_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第四条（节选）　市、区人民政府应当将志愿服务事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_fd2b0c6a2d57_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "志愿服务事业"⟩
theorem rule_fd2b0c6a2d57_4 (e : Evidence) :
    review check_fd2b0c6a2d57_4 e = .missing ↔ gap check_fd2b0c6a2d57_4 e :=
  gap_iff check_fd2b0c6a2d57_4 e
example : tests check_fd2b0c6a2d57_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第六条（节选）　从事房地产中介服务业务，应当设立房地产中介服务机构，
建立或设立事项
-/
def check_30a32e3b248e_6 : Rule := ⟨.establish, "从事房地产中介服务业务，", "房地产中介服务机构"⟩
theorem rule_30a32e3b248e_6 (e : Evidence) :
    review check_30a32e3b248e_6 e = .missing ↔ gap check_30a32e3b248e_6 e :=
  gap_iff check_30a32e3b248e_6 e
example : tests check_30a32e3b248e_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第二十一条（节选）　房地产中介服务机构开展业务应当设立业务台账，
建立或设立事项
-/
def check_30a32e3b248e_21 : Rule := ⟨.establish, "房地产中介服务机构开展业务", "业务台账"⟩
theorem rule_30a32e3b248e_21 (e : Evidence) :
    review check_30a32e3b248e_21 e = .missing ↔ gap check_30a32e3b248e_21 e :=
  gap_iff check_30a32e3b248e_21 e
example : tests check_30a32e3b248e_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第五条（节选）　市、区人民政府应当将房屋安全鉴定管理专项工作经费、白蚁防治管理专项工作经费等房屋安全管理经费纳入同级财政预算，
纳入或列入事项
-/
def check_60382a2061a4_5 : Rule := ⟨.includeIn "同级财政预算", "市、区人民政府", "房屋安全鉴定管理专项工作经费、白蚁防治管理专项工作经费等房屋安全管理经费"⟩
theorem rule_60382a2061a4_5 (e : Evidence) :
    review check_60382a2061a4_5 e = .missing ↔ gap check_60382a2061a4_5 e :=
  gap_iff check_60382a2061a4_5 e
example : tests check_60382a2061a4_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第三十八条（节选）　新建、改建、扩建房屋的建设单位应当将白蚁预防费用列入工程概预算。
纳入或列入事项
-/
def check_60382a2061a4_38 : Rule := ⟨.includeIn "工程概预算", "新建、改建、扩建房屋的建设单位", "白蚁预防费用"⟩
theorem rule_60382a2061a4_38 (e : Evidence) :
    review check_60382a2061a4_38 e = .missing ↔ gap check_60382a2061a4_38 e :=
  gap_iff check_60382a2061a4_38 e
example : tests check_60382a2061a4_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第二十四条（节选）　对停用的采矿、采砂、采石和其他矿产、取土用地，从事开采和加工的企业和个人应当制定生态恢复计划，
制定文件
-/
def check_11e05a88ce23_24 : Rule := ⟨.formulate, "对停用的采矿、采砂、采石和其他矿产、取土用地，从事开采和加工的企业和个人", "生态恢复计划"⟩
theorem rule_11e05a88ce23_24 (e : Evidence) :
    review check_11e05a88ce23_24 e = .missing ↔ gap check_11e05a88ce23_24 e :=
  gap_iff check_11e05a88ce23_24 e
example : tests check_11e05a88ce23_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第二十六条（节选）　市、区人民政府应当将民办学历教育、学前教育所需办学用地纳入土地利用和城镇建设规划，
纳入或列入事项
-/
def check_039f9bb9df6c_26 : Rule := ⟨.includeIn "土地利用和城镇建设规划", "市、区人民政府", "民办学历教育、学前教育所需办学用地"⟩
theorem rule_039f9bb9df6c_26 (e : Evidence) :
    review check_039f9bb9df6c_26 e = .missing ↔ gap check_039f9bb9df6c_26 e :=
  gap_iff check_039f9bb9df6c_26 e
example : tests check_039f9bb9df6c_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4e22b49310e
原文节选
第七条（节选）　市、区人民政府应当建立健全信息共享机制，
建立与健全事项
-/
def check_bae2b395882f_7 : Rule := ⟨.both, "市、区人民政府", "信息共享机制"⟩
theorem rule_bae2b395882f_7 (e : Evidence) :
    review check_bae2b395882f_7 e = .missing ↔ gap check_bae2b395882f_7 e :=
  gap_iff check_bae2b395882f_7 e
example : tests check_bae2b395882f_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第四条（节选）　市、区人民政府应当将消防工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_bb1b3e249e94_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "消防工作"⟩
theorem rule_bb1b3e249e94_4 (e : Evidence) :
    review check_bb1b3e249e94_4 e = .missing ↔ gap check_bb1b3e249e94_4 e :=
  gap_iff check_bb1b3e249e94_4 e
example : tests check_bb1b3e249e94_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第五条（节选）　市、区人民政府应当将湾长制工作所需经费列入本级财政预算，
纳入或列入事项
-/
def check_cf4085c03796_5 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府", "湾长制工作所需经费"⟩
theorem rule_cf4085c03796_5 (e : Evidence) :
    review check_cf4085c03796_5 e = .missing ↔ gap check_cf4085c03796_5 e :=
  gap_iff check_cf4085c03796_5 e
example : tests check_cf4085c03796_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文节选
第五条（节选）　市、区人民政府应当建立湿地保护协调机制，
建立或设立事项
-/
def check_0ce9a4b9a5e4_5 : Rule := ⟨.establish, "市、区人民政府", "湿地保护协调机制"⟩
theorem rule_0ce9a4b9a5e4_5 (e : Evidence) :
    review check_0ce9a4b9a5e4_5 e = .missing ↔ gap check_0ce9a4b9a5e4_5 e :=
  gap_iff check_0ce9a4b9a5e4_5 e
example : tests check_0ce9a4b9a5e4_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第二十五条（节选）　市、区人民政府应当建立城市垃圾收集、运输网络和管理体系，
建立或设立事项
-/
def check_6b5b02c7cf71_25 : Rule := ⟨.establish, "市、区人民政府", "城市垃圾收集、运输网络和管理体系"⟩
theorem rule_6b5b02c7cf71_25 (e : Evidence) :
    review check_6b5b02c7cf71_25 e = .missing ↔ gap check_6b5b02c7cf71_25 e :=
  gap_iff check_6b5b02c7cf71_25 e
example : tests check_6b5b02c7cf71_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第三十七条（节选）　市、区爱卫会应当建立健全委员会会议、工作报告、重大事项协调、督查考核和社会监督等制度，
建立与健全事项
-/
def check_6b5b02c7cf71_37 : Rule := ⟨.both, "市、区爱卫会", "委员会会议、工作报告、重大事项协调、督查考核和社会监督等制度"⟩
theorem rule_6b5b02c7cf71_37 (e : Evidence) :
    review check_6b5b02c7cf71_37 e = .missing ↔ gap check_6b5b02c7cf71_37 e :=
  gap_iff check_6b5b02c7cf71_37 e
example : tests check_6b5b02c7cf71_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第三十九条（节选）　市、区人民政府应当将爱国卫生工作管理信息纳入数字化城市管理信息系统，
纳入或列入事项
-/
def check_6b5b02c7cf71_39 : Rule := ⟨.includeIn "数字化城市管理信息系统", "市、区人民政府", "爱国卫生工作管理信息"⟩
theorem rule_6b5b02c7cf71_39 (e : Evidence) :
    review check_6b5b02c7cf71_39 e = .missing ↔ gap check_6b5b02c7cf71_39 e :=
  gap_iff check_6b5b02c7cf71_39 e
example : tests check_6b5b02c7cf71_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第四条（节选）　市、区人民政府应当将生活垃圾分类工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_3275fa3ccb9d_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "生活垃圾分类工作"⟩
theorem rule_3275fa3ccb9d_4 (e : Evidence) :
    review check_3275fa3ccb9d_4 e = .missing ↔ gap check_3275fa3ccb9d_4 e :=
  gap_iff check_3275fa3ccb9d_4 e
example : tests check_3275fa3ccb9d_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第七条（节选）　各级各类学校、学前教育机构应当将生活垃圾分类纳入教学内容，
纳入或列入事项
-/
def check_3275fa3ccb9d_7 : Rule := ⟨.includeIn "教学内容", "各级各类学校、学前教育机构", "生活垃圾分类"⟩
theorem rule_3275fa3ccb9d_7 (e : Evidence) :
    review check_3275fa3ccb9d_7 e = .missing ↔ gap check_3275fa3ccb9d_7 e :=
  gap_iff check_3275fa3ccb9d_7 e
example : tests check_3275fa3ccb9d_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第二十七条（节选）　市、区人民政府应当建立健全生活垃圾分类管理综合考核制度，
建立与健全事项
-/
def check_3275fa3ccb9d_27 : Rule := ⟨.both, "市、区人民政府", "生活垃圾分类管理综合考核制度"⟩
theorem rule_3275fa3ccb9d_27 (e : Evidence) :
    review check_3275fa3ccb9d_27 e = .missing ↔ gap check_3275fa3ccb9d_27 e :=
  gap_iff check_3275fa3ccb9d_27 e
example : tests check_3275fa3ccb9d_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第三十五条（节选）　市、区人民政府应当将科普经费纳入本级财政预算，
纳入或列入事项
-/
def check_beea3571e9a6_35 : Rule := ⟨.includeIn "本级财政预算", "市、区人民政府", "科普经费"⟩
theorem rule_beea3571e9a6_35 (e : Evidence) :
    review check_beea3571e9a6_35 e = .missing ↔ gap check_beea3571e9a6_35 e :=
  gap_iff check_beea3571e9a6_35 e
example : tests check_beea3571e9a6_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第九条（节选）　市国有资产监督管理部门应当将科研投入、创新能力建设、创新成效等纳入国有企业考核评价内容，
纳入或列入事项
-/
def check_199af14e04bf_9 : Rule := ⟨.includeIn "国有企业考核评价内容", "市国有资产监督管理部门", "科研投入、创新能力建设、创新成效等"⟩
theorem rule_199af14e04bf_9 (e : Evidence) :
    review check_199af14e04bf_9 e = .missing ↔ gap check_199af14e04bf_9 e :=
  gap_iff check_199af14e04bf_9 e
example : tests check_199af14e04bf_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第二十条（节选）　市、区人民政府应当建立健全科技人才服务保障体系，
建立与健全事项
-/
def check_199af14e04bf_20 : Rule := ⟨.both, "市、区人民政府", "科技人才服务保障体系"⟩
theorem rule_199af14e04bf_20 (e : Evidence) :
    review check_199af14e04bf_20 e = .missing ↔ gap check_199af14e04bf_20 e :=
  gap_iff check_199af14e04bf_20 e
example : tests check_199af14e04bf_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第二十五条（节选）　市、区人民政府应当建立健全科技公共服务机制，
建立与健全事项
-/
def check_199af14e04bf_25 : Rule := ⟨.both, "市、区人民政府", "科技公共服务机制"⟩
theorem rule_199af14e04bf_25 (e : Evidence) :
    review check_199af14e04bf_25 e = .missing ↔ gap check_199af14e04bf_25 e :=
  gap_iff check_199af14e04bf_25 e
example : tests check_199af14e04bf_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文节选
第十八条（节选）　市、区人民政府应当建立美舍河保护管理执法信息公开制度，
建立或设立事项
-/
def check_c31ffc7ce71c_18 : Rule := ⟨.establish, "市、区人民政府", "美舍河保护管理执法信息公开制度"⟩
theorem rule_c31ffc7ce71c_18 (e : Evidence) :
    review check_c31ffc7ce71c_18 e = .missing ↔ gap check_c31ffc7ce71c_18 e :=
  gap_iff check_c31ffc7ce71c_18 e
example : tests check_c31ffc7ce71c_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文节选
第十九条（节选）　在美舍河保护管理范围内，可能造成水污染事故的单位和个人，应当制定有关水污染事故的应急预案，
制定文件
-/
def check_c31ffc7ce71c_19 : Rule := ⟨.formulate, "在美舍河保护管理范围内，可能造成水污染事故的单位和个人，", "有关水污染事故的应急预案"⟩
theorem rule_c31ffc7ce71c_19 (e : Evidence) :
    review check_c31ffc7ce71c_19 e = .missing ↔ gap check_c31ffc7ce71c_19 e :=
  gap_iff check_c31ffc7ce71c_19 e
example : tests check_c31ffc7ce71c_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第九条（节选）　城管执法部门和主城区以外的镇人民政府应当建立防控违法建筑地段责任制和日常巡查制度，
建立或设立事项
-/
def check_8ed4966f512e_9 : Rule := ⟨.establish, "城管执法部门和主城区以外的镇人民政府", "防控违法建筑地段责任制和日常巡查制度"⟩
theorem rule_8ed4966f512e_9 (e : Evidence) :
    review check_8ed4966f512e_9 e = .missing ↔ gap check_8ed4966f512e_9 e :=
  gap_iff check_8ed4966f512e_9 e
example : tests check_8ed4966f512e_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
原文节选
第四条（节选）　市、区人民政府应当将非物质文化遗产保护纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_52658ddc8f99_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、区人民政府", "非物质文化遗产保护"⟩
theorem rule_52658ddc8f99_4 (e : Evidence) :
    review check_52658ddc8f99_4 e = .missing ↔ gap check_52658ddc8f99_4 e :=
  gap_iff check_52658ddc8f99_4 e
example : tests check_52658ddc8f99_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
原文节选
第八条（节选）　市、区人民政府应当建立本级非物质文化遗产代表性项目名录，
建立或设立事项
-/
def check_52658ddc8f99_8 : Rule := ⟨.establish, "市、区人民政府", "本级非物质文化遗产代表性项目名录"⟩
theorem rule_52658ddc8f99_8 (e : Evidence) :
    review check_52658ddc8f99_8 e = .missing ↔ gap check_52658ddc8f99_8 e :=
  gap_iff check_52658ddc8f99_8 e
example : tests check_52658ddc8f99_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
原文节选
第二十五条（节选）　市人民政府应当建立非物质文化遗产协同保护机制，
建立或设立事项
-/
def check_52658ddc8f99_25 : Rule := ⟨.establish, "市人民政府", "非物质文化遗产协同保护机制"⟩
theorem rule_52658ddc8f99_25 (e : Evidence) :
    review check_52658ddc8f99_25 e = .missing ↔ gap check_52658ddc8f99_25 e :=
  gap_iff check_52658ddc8f99_25 e
example : tests check_52658ddc8f99_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第十条（节选）　市、区人民政府应当建立革命历史文化以及革命历史文化遗存数据库，
建立或设立事项
-/
def check_b695aa2c037e_10 : Rule := ⟨.establish, "市、区人民政府", "革命历史文化以及革命历史文化遗存数据库"⟩
theorem rule_b695aa2c037e_10 (e : Evidence) :
    review check_b695aa2c037e_10 e = .missing ↔ gap check_b695aa2c037e_10 e :=
  gap_iff check_b695aa2c037e_10 e
example : tests check_b695aa2c037e_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
