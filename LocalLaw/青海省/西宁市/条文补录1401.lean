import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文节选
第三条（节选）　养犬管理应当遵循政府监管、养犬人自律、基层组织参与和社会公众监督的原则。
并列原则核对
-/
def check_b4919a16664c_3 : Rule := ⟨.principles, "养犬管理", "遵循", "政府监管", ["养犬人自律", "基层组织参与和社会公众监督"]⟩
theorem rule_b4919a16664c_3 (e : Evidence) :
    review check_b4919a16664c_3 e = .unmet ↔ gap check_b4919a16664c_3 e :=
  gap_iff check_b4919a16664c_3 e
example : tests check_b4919a16664c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文节选
第五条（节选）　交通运输主管部门应当遵循公开、公平、公正的原则，
并列原则核对
-/
def check_8dfa612722eb_5 : Rule := ⟨.principles, "交通运输主管部门", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_8dfa612722eb_5 (e : Evidence) :
    review check_8dfa612722eb_5 e = .unmet ↔ gap check_8dfa612722eb_5 e :=
  gap_iff check_8dfa612722eb_5 e
example : tests check_8dfa612722eb_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文节选
第十三条（节选）　在城市区域使用无人驾驶航空器的，应当符合国家有关空域和飞行活动管理规定，
规定要求核对
-/
def check_c2cb99ba4d3c_13 : Rule := ⟨.provisions, "在城市区域使用无人驾驶航空器的，", "符合", "国家有关空域和飞行活动管理规定", []⟩
theorem rule_c2cb99ba4d3c_13 (e : Evidence) :
    review check_c2cb99ba4d3c_13 e = .unmet ↔ gap check_c2cb99ba4d3c_13 e :=
  gap_iff check_c2cb99ba4d3c_13 e
example : tests check_c2cb99ba4d3c_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第二十二条（节选）　建设单位委托设计的施工图、设计文件，应当符合经审定的修建性详细规划或建设项目规划设计方案。
规划方案核对
-/
def check_162beafa22b5_22 : Rule := ⟨.planning, "建设单位委托设计的施工图、设计文件，", "符合", "经审定的修建性详细规划或建设项目规划设计方案", []⟩
theorem rule_162beafa22b5_22 (e : Evidence) :
    review check_162beafa22b5_22 e = .unmet ↔ gap check_162beafa22b5_22 e :=
  gap_iff check_162beafa22b5_22 e
example : tests check_162beafa22b5_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第二十六条（节选）　地下空间的开发利用应当符合规划要求，
规划方案核对
-/
def check_162beafa22b5_26 : Rule := ⟨.planning, "地下空间的开发利用", "符合", "规划要求", []⟩
theorem rule_162beafa22b5_26 (e : Evidence) :
    review check_162beafa22b5_26 e = .unmet ↔ gap check_162beafa22b5_26 e :=
  gap_iff check_162beafa22b5_26 e
example : tests check_162beafa22b5_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第八条（节选）　城市供水工程建设应当符合城市供水专项规划，
规划方案核对
-/
def check_a9b90ffd6e59_8 : Rule := ⟨.planning, "城市供水工程建设", "符合", "城市供水专项规划", []⟩
theorem rule_a9b90ffd6e59_8 (e : Evidence) :
    review check_a9b90ffd6e59_8 e = .unmet ↔ gap check_a9b90ffd6e59_8 e :=
  gap_iff check_a9b90ffd6e59_8 e
example : tests check_a9b90ffd6e59_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第十五条（节选）　管廊工程勘察、设计、施工、验收等相关档案资料的使用管理，应当遵守有关保密和档案法律、法规规定。
规定要求核对
-/
def check_fc1a75d9e9cf_15 : Rule := ⟨.provisions, "管廊工程勘察、设计、施工、验收等相关档案资料的使用管理，", "遵守", "有关保密和档案法律、法规规定", []⟩
theorem rule_fc1a75d9e9cf_15 (e : Evidence) :
    review check_fc1a75d9e9cf_15 e = .unmet ↔ gap check_fc1a75d9e9cf_15 e :=
  gap_iff check_fc1a75d9e9cf_15 e
example : tests check_fc1a75d9e9cf_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第十九条（节选）　城建档案管理工作人员，应当遵守国家有关保密的法律、法规和管理制度，
规定要求核对
-/
def check_a064dd8dea17_19 : Rule := ⟨.provisions, "城建档案管理工作人员，", "遵守", "国家有关保密的法律、法规和管理制度", []⟩
theorem rule_a064dd8dea17_19 (e : Evidence) :
    review check_a064dd8dea17_19 e = .unmet ↔ gap check_a064dd8dea17_19 e :=
  gap_iff check_a064dd8dea17_19 e
