import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第十八条（节选）　在炳灵寺石窟重点保护区内从事经营活动的单位和个人，应当遵守法律、法规相关规定，
规定要求核对
-/
def check_7e3216d586dd_18 : Rule := ⟨.provisions, "在炳灵寺石窟重点保护区内从事经营活动的单位和个人，", "遵守", "法律、法规相关规定", []⟩
theorem rule_7e3216d586dd_18 (e : Evidence) :
    review check_7e3216d586dd_18 e = .unmet ↔ gap check_7e3216d586dd_18 e :=
  gap_iff check_7e3216d586dd_18 e
example : tests check_7e3216d586dd_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第十条（节选）　专业技术人员每年参加继续教育的累计时间应当符合国家有关规定。
规定要求核对
-/
def check_01d800fe30f9_10 : Rule := ⟨.provisions, "专业技术人员每年参加继续教育的累计时间", "符合", "国家有关规定", []⟩
theorem rule_01d800fe30f9_10 (e : Evidence) :
    review check_01d800fe30f9_10 e = .unmet ↔ gap check_01d800fe30f9_10 e :=
  gap_iff check_01d800fe30f9_10 e
example : tests check_01d800fe30f9_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第二十条（节选）　学校的建设工程应当符合安全标准，
标准规范核对
-/
def check_a5c6ea98f137_20 : Rule := ⟨.technical, "学校的建设工程", "符合", "安全标准", []⟩
theorem rule_a5c6ea98f137_20 (e : Evidence) :
    review check_a5c6ea98f137_20 e = .unmet ↔ gap check_a5c6ea98f137_20 e :=
  gap_iff check_a5c6ea98f137_20 e
example : tests check_a5c6ea98f137_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第二十一条（节选）　学校教师、校长的配备，教学班级的设置、师生比例等应当符合办学标准。
标准规范核对
-/
def check_94d3dd12bdde_21 : Rule := ⟨.technical, "学校教师、校长的配备，教学班级的设置、师生比例等", "符合", "办学标准", []⟩
theorem rule_94d3dd12bdde_21 (e : Evidence) :
    review check_94d3dd12bdde_21 e = .unmet ↔ gap check_94d3dd12bdde_21 e :=
  gap_iff check_94d3dd12bdde_21 e
example : tests check_94d3dd12bdde_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第七条（节选）　经营者定价，应当遵循公平、合法和诚实信用的原则，
并列原则核对
-/
def check_1773282985a8_7 : Rule := ⟨.principles, "经营者定价，", "遵循", "公平", ["合法和诚实信用"]⟩
theorem rule_1773282985a8_7 (e : Evidence) :
    review check_1773282985a8_7 e = .unmet ↔ gap check_1773282985a8_7 e :=
  gap_iff check_1773282985a8_7 e
example : tests check_1773282985a8_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第十八条（节选）　会计核算软件及其生成的会计凭证、会计账簿、财务会计报告和其他会计资料，应当符合国家统一的会计制度的有关规定。
规定要求核对
-/
def check_e3ba323f7c05_18 : Rule := ⟨.provisions, "会计核算软件及其生成的会计凭证、会计账簿、财务会计报告和其他会计资料，", "符合", "国家统一的会计制度的有关规定", []⟩
theorem rule_e3ba323f7c05_18 (e : Evidence) :
    review check_e3ba323f7c05_18 e = .unmet ↔ gap check_e3ba323f7c05_18 e :=
  gap_iff check_e3ba323f7c05_18 e
example : tests check_e3ba323f7c05_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第三条（节选）　电力供应与使用应当坚持安全可靠、高效有序、保障民生、服务便利、节能环保的原则。
并列原则核对
-/
def check_ceb74e470c72_3 : Rule := ⟨.principles, "电力供应与使用", "坚持", "安全可靠", ["高效有序", "保障民生", "服务便利", "节能环保"]⟩
theorem rule_ceb74e470c72_3 (e : Evidence) :
    review check_ceb74e470c72_3 e = .unmet ↔ gap check_ceb74e470c72_3 e :=
  gap_iff check_ceb74e470c72_3 e
example : tests check_ceb74e470c72_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第十二条（节选）　充换电设施建设和运营应当符合国家及行业相关技术标准、设计规范和管理要求。
规定要求核对
-/
def check_ceb74e470c72_12 : Rule := ⟨.provisions, "充换电设施建设和运营", "符合", "国家及行业相关技术标准、设计规范和管理要求", []⟩
theorem rule_ceb74e470c72_12 (e : Evidence) :
    review check_ceb74e470c72_12 e = .unmet ↔ gap check_ceb74e470c72_12 e :=
  gap_iff check_ceb74e470c72_12 e
example : tests check_ceb74e470c72_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第十九条（节选）　分布式电源接入配电网应当满足国家和行业相关技术规程规范，
规定要求核对
-/
def check_ceb74e470c72_19 : Rule := ⟨.provisions, "分布式电源接入配电网", "满足", "国家和行业相关技术规程规范", []⟩
theorem rule_ceb74e470c72_19 (e : Evidence) :
    review check_ceb74e470c72_19 e = .unmet ↔ gap check_ceb74e470c72_19 e :=
  gap_iff check_ceb74e470c72_19 e
example : tests check_ceb74e470c72_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第八条（节选）　中小企业发展专项资金向小型微型企业倾斜，并实行预算绩效管理，应当遵循公开透明、使用规范的原则。
并列原则核对
-/
def check_8feb23118829_8 : Rule := ⟨.principles, "中小企业发展专项资金向小型微型企业倾斜，并实行预算绩效管理，", "遵循", "公开透明", ["使用规范"]⟩
theorem rule_8feb23118829_8 (e : Evidence) :
    review check_8feb23118829_8 e = .unmet ↔ gap check_8feb23118829_8 e :=
  gap_iff check_8feb23118829_8 e
