import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第六十六条（节选）　旗县级以上人民政府应当建立人才和用人单位失信惩戒机制，
建立或设立事项
-/
def check_1ae0a7d47f2d_66 : Rule := ⟨.establish, "旗县级以上人民政府", "人才和用人单位失信惩戒机制"⟩
theorem rule_1ae0a7d47f2d_66 (e : Evidence) :
    review check_1ae0a7d47f2d_66 e = .missing ↔ gap check_1ae0a7d47f2d_66 e :=
  gap_iff check_1ae0a7d47f2d_66 e
example : tests check_1ae0a7d47f2d_66 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第十五条（节选）　自治区人民代表大会专门委员会（以下简称专门委员会）和常务委员会办事机构、工作机构应当建立健全联系代表工作机制，
建立与健全事项
-/
def check_6e1a6b7767d7_15 : Rule := ⟨.both, "自治区人民代表大会专门委员会（以下简称专门委员会）和常务委员会办事机构、工作机构", "联系代表工作机制"⟩
theorem rule_6e1a6b7767d7_15 (e : Evidence) :
    review check_6e1a6b7767d7_15 e = .missing ↔ gap check_6e1a6b7767d7_15 e :=
  gap_iff check_6e1a6b7767d7_15 e
example : tests check_6e1a6b7767d7_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文节选
第十四条（节选）　盟工作委员会与盟行政公署、盟监察委员会、盟中级人民法院、自治区人民检察院盟分院，应当建立负责人联席会议制度，
建立或设立事项
-/
def check_74bbc57e69f8_14 : Rule := ⟨.establish, "盟工作委员会与盟行政公署、盟监察委员会、盟中级人民法院、自治区人民检察院盟分院，", "负责人联席会议制度"⟩
theorem rule_74bbc57e69f8_14 (e : Evidence) :
    review check_74bbc57e69f8_14 e = .missing ↔ gap check_74bbc57e69f8_14 e :=
  gap_iff check_74bbc57e69f8_14 e
example : tests check_74bbc57e69f8_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第二十二条（节选）　国有独资公司、国有资本控股公司应当建立外部董事制度。
建立或设立事项
-/
def check_f2e590ff8ada_22 : Rule := ⟨.establish, "国有独资公司、国有资本控股公司", "外部董事制度"⟩
theorem rule_f2e590ff8ada_22 (e : Evidence) :
    review check_f2e590ff8ada_22 e = .missing ↔ gap check_f2e590ff8ada_22 e :=
  gap_iff check_f2e590ff8ada_22 e
example : tests check_f2e590ff8ada_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第二十一条（节选）　供销合作社应当建立健全管理规范、运行高效、监督有力的社有资产管理制度，
建立与健全事项
-/
def check_a4a016223cd9_21 : Rule := ⟨.both, "供销合作社", "管理规范、运行高效、监督有力的社有资产管理制度"⟩
theorem rule_a4a016223cd9_21 (e : Evidence) :
    review check_a4a016223cd9_21 e = .missing ↔ gap check_a4a016223cd9_21 e :=
  gap_iff check_a4a016223cd9_21 e
example : tests check_a4a016223cd9_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第三十六条（节选）　旗县级以上人民政府人力资源社会保障行政部门、相关行业工程建设主管部门、公安、监察等有关部门应当建立保障农民工工资支付协调联动机制、行政执法和刑事司法衔接机制，
建立或设立事项
-/
def check_fc13c1e6f29c_36 : Rule := ⟨.establish, "旗县级以上人民政府人力资源社会保障行政部门、相关行业工程建设主管部门、公安、监察等有关部门", "保障农民工工资支付协调联动机制、行政执法和刑事司法衔接机制"⟩
theorem rule_fc13c1e6f29c_36 (e : Evidence) :
    review check_fc13c1e6f29c_36 e = .missing ↔ gap check_fc13c1e6f29c_36 e :=
  gap_iff check_fc13c1e6f29c_36 e
example : tests check_fc13c1e6f29c_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第六条（节选）　自治区人民政府、锡林郭勒盟行政公署及元上都遗址所在地旗县人民政府应当将元上都遗址保护经费纳入财政预算。
纳入或列入事项
-/
def check_853764cc5acd_6 : Rule := ⟨.includeIn "财政预算", "自治区人民政府、锡林郭勒盟行政公署及元上都遗址所在地旗县人民政府", "元上都遗址保护经费"⟩
theorem rule_853764cc5acd_6 (e : Evidence) :
    review check_853764cc5acd_6 e = .missing ↔ gap check_853764cc5acd_6 e :=
  gap_iff check_853764cc5acd_6 e
example : tests check_853764cc5acd_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第二十四条（节选）　嘎查村民委员会、居民委员会应当完善基层直接民主制度体系和工作体系，
健全或完善事项
-/
def check_930d1af38599_24 : Rule := ⟨.improve, "嘎查村民委员会、居民委员会", "基层直接民主制度体系和工作体系"⟩
theorem rule_930d1af38599_24 (e : Evidence) :
    review check_930d1af38599_24 e = .missing ↔ gap check_930d1af38599_24 e :=
  gap_iff check_930d1af38599_24 e
example : tests check_930d1af38599_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5
原文节选
第十一条（节选）　公共图书馆应当建立健全书库管理制度，
建立与健全事项
-/
def check_f58708f0fc6f_11 : Rule := ⟨.both, "公共图书馆", "书库管理制度"⟩
theorem rule_f58708f0fc6f_11 (e : Evidence) :
    review check_f58708f0fc6f_11 e = .missing ↔ gap check_f58708f0fc6f_11 e :=
  gap_iff check_f58708f0fc6f_11 e
example : tests check_f58708f0fc6f_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第四条（节选）　旗县级以上人民政府应当将养老服务事业发展纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_91f81fe3da07_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "旗县级以上人民政府", "养老服务事业发展"⟩
theorem rule_91f81fe3da07_4 (e : Evidence) :
    review check_91f81fe3da07_4 e = .missing ↔ gap check_91f81fe3da07_4 e :=
  gap_iff check_91f81fe3da07_4 e
example : tests check_91f81fe3da07_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第三十一条（节选）　旗县级以上人民政府应当建立城市养老机构与农村牧区养老机构对口支援和合作机制，
建立或设立事项
-/
def check_91f81fe3da07_31 : Rule := ⟨.establish, "旗县级以上人民政府", "城市养老机构与农村牧区养老机构对口支援和合作机制"⟩
theorem rule_91f81fe3da07_31 (e : Evidence) :
    review check_91f81fe3da07_31 e = .missing ↔ gap check_91f81fe3da07_31 e :=
  gap_iff check_91f81fe3da07_31 e
