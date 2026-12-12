import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第五十三条（节选）　省人民政府、广州市人民政府应当加强对南沙重点产业、重点项目用地需求的保障，
加强工作
-/
def check_c761efce7b55_53 : Rule := ⟨"省人民政府、广州市人民政府", .strengthen, "对南沙重点产业、重点项目用地需求的保障"⟩
theorem rule_c761efce7b55_53 (e : Evidence) :
    review check_c761efce7b55_53 e = .missing ↔ gap check_c761efce7b55_53 e :=
  gap_iff check_c761efce7b55_53 e
example : tests check_c761efce7b55_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第三十九条（节选）　专利行政部门应当加强专利信息化建设，
加强工作
-/
def check_507b1c70ffe5_39 : Rule := ⟨"专利行政部门", .strengthen, "专利信息化建设"⟩
theorem rule_507b1c70ffe5_39 (e : Evidence) :
    review check_507b1c70ffe5_39 e = .missing ↔ gap check_507b1c70ffe5_39 e :=
  gap_iff check_507b1c70ffe5_39 e
example : tests check_507b1c70ffe5_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第八条（节选）　产业承接地地级以上市、县级人民政府应当加强规划统筹，
加强工作
-/
def check_267877168b3a_8 : Rule := ⟨"产业承接地地级以上市、县级人民政府", .strengthen, "规划统筹"⟩
theorem rule_267877168b3a_8 (e : Evidence) :
    review check_267877168b3a_8 e = .missing ↔ gap check_267877168b3a_8 e :=
  gap_iff check_267877168b3a_8 e
example : tests check_267877168b3a_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第十一条（节选）　产业承接地地级以上市、县级人民政府及有关部门应当加强产业承接载体内的交通、通信、供气、供电、供水、排水、环保、防灾减灾等基础设施建设，
加强工作
-/
def check_267877168b3a_11 : Rule := ⟨"产业承接地地级以上市、县级人民政府及有关部门", .strengthen, "产业承接载体内的交通、通信、供气、供电、供水、排水、环保、防灾减灾等基础设施建设"⟩
theorem rule_267877168b3a_11 (e : Evidence) :
    review check_267877168b3a_11 e = .missing ↔ gap check_267877168b3a_11 e :=
  gap_iff check_267877168b3a_11 e
example : tests check_267877168b3a_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第三十九条（节选）　省、地级以上市人民政府应当加强海洋产业、海洋生态保护与综合治理、海洋文化等领域的对外交流合作，
加强工作
-/
def check_16d08a6506ba_39 : Rule := ⟨"省、地级以上市人民政府", .strengthen, "海洋产业、海洋生态保护与综合治理、海洋文化等领域的对外交流合作"⟩
theorem rule_16d08a6506ba_39 (e : Evidence) :
    review check_16d08a6506ba_39 e = .missing ↔ gap check_16d08a6506ba_39 e :=
  gap_iff check_16d08a6506ba_39 e
example : tests check_16d08a6506ba_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2126b84617ef
原文节选
第十五条（节选）　县级以上人民政府应当加强革命老区公共文化体育设施的建设和维护，
加强工作
-/
def check_559d4d0ca74f_15 : Rule := ⟨"县级以上人民政府", .strengthen, "革命老区公共文化体育设施的建设和维护"⟩
theorem rule_559d4d0ca74f_15 (e : Evidence) :
    review check_559d4d0ca74f_15 e = .missing ↔ gap check_559d4d0ca74f_15 e :=
  gap_iff check_559d4d0ca74f_15 e
example : tests check_559d4d0ca74f_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第三十七条（节选）　县级以上人民政府及其有关部门应当加强体育社会组织承接政府购买服务的能力建设，
加强工作
-/
def check_38b348623363_37 : Rule := ⟨"县级以上人民政府及其有关部门", .strengthen, "体育社会组织承接政府购买服务的能力建设"⟩
theorem rule_38b348623363_37 (e : Evidence) :
    review check_38b348623363_37 e = .missing ↔ gap check_38b348623363_37 e :=
  gap_iff check_38b348623363_37 e