example : tests check_8feb23118829_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第二十二条（节选）　公民参加全民健身活动，应当遵守公共秩序和健身活动场所的规章制度，
规定要求核对
-/
def check_646e60b1800d_22 : Rule := ⟨.provisions, "公民参加全民健身活动，", "遵守", "公共秩序和健身活动场所的规章制度", []⟩
theorem rule_646e60b1800d_22 (e : Evidence) :
    review check_646e60b1800d_22 e = .unmet ↔ gap check_646e60b1800d_22 e :=
  gap_iff check_646e60b1800d_22 e
example : tests check_646e60b1800d_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第二十七条（节选）　设计、建设、安装公共体育设施，应当符合国家有关质量和安全标准，
标准规范核对
-/
def check_646e60b1800d_27 : Rule := ⟨.technical, "设计、建设、安装公共体育设施，", "符合", "国家有关质量和安全标准", []⟩
theorem rule_646e60b1800d_27 (e : Evidence) :
    review check_646e60b1800d_27 e = .unmet ↔ gap check_646e60b1800d_27 e :=
  gap_iff check_646e60b1800d_27 e
example : tests check_646e60b1800d_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第十五条（节选）　公共图书馆的设计和建设，应当符合实用、安全、科学、美观、环保、节约的要求和国家规定的标准，
标准规范核对
-/
def check_096982c4a34c_15 : Rule := ⟨.technical, "公共图书馆的设计和建设，", "符合", "实用、安全、科学、美观、环保、节约的要求和国家规定的标准", []⟩
theorem rule_096982c4a34c_15 (e : Evidence) :
    review check_096982c4a34c_15 e = .unmet ↔ gap check_096982c4a34c_15 e :=
  gap_iff check_096982c4a34c_15 e
example : tests check_096982c4a34c_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第十三条（节选）　公共文化设施的设计和建设，应当符合实用、安全、科学、美观、环保、节约的要求和国家规定的标准，
标准规范核对
-/
def check_099eb5788a1e_13 : Rule := ⟨.technical, "公共文化设施的设计和建设，", "符合", "实用、安全、科学、美观、环保、节约的要求和国家规定的标准", []⟩
theorem rule_099eb5788a1e_13 (e : Evidence) :
    review check_099eb5788a1e_13 e = .unmet ↔ gap check_099eb5788a1e_13 e :=
  gap_iff check_099eb5788a1e_13 e
example : tests check_099eb5788a1e_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第三条（节选）　警务辅助人员管理应当遵循依法规范、责权明晰、严格监督、合理保障和谁使用、谁管理、谁负责的原则。
并列原则核对
-/
def check_0038ef84349d_3 : Rule := ⟨.principles, "警务辅助人员管理", "遵循", "依法规范", ["责权明晰", "严格监督", "合理保障和谁使用", "谁管理", "谁负责"]⟩
theorem rule_0038ef84349d_3 (e : Evidence) :
    review check_0038ef84349d_3 e = .unmet ↔ gap check_0038ef84349d_3 e :=
  gap_iff check_0038ef84349d_3 e
example : tests check_0038ef84349d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第九条（节选）　新建、改建、扩建公路项目应当符合公路规划。
规划方案核对
-/
def check_85b302223cfa_9 : Rule := ⟨.planning, "新建、改建、扩建公路项目", "符合", "公路规划", []⟩
theorem rule_85b302223cfa_9 (e : Evidence) :
    review check_85b302223cfa_9 e = .unmet ↔ gap check_85b302223cfa_9 e :=
  gap_iff check_85b302223cfa_9 e
example : tests check_85b302223cfa_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第十一条（节选）　公路建设用地规划应当符合国土空间规划，
规划方案核对
-/
def check_85b302223cfa_11 : Rule := ⟨.planning, "公路建设用地规划", "符合", "国土空间规划", []⟩
theorem rule_85b302223cfa_11 (e : Evidence) :
    review check_85b302223cfa_11 e = .unmet ↔ gap check_85b302223cfa_11 e :=
  gap_iff check_85b302223cfa_11 e
example : tests check_85b302223cfa_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第十八条（节选）　新建、改建、扩建国道和省道应当符合国家规定的技术标准；
标准规范核对
-/
def check_85b302223cfa_18 : Rule := ⟨.technical, "新建、改建、扩建国道和省道", "符合", "国家规定的技术标准", []⟩
theorem rule_85b302223cfa_18 (e : Evidence) :
    review check_85b302223cfa_18 e = .unmet ↔ gap check_85b302223cfa_18 e :=
  gap_iff check_85b302223cfa_18 e
example : tests check_85b302223cfa_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第二十四条（节选）　养老机构设立应当符合国家有关规定，
规定要求核对
-/
def check_cc23b9ca1c1b_24 : Rule := ⟨.provisions, "养老机构设立", "符合", "国家有关规定", []⟩
theorem rule_cc23b9ca1c1b_24 (e : Evidence) :
    review check_cc23b9ca1c1b_24 e = .unmet ↔ gap check_cc23b9ca1c1b_24 e :=
  gap_iff check_cc23b9ca1c1b_24 e
example : tests check_cc23b9ca1c1b_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第二十二条（节选）　农村饮用水供水水质应当符合国家生活饮用水卫生标准。
标准规范核对
-/
def check_8a8a1fd97796_22 : Rule := ⟨.technical, "农村饮用水供水水质", "符合", "国家生活饮用水卫生标准", []⟩
theorem rule_8a8a1fd97796_22 (e : Evidence) :
    review check_8a8a1fd97796_22 e = .unmet ↔ gap check_8a8a1fd97796_22 e :=
  gap_iff check_8a8a1fd97796_22 e
example : tests check_8a8a1fd97796_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第三条（节选）　单用途预付消费卡经营活动的监督管理应当遵循规范发展、部门协同、行业监管、社会共治、预防风险的原则。
并列原则核对
-/
def check_15dd48d27e6a_3 : Rule := ⟨.principles, "单用途预付消费卡经营活动的监督管理", "遵循", "规范发展", ["部门协同", "行业监管", "社会共治", "预防风险"]⟩
theorem rule_15dd48d27e6a_3 (e : Evidence) :
    review check_15dd48d27e6a_3 e = .unmet ↔ gap check_15dd48d27e6a_3 e :=
  gap_iff check_15dd48d27e6a_3 e