example : tests check_a064dd8dea17_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第二十一条（节选）　公民、法人和其他组织利用城建档案，应当遵守城建档案管理规定，
规定要求核对
-/
def check_a064dd8dea17_21 : Rule := ⟨.provisions, "公民、法人和其他组织利用城建档案，", "遵守", "城建档案管理规定", []⟩
theorem rule_a064dd8dea17_21 (e : Evidence) :
    review check_a064dd8dea17_21 e = .unmet ↔ gap check_a064dd8dea17_21 e :=
  gap_iff check_a064dd8dea17_21 e
example : tests check_a064dd8dea17_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第二十四条（节选）　计算商品房面积应当执行国家房产测量规范标准，
标准规范核对
-/
def check_9fb75a0608cc_24 : Rule := ⟨.technical, "计算商品房面积", "执行", "国家房产测量规范标准", []⟩
theorem rule_9fb75a0608cc_24 (e : Evidence) :
    review check_9fb75a0608cc_24 e = .unmet ↔ gap check_9fb75a0608cc_24 e :=
  gap_iff check_9fb75a0608cc_24 e
example : tests check_9fb75a0608cc_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第二十五条（节选）　燃料应当符合国家和省、市规定的有关强制性标准和要求。
规定要求核对
-/
def check_28e72d5853b2_25 : Rule := ⟨.provisions, "燃料", "符合", "国家和省、市规定的有关强制性标准和要求", []⟩
theorem rule_28e72d5853b2_25 (e : Evidence) :
    review check_28e72d5853b2_25 e = .unmet ↔ gap check_28e72d5853b2_25 e :=
  gap_iff check_28e72d5853b2_25 e
example : tests check_28e72d5853b2_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第五十条（节选）　生产、销售、使用含挥发性有机物的原材料和产品的，其挥发性有机物含量应当符合国家和省规定的标准。
标准规范核对
-/
def check_28e72d5853b2_50 : Rule := ⟨.technical, "生产、销售、使用含挥发性有机物的原材料和产品的，其挥发性有机物含量", "符合", "国家和省规定的标准", []⟩
theorem rule_28e72d5853b2_50 (e : Evidence) :
    review check_28e72d5853b2_50 e = .unmet ↔ gap check_28e72d5853b2_50 e :=
  gap_iff check_28e72d5853b2_50 e
example : tests check_28e72d5853b2_50 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第二十一条（节选）　户外设立霓虹灯、标语、招牌、标牌、电子显示牌（屏）、灯箱、画廊、实物造型等广告设施，应当符合城市容貌标准，
标准规范核对
-/
def check_c1b654bc03ab_21 : Rule := ⟨.technical, "户外设立霓虹灯、标语、招牌、标牌、电子显示牌（屏）、灯箱、画廊、实物造型等广告设施，", "符合", "城市容貌标准", []⟩
theorem rule_c1b654bc03ab_21 (e : Evidence) :
    review check_c1b654bc03ab_21 e = .unmet ↔ gap check_c1b654bc03ab_21 e :=
  gap_iff check_c1b654bc03ab_21 e
example : tests check_c1b654bc03ab_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第二十七条（节选）　本市环境卫生的清扫保洁和垃圾的收集、清运、处理，应当符合国家和省、市环境卫生标准。
标准规范核对
-/
def check_c1b654bc03ab_27 : Rule := ⟨.technical, "本市环境卫生的清扫保洁和垃圾的收集、清运、处理，", "符合", "国家和省、市环境卫生标准", []⟩
theorem rule_c1b654bc03ab_27 (e : Evidence) :
    review check_c1b654bc03ab_27 e = .unmet ↔ gap check_c1b654bc03ab_27 e :=
  gap_iff check_c1b654bc03ab_27 e
example : tests check_c1b654bc03ab_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第三十三条（节选）　从事环境卫生作业服务，应当遵守国家和省、市有关市容环境卫生作业服务规范。
规定要求核对
-/
def check_c1b654bc03ab_33 : Rule := ⟨.provisions, "从事环境卫生作业服务，", "遵守", "国家和省、市有关市容环境卫生作业服务规范", []⟩
theorem rule_c1b654bc03ab_33 (e : Evidence) :
    review check_c1b654bc03ab_33 e = .unmet ↔ gap check_c1b654bc03ab_33 e :=
  gap_iff check_c1b654bc03ab_33 e
