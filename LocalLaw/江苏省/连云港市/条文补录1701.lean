import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第十一条（节选）　市、东海县人民政府及其有关部门应当加强东海水晶城、东海水晶文化创意产业园、水晶交易大集、水晶加工基地等载体建设，
加强工作
-/
def check_8bf48785989b_11 : Rule := ⟨"市、东海县人民政府及其有关部门", .strengthen, "东海水晶城、东海水晶文化创意产业园、水晶交易大集、水晶加工基地等载体建设"⟩
theorem rule_8bf48785989b_11 (e : Evidence) :
    review check_8bf48785989b_11 e = .missing ↔ gap check_8bf48785989b_11 e :=
  gap_iff check_8bf48785989b_11 e
example : tests check_8bf48785989b_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第二十五条（节选）　市、东海县人民政府应当加强水晶检验检测机构建设，
加强工作
-/
def check_8bf48785989b_25 : Rule := ⟨"市、东海县人民政府", .strengthen, "水晶检验检测机构建设"⟩
theorem rule_8bf48785989b_25 (e : Evidence) :
    review check_8bf48785989b_25 e = .missing ↔ gap check_8bf48785989b_25 e :=
  gap_iff check_8bf48785989b_25 e
example : tests check_8bf48785989b_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第三十六条（节选）　市、有关县（区）人民政府应当加强国际交流与合作，
加强工作
-/
def check_8bf48785989b_36 : Rule := ⟨"市、有关县（区）人民政府", .strengthen, "国际交流与合作"⟩
theorem rule_8bf48785989b_36 (e : Evidence) :
    review check_8bf48785989b_36 e = .missing ↔ gap check_8bf48785989b_36 e :=
  gap_iff check_8bf48785989b_36 e
example : tests check_8bf48785989b_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第四十条（节选）　公安、自然资源和规划等部门应当加强对东海水晶原材料资源的保护，
加强工作
-/
def check_8bf48785989b_40 : Rule := ⟨"公安、自然资源和规划等部门", .strengthen, "对东海水晶原材料资源的保护"⟩
theorem rule_8bf48785989b_40 (e : Evidence) :
    review check_8bf48785989b_40 e = .missing ↔ gap check_8bf48785989b_40 e :=
  gap_iff check_8bf48785989b_40 e
example : tests check_8bf48785989b_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第四十一条（节选）　市、东海县统计、商务、工业和信息化、数据等部门应当加强水晶产业统计体系建设，
加强工作
-/
def check_8bf48785989b_41 : Rule := ⟨"市、东海县统计、商务、工业和信息化、数据等部门", .strengthen, "水晶产业统计体系建设"⟩
theorem rule_8bf48785989b_41 (e : Evidence) :
    review check_8bf48785989b_41 e = .missing ↔ gap check_8bf48785989b_41 e :=
  gap_iff check_8bf48785989b_41 e
example : tests check_8bf48785989b_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第十四条（节选）　市、县（区）民政行政主管部门应当加强对社区使用养老服务用房情况的监督管理。
加强工作
-/
def check_fa42ff21b7f9_14 : Rule := ⟨"市、县（区）民政行政主管部门", .strengthen, "对社区使用养老服务用房情况的监督管理"⟩
theorem rule_fa42ff21b7f9_14 (e : Evidence) :
    review check_fa42ff21b7f9_14 e = .missing ↔ gap check_fa42ff21b7f9_14 e :=
  gap_iff check_fa42ff21b7f9_14 e
example : tests check_fa42ff21b7f9_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第七十二条（节选）　专门委员会、常务委员会工作机构应当加强立法宣传工作，
加强工作
-/
def check_f3d48d5c2350_72 : Rule := ⟨"专门委员会、常务委员会工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_f3d48d5c2350_72 (e : Evidence) :
    review check_f3d48d5c2350_72 e = .missing ↔ gap check_f3d48d5c2350_72 e :=
  gap_iff check_f3d48d5c2350_72 e
example : tests check_f3d48d5c2350_72 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第六条（节选）　市、县（区）人民政府应当加强智慧城管建设，
加强工作
-/
def check_0159163edfa0_6 : Rule := ⟨"市、县（区）人民政府", .strengthen, "智慧城管建设"⟩
theorem rule_0159163edfa0_6 (e : Evidence) :
    review check_0159163edfa0_6 e = .missing ↔ gap check_0159163edfa0_6 e :=
  gap_iff check_0159163edfa0_6 e
example : tests check_0159163edfa0_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第七条（节选）　本市各级人民政府、有关部门和单位应当加强市容和环境卫生知识的宣传，
加强工作
-/
def check_0159163edfa0_7 : Rule := ⟨"本市各级人民政府、有关部门和单位", .strengthen, "市容和环境卫生知识的宣传"⟩
theorem rule_0159163edfa0_7 (e : Evidence) :
    review check_0159163edfa0_7 e = .missing ↔ gap check_0159163edfa0_7 e :=
  gap_iff check_0159163edfa0_7 e