example : tests check_15dd48d27e6a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第十七条（节选）　经营者使用格式合同的，其内容应当符合相关法律、法规的规定。
规定要求核对
-/
def check_15dd48d27e6a_17 : Rule := ⟨.provisions, "经营者使用格式合同的，其内容", "符合", "相关法律、法规的规定", []⟩
theorem rule_15dd48d27e6a_17 (e : Evidence) :
    review check_15dd48d27e6a_17 e = .unmet ↔ gap check_15dd48d27e6a_17 e :=
  gap_iff check_15dd48d27e6a_17 e
example : tests check_15dd48d27e6a_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9151539c1
原文节选
第十四条（节选）　汉语拼音和标点符号的使用应当符合国家颁布的规范和标准。
标准规范核对
-/
def check_539e7d7ce588_14 : Rule := ⟨.technical, "汉语拼音和标点符号的使用", "符合", "国家颁布的规范和标准", []⟩
theorem rule_539e7d7ce588_14 (e : Evidence) :
    review check_539e7d7ce588_14 e = .unmet ↔ gap check_539e7d7ce588_14 e :=
  gap_iff check_539e7d7ce588_14 e
example : tests check_539e7d7ce588_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第十二条（节选）　区域性地震安全性评价应当符合国家有关技术标准，
标准规范核对
-/
def check_d934c067feff_12 : Rule := ⟨.technical, "区域性地震安全性评价", "符合", "国家有关技术标准", []⟩
theorem rule_d934c067feff_12 (e : Evidence) :
    review check_d934c067feff_12 e = .unmet ↔ gap check_d934c067feff_12 e :=
  gap_iff check_d934c067feff_12 e
example : tests check_d934c067feff_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第四条（节选）　生产经营单位是安全生产的责任主体，应当遵守安全生产规定，
规定要求核对
-/
def check_2c9bd9d35166_4 : Rule := ⟨.provisions, "生产经营单位是安全生产的责任主体，", "遵守", "安全生产规定", []⟩
theorem rule_2c9bd9d35166_4 (e : Evidence) :
    review check_2c9bd9d35166_4 e = .unmet ↔ gap check_2c9bd9d35166_4 e :=
  gap_iff check_2c9bd9d35166_4 e
example : tests check_2c9bd9d35166_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第三十四条（节选）　煤矿的通风、防瓦斯、防水、防火、防煤尘、防冒顶等安全设备、设施和条件应当符合国家标准、行业标准，
标准规范核对
-/
def check_2c9bd9d35166_34 : Rule := ⟨.technical, "煤矿的通风、防瓦斯、防水、防火、防煤尘、防冒顶等安全设备、设施和条件", "符合", "国家标准、行业标准", []⟩
theorem rule_2c9bd9d35166_34 (e : Evidence) :
    review check_2c9bd9d35166_34 e = .unmet ↔ gap check_2c9bd9d35166_34 e :=
  gap_iff check_2c9bd9d35166_34 e
example : tests check_2c9bd9d35166_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第三十五条（节选）　开采顺序、采场布置、采场参数、矿（岩）柱留设和首采中段、安全出口等应当符合安全设施设计要求；
规定要求核对
-/
def check_2c9bd9d35166_35 : Rule := ⟨.provisions, "开采顺序、采场布置、采场参数、矿（岩）柱留设和首采中段、安全出口等", "符合", "安全设施设计要求", []⟩
theorem rule_2c9bd9d35166_35 (e : Evidence) :
    review check_2c9bd9d35166_35 e = .unmet ↔ gap check_2c9bd9d35166_35 e :=
  gap_iff check_2c9bd9d35166_35 e
example : tests check_2c9bd9d35166_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第十一条（节选）　宗教团体章程应当符合国家社会团体管理的有关规定。
规定要求核对
-/
def check_4bc68c1b298e_11 : Rule := ⟨.provisions, "宗教团体章程", "符合", "国家社会团体管理的有关规定", []⟩
theorem rule_4bc68c1b298e_11 (e : Evidence) :
    review check_4bc68c1b298e_11 e = .unmet ↔ gap check_4bc68c1b298e_11 e :=
  gap_iff check_4bc68c1b298e_11 e
example : tests check_4bc68c1b298e_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第十二条（节选）　宗教院校、宗教活动场所和宗教教职人员应当遵守宗教团体制定的规章制度。
规定要求核对
-/
def check_4bc68c1b298e_12 : Rule := ⟨.provisions, "宗教院校、宗教活动场所和宗教教职人员", "遵守", "宗教团体制定的规章制度", []⟩
theorem rule_4bc68c1b298e_12 (e : Evidence) :
    review check_4bc68c1b298e_12 e = .unmet ↔ gap check_4bc68c1b298e_12 e :=
  gap_iff check_4bc68c1b298e_12 e
example : tests check_4bc68c1b298e_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第二十五条（节选）　宗教活动场所的设立应当坚持布局合理、依法审批的原则。
并列原则核对
-/
def check_4bc68c1b298e_25 : Rule := ⟨.principles, "宗教活动场所的设立", "坚持", "布局合理", ["依法审批"]⟩
theorem rule_4bc68c1b298e_25 (e : Evidence) :
    review check_4bc68c1b298e_25 e = .unmet ↔ gap check_4bc68c1b298e_25 e :=
  gap_iff check_4bc68c1b298e_25 e
example : tests check_4bc68c1b298e_25 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第四十条（节选）　宗教活动场所内经销宗教用品、宗教艺术品和宗教出版物，应当符合相关法律法规规定。
规定要求核对
-/
def check_4bc68c1b298e_40 : Rule := ⟨.provisions, "宗教活动场所内经销宗教用品、宗教艺术品和宗教出版物，", "符合", "相关法律法规规定", []⟩
theorem rule_4bc68c1b298e_40 (e : Evidence) :
    review check_4bc68c1b298e_40 e = .unmet ↔ gap check_4bc68c1b298e_40 e :=
  gap_iff check_4bc68c1b298e_40 e