example : tests check_91f81fe3da07_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第五十一条（节选）　旗县级以上人民政府应当将农村牧区公路建设、管理、养护和运营所需经费纳入本级财政预算，
纳入或列入事项
-/
def check_96b796410faf_51 : Rule := ⟨.includeIn "本级财政预算", "旗县级以上人民政府", "农村牧区公路建设、管理、养护和运营所需经费"⟩
theorem rule_96b796410faf_51 (e : Evidence) :
    review check_96b796410faf_51 e = .missing ↔ gap check_96b796410faf_51 e :=
  gap_iff check_96b796410faf_51 e
example : tests check_96b796410faf_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文节选
第十条（节选）　农业生产企业、农民专业合作社、100亩以上的种植大户等农用薄膜使用者应当建立农用薄膜使用记录，
建立或设立事项
-/
def check_9d63519564a1_10 : Rule := ⟨.establish, "农业生产企业、农民专业合作社、100亩以上的种植大户等农用薄膜使用者", "农用薄膜使用记录"⟩
theorem rule_9d63519564a1_10 (e : Evidence) :
    review check_9d63519564a1_10 e = .missing ↔ gap check_9d63519564a1_10 e :=
  gap_iff check_9d63519564a1_10 e
example : tests check_9d63519564a1_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文节选
第十六条（节选）　农用薄膜回收再利用企业、回收网点应当建立回收台账，
建立或设立事项
-/
def check_9d63519564a1_16 : Rule := ⟨.establish, "农用薄膜回收再利用企业、回收网点", "回收台账"⟩
theorem rule_9d63519564a1_16 (e : Evidence) :
    review check_9d63519564a1_16 e = .missing ↔ gap check_9d63519564a1_16 e :=
  gap_iff check_9d63519564a1_16 e
example : tests check_9d63519564a1_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
原文节选
第十一条（节选）　执法检查应当制定实施方案，
制定文件
-/
def check_1c0ce60d7837_11 : Rule := ⟨.formulate, "执法检查", "实施方案"⟩
theorem rule_1c0ce60d7837_11 (e : Evidence) :
    review check_1c0ce60d7837_11 e = .missing ↔ gap check_1c0ce60d7837_11 e :=
  gap_iff check_1c0ce60d7837_11 e
example : tests check_1c0ce60d7837_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第五条（节选）　自治区人民政府、呼伦贝尔市人民政府以及保护区所在地旗县级人民政府应当将保护区的规划、建设和保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_67ce7b90eb86_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "自治区人民政府、呼伦贝尔市人民政府以及保护区所在地旗县级人民政府", "保护区的规划、建设和保护"⟩
theorem rule_67ce7b90eb86_5 (e : Evidence) :
    review check_67ce7b90eb86_5 e = .missing ↔ gap check_67ce7b90eb86_5 e :=
  gap_iff check_67ce7b90eb86_5 e
example : tests check_67ce7b90eb86_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第十四条（节选）　呼伦贝尔市人民政府以及保护区所在地旗县级人民政府应当制定本辖区保护区生态移民规划，
制定文件
-/
def check_67ce7b90eb86_14 : Rule := ⟨.formulate, "呼伦贝尔市人民政府以及保护区所在地旗县级人民政府", "本辖区保护区生态移民规划"⟩
theorem rule_67ce7b90eb86_14 (e : Evidence) :
    review check_67ce7b90eb86_14 e = .missing ↔ gap check_67ce7b90eb86_14 e :=
  gap_iff check_67ce7b90eb86_14 e
example : tests check_67ce7b90eb86_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第三十四条（节选）　对产出的农产品污染物含量超标，需要实施修复的农用地地块，土壤污染责任人应当编制修复方案，
编制文件
-/
def check_9e57b1f6a8cd_34 : Rule := ⟨.compile, "对产出的农产品污染物含量超标，需要实施修复的农用地地块，土壤污染责任人", "修复方案"⟩
theorem rule_9e57b1f6a8cd_34 (e : Evidence) :
    review check_9e57b1f6a8cd_34 e = .missing ↔ gap check_9e57b1f6a8cd_34 e :=
  gap_iff check_9e57b1f6a8cd_34 e
example : tests check_9e57b1f6a8cd_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第三十七条（节选）　旗县级以上人民政府应当建立金融人才培养长效机制，
建立或设立事项
-/
def check_a9879d8c88d0_37 : Rule := ⟨.establish, "旗县级以上人民政府", "金融人才培养长效机制"⟩
theorem rule_a9879d8c88d0_37 (e : Evidence) :
    review check_a9879d8c88d0_37 e = .missing ↔ gap check_a9879d8c88d0_37 e :=
  gap_iff check_a9879d8c88d0_37 e
example : tests check_a9879d8c88d0_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第八条（节选）　各类学校、幼儿园应当将生活垃圾减量、分类、处理等知识纳入教育内容，
纳入或列入事项
-/
def check_e14b1fca1121_8 : Rule := ⟨.includeIn "教育内容", "各类学校、幼儿园", "生活垃圾减量、分类、处理等知识"⟩
theorem rule_e14b1fca1121_8 (e : Evidence) :
    review check_e14b1fca1121_8 e = .missing ↔ gap check_e14b1fca1121_8 e :=
  gap_iff check_e14b1fca1121_8 e
example : tests check_e14b1fca1121_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第五十七条（节选）　城乡规划主管部门应当建立日常巡查制度，
建立或设立事项
-/
def check_cb61adabdd67_57 : Rule := ⟨.establish, "城乡规划主管部门", "日常巡查制度"⟩
theorem rule_cb61adabdd67_57 (e : Evidence) :
    review check_cb61adabdd67_57 e = .missing ↔ gap check_cb61adabdd67_57 e :=
  gap_iff check_cb61adabdd67_57 e
example : tests check_cb61adabdd67_57 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第二十九条（节选）　价格主管部门应当完善供热成本监审制度，
健全或完善事项
-/
def check_bf8296c44935_29 : Rule := ⟨.improve, "价格主管部门", "供热成本监审制度"⟩
theorem rule_bf8296c44935_29 (e : Evidence) :
    review check_bf8296c44935_29 e = .missing ↔ gap check_bf8296c44935_29 e :=
  gap_iff check_bf8296c44935_29 e
example : tests check_bf8296c44935_29 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第八条（节选）　旗县级以上人民政府应当将本行政区域内大气环境质量改善目标、大气污染防治重点任务完成情况纳入政府绩效考核，
纳入或列入事项
-/
def check_d4b55fb3a4a9_8 : Rule := ⟨.includeIn "政府绩效考核", "旗县级以上人民政府", "本行政区域内大气环境质量改善目标、大气污染防治重点任务完成情况"⟩
theorem rule_d4b55fb3a4a9_8 (e : Evidence) :
    review check_d4b55fb3a4a9_8 e = .missing ↔ gap check_d4b55fb3a4a9_8 e :=
  gap_iff check_d4b55fb3a4a9_8 e
example : tests check_d4b55fb3a4a9_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第九条（节选）　人力资源和社会保障行政主管部门应当将安全生产知识纳入职业教育和就业技能培训内容，
纳入或列入事项
-/
def check_fafc701849f9_9 : Rule := ⟨.includeIn "职业教育和就业技能培训内容", "人力资源和社会保障行政主管部门", "安全生产知识"⟩
theorem rule_fafc701849f9_9 (e : Evidence) :
    review check_fafc701849f9_9 e = .missing ↔ gap check_fafc701849f9_9 e :=
  gap_iff check_fafc701849f9_9 e
