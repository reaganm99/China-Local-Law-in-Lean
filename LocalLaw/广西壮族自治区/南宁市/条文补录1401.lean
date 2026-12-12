import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第十四条（节选）　管理委员会及其工作人员，应当遵循依法、公开、公平、公正、便民、诚信和廉洁的原则，
并列原则核对
-/
def check_da0d7566ae59_14 : Rule := ⟨.principles, "管理委员会及其工作人员，", "遵循", "依法", ["公开", "公平", "公正", "便民", "诚信和廉洁"]⟩
theorem rule_da0d7566ae59_14 (e : Evidence) :
    review check_da0d7566ae59_14 e = .unmet ↔ gap check_da0d7566ae59_14 e :=
  gap_iff check_da0d7566ae59_14 e
example : tests check_da0d7566ae59_14 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第三条（节选）　会展业发展应当遵循市场主导、政府引导、公平竞争、行业自律的原则，
并列原则核对
-/
def check_b283db976a91_3 : Rule := ⟨.principles, "会展业发展", "遵循", "市场主导", ["政府引导", "公平竞争", "行业自律"]⟩
theorem rule_b283db976a91_3 (e : Evidence) :
    review check_b283db976a91_3 e = .unmet ↔ gap check_b283db976a91_3 e :=
  gap_iff check_b283db976a91_3 e
example : tests check_b283db976a91_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第二十三条（节选）　举办单位、参展单位需要搭设舞台、看台、灯光架、背景板等临时设施的，其设计、施工、监理应当符合有关法律、法规和标准、技术规范。
标准规范核对
-/
def check_b283db976a91_23 : Rule := ⟨.technical, "举办单位、参展单位需要搭设舞台、看台、灯光架、背景板等临时设施的，其设计、施工、监理", "符合", "有关法律、法规和标准、技术规范", []⟩
theorem rule_b283db976a91_23 (e : Evidence) :
    review check_b283db976a91_23 e = .unmet ↔ gap check_b283db976a91_23 e :=
  gap_iff check_b283db976a91_23 e
example : tests check_b283db976a91_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第四条（节选）　停车场管理应当坚持统筹规划、配套建设、规范管理、共治共享的原则。
并列原则核对
-/
def check_22daafd5699d_4 : Rule := ⟨.principles, "停车场管理", "坚持", "统筹规划", ["配套建设", "规范管理", "共治共享"]⟩
theorem rule_22daafd5699d_4 (e : Evidence) :
    review check_22daafd5699d_4 e = .unmet ↔ gap check_22daafd5699d_4 e :=
  gap_iff check_22daafd5699d_4 e
example : tests check_22daafd5699d_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第十五条（节选）　在公园内进行工程施工，应当遵守安全文明施工管理规定，
规定要求核对
-/
def check_53f630ee850d_15 : Rule := ⟨.provisions, "在公园内进行工程施工，", "遵守", "安全文明施工管理规定", []⟩
theorem rule_53f630ee850d_15 (e : Evidence) :
    review check_53f630ee850d_15 e = .unmet ↔ gap check_53f630ee850d_15 e :=
  gap_iff check_53f630ee850d_15 e
example : tests check_53f630ee850d_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文节选
第七条（节选）　农贸市场网点布局专项规划应当符合国土空间规划，
规划方案核对
-/
def check_2a2244430007_7 : Rule := ⟨.planning, "农贸市场网点布局专项规划", "符合", "国土空间规划", []⟩
theorem rule_2a2244430007_7 (e : Evidence) :
    review check_2a2244430007_7 e = .unmet ↔ gap check_2a2244430007_7 e :=
  gap_iff check_2a2244430007_7 e
example : tests check_2a2244430007_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第五条（节选）　本市出租汽车行业管理，应当遵循乘客为本、安全营运、适度发展、公平有序的原则。
并列原则核对
-/
def check_402b60b11e76_5 : Rule := ⟨.principles, "本市出租汽车行业管理，", "遵循", "乘客为本", ["安全营运", "适度发展", "公平有序"]⟩
theorem rule_402b60b11e76_5 (e : Evidence) :
    review check_402b60b11e76_5 e = .unmet ↔ gap check_402b60b11e76_5 e :=
  gap_iff check_402b60b11e76_5 e