example : tests check_4bc68c1b298e_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第二十九条（节选）　体育赛事活动的名称应当符合国家相关规定和要求。
规定要求核对
-/
def check_a6347e270ec6_29 : Rule := ⟨.provisions, "体育赛事活动的名称", "符合", "国家相关规定和要求", []⟩
theorem rule_a6347e270ec6_29 (e : Evidence) :
    review check_a6347e270ec6_29 e = .unmet ↔ gap check_a6347e270ec6_29 e :=
  gap_iff check_a6347e270ec6_29 e
example : tests check_a6347e270ec6_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第二十四条（节选）　在湿地范围内开展生态旅游、生态农业、生态教育、自然体验等利用活动应当符合生态保护红线管控要求和有关法律、法规的规定，
规定要求核对
-/
def check_33c0bf768101_24 : Rule := ⟨.provisions, "在湿地范围内开展生态旅游、生态农业、生态教育、自然体验等利用活动", "符合", "生态保护红线管控要求和有关法律、法规的规定", []⟩
theorem rule_33c0bf768101_24 (e : Evidence) :
    review check_33c0bf768101_24 e = .unmet ↔ gap check_33c0bf768101_24 e :=
  gap_iff check_33c0bf768101_24 e
example : tests check_33c0bf768101_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第二十四条（节选）　票箱应当符合安全、保密的要求。
规定要求核对
-/
def check_844369fb9bf6_24 : Rule := ⟨.provisions, "票箱", "符合", "安全、保密的要求", []⟩
theorem rule_844369fb9bf6_24 (e : Evidence) :
    review check_844369fb9bf6_24 e = .unmet ↔ gap check_844369fb9bf6_24 e :=
  gap_iff check_844369fb9bf6_24 e
example : tests check_844369fb9bf6_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第十一条（节选）　广播电视工程的设计、施工和安装应当符合国家规定的技术标准，
标准规范核对
-/
def check_f2d1f22e0c42_11 : Rule := ⟨.technical, "广播电视工程的设计、施工和安装", "符合", "国家规定的技术标准", []⟩
theorem rule_f2d1f22e0c42_11 (e : Evidence) :
    review check_f2d1f22e0c42_11 e = .unmet ↔ gap check_f2d1f22e0c42_11 e :=
  gap_iff check_f2d1f22e0c42_11 e
example : tests check_f2d1f22e0c42_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第十九条（节选）　广播电台、电视台经营和播放商业广告，应当遵守《中华人民共和国广告法》等法律法规，
规定要求核对
-/
def check_f2d1f22e0c42_19 : Rule := ⟨.provisions, "广播电台、电视台经营和播放商业广告，", "遵守", "《中华人民共和国广告法》等法律法规", []⟩
theorem rule_f2d1f22e0c42_19 (e : Evidence) :
    review check_f2d1f22e0c42_19 e = .unmet ↔ gap check_f2d1f22e0c42_19 e :=
  gap_iff check_f2d1f22e0c42_19 e
example : tests check_f2d1f22e0c42_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第五条（节选）　建设、勘察、设计、施工、监理等建设工程责任主体及施工图审查、工程质量安全检测、监测、预拌混凝土生产、预制构配件生产等与建设工程质量和建设工程安全生产有关的单位和人员，应当遵守法律、法规、强制性标准及本省的相关规定，
规定要求核对
-/
def check_40eb5e28222a_5 : Rule := ⟨.provisions, "建设、勘察、设计、施工、监理等建设工程责任主体及施工图审查、工程质量安全检测、监测、预拌混凝土生产、预制构配件生产等与建设工程质量和建设工程安全生产有关的单位和人员，", "遵守", "法律、法规、强制性标准及本省的相关规定", []⟩
theorem rule_40eb5e28222a_5 (e : Evidence) :
    review check_40eb5e28222a_5 e = .unmet ↔ gap check_40eb5e28222a_5 e :=
  gap_iff check_40eb5e28222a_5 e
example : tests check_40eb5e28222a_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第八条（节选）　建设工程计价依据制定应当符合法律法规规定和行业标准，
标准规范核对
-/
def check_e2086a87a87f_8 : Rule := ⟨.technical, "建设工程计价依据制定", "符合", "法律法规规定和行业标准", []⟩
theorem rule_e2086a87a87f_8 (e : Evidence) :
    review check_e2086a87a87f_8 e = .unmet ↔ gap check_e2086a87a87f_8 e :=
  gap_iff check_e2086a87a87f_8 e
example : tests check_e2086a87a87f_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文节选
第八条（节选）　执法机构查处违法案件，应当遵循公正、公开的原则，
并列原则核对
-/
def check_92de523f6f46_8 : Rule := ⟨.principles, "执法机构查处违法案件，", "遵循", "公正", ["公开"]⟩
theorem rule_92de523f6f46_8 (e : Evidence) :
    review check_92de523f6f46_8 e = .unmet ↔ gap check_92de523f6f46_8 e :=
  gap_iff check_92de523f6f46_8 e
example : tests check_92de523f6f46_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第三十五条（节选）　产品包装的设计和生产应当执行产品包装标准，
标准规范核对
-/
def check_4a43c0af6082_35 : Rule := ⟨.technical, "产品包装的设计和生产", "执行", "产品包装标准", []⟩
theorem rule_4a43c0af6082_35 (e : Evidence) :
    review check_4a43c0af6082_35 e = .unmet ↔ gap check_4a43c0af6082_35 e :=
  gap_iff check_4a43c0af6082_35 e
example : tests check_4a43c0af6082_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文节选
第十一条（节选）　制作、发布与技术和技术信息有关的广告，应当符合法律、法规的有关规定，
规定要求核对
-/
def check_ee87960ac23f_11 : Rule := ⟨.provisions, "制作、发布与技术和技术信息有关的广告，", "符合", "法律、法规的有关规定", []⟩
theorem rule_ee87960ac23f_11 (e : Evidence) :
    review check_ee87960ac23f_11 e = .unmet ↔ gap check_ee87960ac23f_11 e :=
  gap_iff check_ee87960ac23f_11 e