example : tests check_fafc701849f9_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第六十一条（节选）　旗县级以上人民政府应当建立事故暴露问题整改督办制度，
建立或设立事项
-/
def check_fafc701849f9_61 : Rule := ⟨.establish, "旗县级以上人民政府", "事故暴露问题整改督办制度"⟩
theorem rule_fafc701849f9_61 (e : Evidence) :
    review check_fafc701849f9_61 e = .missing ↔ gap check_fafc701849f9_61 e :=
  gap_iff check_fafc701849f9_61 e
example : tests check_fafc701849f9_61 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第三十三条（节选）　宗教活动场所应当制定突发事件应急预案，
制定文件
-/
def check_2e018201071f_33 : Rule := ⟨.formulate, "宗教活动场所", "突发事件应急预案"⟩
theorem rule_2e018201071f_33 (e : Evidence) :
    review check_2e018201071f_33 e = .missing ↔ gap check_2e018201071f_33 e :=
  gap_iff check_2e018201071f_33 e
example : tests check_2e018201071f_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第十二条（节选）　旗县级人民政府以及苏木乡镇人民政府、街道办事处应当将全民健身公共服务纳入社区服务体系，
纳入或列入事项
-/
def check_35eaa63dfc74_12 : Rule := ⟨.includeIn "社区服务体系", "旗县级人民政府以及苏木乡镇人民政府、街道办事处", "全民健身公共服务"⟩
theorem rule_35eaa63dfc74_12 (e : Evidence) :
    review check_35eaa63dfc74_12 e = .missing ↔ gap check_35eaa63dfc74_12 e :=
  gap_iff check_35eaa63dfc74_12 e
example : tests check_35eaa63dfc74_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第二十七条（节选）　自治区人民政府教育行政部门以及盟行政公署、设区的市人民政府教育行政部门应当将体育科目纳入初中、高中学业水平考试范围，
纳入或列入事项
-/
def check_35eaa63dfc74_27 : Rule := ⟨.includeIn "初中、高中学业水平考试范围", "自治区人民政府教育行政部门以及盟行政公署、设区的市人民政府教育行政部门", "体育科目"⟩
theorem rule_35eaa63dfc74_27 (e : Evidence) :
    review check_35eaa63dfc74_27 e = .missing ↔ gap check_35eaa63dfc74_27 e :=
  gap_iff check_35eaa63dfc74_27 e
example : tests check_35eaa63dfc74_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第十七条（节选）　各级人民政府应当建立耕地保护奖励机制，
建立或设立事项
-/
def check_6e04ed47fe64_17 : Rule := ⟨.establish, "各级人民政府", "耕地保护奖励机制"⟩
theorem rule_6e04ed47fe64_17 (e : Evidence) :
    review check_6e04ed47fe64_17 e = .missing ↔ gap check_6e04ed47fe64_17 e :=
  gap_iff check_6e04ed47fe64_17 e
example : tests check_6e04ed47fe64_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第五条（节选）　旗县级以上人民政府应当将妇女权益保障所需经费列入本级预算。
纳入或列入事项
-/
def check_f4b089e6a679_5 : Rule := ⟨.includeIn "本级预算", "旗县级以上人民政府", "妇女权益保障所需经费"⟩
theorem rule_f4b089e6a679_5 (e : Evidence) :
    review check_f4b089e6a679_5 e = .missing ↔ gap check_f4b089e6a679_5 e :=
  gap_iff check_f4b089e6a679_5 e
example : tests check_f4b089e6a679_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第十一条（节选）　学校、幼儿园应当将男女平等意识的培养纳入德育教育内容。
纳入或列入事项
-/
def check_f4b089e6a679_11 : Rule := ⟨.includeIn "德育教育内容", "学校、幼儿园", "男女平等意识的培养"⟩
theorem rule_f4b089e6a679_11 (e : Evidence) :
    review check_f4b089e6a679_11 e = .missing ↔ gap check_f4b089e6a679_11 e :=
  gap_iff check_f4b089e6a679_11 e
example : tests check_f4b089e6a679_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第二十六条（节选）　车站、机场、地铁、公交等人员聚集和流动的公共场所，应当建立对性骚扰的防范和干预机制，
建立或设立事项
-/
def check_f4b089e6a679_26 : Rule := ⟨.establish, "车站、机场、地铁、公交等人员聚集和流动的公共场所，", "对性骚扰的防范和干预机制"⟩
theorem rule_f4b089e6a679_26 (e : Evidence) :
    review check_f4b089e6a679_26 e = .missing ↔ gap check_f4b089e6a679_26 e :=
  gap_iff check_f4b089e6a679_26 e
example : tests check_f4b089e6a679_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第二十九条（节选）　旗县级以上人民政府应当设立妇幼保健机构，
建立或设立事项
-/
def check_f4b089e6a679_29 : Rule := ⟨.establish, "旗县级以上人民政府", "妇幼保健机构"⟩
theorem rule_f4b089e6a679_29 (e : Evidence) :
    review check_f4b089e6a679_29 e = .missing ↔ gap check_f4b089e6a679_29 e :=
  gap_iff check_f4b089e6a679_29 e
example : tests check_f4b089e6a679_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第二十二条（节选）　旗县级以上地方工会应当将工会参与劳动争议处理工作经费列入本级工会经费预算。
纳入或列入事项
-/
def check_f543a1a9dfc6_22 : Rule := ⟨.includeIn "本级工会经费预算", "旗县级以上地方工会", "工会参与劳动争议处理工作经费"⟩
theorem rule_f543a1a9dfc6_22 (e : Evidence) :
    review check_f543a1a9dfc6_22 e = .missing ↔ gap check_f543a1a9dfc6_22 e :=
  gap_iff check_f543a1a9dfc6_22 e
example : tests check_f543a1a9dfc6_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第二十三条（节选）　旗县级以上地方工会应当建立法律服务机构，
建立或设立事项
-/
def check_f543a1a9dfc6_23 : Rule := ⟨.establish, "旗县级以上地方工会", "法律服务机构"⟩
theorem rule_f543a1a9dfc6_23 (e : Evidence) :
    review check_f543a1a9dfc6_23 e = .missing ↔ gap check_f543a1a9dfc6_23 e :=
  gap_iff check_f543a1a9dfc6_23 e
example : tests check_f543a1a9dfc6_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第三十二条（节选）　新建、改建、扩建建设项目应当制定节水措施方案，
制定文件
-/
def check_f3810f119ebd_32 : Rule := ⟨.formulate, "新建、改建、扩建建设项目", "节水措施方案"⟩
theorem rule_f3810f119ebd_32 (e : Evidence) :
    review check_f3810f119ebd_32 e = .missing ↔ gap check_f3810f119ebd_32 e :=
  gap_iff check_f3810f119ebd_32 e