example : tests check_0159163edfa0_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第十五条（节选）　供水、供电、燃气、通信、银行、保险、政务等服务单位应当加强行风建设，
加强工作
-/
def check_f27d0c44ca15_15 : Rule := ⟨"供水、供电、燃气、通信、银行、保险、政务等服务单位", .strengthen, "行风建设"⟩
theorem rule_f27d0c44ca15_15 (e : Evidence) :
    review check_f27d0c44ca15_15 e = .missing ↔ gap check_f27d0c44ca15_15 e :=
  gap_iff check_f27d0c44ca15_15 e
example : tests check_f27d0c44ca15_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第四十七条（节选）　市、县（区）人民政府应当加强旅游基础信息数据库、公共服务平台等智慧旅游基础设施建设，
加强工作
-/
def check_1f5b34e1be37_47 : Rule := ⟨"市、县（区）人民政府", .strengthen, "旅游基础信息数据库、公共服务平台等智慧旅游基础设施建设"⟩
theorem rule_1f5b34e1be37_47 (e : Evidence) :
    review check_1f5b34e1be37_47 e = .missing ↔ gap check_1f5b34e1be37_47 e :=
  gap_iff check_1f5b34e1be37_47 e
example : tests check_1f5b34e1be37_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第二十二条（节选）　市、县（区）人民政府及其有关部门应当加强网络信息技术运用，
加强工作
-/
def check_7040f54ed273_22 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "网络信息技术运用"⟩
theorem rule_7040f54ed273_22 (e : Evidence) :
    review check_7040f54ed273_22 e = .missing ↔ gap check_7040f54ed273_22 e :=
  gap_iff check_7040f54ed273_22 e
example : tests check_7040f54ed273_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第二十三条（节选）　市、县（区）人民政府应当加强对残疾人就业的统筹规划，
加强工作
-/
def check_7040f54ed273_23 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对残疾人就业的统筹规划"⟩
theorem rule_7040f54ed273_23 (e : Evidence) :
    review check_7040f54ed273_23 e = .missing ↔ gap check_7040f54ed273_23 e :=
  gap_iff check_7040f54ed273_23 e
example : tests check_7040f54ed273_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第四条（节选）　市、县（区）人民政府应当加强对海洋牧场发展的组织领导，
加强工作
-/
def check_a6b684cc7f61_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对海洋牧场发展的组织领导"⟩
theorem rule_a6b684cc7f61_4 (e : Evidence) :
    review check_a6b684cc7f61_4 e = .missing ↔ gap check_a6b684cc7f61_4 e :=
  gap_iff check_a6b684cc7f61_4 e
example : tests check_a6b684cc7f61_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第二十九条（节选）　滨海湿地保护机构应当组织开展滨海湿地生物监测，
组织开展活动
-/
def check_d34e704fd617_29 : Rule := ⟨"滨海湿地保护机构", .organizeConduct, "滨海湿地生物监测"⟩
theorem rule_d34e704fd617_29 (e : Evidence) :
    review check_d34e704fd617_29 e = .missing ↔ gap check_d34e704fd617_29 e :=
  gap_iff check_d34e704fd617_29 e
example : tests check_d34e704fd617_29 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第三十三条（节选）　滨海湿地管理责任单位应当加强对所管辖滨海湿地内的建设项目、生产经营项目及其他活动的管理和监督，
加强工作
-/
def check_d34e704fd617_33 : Rule := ⟨"滨海湿地管理责任单位", .strengthen, "对所管辖滨海湿地内的建设项目、生产经营项目及其他活动的管理和监督"⟩
theorem rule_d34e704fd617_33 (e : Evidence) :
    review check_d34e704fd617_33 e = .missing ↔ gap check_d34e704fd617_33 e :=
  gap_iff check_d34e704fd617_33 e
example : tests check_d34e704fd617_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第四条（节选）　市、县（区）人民政府应当加强对电梯安全管理工作的组织领导，
加强工作
-/
def check_27f5de6fba15_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对电梯安全管理工作的组织领导"⟩
theorem rule_27f5de6fba15_4 (e : Evidence) :
    review check_27f5de6fba15_4 e = .missing ↔ gap check_27f5de6fba15_4 e :=
  gap_iff check_27f5de6fba15_4 e
example : tests check_27f5de6fba15_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第四条（节选）　市、县（区）人民政府应当加强对知识产权保护和促进工作的领导，
加强工作
-/
def check_6a915530506b_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对知识产权保护和促进工作的领导"⟩
theorem rule_6a915530506b_4 (e : Evidence) :
    review check_6a915530506b_4 e = .missing ↔ gap check_6a915530506b_4 e :=
  gap_iff check_6a915530506b_4 e