example : tests check_ee87960ac23f_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第四十条（节选）　开展涉及个人信息数据处理活动时，应当遵守《中华人民共和国个人信息保护法》和国务院《网络数据安全管理条例》等法律、行政法规的规定，
规定要求核对
-/
def check_178da1c14f8d_40 : Rule := ⟨.provisions, "开展涉及个人信息数据处理活动时，", "遵守", "《中华人民共和国个人信息保护法》和国务院《网络数据安全管理条例》等法律、行政法规的规定", []⟩
theorem rule_178da1c14f8d_40 (e : Evidence) :
    review check_178da1c14f8d_40 e = .unmet ↔ gap check_178da1c14f8d_40 e :=
  gap_iff check_178da1c14f8d_40 e
example : tests check_178da1c14f8d_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第十三条（节选）　利用旅游资源，新建、改建、扩建的旅游建设项目，应当符合旅游发展规划，
规划方案核对
-/
def check_00a1e21648f1_13 : Rule := ⟨.planning, "利用旅游资源，新建、改建、扩建的旅游建设项目，", "符合", "旅游发展规划", []⟩
theorem rule_00a1e21648f1_13 (e : Evidence) :
    review check_00a1e21648f1_13 e = .unmet ↔ gap check_00a1e21648f1_13 e :=
  gap_iff check_00a1e21648f1_13 e
example : tests check_00a1e21648f1_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第十四条（节选）　建设旅游设施、开办旅游项目应当遵守国家和本省节能减排、生态保护的有关规定。
规定要求核对
-/
def check_00a1e21648f1_14 : Rule := ⟨.provisions, "建设旅游设施、开办旅游项目", "遵守", "国家和本省节能减排、生态保护的有关规定", []⟩
theorem rule_00a1e21648f1_14 (e : Evidence) :
    review check_00a1e21648f1_14 e = .unmet ↔ gap check_00a1e21648f1_14 e :=
  gap_iff check_00a1e21648f1_14 e
example : tests check_00a1e21648f1_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第二十条（节选）　国有旅游资源经营权转让应当遵循公开、公平、公正和诚实信用的原则，
并列原则核对
-/
def check_00a1e21648f1_20 : Rule := ⟨.principles, "国有旅游资源经营权转让", "遵循", "公开", ["公平", "公正和诚实信用"]⟩
theorem rule_00a1e21648f1_20 (e : Evidence) :
    review check_00a1e21648f1_20 e = .unmet ↔ gap check_00a1e21648f1_20 e :=
  gap_iff check_00a1e21648f1_20 e
example : tests check_00a1e21648f1_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第二十四条（节选）　票箱应当符合安全、保密的要求。
规定要求核对
-/
def check_6171613955d9_24 : Rule := ⟨.provisions, "票箱", "符合", "安全、保密的要求", []⟩
theorem rule_6171613955d9_24 (e : Evidence) :
    review check_6171613955d9_24 e = .unmet ↔ gap check_6171613955d9_24 e :=
  gap_iff check_6171613955d9_24 e
example : tests check_6171613955d9_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第二十六条（节选）　档案馆建设应当符合国家档案馆建设标准和规范。
规定要求核对
-/
def check_bc9a48e43f00_26 : Rule := ⟨.provisions, "档案馆建设", "符合", "国家档案馆建设标准和规范", []⟩
theorem rule_bc9a48e43f00_26 (e : Evidence) :
    review check_bc9a48e43f00_26 e = .unmet ↔ gap check_bc9a48e43f00_26 e :=
  gap_iff check_bc9a48e43f00_26 e
example : tests check_bc9a48e43f00_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第十二条（节选）　气候资源探测应当执行国家规定的气象探测方法、标准和规范，
规定要求核对
-/
def check_b51748c5ba90_12 : Rule := ⟨.provisions, "气候资源探测", "执行", "国家规定的气象探测方法、标准和规范", []⟩
theorem rule_b51748c5ba90_12 (e : Evidence) :
    review check_b51748c5ba90_12 e = .unmet ↔ gap check_b51748c5ba90_12 e :=
  gap_iff check_b51748c5ba90_12 e
example : tests check_b51748c5ba90_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第三条（节选）　水路交通发展应当遵循统筹协调、交旅融合、创新驱动、绿色发展、安全便民的原则。
并列原则核对
-/
def check_644bd831af48_3 : Rule := ⟨.principles, "水路交通发展", "遵循", "统筹协调", ["交旅融合", "创新驱动", "绿色发展", "安全便民"]⟩
theorem rule_644bd831af48_3 (e : Evidence) :
    review check_644bd831af48_3 e = .unmet ↔ gap check_644bd831af48_3 e :=
  gap_iff check_644bd831af48_3 e
example : tests check_644bd831af48_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第十五条（节选）　港口建设应当符合港口规划，
规划方案核对
-/
def check_644bd831af48_15 : Rule := ⟨.planning, "港口建设", "符合", "港口规划", []⟩
theorem rule_644bd831af48_15 (e : Evidence) :
    review check_644bd831af48_15 e = .unmet ↔ gap check_644bd831af48_15 e :=
  gap_iff check_644bd831af48_15 e
example : tests check_644bd831af48_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第二十四条（节选）　汇交、保管、公布、利用、销毁测绘成果应当遵守保密法律、法规的规定，
规定要求核对
-/
def check_7426b1d4b6c0_24 : Rule := ⟨.provisions, "汇交、保管、公布、利用、销毁测绘成果", "遵守", "保密法律、法规的规定", []⟩
theorem rule_7426b1d4b6c0_24 (e : Evidence) :
    review check_7426b1d4b6c0_24 e = .unmet ↔ gap check_7426b1d4b6c0_24 e :=
  gap_iff check_7426b1d4b6c0_24 e