example : tests check_f3810f119ebd_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第二十二条（节选）　自治区应当建立和完善节能服务体系，
建立与健全事项
-/
def check_bba3928a378a_22 : Rule := ⟨.both, "自治区", "节能服务体系"⟩
theorem rule_bba3928a378a_22 (e : Evidence) :
    review check_bba3928a378a_22 e = .missing ↔ gap check_bba3928a378a_22 e :=
  gap_iff check_bba3928a378a_22 e
example : tests check_bba3928a378a_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第三十四条（节选）　工业企业使用国家、自治区已经公布淘汰的机电产品，应当制定更新计划，
制定文件
-/
def check_bba3928a378a_34 : Rule := ⟨.formulate, "工业企业使用国家、自治区已经公布淘汰的机电产品，", "更新计划"⟩
theorem rule_bba3928a378a_34 (e : Evidence) :
    review check_bba3928a378a_34 e = .missing ↔ gap check_bba3928a378a_34 e :=
  gap_iff check_bba3928a378a_34 e
example : tests check_bba3928a378a_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第八条（节选）　受凌汛威胁地区的旗县级以上人民政府，应当把防御凌汛纳入本地区的防洪规划，
纳入或列入事项
-/
def check_0f110ce352aa_8 : Rule := ⟨.includeIn "本地区的防洪规划", "受凌汛威胁地区的旗县级以上人民政府，", "防御凌汛"⟩
theorem rule_0f110ce352aa_8 (e : Evidence) :
    review check_0f110ce352aa_8 e = .missing ↔ gap check_0f110ce352aa_8 e :=
  gap_iff check_0f110ce352aa_8 e
example : tests check_0f110ce352aa_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第二十一条（节选）　各级人民政府水行政主管部门要加强对防洪工程设施质量的监督管理，防洪工程建设项目的设计、建设、施工、监理单位应当建立健全内部质量管理制度，
建立与健全事项
-/
def check_0f110ce352aa_21 : Rule := ⟨.both, "各级人民政府水行政主管部门要加强对防洪工程设施质量的监督管理，防洪工程建设项目的设计、建设、施工、监理单位", "内部质量管理制度"⟩
theorem rule_0f110ce352aa_21 (e : Evidence) :
    review check_0f110ce352aa_21 e = .missing ↔ gap check_0f110ce352aa_21 e :=
  gap_iff check_0f110ce352aa_21 e
example : tests check_0f110ce352aa_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第三十条（节选）　气象部门和水文部门及水利工程管理单位，应当建立并完善洪涝、冰凌灾害监测、预报系统，
建立与健全事项
-/
def check_0f110ce352aa_30 : Rule := ⟨.both, "气象部门和水文部门及水利工程管理单位，", "洪涝、冰凌灾害监测、预报系统"⟩
theorem rule_0f110ce352aa_30 (e : Evidence) :
    review check_0f110ce352aa_30 e = .missing ↔ gap check_0f110ce352aa_30 e :=
  gap_iff check_0f110ce352aa_30 e
example : tests check_0f110ce352aa_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第十四条（节选）　旗县级以上人民政府应当建立促进就业创业担保贷款担保基金，
建立或设立事项
-/
def check_2f69495977ac_14 : Rule := ⟨.establish, "旗县级以上人民政府", "促进就业创业担保贷款担保基金"⟩
theorem rule_2f69495977ac_14 (e : Evidence) :
    review check_2f69495977ac_14 e = .missing ↔ gap check_2f69495977ac_14 e :=
  gap_iff check_2f69495977ac_14 e
example : tests check_2f69495977ac_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文节选
第九条（节选）　各级工会应当设立工会劳动法律监督委员会，
建立或设立事项
-/
def check_2def0354ec73_9 : Rule := ⟨.establish, "各级工会", "工会劳动法律监督委员会"⟩
theorem rule_2def0354ec73_9 (e : Evidence) :
    review check_2def0354ec73_9 e = .missing ↔ gap check_2def0354ec73_9 e :=
  gap_iff check_2def0354ec73_9 e
example : tests check_2def0354ec73_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第二十一条（节选）　自治区人民政府及通信、工业和信息化、发展改革等部门和单位应当完善快速便捷信息通信网络，
健全或完善事项
-/
def check_2f8fc2b24433_21 : Rule := ⟨.improve, "自治区人民政府及通信、工业和信息化、发展改革等部门和单位", "快速便捷信息通信网络"⟩
theorem rule_2f8fc2b24433_21 (e : Evidence) :
    review check_2f8fc2b24433_21 e = .missing ↔ gap check_2f8fc2b24433_21 e :=
  gap_iff check_2f8fc2b24433_21 e
example : tests check_2f8fc2b24433_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第二十五条（节选）　自治区应当健全农民种粮收益保障机制，
健全或完善事项
-/
def check_27724aaca072_25 : Rule := ⟨.improve, "自治区", "农民种粮收益保障机制"⟩
theorem rule_27724aaca072_25 (e : Evidence) :
    review check_27724aaca072_25 e = .missing ↔ gap check_27724aaca072_25 e :=
  gap_iff check_27724aaca072_25 e
example : tests check_27724aaca072_25 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第五十九条（节选）　旗县级以上人民政府在严格保护生态的前提下，应当建立生态建设与生态产品价值实现的良性循环机制，
建立或设立事项
-/
def check_32c322bcd58d_59 : Rule := ⟨.establish, "旗县级以上人民政府在严格保护生态的前提下，", "生态建设与生态产品价值实现的良性循环机制"⟩
theorem rule_32c322bcd58d_59 (e : Evidence) :
    review check_32c322bcd58d_59 e = .missing ↔ gap check_32c322bcd58d_59 e :=
  gap_iff check_32c322bcd58d_59 e
example : tests check_32c322bcd58d_59 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第七十八条（节选）　各级各类学校、教育培训机构应当把建设我国北方重要生态安全屏障纳入教育、培训内容，
纳入或列入事项
-/
def check_32c322bcd58d_78 : Rule := ⟨.includeIn "教育、培训内容", "各级各类学校、教育培训机构", "建设我国北方重要生态安全屏障"⟩
theorem rule_32c322bcd58d_78 (e : Evidence) :
    review check_32c322bcd58d_78 e = .missing ↔ gap check_32c322bcd58d_78 e :=
  gap_iff check_32c322bcd58d_78 e
example : tests check_32c322bcd58d_78 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第八十五条（节选）　旗县级以上人民政府应当健全保证财政教育投入持续稳定增长的长效机制，
健全或完善事项
-/
def check_b3f9693070ff_85 : Rule := ⟨.improve, "旗县级以上人民政府", "保证财政教育投入持续稳定增长的长效机制"⟩
theorem rule_b3f9693070ff_85 (e : Evidence) :
    review check_b3f9693070ff_85 e = .missing ↔ gap check_b3f9693070ff_85 e :=
  gap_iff check_b3f9693070ff_85 e