example : tests check_38b348623363_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第四条（节选）　县级以上人民政府应当加强对全民阅读促进工作的组织领导，
加强工作
-/
def check_ef7378746420_4 : Rule := ⟨"县级以上人民政府", .strengthen, "对全民阅读促进工作的组织领导"⟩
theorem rule_ef7378746420_4 (e : Evidence) :
    review check_ef7378746420_4 e = .missing ↔ gap check_ef7378746420_4 e :=
  gap_iff check_ef7378746420_4 e
example : tests check_ef7378746420_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第二十条（节选）　中小学校应当加强书香校园文化建设，
加强工作
-/
def check_ef7378746420_20 : Rule := ⟨"中小学校", .strengthen, "书香校园文化建设"⟩
theorem rule_ef7378746420_20 (e : Evidence) :
    review check_ef7378746420_20 e = .missing ↔ gap check_ef7378746420_20 e :=
  gap_iff check_ef7378746420_20 e
example : tests check_ef7378746420_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第四十条（节选）　收费公路经营管理者应当加强对收费站工作人员的业务培训和职业道德教育，
加强工作
-/
def check_98c9515980b5_40 : Rule := ⟨"收费公路经营管理者", .strengthen, "对收费站工作人员的业务培训和职业道德教育"⟩
theorem rule_98c9515980b5_40 (e : Evidence) :
    review check_98c9515980b5_40 e = .missing ↔ gap check_98c9515980b5_40 e :=
  gap_iff check_98c9515980b5_40 e
example : tests check_98c9515980b5_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第四十条（节选）　县级人民政府交通运输主管部门、公安机关交通管理部门应当加强对运输车辆的监督检查，
加强工作
-/
def check_03304b9e1c24_40 : Rule := ⟨"县级人民政府交通运输主管部门、公安机关交通管理部门", .strengthen, "对运输车辆的监督检查"⟩
theorem rule_03304b9e1c24_40 (e : Evidence) :
    review check_03304b9e1c24_40 e = .missing ↔ gap check_03304b9e1c24_40 e :=
  gap_iff check_03304b9e1c24_40 e
example : tests check_03304b9e1c24_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第五十五条（节选）　司法鉴定协会应当加强对司法鉴定机构、司法鉴定人执业活动的行业监督，
加强工作
-/
def check_30a0141263f9_55 : Rule := ⟨"司法鉴定协会", .strengthen, "对司法鉴定机构、司法鉴定人执业活动的行业监督"⟩
theorem rule_30a0141263f9_55 (e : Evidence) :
    review check_30a0141263f9_55 e = .missing ↔ gap check_30a0141263f9_55 e :=
  gap_iff check_30a0141263f9_55 e
example : tests check_30a0141263f9_55 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第二十一条（节选）　地级以上市及县级人民政府环境卫生主管部门和生态环境主管部门应当加强监督管理。
加强工作
-/
def check_1a1749b365d1_21 : Rule := ⟨"地级以上市及县级人民政府环境卫生主管部门和生态环境主管部门", .strengthen, "监督管理"⟩
theorem rule_1a1749b365d1_21 (e : Evidence) :
    review check_1a1749b365d1_21 e = .missing ↔ gap check_1a1749b365d1_21 e :=
  gap_iff check_1a1749b365d1_21 e
example : tests check_1a1749b365d1_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第二十三条（节选）　各级人民政府应当加强对耕地质量的保护和提升，
加强工作
-/
def check_1495b88b4382_23 : Rule := ⟨"各级人民政府", .strengthen, "对耕地质量的保护和提升"⟩
theorem rule_1495b88b4382_23 (e : Evidence) :
    review check_1495b88b4382_23 e = .missing ↔ gap check_1495b88b4382_23 e :=
  gap_iff check_1495b88b4382_23 e