example : tests check_7426b1d4b6c0_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第二十七条（节选）　测绘成果资料的存放设施与条件，应当符合国家保密、消防及档案管理的有关规定和要求。
规定要求核对
-/
def check_7426b1d4b6c0_27 : Rule := ⟨.provisions, "测绘成果资料的存放设施与条件，", "符合", "国家保密、消防及档案管理的有关规定和要求", []⟩
theorem rule_7426b1d4b6c0_27 (e : Evidence) :
    review check_7426b1d4b6c0_27 e = .unmet ↔ gap check_7426b1d4b6c0_27 e :=
  gap_iff check_7426b1d4b6c0_27 e
example : tests check_7426b1d4b6c0_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第二十八条（节选）　建设工程消防设计审查、消防验收、备案和抽查工作，应当遵守《中华人民共和国消防法》和国务院住房和城乡建设主管部门的相关规定。
规定要求核对
-/
def check_94c68ecf1065_28 : Rule := ⟨.provisions, "建设工程消防设计审查、消防验收、备案和抽查工作，", "遵守", "《中华人民共和国消防法》和国务院住房和城乡建设主管部门的相关规定", []⟩
theorem rule_94c68ecf1065_28 (e : Evidence) :
    review check_94c68ecf1065_28 e = .unmet ↔ gap check_94c68ecf1065_28 e :=
  gap_iff check_94c68ecf1065_28 e
example : tests check_94c68ecf1065_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第三十一条（节选）　施工现场应当符合消防安全技术规范的要求。
规定要求核对
-/
def check_94c68ecf1065_31 : Rule := ⟨.provisions, "施工现场", "符合", "消防安全技术规范的要求", []⟩
theorem rule_94c68ecf1065_31 (e : Evidence) :
    review check_94c68ecf1065_31 e = .unmet ↔ gap check_94c68ecf1065_31 e :=
  gap_iff check_94c68ecf1065_31 e
example : tests check_94c68ecf1065_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第三十四条（节选）　搭建临时建筑物、构筑物应当符合消防安全要求。
规定要求核对
-/
def check_94c68ecf1065_34 : Rule := ⟨.provisions, "搭建临时建筑物、构筑物", "符合", "消防安全要求", []⟩
theorem rule_94c68ecf1065_34 (e : Evidence) :
    review check_94c68ecf1065_34 e = .unmet ↔ gap check_94c68ecf1065_34 e :=
  gap_iff check_94c68ecf1065_34 e
example : tests check_94c68ecf1065_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文节选
第六条（节选）　涉案财物价格认定活动应当遵循依法、公正、科学、效率的原则。
并列原则核对
-/
def check_1aced5cf45ae_6 : Rule := ⟨.principles, "涉案财物价格认定活动", "遵循", "依法", ["公正", "科学", "效率"]⟩
theorem rule_1aced5cf45ae_6 (e : Evidence) :
    review check_1aced5cf45ae_6 e = .unmet ↔ gap check_1aced5cf45ae_6 e :=
  gap_iff check_1aced5cf45ae_6 e
example : tests check_1aced5cf45ae_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第十二条（节选）　供水单位、现制现售饮用水生产经营者供应的生活饮用水应当符合国家卫生标准和卫生规范。
规定要求核对
-/
def check_793aa82f8cb6_12 : Rule := ⟨.provisions, "供水单位、现制现售饮用水生产经营者供应的生活饮用水", "符合", "国家卫生标准和卫生规范", []⟩
theorem rule_793aa82f8cb6_12 (e : Evidence) :
    review check_793aa82f8cb6_12 e = .unmet ↔ gap check_793aa82f8cb6_12 e :=
  gap_iff check_793aa82f8cb6_12 e
example : tests check_793aa82f8cb6_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第四条（节选）　电信设施建设和保护应当遵循统筹规划、合理布局、破除垄断、共建共享、安全可靠的原则。
并列原则核对
-/
def check_2b94c47f8c63_4 : Rule := ⟨.principles, "电信设施建设和保护", "遵循", "统筹规划", ["合理布局", "破除垄断", "共建共享", "安全可靠"]⟩
theorem rule_2b94c47f8c63_4 (e : Evidence) :
    review check_2b94c47f8c63_4 e = .unmet ↔ gap check_2b94c47f8c63_4 e :=
  gap_iff check_2b94c47f8c63_4 e
example : tests check_2b94c47f8c63_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第十四条（节选）　电网建设应当遵守环境保护法律法规的规定，
规定要求核对
-/
def check_24a561237054_14 : Rule := ⟨.provisions, "电网建设", "遵守", "环境保护法律法规的规定", []⟩
theorem rule_24a561237054_14 (e : Evidence) :
    review check_24a561237054_14 e = .unmet ↔ gap check_24a561237054_14 e :=
  gap_iff check_24a561237054_14 e
example : tests check_24a561237054_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第六十一条（节选）　开展科学技术活动应当遵守法律法规和科技伦理规范，
规定要求核对
-/
def check_f2dfcc3c08bb_61 : Rule := ⟨.provisions, "开展科学技术活动", "遵守", "法律法规和科技伦理规范", []⟩
theorem rule_f2dfcc3c08bb_61 (e : Evidence) :
    review check_f2dfcc3c08bb_61 e = .unmet ↔ gap check_f2dfcc3c08bb_61 e :=
  gap_iff check_f2dfcc3c08bb_61 e
example : tests check_f2dfcc3c08bb_61 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第二十四条（节选）　募捐活动应当符合法律法规有关规定。
规定要求核对
-/
def check_1fd4b000f950_24 : Rule := ⟨.provisions, "募捐活动", "符合", "法律法规有关规定", []⟩
theorem rule_1fd4b000f950_24 (e : Evidence) :
    review check_1fd4b000f950_24 e = .unmet ↔ gap check_1fd4b000f950_24 e :=
  gap_iff check_1fd4b000f950_24 e
example : tests check_1fd4b000f950_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第二十四条（节选）　不可移动红色资源的修缮、修复，应当遵循尊重原貌、最小干预的原则，
并列原则核对
-/
def check_746700117999_24 : Rule := ⟨.principles, "不可移动红色资源的修缮、修复，", "遵循", "尊重原貌", ["最小干预"]⟩
theorem rule_746700117999_24 (e : Evidence) :
    review check_746700117999_24 e = .unmet ↔ gap check_746700117999_24 e :=
  gap_iff check_746700117999_24 e