example : tests check_c1b654bc03ab_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第十四条（节选）　市政设施的规划、勘察、设计、施工、监理、检测监测等应当执行国家相关技术规范。
标准规范核对
-/
def check_972e51a6eb71_14 : Rule := ⟨.technical, "市政设施的规划、勘察、设计、施工、监理、检测监测等", "执行", "国家相关技术规范", []⟩
theorem rule_972e51a6eb71_14 (e : Evidence) :
    review check_972e51a6eb71_14 e = .unmet ↔ gap check_972e51a6eb71_14 e :=
  gap_iff check_972e51a6eb71_14 e
example : tests check_972e51a6eb71_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第十一条（节选）　建设示范中心城市专项规划应当符合国土空间、生态环境保护、水利等规划的要求，
规划方案核对
-/
def check_97d706d20909_11 : Rule := ⟨.planning, "建设示范中心城市专项规划", "符合", "国土空间、生态环境保护、水利等规划的要求", []⟩
theorem rule_97d706d20909_11 (e : Evidence) :
    review check_97d706d20909_11 e = .unmet ↔ gap check_97d706d20909_11 e :=
  gap_iff check_97d706d20909_11 e
example : tests check_97d706d20909_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第三条（节选）　建设绿色发展样板城市应当遵循生态保护优先、绿色发展的原则，
并列原则核对
-/
def check_1445905ad4fa_3 : Rule := ⟨.principles, "建设绿色发展样板城市", "遵循", "生态保护优先", ["绿色发展"]⟩
theorem rule_1445905ad4fa_3 (e : Evidence) :
    review check_1445905ad4fa_3 e = .unmet ↔ gap check_1445905ad4fa_3 e :=
  gap_iff check_1445905ad4fa_3 e
example : tests check_1445905ad4fa_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第二十六条（节选）　生产过程中耗能高的产品的生产单位，应当执行单位产品能耗限额标准。
标准规范核对
-/
def check_1445905ad4fa_26 : Rule := ⟨.technical, "生产过程中耗能高的产品的生产单位，", "执行", "单位产品能耗限额标准", []⟩
theorem rule_1445905ad4fa_26 (e : Evidence) :
    review check_1445905ad4fa_26 e = .unmet ↔ gap check_1445905ad4fa_26 e :=
  gap_iff check_1445905ad4fa_26 e
example : tests check_1445905ad4fa_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第九条（节选）　饲养犬只应当符合养犬管理的相关规定，
规定要求核对
-/
def check_c36ce0762149_9 : Rule := ⟨.provisions, "饲养犬只", "符合", "养犬管理的相关规定", []⟩
theorem rule_c36ce0762149_9 (e : Evidence) :
    review check_c36ce0762149_9 e = .unmet ↔ gap check_c36ce0762149_9 e :=
  gap_iff check_c36ce0762149_9 e
example : tests check_c36ce0762149_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第三十六条（节选）　旅游者在旅游活动中应当遵守法律、法规和本市有关规定，
规定要求核对
-/
def check_282bce5024c0_36 : Rule := ⟨.provisions, "旅游者在旅游活动中", "遵守", "法律、法规和本市有关规定", []⟩
theorem rule_282bce5024c0_36 (e : Evidence) :
    review check_282bce5024c0_36 e = .unmet ↔ gap check_282bce5024c0_36 e :=
  gap_iff check_282bce5024c0_36 e
example : tests check_282bce5024c0_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
原文节选
第三十七条（节选）　自驾游旅游者应当遵守国家、省、市旅游安全、交通管理、生态保护、文明行为等规定，
规定要求核对
-/
def check_282bce5024c0_37 : Rule := ⟨.provisions, "自驾游旅游者", "遵守", "国家、省、市旅游安全、交通管理、生态保护、文明行为等规定", []⟩
theorem rule_282bce5024c0_37 (e : Evidence) :
    review check_282bce5024c0_37 e = .unmet ↔ gap check_282bce5024c0_37 e :=
  gap_iff check_282bce5024c0_37 e
example : tests check_282bce5024c0_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文节选
第七条（节选）　服务项目场所的选址应当符合国土空间总体规划和建设工程的使用功能及环境保护的要求，
规定要求核对
-/
def check_61f8618d7f65_7 : Rule := ⟨.provisions, "服务项目场所的选址", "符合", "国土空间总体规划和建设工程的使用功能及环境保护的要求", []⟩
theorem rule_61f8618d7f65_7 (e : Evidence) :
    review check_61f8618d7f65_7 e = .unmet ↔ gap check_61f8618d7f65_7 e :=
  gap_iff check_61f8618d7f65_7 e