example : tests check_1495b88b4382_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第三十九条（节选）　县级以上人民政府自然资源主管部门应当加强土地市场动态监测与监管，
加强工作
-/
def check_1495b88b4382_39 : Rule := ⟨"县级以上人民政府自然资源主管部门", .strengthen, "土地市场动态监测与监管"⟩
theorem rule_1495b88b4382_39 (e : Evidence) :
    review check_1495b88b4382_39 e = .missing ↔ gap check_1495b88b4382_39 e :=
  gap_iff check_1495b88b4382_39 e
example : tests check_1495b88b4382_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第三十三条（节选）　省人民政府生态环境主管部门及其委托的地级以上市人民政府生态环境主管部门应当加强对销售机动车大气污染物排放状况、污染控制技术等环境保护信息公开情况的监督检查。
加强工作
-/
def check_2365ca7868c5_33 : Rule := ⟨"省人民政府生态环境主管部门及其委托的地级以上市人民政府生态环境主管部门", .strengthen, "对销售机动车大气污染物排放状况、污染控制技术等环境保护信息公开情况的监督检查"⟩
theorem rule_2365ca7868c5_33 (e : Evidence) :
    review check_2365ca7868c5_33 e = .missing ↔ gap check_2365ca7868c5_33 e :=
  gap_iff check_2365ca7868c5_33 e
example : tests check_2365ca7868c5_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第八条（节选）　各级人民政府及有关部门、群团组织应当组织宣传男女平等基本国策和保障妇女权益的法律、法规、政策，
组织活动
-/
def check_085a7ebd5578_8 : Rule := ⟨"各级人民政府及有关部门、群团组织", .organize, "宣传男女平等基本国策和保障妇女权益的法律、法规、政策"⟩
theorem rule_085a7ebd5578_8 (e : Evidence) :
    review check_085a7ebd5578_8 e = .missing ↔ gap check_085a7ebd5578_8 e :=
  gap_iff check_085a7ebd5578_8 e
example : tests check_085a7ebd5578_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第四十三条（节选）　县级以上人民政府应当加强技能人才队伍建设，
加强工作
-/
def check_2445601d2c54_43 : Rule := ⟨"县级以上人民政府", .strengthen, "技能人才队伍建设"⟩
theorem rule_2445601d2c54_43 (e : Evidence) :
    review check_2445601d2c54_43 e = .missing ↔ gap check_2445601d2c54_43 e :=
  gap_iff check_2445601d2c54_43 e
example : tests check_2445601d2c54_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第三十七条（节选）　镇（乡）人民政府应当加强民主评议工作的组织、指导和监督。
加强工作
-/
def check_232e4e643036_37 : Rule := ⟨"镇（乡）人民政府", .strengthen, "民主评议工作的组织、指导和监督"⟩
theorem rule_232e4e643036_37 (e : Evidence) :
    review check_232e4e643036_37 e = .missing ↔ gap check_232e4e643036_37 e :=
  gap_iff check_232e4e643036_37 e
example : tests check_232e4e643036_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第三十五条（节选）　计量行政主管部门应当加强对房地产面积测量用计量器具的监督管理。
加强工作
-/
def check_ee598fe0c04e_35 : Rule := ⟨"计量行政主管部门", .strengthen, "对房地产面积测量用计量器具的监督管理"⟩
theorem rule_ee598fe0c04e_35 (e : Evidence) :
    review check_ee598fe0c04e_35 e = .missing ↔ gap check_ee598fe0c04e_35 e :=
  gap_iff check_ee598fe0c04e_35 e
example : tests check_ee598fe0c04e_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第十五条（节选）　县级以上人民政府应当加强对制作工艺美术品所特需的珍稀矿产资源和其他天然原材料的保护和管理，
加强工作
-/
def check_b2616f76cfd7_15 : Rule := ⟨"县级以上人民政府", .strengthen, "对制作工艺美术品所特需的珍稀矿产资源和其他天然原材料的保护和管理"⟩
theorem rule_b2616f76cfd7_15 (e : Evidence) :
    review check_b2616f76cfd7_15 e = .missing ↔ gap check_b2616f76cfd7_15 e :=
  gap_iff check_b2616f76cfd7_15 e