example : tests check_402b60b11e76_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第五十条（节选）　生活垃圾处理场（含填埋场、站）等垃圾处理设施的设置应当符合城乡规划和环境保护的要求。
规定要求核对
-/
def check_51533e75f860_50 : Rule := ⟨.provisions, "生活垃圾处理场（含填埋场、站）等垃圾处理设施的设置", "符合", "城乡规划和环境保护的要求", []⟩
theorem rule_51533e75f860_50 (e : Evidence) :
    review check_51533e75f860_50 e = .unmet ↔ gap check_51533e75f860_50 e :=
  gap_iff check_51533e75f860_50 e
example : tests check_51533e75f860_50 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第十三条（节选）　排入公共污水管网的污水水质应当符合国家排放标准；
标准规范核对
-/
def check_67da9d6cf326_13 : Rule := ⟨.technical, "排入公共污水管网的污水水质", "符合", "国家排放标准", []⟩
theorem rule_67da9d6cf326_13 (e : Evidence) :
    review check_67da9d6cf326_13 e = .unmet ↔ gap check_67da9d6cf326_13 e :=
  gap_iff check_67da9d6cf326_13 e
example : tests check_67da9d6cf326_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第四条（节选）　湿地公园的保护管理，应当遵循全面保护、科学修复、合理利用、持续发展的原则。
并列原则核对
-/
def check_73f5c7c48a90_4 : Rule := ⟨.principles, "湿地公园的保护管理，", "遵循", "全面保护", ["科学修复", "合理利用", "持续发展"]⟩
theorem rule_73f5c7c48a90_4 (e : Evidence) :
    review check_73f5c7c48a90_4 e = .unmet ↔ gap check_73f5c7c48a90_4 e :=
  gap_iff check_73f5c7c48a90_4 e
example : tests check_73f5c7c48a90_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第二十九条（节选）　利用湿地公园的资源应当符合湿地公园相关规划，
规划方案核对
-/
def check_73f5c7c48a90_29 : Rule := ⟨.planning, "利用湿地公园的资源", "符合", "湿地公园相关规划", []⟩
theorem rule_73f5c7c48a90_29 (e : Evidence) :
    review check_73f5c7c48a90_29 e = .unmet ↔ gap check_73f5c7c48a90_29 e :=
  gap_iff check_73f5c7c48a90_29 e
example : tests check_73f5c7c48a90_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市居民生活用水二次供水管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
原文节选
第三条（节选）　居民生活用水二次供水应当遵循统筹规划、科学管理、安全卫生、节能环保的原则。
并列原则核对
-/
def check_add27807f3fc_3 : Rule := ⟨.principles, "居民生活用水二次供水", "遵循", "统筹规划", ["科学管理", "安全卫生", "节能环保"]⟩
theorem rule_add27807f3fc_3 (e : Evidence) :
    review check_add27807f3fc_3 e = .unmet ↔ gap check_add27807f3fc_3 e :=
  gap_iff check_add27807f3fc_3 e
example : tests check_add27807f3fc_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第二十七条（节选）　在古镇保护范围内的居民和从事住宿、餐饮、娱乐等经营活动的企业、个人，处置垃圾、排放污水和油烟应当符合国家和地方有关标准。
标准规范核对
-/
def check_7983f969d207_27 : Rule := ⟨.technical, "在古镇保护范围内的居民和从事住宿、餐饮、娱乐等经营活动的企业、个人，处置垃圾、排放污水和油烟", "符合", "国家和地方有关标准", []⟩
theorem rule_7983f969d207_27 (e : Evidence) :
    review check_7983f969d207_27 e = .unmet ↔ gap check_7983f969d207_27 e :=
  gap_iff check_7983f969d207_27 e
example : tests check_7983f969d207_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文节选
第三条（节选）　昆仑关的保护管理应当遵循科学规划、统筹管理、有效保护、合理利用的原则。
并列原则核对
-/
def check_7ffb79c0b015_3 : Rule := ⟨.principles, "昆仑关的保护管理", "遵循", "科学规划", ["统筹管理", "有效保护", "合理利用"]⟩
theorem rule_7ffb79c0b015_3 (e : Evidence) :
    review check_7ffb79c0b015_3 e = .unmet ↔ gap check_7ffb79c0b015_3 e :=
  gap_iff check_7ffb79c0b015_3 e