example : tests check_61f8618d7f65_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
原文节选
第十条（节选）　宗教活动场所应当遵守消防安全规定，
规定要求核对
-/
def check_628a85878e3b_10 : Rule := ⟨.provisions, "宗教活动场所", "遵守", "消防安全规定", []⟩
theorem rule_628a85878e3b_10 (e : Evidence) :
    review check_628a85878e3b_10 e = .unmet ↔ gap check_628a85878e3b_10 e :=
  gap_iff check_628a85878e3b_10 e
example : tests check_628a85878e3b_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
原文节选
第十三条（节选）　电动车集中停放和充电的场所应当符合相关消防安全技术标准。
标准规范核对
-/
def check_628a85878e3b_13 : Rule := ⟨.technical, "电动车集中停放和充电的场所", "符合", "相关消防安全技术标准", []⟩
theorem rule_628a85878e3b_13 (e : Evidence) :
    review check_628a85878e3b_13 e = .unmet ↔ gap check_628a85878e3b_13 e :=
  gap_iff check_628a85878e3b_13 e
example : tests check_628a85878e3b_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第三十九条（节选）　污染源自动监控设施的技术参数和使用应当符合国家标准。
标准规范核对
-/
def check_666ea80f18bf_39 : Rule := ⟨.technical, "污染源自动监控设施的技术参数和使用", "符合", "国家标准", []⟩
theorem rule_666ea80f18bf_39 (e : Evidence) :
    review check_666ea80f18bf_39 e = .unmet ↔ gap check_666ea80f18bf_39 e :=
  gap_iff check_666ea80f18bf_39 e
example : tests check_666ea80f18bf_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第二十二条（节选）　产品和包装物的设计、制造，应当遵守国家有关清洁生产的规定。
规定要求核对
-/
def check_31c67b253720_22 : Rule := ⟨.provisions, "产品和包装物的设计、制造，", "遵守", "国家有关清洁生产的规定", []⟩
theorem rule_31c67b253720_22 (e : Evidence) :
    review check_31c67b253720_22 e = .unmet ↔ gap check_31c67b253720_22 e :=
  gap_iff check_31c67b253720_22 e
example : tests check_31c67b253720_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第十一条（节选）　电梯的选型配置及电梯井道、底坑、机房、导轨支架预埋、备用电源等工程设计，应当符合国家、省有关规定和标准，
标准规范核对
-/
def check_fa6a11f072a8_11 : Rule := ⟨.technical, "电梯的选型配置及电梯井道、底坑、机房、导轨支架预埋、备用电源等工程设计，", "符合", "国家、省有关规定和标准", []⟩
theorem rule_fa6a11f072a8_11 (e : Evidence) :
    review check_fa6a11f072a8_11 e = .unmet ↔ gap check_fa6a11f072a8_11 e :=
  gap_iff check_fa6a11f072a8_11 e
example : tests check_fa6a11f072a8_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第十七条（节选）　既有住宅加装电梯应当遵循业主自愿、政府引导、保障安全的原则，
并列原则核对
-/
def check_fa6a11f072a8_17 : Rule := ⟨.principles, "既有住宅加装电梯", "遵循", "业主自愿", ["政府引导", "保障安全"]⟩
theorem rule_fa6a11f072a8_17 (e : Evidence) :
    review check_fa6a11f072a8_17 e = .unmet ↔ gap check_fa6a11f072a8_17 e :=
  gap_iff check_fa6a11f072a8_17 e
example : tests check_fa6a11f072a8_17 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第十一条（节选）　餐厨垃圾收集、运输和处置设施建设，应当符合餐厨垃圾治理规划和国家有关技术标准。
标准规范核对
-/
def check_d4c7f8dc6bba_11 : Rule := ⟨.technical, "餐厨垃圾收集、运输和处置设施建设，", "符合", "餐厨垃圾治理规划和国家有关技术标准", []⟩
theorem rule_d4c7f8dc6bba_11 (e : Evidence) :
    review check_d4c7f8dc6bba_11 e = .unmet ↔ gap check_d4c7f8dc6bba_11 e :=
  gap_iff check_d4c7f8dc6bba_11 e
example : tests check_d4c7f8dc6bba_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第二十一条（节选）　餐厨垃圾处置所采用的技术、设备，应当符合国家有关餐厨垃圾处置技术标准，
标准规范核对
-/
def check_d4c7f8dc6bba_21 : Rule := ⟨.technical, "餐厨垃圾处置所采用的技术、设备，", "符合", "国家有关餐厨垃圾处置技术标准", []⟩
theorem rule_d4c7f8dc6bba_21 (e : Evidence) :
    review check_d4c7f8dc6bba_21 e = .unmet ↔ gap check_d4c7f8dc6bba_21 e :=
  gap_iff check_d4c7f8dc6bba_21 e
example : tests check_d4c7f8dc6bba_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