example : tests check_746700117999_24 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第二十八条（节选）　征集、收集红色物质资源，应当遵循公开、自愿的原则。
并列原则核对
-/
def check_746700117999_28 : Rule := ⟨.principles, "征集、收集红色物质资源，", "遵循", "公开", ["自愿"]⟩
theorem rule_746700117999_28 (e : Evidence) :
    review check_746700117999_28 e = .unmet ↔ gap check_746700117999_28 e :=
  gap_iff check_746700117999_28 e
example : tests check_746700117999_28 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第三十四条（节选）　讲解员、导游员应当遵守工作规程，
标准规范核对
-/
def check_746700117999_34 : Rule := ⟨.technical, "讲解员、导游员", "遵守", "工作规程", []⟩
theorem rule_746700117999_34 (e : Evidence) :
    review check_746700117999_34 e = .unmet ↔ gap check_746700117999_34 e :=
  gap_iff check_746700117999_34 e
example : tests check_746700117999_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第三条（节选）　自然保护区的建设和管理应当坚持保护优先、全面规划、依法管理、持续发展的原则，
并列原则核对
-/
def check_a20a495ffee9_3 : Rule := ⟨.principles, "自然保护区的建设和管理", "坚持", "保护优先", ["全面规划", "依法管理", "持续发展"]⟩
theorem rule_a20a495ffee9_3 (e : Evidence) :
    review check_a20a495ffee9_3 e = .unmet ↔ gap check_a20a495ffee9_3 e :=
  gap_iff check_a20a495ffee9_3 e
example : tests check_a20a495ffee9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第十八条（节选）　进入自然保护区的外国人，应当遵守有关自然保护区的法律、法规和规定，
规定要求核对
-/
def check_a20a495ffee9_18 : Rule := ⟨.provisions, "进入自然保护区的外国人，", "遵守", "有关自然保护区的法律、法规和规定", []⟩
theorem rule_a20a495ffee9_18 (e : Evidence) :
    review check_a20a495ffee9_18 e = .unmet ↔ gap check_a20a495ffee9_18 e :=
  gap_iff check_a20a495ffee9_18 e
example : tests check_a20a495ffee9_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第二十一条（节选）　公共建筑应当执行建筑节约能源标准，
标准规范核对
-/
def check_458f84237c09_21 : Rule := ⟨.technical, "公共建筑", "执行", "建筑节约能源标准", []⟩
theorem rule_458f84237c09_21 (e : Evidence) :
    review check_458f84237c09_21 e = .unmet ↔ gap check_458f84237c09_21 e :=
  gap_iff check_458f84237c09_21 e
example : tests check_458f84237c09_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第二十二条（节选）　营运机动车船应当符合国家和本省规定的能耗标准。
标准规范核对
-/
def check_458f84237c09_22 : Rule := ⟨.technical, "营运机动车船", "符合", "国家和本省规定的能耗标准", []⟩
theorem rule_458f84237c09_22 (e : Evidence) :
    review check_458f84237c09_22 e = .unmet ↔ gap check_458f84237c09_22 e :=
  gap_iff check_458f84237c09_22 e
example : tests check_458f84237c09_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第三十一条（节选）　在草原上开展经营性旅游活动应当符合有关草原保护、建设、利用规划，
规划方案核对
-/
def check_5b8b8f54d7cc_31 : Rule := ⟨.planning, "在草原上开展经营性旅游活动", "符合", "有关草原保护、建设、利用规划", []⟩
theorem rule_5b8b8f54d7cc_31 (e : Evidence) :
    review check_5b8b8f54d7cc_31 e = .unmet ↔ gap check_5b8b8f54d7cc_31 e :=
  gap_iff check_5b8b8f54d7cc_31 e
example : tests check_5b8b8f54d7cc_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第二十条（节选）　广播电视发射台（站）、雷达、微波通信站、卫星通信地球站、移动通信基站、高压输变电设施等电磁辐射设施的选址应当符合国土空间规划和电磁辐射污染防治的要求。
规定要求核对
-/
def check_45366ff3a45e_20 : Rule := ⟨.provisions, "广播电视发射台（站）、雷达、微波通信站、卫星通信地球站、移动通信基站、高压输变电设施等电磁辐射设施的选址", "符合", "国土空间规划和电磁辐射污染防治的要求", []⟩
theorem rule_45366ff3a45e_20 (e : Evidence) :
    review check_45366ff3a45e_20 e = .unmet ↔ gap check_45366ff3a45e_20 e :=
  gap_iff check_45366ff3a45e_20 e
example : tests check_45366ff3a45e_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第三十四条（节选）　机动车驾驶人应当遵守道路交通安全法律、法规的规定，
规定要求核对
-/
def check_00d78b626194_34 : Rule := ⟨.provisions, "机动车驾驶人", "遵守", "道路交通安全法律、法规的规定", []⟩
theorem rule_00d78b626194_34 (e : Evidence) :
    review check_00d78b626194_34 e = .unmet ↔ gap check_00d78b626194_34 e :=
  gap_iff check_00d78b626194_34 e
example : tests check_00d78b626194_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第四十三条（节选）　道路、停车场（库）和道路配套设施规划、设计、建设，应当符合道路交通安全、畅通的要求，
规定要求核对
-/
def check_00d78b626194_43 : Rule := ⟨.provisions, "道路、停车场（库）和道路配套设施规划、设计、建设，", "符合", "道路交通安全、畅通的要求", []⟩
theorem rule_00d78b626194_43 (e : Evidence) :
    review check_00d78b626194_43 e = .unmet ↔ gap check_00d78b626194_43 e :=
  gap_iff check_00d78b626194_43 e