example : tests check_7ffb79c0b015_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第七条（节选）　在本市行政区域内销售以及办理注册登记、转入登记的机动车和非道路移动机械，应当符合国家规定的机动车、非道路移动机械阶段性排放标准。
标准规范核对
-/
def check_3e0acf13b01c_7 : Rule := ⟨.technical, "在本市行政区域内销售以及办理注册登记、转入登记的机动车和非道路移动机械，", "符合", "国家规定的机动车、非道路移动机械阶段性排放标准", []⟩
theorem rule_3e0acf13b01c_7 (e : Evidence) :
    review check_3e0acf13b01c_7 e = .unmet ↔ gap check_3e0acf13b01c_7 e :=
  gap_iff check_3e0acf13b01c_7 e
example : tests check_3e0acf13b01c_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第二十二条（节选）　公墓的建设必须符合国土空间规划，
规划方案核对
-/
def check_cb2c1575f409_22 : Rule := ⟨.planning, "公墓的建设", "符合", "国土空间规划", []⟩
theorem rule_cb2c1575f409_22 (e : Evidence) :
    review check_cb2c1575f409_22 e = .unmet ↔ gap check_cb2c1575f409_22 e :=
  gap_iff check_cb2c1575f409_22 e
example : tests check_cb2c1575f409_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第十条（节选）　校外学生托管场所应当符合消防安全要求。
规定要求核对
-/
def check_4ce3e9d15f02_10 : Rule := ⟨.provisions, "校外学生托管场所", "符合", "消防安全要求", []⟩
theorem rule_4ce3e9d15f02_10 (e : Evidence) :
    review check_4ce3e9d15f02_10 e = .unmet ↔ gap check_4ce3e9d15f02_10 e :=
  gap_iff check_4ce3e9d15f02_10 e
example : tests check_4ce3e9d15f02_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第三十一条（节选）　学校、托幼机构、校外托管机构和教育培训机构的设施设备以及教学、生活和活动等场所，应当符合国家有关卫生标准、规范。
规定要求核对
-/
def check_5c3f6b84805c_31 : Rule := ⟨.provisions, "学校、托幼机构、校外托管机构和教育培训机构的设施设备以及教学、生活和活动等场所，", "符合", "国家有关卫生标准、规范", []⟩
theorem rule_5c3f6b84805c_31 (e : Evidence) :
    review check_5c3f6b84805c_31 e = .unmet ↔ gap check_5c3f6b84805c_31 e :=
  gap_iff check_5c3f6b84805c_31 e
example : tests check_5c3f6b84805c_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第三十二条（节选）　食品生产经营应当符合食品安全标准，
标准规范核对
-/
def check_5c3f6b84805c_32 : Rule := ⟨.technical, "食品生产经营", "符合", "食品安全标准", []⟩
theorem rule_5c3f6b84805c_32 (e : Evidence) :
    review check_5c3f6b84805c_32 e = .unmet ↔ gap check_5c3f6b84805c_32 e :=
  gap_iff check_5c3f6b84805c_32 e
example : tests check_5c3f6b84805c_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第二十四条（节选）　本市各种机动车辆噪声排放，应当符合国家规定的在用机动车辆噪声排放标准。
标准规范核对
-/
def check_19822b9404c3_24 : Rule := ⟨.technical, "本市各种机动车辆噪声排放，", "符合", "国家规定的在用机动车辆噪声排放标准", []⟩
theorem rule_19822b9404c3_24 (e : Evidence) :
    review check_19822b9404c3_24 e = .unmet ↔ gap check_19822b9404c3_24 e :=
  gap_iff check_19822b9404c3_24 e
example : tests check_19822b9404c3_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第三十条（节选）　市、县（区）人民政府及其有关部门应当遵循节约资源、保护环境的原则，
并列原则核对
-/
def check_6a263c1c4962_30 : Rule := ⟨.principles, "市、县（区）人民政府及其有关部门", "遵循", "节约资源", ["保护环境"]⟩
theorem rule_6a263c1c4962_30 (e : Evidence) :
    review check_6a263c1c4962_30 e = .unmet ↔ gap check_6a263c1c4962_30 e :=
  gap_iff check_6a263c1c4962_30 e