example : tests check_b2616f76cfd7_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第二十条（节选）　县级以上人民政府建设、交通、水利等行政主管部门应当加强对建设工程勘察、设计质量的法律法规、强制性标准以及其他标准与规范执行情况的监督检查；
加强工作
-/
def check_7dc95508f848_20 : Rule := ⟨"县级以上人民政府建设、交通、水利等行政主管部门", .strengthen, "对建设工程勘察、设计质量的法律法规、强制性标准以及其他标准与规范执行情况的监督检查"⟩
theorem rule_7dc95508f848_20 (e : Evidence) :
    review check_7dc95508f848_20 e = .missing ↔ gap check_7dc95508f848_20 e :=
  gap_iff check_7dc95508f848_20 e
example : tests check_7dc95508f848_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第二十七条（节选）　国家机关、人民团体、企业事业单位、社会组织应当开展文明单位创建活动，
开展活动
-/
def check_74e9b18dd9da_27 : Rule := ⟨"国家机关、人民团体、企业事业单位、社会组织", .conduct, "文明单位创建活动"⟩
theorem rule_74e9b18dd9da_27 (e : Evidence) :
    review check_74e9b18dd9da_27 e = .missing ↔ gap check_74e9b18dd9da_27 e :=
  gap_iff check_74e9b18dd9da_27 e
example : tests check_74e9b18dd9da_27 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第四十条（节选）　公安、交通等行政部门应当加强学校周边的道路交通安全管理，
加强工作
-/
def check_a2efe1393b67_40 : Rule := ⟨"公安、交通等行政部门", .strengthen, "学校周边的道路交通安全管理"⟩
theorem rule_a2efe1393b67_40 (e : Evidence) :
    review check_a2efe1393b67_40 e = .missing ↔ gap check_a2efe1393b67_40 e :=
  gap_iff check_a2efe1393b67_40 e
example : tests check_a2efe1393b67_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第七条（节选）　县级以上人民政府应当加强林权争议调解组织建设，
加强工作
-/
def check_49b213a3db02_7 : Rule := ⟨"县级以上人民政府", .strengthen, "林权争议调解组织建设"⟩
theorem rule_49b213a3db02_7 (e : Evidence) :
    review check_49b213a3db02_7 e = .missing ↔ gap check_49b213a3db02_7 e :=
  gap_iff check_49b213a3db02_7 e
example : tests check_49b213a3db02_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省民用核设施核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191550f4b5a0a92
原文节选
第十三条（节选）　省、地级以上市人民政府核应急管理部门应当加强核事故应急能力建设，
加强工作
-/
def check_c7da45bb7b2d_13 : Rule := ⟨"省、地级以上市人民政府核应急管理部门", .strengthen, "核事故应急能力建设"⟩
theorem rule_c7da45bb7b2d_13 (e : Evidence) :
    review check_c7da45bb7b2d_13 e = .missing ↔ gap check_c7da45bb7b2d_13 e :=
  gap_iff check_c7da45bb7b2d_13 e
example : tests check_c7da45bb7b2d_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第四条（节选）　省人民政府及其有关部门应当加强对合作区的支持和指导，
加强工作
-/
def check_4b047e1ff6a9_4 : Rule := ⟨"省人民政府及其有关部门", .strengthen, "对合作区的支持和指导"⟩
theorem rule_4b047e1ff6a9_4 (e : Evidence) :
    review check_4b047e1ff6a9_4 e = .missing ↔ gap check_4b047e1ff6a9_4 e :=
  gap_iff check_4b047e1ff6a9_4 e
example : tests check_4b047e1ff6a9_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第十三条（节选）　县级渔政监督管理机构应当加强渔港水域管理，
加强工作
-/
def check_1f04223f90c3_13 : Rule := ⟨"县级渔政监督管理机构", .strengthen, "渔港水域管理"⟩
theorem rule_1f04223f90c3_13 (e : Evidence) :
    review check_1f04223f90c3_13 e = .missing ↔ gap check_1f04223f90c3_13 e :=
  gap_iff check_1f04223f90c3_13 e