example : tests check_00d78b626194_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第四十五条（节选）　设置限速标志以及设定限速标志标明的最高时速、最低限速，应当符合法律、法规的规定和技术标准，
标准规范核对
-/
def check_00d78b626194_45 : Rule := ⟨.technical, "设置限速标志以及设定限速标志标明的最高时速、最低限速，", "符合", "法律、法规的规定和技术标准", []⟩
theorem rule_00d78b626194_45 (e : Evidence) :
    review check_00d78b626194_45 e = .unmet ↔ gap check_00d78b626194_45 e :=
  gap_iff check_00d78b626194_45 e
example : tests check_00d78b626194_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第五十三条（节选）　盲道的设置应当符合国家标准。
标准规范核对
-/
def check_00d78b626194_53 : Rule := ⟨.technical, "盲道的设置", "符合", "国家标准", []⟩
theorem rule_00d78b626194_53 (e : Evidence) :
    review check_00d78b626194_53 e = .unmet ↔ gap check_00d78b626194_53 e :=
  gap_iff check_00d78b626194_53 e
example : tests check_00d78b626194_53 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第三条（节选）　道路运输业发展应当遵循统筹规划、安全便捷、节能环保的原则，
并列原则核对
-/
def check_1e792596ecdc_3 : Rule := ⟨.principles, "道路运输业发展", "遵循", "统筹规划", ["安全便捷", "节能环保"]⟩
theorem rule_1e792596ecdc_3 (e : Evidence) :
    review check_1e792596ecdc_3 e = .unmet ↔ gap check_1e792596ecdc_3 e :=
  gap_iff check_1e792596ecdc_3 e
example : tests check_1e792596ecdc_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第四十三条（节选）　邮政企业、快递企业应当遵守有关安全生产的法律法规，
规定要求核对
-/
def check_8bdce6e75612_43 : Rule := ⟨.provisions, "邮政企业、快递企业", "遵守", "有关安全生产的法律法规", []⟩
theorem rule_8bdce6e75612_43 (e : Evidence) :
    review check_8bdce6e75612_43 e = .unmet ↔ gap check_8bdce6e75612_43 e :=
  gap_iff check_8bdce6e75612_43 e
example : tests check_8bdce6e75612_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第二十五条（节选）　长城的利用应当遵循合理适度、公益优先、可持续的原则，
并列原则核对
-/
def check_3652e865cf0c_25 : Rule := ⟨.principles, "长城的利用", "遵循", "合理适度", ["公益优先", "可持续"]⟩
theorem rule_3652e865cf0c_25 (e : Evidence) :
    review check_3652e865cf0c_25 e = .unmet ↔ gap check_3652e865cf0c_25 e :=
  gap_iff check_3652e865cf0c_25 e
example : tests check_3652e865cf0c_25 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第十五条（节选）　地震监测台网和地震预警系统的建设，应当遵守法律、法规和国家有关标准，
标准规范核对
-/
def check_6f8d478bc6cb_15 : Rule := ⟨.technical, "地震监测台网和地震预警系统的建设，", "遵守", "法律、法规和国家有关标准", []⟩
theorem rule_6f8d478bc6cb_15 (e : Evidence) :
    review check_6f8d478bc6cb_15 e = .unmet ↔ gap check_6f8d478bc6cb_15 e :=
  gap_iff check_6f8d478bc6cb_15 e
example : tests check_6f8d478bc6cb_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第四条（节选）　订立集体合同应当遵循合法、公平、诚实守信和平等协商的原则。
并列原则核对
-/
def check_b260650b176f_4 : Rule := ⟨.principles, "订立集体合同", "遵循", "合法", ["公平", "诚实守信和平等协商"]⟩
theorem rule_b260650b176f_4 (e : Evidence) :
    review check_b260650b176f_4 e = .unmet ↔ gap check_b260650b176f_4 e :=
  gap_iff check_b260650b176f_4 e
example : tests check_b260650b176f_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第三十条（节选）　编制决算草案，应当符合有关法律法规，
规定要求核对
-/
def check_82d8b8c1f167_30 : Rule := ⟨.provisions, "编制决算草案，", "符合", "有关法律法规", []⟩
theorem rule_82d8b8c1f167_30 (e : Evidence) :
    review check_82d8b8c1f167_30 e = .unmet ↔ gap check_82d8b8c1f167_30 e :=
  gap_iff check_82d8b8c1f167_30 e
example : tests check_82d8b8c1f167_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第十一条（节选）　风景名胜区规划分为总体规划和详细规划，详细规划应当符合总体规划。
规划方案核对
-/
def check_32153ea0e1b6_11 : Rule := ⟨.planning, "风景名胜区规划分为总体规划和详细规划，详细规划", "符合", "总体规划", []⟩
theorem rule_32153ea0e1b6_11 (e : Evidence) :
    review check_32153ea0e1b6_11 e = .unmet ↔ gap check_32153ea0e1b6_11 e :=
  gap_iff check_32153ea0e1b6_11 e
example : tests check_32153ea0e1b6_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第三十一条（节选）　风景名胜区内宗教活动场所的维修、改建和扩建，应当符合风景名胜区规划。
规划方案核对
-/
def check_32153ea0e1b6_31 : Rule := ⟨.planning, "风景名胜区内宗教活动场所的维修、改建和扩建，", "符合", "风景名胜区规划", []⟩
theorem rule_32153ea0e1b6_31 (e : Evidence) :
    review check_32153ea0e1b6_31 e = .unmet ↔ gap check_32153ea0e1b6_31 e :=
  gap_iff check_32153ea0e1b6_31 e
example : tests check_32153ea0e1b6_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第三十五条（节选）　进入风景名胜区的车辆、船只等交通工具，应当遵守风景名胜区管理机构的相关规定，
规定要求核对
-/
def check_32153ea0e1b6_35 : Rule := ⟨.provisions, "进入风景名胜区的车辆、船只等交通工具，", "遵守", "风景名胜区管理机构的相关规定", []⟩
theorem rule_32153ea0e1b6_35 (e : Evidence) :
    review check_32153ea0e1b6_35 e = .unmet ↔ gap check_32153ea0e1b6_35 e :=
  gap_iff check_32153ea0e1b6_35 e
example : tests check_32153ea0e1b6_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