example : tests check_6a263c1c4962_30 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第四条（节选）　湿地公园的保护、利用和管理，应当遵循保护优先、科学修复、合理利用、持续发展的原则。
并列原则核对
-/
def check_c5f3aacb4d97_4 : Rule := ⟨.principles, "湿地公园的保护、利用和管理，", "遵循", "保护优先", ["科学修复", "合理利用", "持续发展"]⟩
theorem rule_c5f3aacb4d97_4 (e : Evidence) :
    review check_c5f3aacb4d97_4 e = .unmet ↔ gap check_c5f3aacb4d97_4 e :=
  gap_iff check_c5f3aacb4d97_4 e
example : tests check_c5f3aacb4d97_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第二十八条（节选）　在湿地公园从事经营、服务的单位和个人，其经营场所和经营范围应当符合服务网点布局的规划，
规划方案核对
-/
def check_c5f3aacb4d97_28 : Rule := ⟨.planning, "在湿地公园从事经营、服务的单位和个人，其经营场所和经营范围", "符合", "服务网点布局的规划", []⟩
theorem rule_c5f3aacb4d97_28 (e : Evidence) :
    review check_c5f3aacb4d97_28 e = .unmet ↔ gap check_c5f3aacb4d97_28 e :=
  gap_iff check_c5f3aacb4d97_28 e
example : tests check_c5f3aacb4d97_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第十条（节选）　邕江滨水区域专项规划应当符合本市国土空间总体规划，
规划方案核对
-/
def check_720546f42490_10 : Rule := ⟨.planning, "邕江滨水区域专项规划", "符合", "本市国土空间总体规划", []⟩
theorem rule_720546f42490_10 (e : Evidence) :
    review check_720546f42490_10 e = .unmet ↔ gap check_720546f42490_10 e :=
  gap_iff check_720546f42490_10 e
example : tests check_720546f42490_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第十七条（节选）　体育运动等设施的设置和管理，应当符合相关技术规则和安全规范。
规定要求核对
-/
def check_720546f42490_17 : Rule := ⟨.provisions, "体育运动等设施的设置和管理，", "符合", "相关技术规则和安全规范", []⟩
theorem rule_720546f42490_17 (e : Evidence) :
    review check_720546f42490_17 e = .unmet ↔ gap check_720546f42490_17 e :=
  gap_iff check_720546f42490_17 e
example : tests check_720546f42490_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第十九条（节选）　饮用水水源保护区水质应当符合国家规定的标准。
标准规范核对
-/
def check_0c6ee43ad832_19 : Rule := ⟨.technical, "饮用水水源保护区水质", "符合", "国家规定的标准", []⟩
theorem rule_0c6ee43ad832_19 (e : Evidence) :
    review check_0c6ee43ad832_19 e = .unmet ↔ gap check_0c6ee43ad832_19 e :=
  gap_iff check_0c6ee43ad832_19 e
example : tests check_0c6ee43ad832_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第三条（节选）　茉莉花保护应当遵循政府引导、规范标准、品牌保护、传承发展的原则。
并列原则核对
-/
def check_849bde8cc364_3 : Rule := ⟨.principles, "茉莉花保护", "遵循", "政府引导", ["规范标准", "品牌保护", "传承发展"]⟩
theorem rule_849bde8cc364_3 (e : Evidence) :
    review check_849bde8cc364_3 e = .unmet ↔ gap check_849bde8cc364_3 e :=
  gap_iff check_849bde8cc364_3 e
example : tests check_849bde8cc364_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第十三条（节选）　新建、改建、扩建工业项目、行政办公及生活服务设施用地所占比例等各项指标应当符合国家有关要求。
规定要求核对
-/
def check_be165f0c0486_13 : Rule := ⟨.provisions, "新建、改建、扩建工业项目、行政办公及生活服务设施用地所占比例等各项指标", "符合", "国家有关要求", []⟩
theorem rule_be165f0c0486_13 (e : Evidence) :
    review check_be165f0c0486_13 e = .unmet ↔ gap check_be165f0c0486_13 e :=
  gap_iff check_be165f0c0486_13 e
example : tests check_be165f0c0486_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