example : tests check_6a915530506b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第二十三条（节选）　市、县（区）人民政府及其有关部门应当加强网络文学、网络视听、数字艺术、网络游戏、计算机软件等数字内容领域知识产权保护，
加强工作
-/
def check_6a915530506b_23 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "网络文学、网络视听、数字艺术、网络游戏、计算机软件等数字内容领域知识产权保护"⟩
theorem rule_6a915530506b_23 (e : Evidence) :
    review check_6a915530506b_23 e = .missing ↔ gap check_6a915530506b_23 e :=
  gap_iff check_6a915530506b_23 e
example : tests check_6a915530506b_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第三十一条（节选）　市、县（区）人民政府及其有关部门应当加强商标品牌建设，
加强工作
-/
def check_6a915530506b_31 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "商标品牌建设"⟩
theorem rule_6a915530506b_31 (e : Evidence) :
    review check_6a915530506b_31 e = .missing ↔ gap check_6a915530506b_31 e :=
  gap_iff check_6a915530506b_31 e
example : tests check_6a915530506b_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第十七条（节选）　花果山风景名胜区经营管理者应当加强对花果山前顶石刻群的保护管理，
加强工作
-/
def check_8d82ef973d90_17 : Rule := ⟨"花果山风景名胜区经营管理者", .strengthen, "对花果山前顶石刻群的保护管理"⟩
theorem rule_8d82ef973d90_17 (e : Evidence) :
    review check_8d82ef973d90_17 e = .missing ↔ gap check_8d82ef973d90_17 e :=
  gap_iff check_8d82ef973d90_17 e
example : tests check_8d82ef973d90_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第二十一条（节选）　市、县（区）人民政府应当加强石刻文化价值挖掘，
加强工作
-/
def check_8d82ef973d90_21 : Rule := ⟨"市、县（区）人民政府", .strengthen, "石刻文化价值挖掘"⟩
theorem rule_8d82ef973d90_21 (e : Evidence) :
    review check_8d82ef973d90_21 e = .missing ↔ gap check_8d82ef973d90_21 e :=
  gap_iff check_8d82ef973d90_21 e
example : tests check_8d82ef973d90_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第十条（节选）　市、县（区）人民政府应当加强应急备用饮用水源地建设，
加强工作
-/
def check_52b7c05a78a8_10 : Rule := ⟨"市、县（区）人民政府", .strengthen, "应急备用饮用水源地建设"⟩
theorem rule_52b7c05a78a8_10 (e : Evidence) :
    review check_52b7c05a78a8_10 e = .missing ↔ gap check_52b7c05a78a8_10 e :=
  gap_iff check_52b7c05a78a8_10 e
example : tests check_52b7c05a78a8_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第十一条（节选）　市、县（区）人民政府应当组织生态环境、水行政、规划、自然资源等主管部门按照法律、法规以及相关技术规范和标准，
组织活动
-/
def check_52b7c05a78a8_11 : Rule := ⟨"市、县（区）人民政府", .organize, "生态环境、水行政、规划、自然资源等主管部门按照法律、法规以及相关技术规范和标准"⟩
theorem rule_52b7c05a78a8_11 (e : Evidence) :
    review check_52b7c05a78a8_11 e = .missing ↔ gap check_52b7c05a78a8_11 e :=
  gap_iff check_52b7c05a78a8_11 e
example : tests check_52b7c05a78a8_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第二十八条（节选）　水行政、生态环境等主管部门应当加强应急备用水源地的生态保护与修复工程建设，
加强工作
-/
def check_52b7c05a78a8_28 : Rule := ⟨"水行政、生态环境等主管部门", .strengthen, "应急备用水源地的生态保护与修复工程建设"⟩
theorem rule_52b7c05a78a8_28 (e : Evidence) :
    review check_52b7c05a78a8_28 e = .missing ↔ gap check_52b7c05a78a8_28 e :=
  gap_iff check_52b7c05a78a8_28 e
example : tests check_52b7c05a78a8_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第三十五条（节选）　市、县（区）人民政府应当组织开展集中式饮用水水源所在区域的生态建设，
组织开展活动
-/
def check_52b7c05a78a8_35 : Rule := ⟨"市、县（区）人民政府", .organizeConduct, "集中式饮用水水源所在区域的生态建设"⟩
theorem rule_52b7c05a78a8_35 (e : Evidence) :
    review check_52b7c05a78a8_35 e = .missing ↔ gap check_52b7c05a78a8_35 e :=
  gap_iff check_52b7c05a78a8_35 e
example : tests check_52b7c05a78a8_35 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第三十八条（节选）　生态环境主管部门应当加强跨行政区域断面水质监测，
加强工作
-/
def check_52b7c05a78a8_38 : Rule := ⟨"生态环境主管部门", .strengthen, "跨行政区域断面水质监测"⟩
theorem rule_52b7c05a78a8_38 (e : Evidence) :
    review check_52b7c05a78a8_38 e = .missing ↔ gap check_52b7c05a78a8_38 e :=
  gap_iff check_52b7c05a78a8_38 e
example : tests check_52b7c05a78a8_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