example : tests check_1f04223f90c3_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文节选
第四条（节选）　县级以上人民政府应当加强对燃气工作的领导，
加强工作
-/
def check_73217265eb57_4 : Rule := ⟨"县级以上人民政府", .strengthen, "对燃气工作的领导"⟩
theorem rule_73217265eb57_4 (e : Evidence) :
    review check_73217265eb57_4 e = .missing ↔ gap check_73217265eb57_4 e :=
  gap_iff check_73217265eb57_4 e
example : tests check_73217265eb57_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第三十六条（节选）　县级以上人民政府及有关部门应当加强对企业经营的跨部门综合监管，
加强工作
-/
def check_ddb64f830ec8_36 : Rule := ⟨"县级以上人民政府及有关部门", .strengthen, "对企业经营的跨部门综合监管"⟩
theorem rule_ddb64f830ec8_36 (e : Evidence) :
    review check_ddb64f830ec8_36 e = .missing ↔ gap check_ddb64f830ec8_36 e :=
  gap_iff check_ddb64f830ec8_36 e
example : tests check_ddb64f830ec8_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第二十三条（节选）　统筹地区人民政府应当加强组织协调，
加强工作
-/
def check_1f31acfacfe0_23 : Rule := ⟨"统筹地区人民政府", .strengthen, "组织协调"⟩
theorem rule_1f31acfacfe0_23 (e : Evidence) :
    review check_1f31acfacfe0_23 e = .missing ↔ gap check_1f31acfacfe0_23 e :=
  gap_iff check_1f31acfacfe0_23 e
example : tests check_1f31acfacfe0_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第二十三条（节选）　学前教育机构应当开展幼儿科学启蒙教育。
开展活动
-/
def check_f0bfc5e30677_23 : Rule := ⟨"学前教育机构", .conduct, "幼儿科学启蒙教育"⟩
theorem rule_f0bfc5e30677_23 (e : Evidence) :
    review check_f0bfc5e30677_23 e = .missing ↔ gap check_f0bfc5e30677_23 e :=
  gap_iff check_f0bfc5e30677_23 e
example : tests check_f0bfc5e30677_23 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第三十三条（节选）　省人民政府科学技术主管部门、省科学技术协会应当加强科普信息公共平台建设，
加强工作
-/
def check_f0bfc5e30677_33 : Rule := ⟨"省人民政府科学技术主管部门、省科学技术协会", .strengthen, "科普信息公共平台建设"⟩
theorem rule_f0bfc5e30677_33 (e : Evidence) :
    review check_f0bfc5e30677_33 e = .missing ↔ gap check_f0bfc5e30677_33 e :=
  gap_iff check_f0bfc5e30677_33 e
example : tests check_f0bfc5e30677_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第八十四条（节选）　省人民政府科技、统计等有关部门和机构应当加强创新调查、科技统计等信息共享，
加强工作
-/
def check_85cd4dd0c58e_84 : Rule := ⟨"省人民政府科技、统计等有关部门和机构", .strengthen, "创新调查、科技统计等信息共享"⟩
theorem rule_85cd4dd0c58e_84 (e : Evidence) :
    review check_85cd4dd0c58e_84 e = .missing ↔ gap check_85cd4dd0c58e_84 e :=
  gap_iff check_85cd4dd0c58e_84 e
example : tests check_85cd4dd0c58e_84 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第八十八条（节选）　省人民政府应当组织科技、发展改革、财政、教育、审计等部门和机关建立健全科技成果转化的尽职免责工作机制。
组织活动
-/
def check_85cd4dd0c58e_88 : Rule := ⟨"省人民政府", .organize, "科技、发展改革、财政、教育、审计等部门和机关建立健全科技成果转化的尽职免责工作机制"⟩
theorem rule_85cd4dd0c58e_88 (e : Evidence) :
    review check_85cd4dd0c58e_88 e = .missing ↔ gap check_85cd4dd0c58e_88 e :=
  gap_iff check_85cd4dd0c58e_88 e