example : tests check_b3f9693070ff_85 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第十二条（节选）　旗县级以上人民政府应当将数字基础设施的建设和布局纳入国土空间规划，
纳入或列入事项
-/
def check_dcd531c30732_12 : Rule := ⟨.includeIn "国土空间规划", "旗县级以上人民政府", "数字基础设施的建设和布局"⟩
theorem rule_dcd531c30732_12 (e : Evidence) :
    review check_dcd531c30732_12 e = .missing ↔ gap check_dcd531c30732_12 e :=
  gap_iff check_dcd531c30732_12 e
example : tests check_dcd531c30732_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第二十三条（节选）　国家机关、法律法规授权的具有管理公共事务职能的组织以及提供公共服务的组织应当建立公共数据采集、使用、管理、开放、共享动态调整机制，
建立或设立事项
-/
def check_dcd531c30732_23 : Rule := ⟨.establish, "国家机关、法律法规授权的具有管理公共事务职能的组织以及提供公共服务的组织", "公共数据采集、使用、管理、开放、共享动态调整机制"⟩
theorem rule_dcd531c30732_23 (e : Evidence) :
    review check_dcd531c30732_23 e = .missing ↔ gap check_dcd531c30732_23 e :=
  gap_iff check_dcd531c30732_23 e
example : tests check_dcd531c30732_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第六十六条（节选）　自治区人民政府及有关部门应当将数字经济重大科技攻关项目的自主创新研究、应用示范和产业化发展纳入自治区科技创新规划、高新技术产业发展规划，
纳入或列入事项
-/
def check_dcd531c30732_66 : Rule := ⟨.includeIn "自治区科技创新规划、高新技术产业发展规划", "自治区人民政府及有关部门", "数字经济重大科技攻关项目的自主创新研究、应用示范和产业化发展"⟩
theorem rule_dcd531c30732_66 (e : Evidence) :
    review check_dcd531c30732_66 e = .missing ↔ gap check_dcd531c30732_66 e :=
  gap_iff check_dcd531c30732_66 e
example : tests check_dcd531c30732_66 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第三十七条（节选）　旗县级以上精神文明建设委员会及其工作机构、人民政府应当建立健全文明行为激励制度，
建立与健全事项
-/
def check_65c2a0754ffb_37 : Rule := ⟨.both, "旗县级以上精神文明建设委员会及其工作机构、人民政府", "文明行为激励制度"⟩
theorem rule_65c2a0754ffb_37 (e : Evidence) :
    review check_65c2a0754ffb_37 e = .missing ↔ gap check_65c2a0754ffb_37 e :=
  gap_iff check_65c2a0754ffb_37 e
example : tests check_65c2a0754ffb_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5333936d02e5
原文节选
第四十五条（节选）　行政机关和供水、供电、供热、供气、邮政、电讯、交通运输等公用企业以及金融机构、医疗机构等窗口服务单位，应当完善办事流程，
健全或完善事项
-/
def check_65c2a0754ffb_45 : Rule := ⟨.improve, "行政机关和供水、供电、供热、供气、邮政、电讯、交通运输等公用企业以及金融机构、医疗机构等窗口服务单位，", "办事流程"⟩
theorem rule_65c2a0754ffb_45 (e : Evidence) :
    review check_65c2a0754ffb_45 e = .missing ↔ gap check_65c2a0754ffb_45 e :=
  gap_iff check_65c2a0754ffb_45 e
example : tests check_65c2a0754ffb_45 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第二十二条（节选）　学校、幼儿园应当将心理健康教育纳入相关课程和教学计划，
纳入或列入事项
-/
def check_061993441a02_22 : Rule := ⟨.includeIn "相关课程和教学计划", "学校、幼儿园", "心理健康教育"⟩
theorem rule_061993441a02_22 (e : Evidence) :
    review check_061993441a02_22 e = .missing ↔ gap check_061993441a02_22 e :=
  gap_iff check_061993441a02_22 e
example : tests check_061993441a02_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第二十四条（节选）　学校、幼儿园应当建立健全校园安全管理和安全教育制度，
建立与健全事项
-/
def check_061993441a02_24 : Rule := ⟨.both, "学校、幼儿园", "校园安全管理和安全教育制度"⟩
theorem rule_061993441a02_24 (e : Evidence) :
    review check_061993441a02_24 e = .missing ↔ gap check_061993441a02_24 e :=
  gap_iff check_061993441a02_24 e
example : tests check_061993441a02_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第十四条（节选）　各级机关应当将各类公务用车纳入信息化平台集中管理，
纳入或列入事项
-/
def check_aee5d3896f66_14 : Rule := ⟨.includeIn "信息化平台集中管理", "各级机关", "各类公务用车"⟩
theorem rule_aee5d3896f66_14 (e : Evidence) :
    review check_aee5d3896f66_14 e = .missing ↔ gap check_aee5d3896f66_14 e :=
  gap_iff check_aee5d3896f66_14 e
example : tests check_aee5d3896f66_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第十八条（节选）　旗县级以上负责机关事务管理的机构应当制定本级机关运行保障年度计划，
制定文件
-/
def check_aee5d3896f66_18 : Rule := ⟨.formulate, "旗县级以上负责机关事务管理的机构", "本级机关运行保障年度计划"⟩
theorem rule_aee5d3896f66_18 (e : Evidence) :
    review check_aee5d3896f66_18 e = .missing ↔ gap check_aee5d3896f66_18 e :=
  gap_iff check_aee5d3896f66_18 e
example : tests check_aee5d3896f66_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第二十七条（节选）　档案馆应当建立健全档案管理制度，
建立与健全事项
-/
def check_83290b3f8b79_27 : Rule := ⟨.both, "档案馆", "档案管理制度"⟩
theorem rule_83290b3f8b79_27 (e : Evidence) :
    review check_83290b3f8b79_27 e = .missing ↔ gap check_83290b3f8b79_27 e :=
  gap_iff check_83290b3f8b79_27 e
example : tests check_83290b3f8b79_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第五十条（节选）　国界附近的火灾和重大、特别重大火灾以及造成人身伤亡事故的火灾，所在地旗县级人民政府森林草原防火指挥机构应当建立专门档案。
建立或设立事项
-/
def check_462d6246078b_50 : Rule := ⟨.establish, "国界附近的火灾和重大、特别重大火灾以及造成人身伤亡事故的火灾，所在地旗县级人民政府森林草原防火指挥机构", "专门档案"⟩
theorem rule_462d6246078b_50 (e : Evidence) :
    review check_462d6246078b_50 e = .missing ↔ gap check_462d6246078b_50 e :=
  gap_iff check_462d6246078b_50 e
example : tests check_462d6246078b_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第七条（节选）　自治区人民政府住房和城乡建设行政主管部门应当编制自治区民用建筑节能和绿色建筑发展规划，
编制文件
-/
def check_10b765ff0dd5_7 : Rule := ⟨.compile, "自治区人民政府住房和城乡建设行政主管部门", "自治区民用建筑节能和绿色建筑发展规划"⟩
theorem rule_10b765ff0dd5_7 (e : Evidence) :
    review check_10b765ff0dd5_7 e = .missing ↔ gap check_10b765ff0dd5_7 e :=
  gap_iff check_10b765ff0dd5_7 e
example : tests check_10b765ff0dd5_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第四十六条（节选）　旗县级以上人民政府及其有关部门应当建立预防和解决拖欠民营经济组织账款长效机制，
建立或设立事项
-/
def check_0905180b55ea_46 : Rule := ⟨.establish, "旗县级以上人民政府及其有关部门", "预防和解决拖欠民营经济组织账款长效机制"⟩
theorem rule_0905180b55ea_46 (e : Evidence) :
    review check_0905180b55ea_46 e = .missing ↔ gap check_0905180b55ea_46 e :=
  gap_iff check_0905180b55ea_46 e
example : tests check_0905180b55ea_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第二十三条（节选）　涉高盐水的企业事业单位和其他生产经营者，应当建立健全高盐水污染防治设施运行管理制度，
建立与健全事项
-/
def check_1e405dbf05f4_23 : Rule := ⟨.both, "涉高盐水的企业事业单位和其他生产经营者，", "高盐水污染防治设施运行管理制度"⟩
theorem rule_1e405dbf05f4_23 (e : Evidence) :
    review check_1e405dbf05f4_23 e = .missing ↔ gap check_1e405dbf05f4_23 e :=
  gap_iff check_1e405dbf05f4_23 e
example : tests check_1e405dbf05f4_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第四十三条（节选）　旗县级以上人民政府水行政主管部门应当将生态水量纳入年度水量调度计划，
纳入或列入事项
-/
def check_1e405dbf05f4_43 : Rule := ⟨.includeIn "年度水量调度计划", "旗县级以上人民政府水行政主管部门", "生态水量"⟩
theorem rule_1e405dbf05f4_43 (e : Evidence) :
    review check_1e405dbf05f4_43 e = .missing ↔ gap check_1e405dbf05f4_43 e :=
  gap_iff check_1e405dbf05f4_43 e
example : tests check_1e405dbf05f4_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第三十二条（节选）　学校、福利院、养老院、托儿所、幼儿园和医院等单位，应当制定火灾逃生救助预案，
制定文件
-/
def check_f1006d1b24f5_32 : Rule := ⟨.formulate, "学校、福利院、养老院、托儿所、幼儿园和医院等单位，", "火灾逃生救助预案"⟩
theorem rule_f1006d1b24f5_32 (e : Evidence) :
    review check_f1006d1b24f5_32 e = .missing ↔ gap check_f1006d1b24f5_32 e :=
  gap_iff check_f1006d1b24f5_32 e
example : tests check_f1006d1b24f5_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第三十九条（节选）　自治区人民政府煤炭管理部门应当建立煤矿企业信息综合管理平台，
建立或设立事项
-/
def check_907ec407a9dd_39 : Rule := ⟨.establish, "自治区人民政府煤炭管理部门", "煤矿企业信息综合管理平台"⟩
theorem rule_907ec407a9dd_39 (e : Evidence) :
    review check_907ec407a9dd_39 e = .missing ↔ gap check_907ec407a9dd_39 e :=
  gap_iff check_907ec407a9dd_39 e
example : tests check_907ec407a9dd_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第二十条（节选）　国家机关、社会团体、企业事业单位和其他组织应当建立日常病媒生物预防控制制度，
建立或设立事项
-/
def check_4cac192cc90b_20 : Rule := ⟨.establish, "国家机关、社会团体、企业事业单位和其他组织", "日常病媒生物预防控制制度"⟩
theorem rule_4cac192cc90b_20 (e : Evidence) :
    review check_4cac192cc90b_20 e = .missing ↔ gap check_4cac192cc90b_20 e :=
  gap_iff check_4cac192cc90b_20 e
example : tests check_4cac192cc90b_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第六十条（节选）　盟行政公署、设区的市以上人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门应当建立健全生态环境保护信用制度，
建立与健全事项
-/
def check_9dc84a2dd00b_60 : Rule := ⟨.both, "盟行政公署、设区的市以上人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门", "生态环境保护信用制度"⟩
theorem rule_9dc84a2dd00b_60 (e : Evidence) :
    review check_9dc84a2dd00b_60 e = .missing ↔ gap check_9dc84a2dd00b_60 e :=
  gap_iff check_9dc84a2dd00b_60 e
example : tests check_9dc84a2dd00b_60 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第六十六条（节选）　盟行政公署、设区的市以上人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门应当建立健全生态环境保护信息公开制度，
建立与健全事项
-/
def check_9dc84a2dd00b_66 : Rule := ⟨.both, "盟行政公署、设区的市以上人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门", "生态环境保护信息公开制度"⟩
theorem rule_9dc84a2dd00b_66 (e : Evidence) :
    review check_9dc84a2dd00b_66 e = .missing ↔ gap check_9dc84a2dd00b_66 e :=
  gap_iff check_9dc84a2dd00b_66 e
example : tests check_9dc84a2dd00b_66 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第三十四条（节选）　畜禽定点屠宰厂（场）应当建立信息报送制度，
建立或设立事项
-/
def check_d307f81e550e_34 : Rule := ⟨.establish, "畜禽定点屠宰厂（场）", "信息报送制度"⟩
theorem rule_d307f81e550e_34 (e : Evidence) :
    review check_d307f81e550e_34 e = .missing ↔ gap check_d307f81e550e_34 e :=
  gap_iff check_d307f81e550e_34 e
example : tests check_d307f81e550e_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第十条（节选）　公安机关应当健全治安案件和道路交通事故损害赔偿争议调解等工作机制，
健全或完善事项
-/
def check_e2f459ca545e_10 : Rule := ⟨.improve, "公安机关", "治安案件和道路交通事故损害赔偿争议调解等工作机制"⟩
theorem rule_e2f459ca545e_10 (e : Evidence) :
    review check_e2f459ca545e_10 e = .missing ↔ gap check_e2f459ca545e_10 e :=
  gap_iff check_e2f459ca545e_10 e
example : tests check_e2f459ca545e_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第十七条（节选）　民商事仲裁机构、劳动争议仲裁机构、农村土地承包仲裁机构应当建立健全仲裁调解工作机制，
建立与健全事项
-/
def check_e2f459ca545e_17 : Rule := ⟨.both, "民商事仲裁机构、劳动争议仲裁机构、农村土地承包仲裁机构", "仲裁调解工作机制"⟩
theorem rule_e2f459ca545e_17 (e : Evidence) :
    review check_e2f459ca545e_17 e = .missing ↔ gap check_e2f459ca545e_17 e :=
  gap_iff check_e2f459ca545e_17 e