example : tests check_85cd4dd0c58e_88 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文节选
第十三条（节选）　政府统计机构应当加强对采取政府购买服务方式委托开展的统计活动的监督管理。
加强工作
-/
def check_61ad0282761c_13 : Rule := ⟨"政府统计机构", .strengthen, "对采取政府购买服务方式委托开展的统计活动的监督管理"⟩
theorem rule_61ad0282761c_13 (e : Evidence) :
    review check_61ad0282761c_13 e = .missing ↔ gap check_61ad0282761c_13 e :=
  gap_iff check_61ad0282761c_13 e
example : tests check_61ad0282761c_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文节选
第四条（节选）　省人民政府和荔枝产区市、县人民政府应当加强对荔枝产业发展工作的领导，
加强工作
-/
def check_d7155a6f3d66_4 : Rule := ⟨"省人民政府和荔枝产区市、县人民政府", .strengthen, "对荔枝产业发展工作的领导"⟩
theorem rule_d7155a6f3d66_4 (e : Evidence) :
    review check_d7155a6f3d66_4 e = .missing ↔ gap check_d7155a6f3d66_4 e :=
  gap_iff check_d7155a6f3d66_4 e
example : tests check_d7155a6f3d66_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文节选
第十五条（节选）　荔枝产区县级以上人民政府林业、农业行政主管部门应当加强对古荔枝植株的保护管理，
加强工作
-/
def check_d7155a6f3d66_15 : Rule := ⟨"荔枝产区县级以上人民政府林业、农业行政主管部门", .strengthen, "对古荔枝植株的保护管理"⟩
theorem rule_d7155a6f3d66_15 (e : Evidence) :
    review check_d7155a6f3d66_15 e = .missing ↔ gap check_d7155a6f3d66_15 e :=
  gap_iff check_d7155a6f3d66_15 e
example : tests check_d7155a6f3d66_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第三十三条（节选）　食品、餐饮、烹饪等行业协会应当加强行业自律，
加强工作
-/
def check_325032f06bc0_33 : Rule := ⟨"食品、餐饮、烹饪等行业协会", .strengthen, "行业自律"⟩
theorem rule_325032f06bc0_33 (e : Evidence) :
    review check_325032f06bc0_33 e = .missing ↔ gap check_325032f06bc0_33 e :=
  gap_iff check_325032f06bc0_33 e
example : tests check_325032f06bc0_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第三十八条（节选）　无线电管理机构应当加强铁路运营指挥调度无线电频率的协调和安全保障工作，
加强工作
-/
def check_e0da50bc38ba_38 : Rule := ⟨"无线电管理机构", .strengthen, "铁路运营指挥调度无线电频率的协调和安全保障工作"⟩
theorem rule_e0da50bc38ba_38 (e : Evidence) :
    review check_e0da50bc38ba_38 e = .missing ↔ gap check_e0da50bc38ba_38 e :=
  gap_iff check_e0da50bc38ba_38 e
example : tests check_e0da50bc38ba_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第十八条（节选）　县级以上人民政府应当组织开展地震活动断层调查，
组织开展活动
-/
def check_eb38f7e91d65_18 : Rule := ⟨"县级以上人民政府", .organizeConduct, "地震活动断层调查"⟩
theorem rule_eb38f7e91d65_18 (e : Evidence) :
    review check_eb38f7e91d65_18 e = .missing ↔ gap check_eb38f7e91d65_18 e :=
  gap_iff check_eb38f7e91d65_18 e
example : tests check_eb38f7e91d65_18 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第五十五条（节选）　食品安全监督管理部门及其他有关部门、公安机关和检察机关应当加强食品犯罪案件的移送和办理工作，
加强工作
-/
def check_963e732d8d37_55 : Rule := ⟨"食品安全监督管理部门及其他有关部门、公安机关和检察机关", .strengthen, "食品犯罪案件的移送和办理工作"⟩
theorem rule_963e732d8d37_55 (e : Evidence) :
    review check_963e732d8d37_55 e = .missing ↔ gap check_963e732d8d37_55 e :=
  gap_iff check_963e732d8d37_55 e
example : tests check_963e732d8d37_55 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