example : tests check_e2f459ca545e_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第十九条（节选）　矛盾纠纷多元化解中心应当完善运行机制，
健全或完善事项
-/
def check_e2f459ca545e_19 : Rule := ⟨.improve, "矛盾纠纷多元化解中心", "运行机制"⟩
theorem rule_e2f459ca545e_19 (e : Evidence) :
    review check_e2f459ca545e_19 e = .missing ↔ gap check_e2f459ca545e_19 e :=
  gap_iff check_e2f459ca545e_19 e
example : tests check_e2f459ca545e_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第三十四条（节选）　公安机关应当建立人民调解与非警务警情对接分流机制，
建立或设立事项
-/
def check_e2f459ca545e_34 : Rule := ⟨.establish, "公安机关", "人民调解与非警务警情对接分流机制"⟩
theorem rule_e2f459ca545e_34 (e : Evidence) :
    review check_e2f459ca545e_34 e = .missing ↔ gap check_e2f459ca545e_34 e :=
  gap_iff check_e2f459ca545e_34 e
example : tests check_e2f459ca545e_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第八条（节选）　文化旅游、新闻出版、广播电视、电影主管部门应当将社会科学普及纳入公共文化服务体系，
纳入或列入事项
-/
def check_2b2d1807d4ea_8 : Rule := ⟨.includeIn "公共文化服务体系", "文化旅游、新闻出版、广播电视、电影主管部门", "社会科学普及"⟩
theorem rule_2b2d1807d4ea_8 (e : Evidence) :
    review check_2b2d1807d4ea_8 e = .missing ↔ gap check_2b2d1807d4ea_8 e :=
  gap_iff check_2b2d1807d4ea_8 e
example : tests check_2b2d1807d4ea_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第十八条（节选）　图书出版、发行单位应当将社会科学普及作品纳入出版、发行计划。
纳入或列入事项
-/
def check_2b2d1807d4ea_18 : Rule := ⟨.includeIn "出版、发行计划", "图书出版、发行单位", "社会科学普及作品"⟩
theorem rule_2b2d1807d4ea_18 (e : Evidence) :
    review check_2b2d1807d4ea_18 e = .missing ↔ gap check_2b2d1807d4ea_18 e :=
  gap_iff check_2b2d1807d4ea_18 e
example : tests check_2b2d1807d4ea_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第十二条（节选）　各级公职人员培训机构应当将禁毒宣传教育纳入培训内容。
纳入或列入事项
-/
def check_ebdd3694c9a4_12 : Rule := ⟨.includeIn "培训内容", "各级公职人员培训机构", "禁毒宣传教育"⟩
theorem rule_ebdd3694c9a4_12 (e : Evidence) :
    review check_ebdd3694c9a4_12 e = .missing ↔ gap check_ebdd3694c9a4_12 e :=
  gap_iff check_ebdd3694c9a4_12 e
example : tests check_ebdd3694c9a4_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第四十七条（节选）　自治区人民政府公安机关、司法行政部门，应当建立禁毒、戒毒智能化管理服务平台，
建立或设立事项
-/
def check_ebdd3694c9a4_47 : Rule := ⟨.establish, "自治区人民政府公安机关、司法行政部门，", "禁毒、戒毒智能化管理服务平台"⟩
theorem rule_ebdd3694c9a4_47 (e : Evidence) :
    review check_ebdd3694c9a4_47 e = .missing ↔ gap check_ebdd3694c9a4_47 e :=
  gap_iff check_ebdd3694c9a4_47 e
example : tests check_ebdd3694c9a4_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第十八条（节选）　旗县级以上人民政府应当将科普场所、设施建设纳入城乡建设规划和基本建设计划，
纳入或列入事项
-/
def check_f6e0eb5eba3b_18 : Rule := ⟨.includeIn "城乡建设规划和基本建设计划", "旗县级以上人民政府", "科普场所、设施建设"⟩
theorem rule_f6e0eb5eba3b_18 (e : Evidence) :
    review check_f6e0eb5eba3b_18 e = .missing ↔ gap check_f6e0eb5eba3b_18 e :=
  gap_iff check_f6e0eb5eba3b_18 e
example : tests check_f6e0eb5eba3b_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第四十九条（节选）　旗县级以上人民政府、企业事业单位和社会组织应当完善体现知识、技术等创新要素价值的收益分配机制，
健全或完善事项
-/
def check_455e1f8db19a_49 : Rule := ⟨.improve, "旗县级以上人民政府、企业事业单位和社会组织", "体现知识、技术等创新要素价值的收益分配机制"⟩
theorem rule_455e1f8db19a_49 (e : Evidence) :
    review check_455e1f8db19a_49 e = .missing ↔ gap check_455e1f8db19a_49 e :=
  gap_iff check_455e1f8db19a_49 e
example : tests check_455e1f8db19a_49 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第四十条（节选）　加强社会治理应当完善社会心理服务体系，
健全或完善事项
-/
def check_18b607b76238_40 : Rule := ⟨.improve, "加强社会治理", "社会心理服务体系"⟩
theorem rule_18b607b76238_40 (e : Evidence) :
    review check_18b607b76238_40 e = .missing ↔ gap check_18b607b76238_40 e :=
  gap_iff check_18b607b76238_40 e
example : tests check_18b607b76238_40 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第五十九条（节选）　合力强边固防应当建立健全边防工作运行长效机制、边境维稳工作运行机制、安全风险共同防范机制和突发事件预警、联合处置与应对机制，
建立与健全事项
-/
def check_18b607b76238_59 : Rule := ⟨.both, "合力强边固防", "边防工作运行长效机制、边境维稳工作运行机制、安全风险共同防范机制和突发事件预警、联合处置与应对机制"⟩
theorem rule_18b607b76238_59 (e : Evidence) :
    review check_18b607b76238_59 e = .missing ↔ gap check_18b607b76238_59 e :=
  gap_iff check_18b607b76238_59 e
example : tests check_18b607b76238_59 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第三十四条（节选）　残疾人联合会应当将精神障碍社区康复服务纳入精准康复支持范围，
纳入或列入事项
-/
def check_b498fa8ea938_34 : Rule := ⟨.includeIn "精准康复支持范围", "残疾人联合会", "精神障碍社区康复服务"⟩
theorem rule_b498fa8ea938_34 (e : Evidence) :
    review check_b498fa8ea938_34 e = .missing ↔ gap check_b498fa8ea938_34 e :=
  gap_iff check_b498fa8ea938_34 e
example : tests check_b498fa8ea938_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第十四条（节选）　旗县级以上红十字会应当制定自然灾害和突发公共事件应急预案，
制定文件
-/
def check_6d56e5c5938b_14 : Rule := ⟨.formulate, "旗县级以上红十字会", "自然灾害和突发公共事件应急预案"⟩
theorem rule_6d56e5c5938b_14 (e : Evidence) :
    review check_6d56e5c5938b_14 e = .missing ↔ gap check_6d56e5c5938b_14 e :=
  gap_iff check_6d56e5c5938b_14 e
example : tests check_6d56e5c5938b_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第三十四条（节选）　旗县级以上红十字会应当设立专门账户，
建立或设立事项
-/
def check_6d56e5c5938b_34 : Rule := ⟨.establish, "旗县级以上红十字会", "专门账户"⟩
theorem rule_6d56e5c5938b_34 (e : Evidence) :
    review check_6d56e5c5938b_34 e = .missing ↔ gap check_6d56e5c5938b_34 e :=
  gap_iff check_6d56e5c5938b_34 e
example : tests check_6d56e5c5938b_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第三十九条（节选）　旗县级以上红十字会应当建立财务管理、内部控制、审计公开和监督检查制度。
建立或设立事项
-/
def check_6d56e5c5938b_39 : Rule := ⟨.establish, "旗县级以上红十字会", "财务管理、内部控制、审计公开和监督检查制度"⟩
theorem rule_6d56e5c5938b_39 (e : Evidence) :
    review check_6d56e5c5938b_39 e = .missing ↔ gap check_6d56e5c5938b_39 e :=
  gap_iff check_6d56e5c5938b_39 e
example : tests check_6d56e5c5938b_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第四十二条（节选）　旗县级以上红十字会应当建立健全信息公开制度，
建立与健全事项
-/
def check_6d56e5c5938b_42 : Rule := ⟨.both, "旗县级以上红十字会", "信息公开制度"⟩
theorem rule_6d56e5c5938b_42 (e : Evidence) :
    review check_6d56e5c5938b_42 e = .missing ↔ gap check_6d56e5c5938b_42 e :=
  gap_iff check_6d56e5c5938b_42 e
example : tests check_6d56e5c5938b_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第三十八条（节选）　旗县级以上人民政府农牧、市场监督管理等部门应当建立畜禽屠宰企业和肉类产品加工企业信用制度，
建立或设立事项
-/
def check_8c196b277867_38 : Rule := ⟨.establish, "旗县级以上人民政府农牧、市场监督管理等部门", "畜禽屠宰企业和肉类产品加工企业信用制度"⟩
theorem rule_8c196b277867_38 (e : Evidence) :
    review check_8c196b277867_38 e = .missing ↔ gap check_8c196b277867_38 e :=
  gap_iff check_8c196b277867_38 e
example : tests check_8c196b277867_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第三十条（节选）　机关、学校、医院、车站、机场、公路服务区等公共机构和场所，应当建立健全节水管理制度，
建立与健全事项
-/
def check_ca4ab8dafed7_30 : Rule := ⟨.both, "机关、学校、医院、车站、机场、公路服务区等公共机构和场所，", "节水管理制度"⟩
theorem rule_ca4ab8dafed7_30 (e : Evidence) :
    review check_ca4ab8dafed7_30 e = .missing ↔ gap check_ca4ab8dafed7_30 e :=
  gap_iff check_ca4ab8dafed7_30 e
example : tests check_ca4ab8dafed7_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第十六条（节选）　旗县级以上人民政府草原行政主管部门应当建立草原资源档案和数据库，
建立或设立事项
-/
def check_0a9b6a3c3d84_16 : Rule := ⟨.establish, "旗县级以上人民政府草原行政主管部门", "草原资源档案和数据库"⟩
theorem rule_0a9b6a3c3d84_16 (e : Evidence) :
    review check_0a9b6a3c3d84_16 e = .missing ↔ gap check_0a9b6a3c3d84_16 e :=
  gap_iff check_0a9b6a3c3d84_16 e
example : tests check_0a9b6a3c3d84_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第八条（节选）　自治区人民政府、边境所在地设区的市人民政府和盟行政公署以及旗市区人民政府应当完善边境管理制度，
健全或完善事项
-/
def check_bb974b80623e_8 : Rule := ⟨.improve, "自治区人民政府、边境所在地设区的市人民政府和盟行政公署以及旗市区人民政府", "边境管理制度"⟩
theorem rule_bb974b80623e_8 (e : Evidence) :
    review check_bb974b80623e_8 e = .missing ↔ gap check_bb974b80623e_8 e :=
  gap_iff check_bb974b80623e_8 e
example : tests check_bb974b80623e_8 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第二十九条（节选）　旗县级以上人民政府交通运输、公安、市场监督管理等部门应当建立信息共享和协同监管机制，
建立或设立事项
-/
def check_71cb0ec0684f_29 : Rule := ⟨.establish, "旗县级以上人民政府交通运输、公安、市场监督管理等部门", "信息共享和协同监管机制"⟩
theorem rule_71cb0ec0684f_29 (e : Evidence) :
    review check_71cb0ec0684f_29 e = .missing ↔ gap check_71cb0ec0684f_29 e :=
  gap_iff check_71cb0ec0684f_29 e
example : tests check_71cb0ec0684f_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第三条（节选）　旗县级以上人民政府应当将邮政业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_af706742a885_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "旗县级以上人民政府", "邮政业"⟩
theorem rule_af706742a885_3 (e : Evidence) :
    review check_af706742a885_3 e = .missing ↔ gap check_af706742a885_3 e :=
  gap_iff check_af706742a885_3 e
example : tests check_af706742a885_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文节选
第五条（节选）　各级人民政府、各部门、各单位是预算绩效管理的责任主体，应当建立健全工作机制，
建立与健全事项
-/
def check_dab818efd14d_5 : Rule := ⟨.both, "各级人民政府、各部门、各单位是预算绩效管理的责任主体，", "工作机制"⟩
theorem rule_dab818efd14d_5 (e : Evidence) :
    review check_dab818efd14d_5 e = .missing ↔ gap check_dab818efd14d_5 e :=
  gap_iff check_dab818efd14d_5 e
example : tests check_dab818efd14d_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第四十一条（节选）　旗县级以上人民政府食品安全监督管理部门应当建立食品小作坊、小餐饮店、小食杂店和食品摊贩食品安全信用档案，
建立或设立事项
-/
def check_0c1b0e5c5225_41 : Rule := ⟨.establish, "旗县级以上人民政府食品安全监督管理部门", "食品小作坊、小餐饮店、小食杂店和食品摊贩食品安全信用档案"⟩
theorem rule_0c1b0e5c5225_41 (e : Evidence) :
    review check_0c1b0e5c5225_41 e = .missing ↔ gap check_0c1b0e5c5225_41 e :=
  gap_iff check_0c1b0e5c5225_41 e
example : tests check_0c1b0e5c5225_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第三十条（节选）　盟行政公署、设区的市和旗县级人民政府应当制定饮用水安全突发事件应急预案，
制定文件
-/
def check_c8d78feeb680_30 : Rule := ⟨.formulate, "盟行政公署、设区的市和旗县级人民政府", "饮用水安全突发事件应急预案"⟩
theorem rule_c8d78feeb680_30 (e : Evidence) :
    review check_c8d78feeb680_30 e = .missing ↔ gap check_c8d78feeb680_30 e :=
  gap_iff check_c8d78feeb680_30 e
example : tests check_c8d78feeb680_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
