import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第四条（节选）　北京中轴线保护应当坚持统一规划、统筹管理、整体保护、合理利用的原则，
并列原则核对
-/
def check_b7cac74d8305_4 : Rule := ⟨.principles, "北京中轴线保护", "坚持", "统一规划", ["统筹管理", "整体保护", "合理利用"]⟩
theorem rule_b7cac74d8305_4 (e : Evidence) :
    review check_b7cac74d8305_4 e = .unmet ↔ gap check_b7cac74d8305_4 e :=
  gap_iff check_b7cac74d8305_4 e
example : tests check_b7cac74d8305_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第三条（节选）　北京历史文化名城保护应当坚持科学规划、分类管理、严格保护、合理利用、共治共享、区域协同的原则，
并列原则核对
-/
def check_dfbd274d6aa0_3 : Rule := ⟨.principles, "北京历史文化名城保护", "坚持", "科学规划", ["分类管理", "严格保护", "合理利用", "共治共享", "区域协同"]⟩
theorem rule_dfbd274d6aa0_3 (e : Evidence) :
    review check_dfbd274d6aa0_3 e = .unmet ↔ gap check_dfbd274d6aa0_3 e :=
  gap_iff check_dfbd274d6aa0_3 e
example : tests check_dfbd274d6aa0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第四十一条（节选）　在历史文化街区、名镇、名村和传统村落的建设控制地带内新建、改建、扩建建筑物、构筑物的，应当符合保护规划确定的建设控制要求，
规定要求核对
-/
def check_dfbd274d6aa0_41 : Rule := ⟨.provisions, "在历史文化街区、名镇、名村和传统村落的建设控制地带内新建、改建、扩建建筑物、构筑物的，", "符合", "保护规划确定的建设控制要求", []⟩
theorem rule_dfbd274d6aa0_41 (e : Evidence) :
    review check_dfbd274d6aa0_41 e = .unmet ↔ gap check_dfbd274d6aa0_41 e :=
  gap_iff check_dfbd274d6aa0_41 e
example : tests check_dfbd274d6aa0_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第三条（节选）　本市专利工作应当遵循激励创新、合理运用、依法保护、科学管理、完善服务的原则。
并列原则核对
-/
def check_a8bf81800eda_3 : Rule := ⟨.principles, "本市专利工作", "遵循", "激励创新", ["合理运用", "依法保护", "科学管理", "完善服务"]⟩
theorem rule_a8bf81800eda_3 (e : Evidence) :
    review check_a8bf81800eda_3 e = .unmet ↔ gap check_a8bf81800eda_3 e :=
  gap_iff check_a8bf81800eda_3 e
example : tests check_a8bf81800eda_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第九条（节选）　学校举办者为学校配备的教育教学和生活设施应当符合安全标准。
标准规范核对
-/
def check_d83eea7a6cd1_9 : Rule := ⟨.technical, "学校举办者为学校配备的教育教学和生活设施", "符合", "安全标准", []⟩
theorem rule_d83eea7a6cd1_9 (e : Evidence) :
    review check_d83eea7a6cd1_9 e = .unmet ↔ gap check_d83eea7a6cd1_9 e :=
  gap_iff check_d83eea7a6cd1_9 e
example : tests check_d83eea7a6cd1_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第八条（节选）　编制村庄规划应当坚持尊重农民意愿、方便群众生产生活、保持乡村功能和特色的原则，
并列原则核对
-/
def check_9233738b5baf_8 : Rule := ⟨.principles, "编制村庄规划", "坚持", "尊重农民意愿", ["方便群众生产生活", "保持乡村功能和特色"]⟩
theorem rule_9233738b5baf_8 (e : Evidence) :
    review check_9233738b5baf_8 e = .unmet ↔ gap check_9233738b5baf_8 e :=
  gap_iff check_9233738b5baf_8 e
example : tests check_9233738b5baf_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第十三条（节选）　代表提出建议、批评和意见，应当遵守相关法律规定，
规定要求核对
-/
def check_c744bcdb48a6_13 : Rule := ⟨.provisions, "代表提出建议、批评和意见，", "遵守", "相关法律规定", []⟩
theorem rule_c744bcdb48a6_13 (e : Evidence) :
    review check_c744bcdb48a6_13 e = .unmet ↔ gap check_c744bcdb48a6_13 e :=
  gap_iff check_c744bcdb48a6_13 e
example : tests check_c744bcdb48a6_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第二十七条（节选）　办理代表建议、批评和意见应当遵守国家有关保密的规定，
规定要求核对
-/
def check_c744bcdb48a6_27 : Rule := ⟨.provisions, "办理代表建议、批评和意见", "遵守", "国家有关保密的规定", []⟩
theorem rule_c744bcdb48a6_27 (e : Evidence) :
    review check_c744bcdb48a6_27 e = .unmet ↔ gap check_c744bcdb48a6_27 e :=
  gap_iff check_c744bcdb48a6_27 e
example : tests check_c744bcdb48a6_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第二十六条（节选）　设置游乐设施必须符合国家和本市有关技术、安全标准和规定。
规定要求核对
-/
def check_ddf273c16e37_26 : Rule := ⟨.provisions, "设置游乐设施", "符合", "国家和本市有关技术、安全标准和规定", []⟩
theorem rule_ddf273c16e37_26 (e : Evidence) :
    review check_ddf273c16e37_26 e = .unmet ↔ gap check_ddf273c16e37_26 e :=
  gap_iff check_ddf273c16e37_26 e
example : tests check_ddf273c16e37_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第三条（节选）　本市公路的发展应当遵循全面规划、城乡统筹、节约资源、安全环保、科学管理和保障畅通的原则。
并列原则核对
-/
def check_45c91a7b44e6_3 : Rule := ⟨.principles, "本市公路的发展", "遵循", "全面规划", ["城乡统筹", "节约资源", "安全环保", "科学管理和保障畅通"]⟩
theorem rule_45c91a7b44e6_3 (e : Evidence) :
    review check_45c91a7b44e6_3 e = .unmet ↔ gap check_45c91a7b44e6_3 e :=
  gap_iff check_45c91a7b44e6_3 e
example : tests check_45c91a7b44e6_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第六条（节选）　公路规划与建设应当坚持节约用地、保护环境的原则。
并列原则核对
-/
def check_45c91a7b44e6_6 : Rule := ⟨.principles, "公路规划与建设", "坚持", "节约用地", ["保护环境"]⟩
theorem rule_45c91a7b44e6_6 (e : Evidence) :
    review check_45c91a7b44e6_6 e = .unmet ↔ gap check_45c91a7b44e6_6 e :=
  gap_iff check_45c91a7b44e6_6 e
example : tests check_45c91a7b44e6_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第三十九条（节选）　本市收费公路的设立，应当符合本市公路规划，
规划方案核对
-/
def check_45c91a7b44e6_39 : Rule := ⟨.planning, "本市收费公路的设立，", "符合", "本市公路规划", []⟩
theorem rule_45c91a7b44e6_39 (e : Evidence) :
    review check_45c91a7b44e6_39 e = .unmet ↔ gap check_45c91a7b44e6_39 e :=
  gap_iff check_45c91a7b44e6_39 e
example : tests check_45c91a7b44e6_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第三十一条（节选）　医院、商场等公共场所和居住区的坡道、楼梯扶手、电梯等与老年人日常生活密切相关的生活服务设施的改造，应当符合无障碍设施工程建设标准。
标准规范核对
-/
def check_a5d1e412c3da_31 : Rule := ⟨.technical, "医院、商场等公共场所和居住区的坡道、楼梯扶手、电梯等与老年人日常生活密切相关的生活服务设施的改造，", "符合", "无障碍设施工程建设标准", []⟩
theorem rule_a5d1e412c3da_31 (e : Evidence) :
    review check_a5d1e412c3da_31 e = .unmet ↔ gap check_a5d1e412c3da_31 e :=
  gap_iff check_a5d1e412c3da_31 e
example : tests check_a5d1e412c3da_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第十六条（节选）　销售、使用的农业机械产品，应当符合本市相关环保要求。
规定要求核对
-/
def check_7a1870422274_16 : Rule := ⟨.provisions, "销售、使用的农业机械产品，", "符合", "本市相关环保要求", []⟩
theorem rule_7a1870422274_16 (e : Evidence) :
    review check_7a1870422274_16 e = .unmet ↔ gap check_7a1870422274_16 e :=
  gap_iff check_7a1870422274_16 e
example : tests check_7a1870422274_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第十八条（节选）　农业机械维修者应当执行国家有关技术标准、规范，
规定要求核对
-/
def check_7a1870422274_18 : Rule := ⟨.provisions, "农业机械维修者", "执行", "国家有关技术标准、规范", []⟩
theorem rule_7a1870422274_18 (e : Evidence) :
    review check_7a1870422274_18 e = .unmet ↔ gap check_7a1870422274_18 e :=
  gap_iff check_7a1870422274_18 e
example : tests check_7a1870422274_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第四条（节选）　本市出租汽车行业的发展和管理应当遵循统一管理、协调发展、公平竞争、方便群众的原则。
并列原则核对
-/
def check_c78ade3f8e20_4 : Rule := ⟨.principles, "本市出租汽车行业的发展和管理", "遵循", "统一管理", ["协调发展", "公平竞争", "方便群众"]⟩
theorem rule_c78ade3f8e20_4 (e : Evidence) :
    review check_c78ade3f8e20_4 e = .unmet ↔ gap check_c78ade3f8e20_4 e :=
  gap_iff check_c78ade3f8e20_4 e
example : tests check_c78ade3f8e20_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第十八条（节选）　建设需要取水的地热能开发利用项目，应当遵守国家和本市地下水、地热资源管理的有关规定。
规定要求核对
-/
def check_b70f2588d1a3_18 : Rule := ⟨.provisions, "建设需要取水的地热能开发利用项目，", "遵守", "国家和本市地下水、地热资源管理的有关规定", []⟩
theorem rule_b70f2588d1a3_18 (e : Evidence) :
    review check_b70f2588d1a3_18 e = .unmet ↔ gap check_b70f2588d1a3_18 e :=
  gap_iff check_b70f2588d1a3_18 e
example : tests check_b70f2588d1a3_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第二十七条（节选）　司法鉴定机构开展司法鉴定活动收取鉴定费和其他相关费用应当符合司法鉴定收费管理的规定，
规定要求核对
-/
def check_366595abd7c7_27 : Rule := ⟨.provisions, "司法鉴定机构开展司法鉴定活动收取鉴定费和其他相关费用", "符合", "司法鉴定收费管理的规定", []⟩
theorem rule_366595abd7c7_27 (e : Evidence) :
    review check_366595abd7c7_27 e = .unmet ↔ gap check_366595abd7c7_27 e :=
  gap_iff check_366595abd7c7_27 e
example : tests check_366595abd7c7_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第三条（节选）　国际交往语言环境建设应当遵守《中华人民共和国国家通用语言文字法》的规定，
规定要求核对
-/
def check_e7e0c051a5c6_3 : Rule := ⟨.provisions, "国际交往语言环境建设", "遵守", "《中华人民共和国国家通用语言文字法》的规定", []⟩
theorem rule_e7e0c051a5c6_3 (e : Evidence) :
    review check_e7e0c051a5c6_3 e = .unmet ↔ gap check_e7e0c051a5c6_3 e :=
  gap_iff check_e7e0c051a5c6_3 e
example : tests check_e7e0c051a5c6_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第三十四条（节选）　外语标识的设置、使用涉及地名和道路交通标志的，还应当执行国家及本市关于地名和道路交通标志管理的规定。
规定要求核对
-/
def check_e7e0c051a5c6_34 : Rule := ⟨.provisions, "外语标识的设置、使用涉及地名和道路交通标志的，还", "执行", "国家及本市关于地名和道路交通标志管理的规定", []⟩
theorem rule_e7e0c051a5c6_34 (e : Evidence) :
    review check_e7e0c051a5c6_34 e = .unmet ↔ gap check_e7e0c051a5c6_34 e :=
  gap_iff check_e7e0c051a5c6_34 e
example : tests check_e7e0c051a5c6_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第三十六条（节选）　图书馆的数字化、网络化、自动化建设必须遵循统一的技术标准。
标准规范核对
-/
def check_f4d13b260f20_36 : Rule := ⟨.technical, "图书馆的数字化、网络化、自动化建设", "遵循", "统一的技术标准", []⟩
theorem rule_f4d13b260f20_36 (e : Evidence) :
    review check_f4d13b260f20_36 e = .unmet ↔ gap check_f4d13b260f20_36 e :=
  gap_iff check_f4d13b260f20_36 e
example : tests check_f4d13b260f20_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第三条（节选）　本市地方金融监督管理应当遵循严格准入、审慎、协同、防控风险的原则，
并列原则核对
-/
def check_29dd9e4fd8af_3 : Rule := ⟨.principles, "本市地方金融监督管理", "遵循", "严格准入", ["审慎", "协同", "防控风险"]⟩
theorem rule_29dd9e4fd8af_3 (e : Evidence) :
    review check_29dd9e4fd8af_3 e = .unmet ↔ gap check_29dd9e4fd8af_3 e :=
  gap_iff check_29dd9e4fd8af_3 e
example : tests check_29dd9e4fd8af_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第十一条（节选）　各项建设活动应当符合经依法批准的城乡规划。
规划方案核对
-/
def check_6265f046b122_11 : Rule := ⟨.planning, "各项建设活动", "符合", "经依法批准的城乡规划", []⟩
theorem rule_6265f046b122_11 (e : Evidence) :
    review check_6265f046b122_11 e = .unmet ↔ gap check_6265f046b122_11 e :=
  gap_iff check_6265f046b122_11 e
example : tests check_6265f046b122_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第二十九条（节选）　本市依法实行规划许可制度，各项建设用地和建设工程应当符合城乡规划，
规划方案核对
-/
def check_6265f046b122_29 : Rule := ⟨.planning, "本市依法实行规划许可制度，各项建设用地和建设工程", "符合", "城乡规划", []⟩
theorem rule_6265f046b122_29 (e : Evidence) :
    review check_6265f046b122_29 e = .unmet ↔ gap check_6265f046b122_29 e :=
  gap_iff check_6265f046b122_29 e
example : tests check_6265f046b122_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第二十七条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当遵守国家和本市规定的大气污染物排放和控制标准，
标准规范核对
-/
def check_070b03337fb1_27 : Rule := ⟨.technical, "向大气排放污染物的企业事业单位和其他生产经营者，", "遵守", "国家和本市规定的大气污染物排放和控制标准", []⟩
theorem rule_070b03337fb1_27 (e : Evidence) :
    review check_070b03337fb1_27 e = .unmet ↔ gap check_070b03337fb1_27 e :=
  gap_iff check_070b03337fb1_27 e
example : tests check_070b03337fb1_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第三十七条（节选）　公民负有依法保护大气环境的义务，应当遵守大气污染防治法律法规，
规定要求核对
-/
def check_070b03337fb1_37 : Rule := ⟨.provisions, "公民负有依法保护大气环境的义务，", "遵守", "大气污染防治法律法规", []⟩
theorem rule_070b03337fb1_37 (e : Evidence) :
    review check_070b03337fb1_37 e = .unmet ↔ gap check_070b03337fb1_37 e :=
  gap_iff check_070b03337fb1_37 e
example : tests check_070b03337fb1_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第六十六条（节选）　在用机动车应当符合本市机动车排放标准，
标准规范核对
-/
def check_070b03337fb1_66 : Rule := ⟨.technical, "在用机动车", "符合", "本市机动车排放标准", []⟩
theorem rule_070b03337fb1_66 (e : Evidence) :
    review check_070b03337fb1_66 e = .unmet ↔ gap check_070b03337fb1_66 e :=
  gap_iff check_070b03337fb1_66 e
example : tests check_070b03337fb1_66 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第七十四条（节选）　在用非道路移动机械向大气排放污染物，应当符合本市规定的排放标准。
标准规范核对
-/
def check_070b03337fb1_74 : Rule := ⟨.technical, "在用非道路移动机械向大气排放污染物，", "符合", "本市规定的排放标准", []⟩
theorem rule_070b03337fb1_74 (e : Evidence) :
    review check_070b03337fb1_74 e = .unmet ↔ gap check_070b03337fb1_74 e :=
  gap_iff check_070b03337fb1_74 e
example : tests check_070b03337fb1_74 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第三十八条（节选）　本市依法保护和管理外国人的宗教活动，外国人进行宗教活动应当遵守有关境内外国人宗教活动管理的法律、法规、规章及国家和本市有关规定。
规定要求核对
-/
def check_30bb351ee42a_38 : Rule := ⟨.provisions, "本市依法保护和管理外国人的宗教活动，外国人进行宗教活动", "遵守", "有关境内外国人宗教活动管理的法律、法规、规章及国家和本市有关规定", []⟩
theorem rule_30bb351ee42a_38 (e : Evidence) :
    review check_30bb351ee42a_38 e = .unmet ↔ gap check_30bb351ee42a_38 e :=
  gap_iff check_30bb351ee42a_38 e
example : tests check_30bb351ee42a_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国国家通用语言文字法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97
原文节选
第十四条（节选）　信息处理和信息技术产品中使用的国家通用语言文字应当符合国家的规范和标准。
标准规范核对
-/
def check_99d9be40e227_14 : Rule := ⟨.technical, "信息处理和信息技术产品中使用的国家通用语言文字", "符合", "国家的规范和标准", []⟩
theorem rule_99d9be40e227_14 (e : Evidence) :
    review check_99d9be40e227_14 e = .unmet ↔ gap check_99d9be40e227_14 e :=
  gap_iff check_99d9be40e227_14 e
example : tests check_99d9be40e227_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第四条（节选）　本市民办教育事业应当坚持适应需求、适度规模、优化结构、提高质量的原则，
并列原则核对
-/
def check_637859406bb9_4 : Rule := ⟨.principles, "本市民办教育事业", "坚持", "适应需求", ["适度规模", "优化结构", "提高质量"]⟩
theorem rule_637859406bb9_4 (e : Evidence) :
    review check_637859406bb9_4 e = .unmet ↔ gap check_637859406bb9_4 e :=
  gap_iff check_637859406bb9_4 e
example : tests check_637859406bb9_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第十六条（节选）　民办学校的名称应当符合有关法律、行政法规的规定，
规定要求核对
-/
def check_637859406bb9_16 : Rule := ⟨.provisions, "民办学校的名称", "符合", "有关法律、行政法规的规定", []⟩
theorem rule_637859406bb9_16 (e : Evidence) :
    review check_637859406bb9_16 e = .unmet ↔ gap check_637859406bb9_16 e :=
  gap_iff check_637859406bb9_16 e
example : tests check_637859406bb9_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第十七条（节选）　民办学校发布招生简章和广告应当符合法律、法规的规定，
规定要求核对
-/
def check_637859406bb9_17 : Rule := ⟨.provisions, "民办学校发布招生简章和广告", "符合", "法律、法规的规定", []⟩
theorem rule_637859406bb9_17 (e : Evidence) :
    review check_637859406bb9_17 e = .unmet ↔ gap check_637859406bb9_17 e :=
  gap_iff check_637859406bb9_17 e
example : tests check_637859406bb9_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第六条（节选）　从事气象业务活动，应当遵守国家和本市制定的气象技术标准、规范和规程。
标准规范核对
-/
def check_de0bb4aa3ade_6 : Rule := ⟨.technical, "从事气象业务活动，", "遵守", "国家和本市制定的气象技术标准、规范和规程", []⟩
theorem rule_de0bb4aa3ade_6 (e : Evidence) :
    review check_de0bb4aa3ade_6 e = .unmet ↔ gap check_de0bb4aa3ade_6 e :=
  gap_iff check_de0bb4aa3ade_6 e
example : tests check_de0bb4aa3ade_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第二十九条（节选）　雷电防护装置的设计、施工、竣工验收和检测应当执行国家和本市有关规定。
规定要求核对
-/
def check_de0bb4aa3ade_29 : Rule := ⟨.provisions, "雷电防护装置的设计、施工、竣工验收和检测", "执行", "国家和本市有关规定", []⟩
theorem rule_de0bb4aa3ade_29 (e : Evidence) :
    review check_de0bb4aa3ade_29 e = .unmet ↔ gap check_de0bb4aa3ade_29 e :=
  gap_iff check_de0bb4aa3ade_29 e
example : tests check_de0bb4aa3ade_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第十一条（节选）　水资源开发、利用、节约、保护以及城镇建设、经济开发区建设和其他重大建设项目的开发建设，必须符合流域综合规划和区域综合规划。
规划方案核对
-/
def check_2799126a165f_11 : Rule := ⟨.planning, "水资源开发、利用、节约、保护以及城镇建设、经济开发区建设和其他重大建设项目的开发建设，", "符合", "流域综合规划和区域综合规划", []⟩
theorem rule_2799126a165f_11 (e : Evidence) :
    review check_2799126a165f_11 e = .unmet ↔ gap check_2799126a165f_11 e :=
  gap_iff check_2799126a165f_11 e
example : tests check_2799126a165f_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第十五条（节选）　地下水开发、利用应当遵循总量控制、分层取水、采补平衡的原则，
并列原则核对
-/
def check_2799126a165f_15 : Rule := ⟨.principles, "地下水开发、利用", "遵循", "总量控制", ["分层取水", "采补平衡"]⟩
theorem rule_2799126a165f_15 (e : Evidence) :
    review check_2799126a165f_15 e = .unmet ↔ gap check_2799126a165f_15 e :=
  gap_iff check_2799126a165f_15 e
example : tests check_2799126a165f_15 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第三条（节选）　本市道路交通安全工作，应当遵循依法管理、方便群众的原则，
并列原则核对
-/
def check_b63be49b9f98_3 : Rule := ⟨.principles, "本市道路交通安全工作，", "遵循", "依法管理", ["方便群众"]⟩
theorem rule_b63be49b9f98_3 (e : Evidence) :
    review check_b63be49b9f98_3 e = .unmet ↔ gap check_b63be49b9f98_3 e :=
  gap_iff check_b63be49b9f98_3 e
example : tests check_b63be49b9f98_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第二十六条（节选）　道路交通标志、标线的设置，应当符合道路交通安全、畅通的要求和国家标准，
标准规范核对
-/
def check_b63be49b9f98_26 : Rule := ⟨.technical, "道路交通标志、标线的设置，", "符合", "道路交通安全、畅通的要求和国家标准", []⟩
theorem rule_b63be49b9f98_26 (e : Evidence) :
    review check_b63be49b9f98_26 e = .unmet ↔ gap check_b63be49b9f98_26 e :=
  gap_iff check_b63be49b9f98_26 e
example : tests check_b63be49b9f98_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第二十八条（节选）　公共停车场建设工程的设计，应当符合国家和本市的设计标准和规范。
规定要求核对
-/
def check_b63be49b9f98_28 : Rule := ⟨.provisions, "公共停车场建设工程的设计，", "符合", "国家和本市的设计标准和规范", []⟩
theorem rule_b63be49b9f98_28 (e : Evidence) :
    review check_b63be49b9f98_28 e = .unmet ↔ gap check_b63be49b9f98_28 e :=
  gap_iff check_b63be49b9f98_28 e
example : tests check_b63be49b9f98_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国防震减灾法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
原文节选
第二条（节选）　在本市行政区域内进行防震减灾活动，应当遵守相关法律、行政法规及本规定。
规定要求核对
-/
def check_a031177a6e8e_2 : Rule := ⟨.provisions, "在本市行政区域内进行防震减灾活动，", "遵守", "相关法律、行政法规及本规定", []⟩
theorem rule_a031177a6e8e_2 (e : Evidence) :
    review check_a031177a6e8e_2 e = .unmet ↔ gap check_a031177a6e8e_2 e :=
  gap_iff check_a031177a6e8e_2 e
example : tests check_a031177a6e8e_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文节选
第四条（节选）　小规模食品生产经营活动应当符合法律、法规和国家、本市规定的与其生产经营规模、条件相适应的食品安全要求。
规定要求核对
-/
def check_02061cc0a627_4 : Rule := ⟨.provisions, "小规模食品生产经营活动", "符合", "法律、法规和国家、本市规定的与其生产经营规模、条件相适应的食品安全要求", []⟩
theorem rule_02061cc0a627_4 (e : Evidence) :
    review check_02061cc0a627_4 e = .unmet ↔ gap check_02061cc0a627_4 e :=
  gap_iff check_02061cc0a627_4 e
example : tests check_02061cc0a627_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第五十四条（节选）　建设生活垃圾等废弃物处理设施，应当符合环境保护的要求和技术标准。
标准规范核对
-/
def check_eece1816ecf7_54 : Rule := ⟨.technical, "建设生活垃圾等废弃物处理设施，", "符合", "环境保护的要求和技术标准", []⟩
theorem rule_eece1816ecf7_54 (e : Evidence) :
    review check_eece1816ecf7_54 e = .unmet ↔ gap check_eece1816ecf7_54 e :=
  gap_iff check_eece1816ecf7_54 e
example : tests check_eece1816ecf7_54 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第四十四条（节选）　本市支持志愿服务组织依法跨行政区域开展志愿服务，在其他行政区域开展志愿服务活动时应当遵守国家和当地的相关规定。
规定要求核对
-/
def check_1c2eccfbe339_44 : Rule := ⟨.provisions, "本市支持志愿服务组织依法跨行政区域开展志愿服务，在其他行政区域开展志愿服务活动时", "遵守", "国家和当地的相关规定", []⟩
theorem rule_1c2eccfbe339_44 (e : Evidence) :
    review check_1c2eccfbe339_44 e = .unmet ↔ gap check_1c2eccfbe339_44 e :=
  gap_iff check_1c2eccfbe339_44 e
example : tests check_1c2eccfbe339_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第三条（节选）　设置户外广告设施、牌匾标识和标语宣传品应当遵守法律、法规、规章以及国家和本市的相关规划、技术标准和规范，
规定要求核对
-/
def check_a7be32fafc73_3 : Rule := ⟨.provisions, "设置户外广告设施、牌匾标识和标语宣传品", "遵守", "法律、法规、规章以及国家和本市的相关规划、技术标准和规范", []⟩
theorem rule_a7be32fafc73_3 (e : Evidence) :
    review check_a7be32fafc73_3 e = .unmet ↔ gap check_a7be32fafc73_3 e :=
  gap_iff check_a7be32fafc73_3 e
example : tests check_a7be32fafc73_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第三十四条（节选）　在机动车和非机动车车身喷涂、粘贴本单位名称、企业标志、电话、地址、网址等标识的，应当符合本市车身标识设置管理规范要求，
规定要求核对
-/
def check_a7be32fafc73_34 : Rule := ⟨.provisions, "在机动车和非机动车车身喷涂、粘贴本单位名称、企业标志、电话、地址、网址等标识的，", "符合", "本市车身标识设置管理规范要求", []⟩
theorem rule_a7be32fafc73_34 (e : Evidence) :
    review check_a7be32fafc73_34 e = .unmet ↔ gap check_a7be32fafc73_34 e :=
  gap_iff check_a7be32fafc73_34 e
example : tests check_a7be32fafc73_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第三条（节选）　促进数字经济发展应当遵循创新驱动、融合发展、普惠共享、安全有序、协同共治的原则。
并列原则核对
-/
def check_38d40b066a52_3 : Rule := ⟨.principles, "促进数字经济发展", "遵循", "创新驱动", ["融合发展", "普惠共享", "安全有序", "协同共治"]⟩
theorem rule_38d40b066a52_3 (e : Evidence) :
    review check_38d40b066a52_3 e = .unmet ↔ gap check_38d40b066a52_3 e :=
  gap_iff check_38d40b066a52_3 e
example : tests check_38d40b066a52_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第四条（节选）　本市开发利用旅游资源，应当遵循规划先行、保护优先、有序开发、永续利用的原则。
并列原则核对
-/
def check_4c578a87a59e_4 : Rule := ⟨.principles, "本市开发利用旅游资源，", "遵循", "规划先行", ["保护优先", "有序开发", "永续利用"]⟩
theorem rule_4c578a87a59e_4 (e : Evidence) :
    review check_4c578a87a59e_4 e = .unmet ↔ gap check_4c578a87a59e_4 e :=
  gap_iff check_4c578a87a59e_4 e
example : tests check_4c578a87a59e_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第九条（节选）　新建、扩建和改建道路、公共建筑、公共交通设施、居住建筑、居住区，应当符合无障碍设施工程建设标准。
标准规范核对
-/
def check_79c697495497_9 : Rule := ⟨.technical, "新建、扩建和改建道路、公共建筑、公共交通设施、居住建筑、居住区，", "符合", "无障碍设施工程建设标准", []⟩
theorem rule_79c697495497_9 (e : Evidence) :
    review check_79c697495497_9 e = .unmet ↔ gap check_79c697495497_9 e :=
  gap_iff check_79c697495497_9 e
example : tests check_79c697495497_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第十一条（节选）　规划自然资源部门审核建设工程设计方案，应当执行无障碍设施工程建设标准，
标准规范核对
-/
def check_79c697495497_11 : Rule := ⟨.technical, "规划自然资源部门审核建设工程设计方案，", "执行", "无障碍设施工程建设标准", []⟩
theorem rule_79c697495497_11 (e : Evidence) :
    review check_79c697495497_11 e = .unmet ↔ gap check_79c697495497_11 e :=
  gap_iff check_79c697495497_11 e
example : tests check_79c697495497_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第二十二条（节选）　政府及其部门、公共服务机构提供的移动互联网应用，应当符合相关无障碍设计的国家标准，
标准规范核对
-/
def check_79c697495497_22 : Rule := ⟨.technical, "政府及其部门、公共服务机构提供的移动互联网应用，", "符合", "相关无障碍设计的国家标准", []⟩
theorem rule_79c697495497_22 (e : Evidence) :
    review check_79c697495497_22 e = .unmet ↔ gap check_79c697495497_22 e :=
  gap_iff check_79c697495497_22 e
example : tests check_79c697495497_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第二十条（节选）　设置停车设施，应当符合国家和本市停车设施设置标准和设计规范，
标准规范核对
-/
def check_68a446d89fc1_20 : Rule := ⟨.technical, "设置停车设施，", "符合", "国家和本市停车设施设置标准和设计规范", []⟩
theorem rule_68a446d89fc1_20 (e : Evidence) :
    review check_68a446d89fc1_20 e = .unmet ↔ gap check_68a446d89fc1_20 e :=
  gap_iff check_68a446d89fc1_20 e
example : tests check_68a446d89fc1_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第十条（节选）　在本市销售的机动车和非道路移动机械的发动机、污染控制装置、车载排放诊断系统、远程排放管理车载终端等设备和装置应当符合相关环保标准。
标准规范核对
-/
def check_bb673a918136_10 : Rule := ⟨.technical, "在本市销售的机动车和非道路移动机械的发动机、污染控制装置、车载排放诊断系统、远程排放管理车载终端等设备和装置", "符合", "相关环保标准", []⟩
theorem rule_bb673a918136_10 (e : Evidence) :
    review check_bb673a918136_10 e = .unmet ↔ gap check_bb673a918136_10 e :=
  gap_iff check_bb673a918136_10 e
example : tests check_bb673a918136_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第十五条（节选）　殡仪服务收费应当执行国家和本市的有关规定。
规定要求核对
-/
def check_fcc798a40ffb_15 : Rule := ⟨.provisions, "殡仪服务收费", "执行", "国家和本市的有关规定", []⟩
theorem rule_fcc798a40ffb_15 (e : Evidence) :
    review check_fcc798a40ffb_15 e = .unmet ↔ gap check_fcc798a40ffb_15 e :=
  gap_iff check_fcc798a40ffb_15 e
example : tests check_fcc798a40ffb_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第二十四条（节选）　水土保持方案应当执行国家和本市有关技术标准。
标准规范核对
-/
def check_59c897e1fced_24 : Rule := ⟨.technical, "水土保持方案", "执行", "国家和本市有关技术标准", []⟩
theorem rule_59c897e1fced_24 (e : Evidence) :
    review check_59c897e1fced_24 e = .unmet ↔ gap check_59c897e1fced_24 e :=
  gap_iff check_59c897e1fced_24 e
example : tests check_59c897e1fced_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第十九条（节选）　在永定河流域建设跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线、取水、排水等工程设施，应当符合防洪标准和其他技术要求，
标准规范核对
-/
def check_a1d28a3cc3d7_19 : Rule := ⟨.technical, "在永定河流域建设跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线、取水、排水等工程设施，", "符合", "防洪标准和其他技术要求", []⟩
theorem rule_a1d28a3cc3d7_19 (e : Evidence) :
    review check_a1d28a3cc3d7_19 e = .unmet ↔ gap check_a1d28a3cc3d7_19 e :=
  gap_iff check_a1d28a3cc3d7_19 e
example : tests check_a1d28a3cc3d7_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第十二条（节选）　测制本市地形图，应当执行国家和本市地形图基本比例尺系列和分幅标准。
标准规范核对
-/
def check_c48ba73bd3a9_12 : Rule := ⟨.technical, "测制本市地形图，", "执行", "国家和本市地形图基本比例尺系列和分幅标准", []⟩
theorem rule_c48ba73bd3a9_12 (e : Evidence) :
    review check_c48ba73bd3a9_12 e = .unmet ↔ gap check_c48ba73bd3a9_12 e :=
  gap_iff check_c48ba73bd3a9_12 e
example : tests check_c48ba73bd3a9_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第三十八条（节选）　确需设置在同一建筑物内的，应当符合国家和本市工程建设消防技术标准，
标准规范核对
-/
def check_e9ae54ac125c_38 : Rule := ⟨.technical, "确需设置在同一建筑物内的，", "符合", "国家和本市工程建设消防技术标准", []⟩
theorem rule_e9ae54ac125c_38 (e : Evidence) :
    review check_e9ae54ac125c_38 e = .unmet ↔ gap check_e9ae54ac125c_38 e :=
  gap_iff check_e9ae54ac125c_38 e
example : tests check_e9ae54ac125c_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第四十三条（节选）　村民自建住宅应当符合农村消防规划，
规划方案核对
-/
def check_e9ae54ac125c_43 : Rule := ⟨.planning, "村民自建住宅", "符合", "农村消防规划", []⟩
theorem rule_e9ae54ac125c_43 (e : Evidence) :
    review check_e9ae54ac125c_43 e = .unmet ↔ gap check_e9ae54ac125c_43 e :=
  gap_iff check_e9ae54ac125c_43 e
example : tests check_e9ae54ac125c_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第十条（节选）　湿地保护发展规划应当符合本市国民经济和社会发展规划、城乡规划、土地利用总体规划和主体功能区规划，
规划方案核对
-/
def check_89753a224609_10 : Rule := ⟨.planning, "湿地保护发展规划", "符合", "本市国民经济和社会发展规划、城乡规划、土地利用总体规划和主体功能区规划", []⟩
theorem rule_89753a224609_10 (e : Evidence) :
    review check_89753a224609_10 e = .unmet ↔ gap check_89753a224609_10 e :=
  gap_iff check_89753a224609_10 e
example : tests check_89753a224609_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第二十五条（节选）　利用列入名录的湿地从事生态展示、科普教育、生态旅游等活动，应当符合湿地保护发展规划，
规划方案核对
-/
def check_89753a224609_25 : Rule := ⟨.planning, "利用列入名录的湿地从事生态展示、科普教育、生态旅游等活动，", "符合", "湿地保护发展规划", []⟩
theorem rule_89753a224609_25 (e : Evidence) :
    review check_89753a224609_25 e = .unmet ↔ gap check_89753a224609_25 e :=
  gap_iff check_89753a224609_25 e
example : tests check_89753a224609_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第八条（节选）　新建、改建和扩建燃气管网和场站，应当符合燃气发展规划。
规划方案核对
-/
def check_5f15951357a5_8 : Rule := ⟨.planning, "新建、改建和扩建燃气管网和场站，", "符合", "燃气发展规划", []⟩
theorem rule_5f15951357a5_8 (e : Evidence) :
    review check_5f15951357a5_8 e = .unmet ↔ gap check_5f15951357a5_8 e :=
  gap_iff check_5f15951357a5_8 e
example : tests check_5f15951357a5_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第九条（节选）　燃气供应方案应当符合燃气发展规划要求。
规划方案核对
-/
def check_5f15951357a5_9 : Rule := ⟨.planning, "燃气供应方案", "符合", "燃气发展规划要求", []⟩
theorem rule_5f15951357a5_9 (e : Evidence) :
    review check_5f15951357a5_9 e = .unmet ↔ gap check_5f15951357a5_9 e :=
  gap_iff check_5f15951357a5_9 e
example : tests check_5f15951357a5_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第四十二条（节选）　在本市生产、销售的用气设备及其配件等产品质量应当符合国家和本市的有关标准和规定。
规定要求核对
-/
def check_5f15951357a5_42 : Rule := ⟨.provisions, "在本市生产、销售的用气设备及其配件等产品质量", "符合", "国家和本市的有关标准和规定", []⟩
theorem rule_5f15951357a5_42 (e : Evidence) :
    review check_5f15951357a5_42 e = .unmet ↔ gap check_5f15951357a5_42 e :=
  gap_iff check_5f15951357a5_42 e
example : tests check_5f15951357a5_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第六条（节选）　单位和个人应当遵守国家和本市生活垃圾管理的规定，
规定要求核对
-/
def check_1cbc7a1b3f49_6 : Rule := ⟨.provisions, "单位和个人", "遵守", "国家和本市生活垃圾管理的规定", []⟩
theorem rule_1cbc7a1b3f49_6 (e : Evidence) :
    review check_1cbc7a1b3f49_6 e = .unmet ↔ gap check_1cbc7a1b3f49_6 e :=
  gap_iff check_1cbc7a1b3f49_6 e
example : tests check_1cbc7a1b3f49_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第十八条（节选）　新建、改建、扩建生活垃圾集中收集、转运、处理设施应当符合生活垃圾处理规划。
规划方案核对
-/
def check_1cbc7a1b3f49_18 : Rule := ⟨.planning, "新建、改建、扩建生活垃圾集中收集、转运、处理设施", "符合", "生活垃圾处理规划", []⟩
theorem rule_1cbc7a1b3f49_18 (e : Evidence) :
    review check_1cbc7a1b3f49_18 e = .unmet ↔ gap check_1cbc7a1b3f49_18 e :=
  gap_iff check_1cbc7a1b3f49_18 e
example : tests check_1cbc7a1b3f49_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第四条（节选）　勘查、开发矿产资源必须遵守有关城市规划、水土保持、土地复垦、地质遗迹、文化古迹、文物保护和环境保护的法律、法规及规定。
规定要求核对
-/
def check_d3a0e77d33e0_4 : Rule := ⟨.provisions, "勘查、开发矿产资源", "遵守", "有关城市规划、水土保持、土地复垦、地质遗迹、文化古迹、文物保护和环境保护的法律、法规及规定", []⟩
theorem rule_d3a0e77d33e0_4 (e : Evidence) :
    review check_d3a0e77d33e0_4 e = .unmet ↔ gap check_d3a0e77d33e0_4 e :=
  gap_iff check_d3a0e77d33e0_4 e
example : tests check_d3a0e77d33e0_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第三十三条（节选）　种子广告的内容应当符合法律、行政法规的规定，
规定要求核对
-/
def check_ea7d5f1b9db0_33 : Rule := ⟨.provisions, "种子广告的内容", "符合", "法律、行政法规的规定", []⟩
theorem rule_ea7d5f1b9db0_33 (e : Evidence) :
    review check_ea7d5f1b9db0_33 e = .unmet ↔ gap check_ea7d5f1b9db0_33 e :=
  gap_iff check_ea7d5f1b9db0_33 e
example : tests check_ea7d5f1b9db0_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第三十五条（节选）　林木种子电子标签、电子档案的内容应当符合国家和本市有关规定。
规定要求核对
-/
def check_ea7d5f1b9db0_35 : Rule := ⟨.provisions, "林木种子电子标签、电子档案的内容", "符合", "国家和本市有关规定", []⟩
theorem rule_ea7d5f1b9db0_35 (e : Evidence) :
    review check_ea7d5f1b9db0_35 e = .unmet ↔ gap check_ea7d5f1b9db0_35 e :=
  gap_iff check_ea7d5f1b9db0_35 e
example : tests check_ea7d5f1b9db0_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第四条（节选）　统计工作应当遵循职责独立、制度严谨、数据真实、结果公开的原则，
并列原则核对
-/
def check_a87a2afb3323_4 : Rule := ⟨.principles, "统计工作", "遵循", "职责独立", ["制度严谨", "数据真实", "结果公开"]⟩
theorem rule_a87a2afb3323_4 (e : Evidence) :
    review check_a87a2afb3323_4 e = .unmet ↔ gap check_a87a2afb3323_4 e :=
  gap_iff check_a87a2afb3323_4 e
example : tests check_a87a2afb3323_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第二十一条（节选）　绿化工程建设应当符合国家和本市有关标准和规范。
规定要求核对
-/
def check_0073d439641f_21 : Rule := ⟨.provisions, "绿化工程建设", "符合", "国家和本市有关标准和规范", []⟩
theorem rule_0073d439641f_21 (e : Evidence) :
    review check_0073d439641f_21 e = .unmet ↔ gap check_0073d439641f_21 e :=
  gap_iff check_0073d439641f_21 e
example : tests check_0073d439641f_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第四十九条（节选）　各级风景名胜区应当坚持保护优先、利用服从保护的原则，
并列原则核对
-/
def check_0073d439641f_49 : Rule := ⟨.principles, "各级风景名胜区", "坚持", "保护优先", ["利用服从保护"]⟩
theorem rule_0073d439641f_49 (e : Evidence) :
    review check_0073d439641f_49 e = .unmet ↔ gap check_0073d439641f_49 e :=
  gap_iff check_0073d439641f_49 e
example : tests check_0073d439641f_49 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第三条（节选）　节水工作应当遵循统一规划、总量控制、合理配置、高效利用、循环再生、分类管理的原则，
并列原则核对
-/
def check_a06122e15e49_3 : Rule := ⟨.principles, "节水工作", "遵循", "统一规划", ["总量控制", "合理配置", "高效利用", "循环再生", "分类管理"]⟩
theorem rule_a06122e15e49_3 (e : Evidence) :
    review check_a06122e15e49_3 e = .unmet ↔ gap check_a06122e15e49_3 e :=
  gap_iff check_a06122e15e49_3 e
example : tests check_a06122e15e49_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第七条（节选）　新建、改建轨道交通项目的规划、设计应当符合相关标准和技术规范，
标准规范核对
-/
def check_74c873796ae2_7 : Rule := ⟨.technical, "新建、改建轨道交通项目的规划、设计", "符合", "相关标准和技术规范", []⟩
theorem rule_74c873796ae2_7 (e : Evidence) :
    review check_74c873796ae2_7 e = .unmet ↔ gap check_74c873796ae2_7 e :=
  gap_iff check_74c873796ae2_7 e
example : tests check_74c873796ae2_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第十六条（节选）　轨道交通设备设施应当符合保障乘客人身、财产安全和运营安全的相关标准。
标准规范核对
-/
def check_74c873796ae2_16 : Rule := ⟨.technical, "轨道交通设备设施", "符合", "保障乘客人身、财产安全和运营安全的相关标准", []⟩
theorem rule_74c873796ae2_16 (e : Evidence) :
    review check_74c873796ae2_16 e = .unmet ↔ gap check_74c873796ae2_16 e :=
  gap_iff check_74c873796ae2_16 e
example : tests check_74c873796ae2_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第三条（节选）　道路运输是现代服务业的重要组成部分，应当遵循科学发展、统筹规划、节能环保、安全便捷的原则。
并列原则核对
-/
def check_80728dd05c7f_3 : Rule := ⟨.principles, "道路运输是现代服务业的重要组成部分，", "遵循", "科学发展", ["统筹规划", "节能环保", "安全便捷"]⟩
theorem rule_80728dd05c7f_3 (e : Evidence) :
    review check_80728dd05c7f_3 e = .unmet ↔ gap check_80728dd05c7f_3 e :=
  gap_iff check_80728dd05c7f_3 e
example : tests check_80728dd05c7f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第十三条（节选）　设置院前医疗急救机构及其急救工作站，应当符合本市院前医疗急救机构设置规划。
规划方案核对
-/
def check_07bdbb0617bb_13 : Rule := ⟨.planning, "设置院前医疗急救机构及其急救工作站，", "符合", "本市院前医疗急救机构设置规划", []⟩
theorem rule_07bdbb0617bb_13 (e : Evidence) :
    review check_07bdbb0617bb_13 e = .unmet ↔ gap check_07bdbb0617bb_13 e :=
  gap_iff check_07bdbb0617bb_13 e
example : tests check_07bdbb0617bb_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第十四条（节选）　院前医疗急救机构及其急救工作站的建设应当符合统一的标准。
标准规范核对
-/
def check_07bdbb0617bb_14 : Rule := ⟨.technical, "院前医疗急救机构及其急救工作站的建设", "符合", "统一的标准", []⟩
theorem rule_07bdbb0617bb_14 (e : Evidence) :
    review check_07bdbb0617bb_14 e = .unmet ↔ gap check_07bdbb0617bb_14 e :=
  gap_iff check_07bdbb0617bb_14 e
example : tests check_07bdbb0617bb_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第四条（节选）　进行集体协商，签订、履行集体合同，应当遵守法律、法规、规章及国家有关规定，
规定要求核对
-/
def check_6c4a53bd9021_4 : Rule := ⟨.provisions, "进行集体协商，签订、履行集体合同，", "遵守", "法律、法规、规章及国家有关规定", []⟩
theorem rule_6c4a53bd9021_4 (e : Evidence) :
    review check_6c4a53bd9021_4 e = .unmet ↔ gap check_6c4a53bd9021_4 e :=
  gap_iff check_6c4a53bd9021_4 e
example : tests check_6c4a53bd9021_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
原文节选
第七条（节选）　在本市生产、销售的非机动车和电动自行车电池、充电器、乘员头盔等产品，应当符合国家标准。
标准规范核对
-/
def check_3b6d4c5db074_7 : Rule := ⟨.technical, "在本市生产、销售的非机动车和电动自行车电池、充电器、乘员头盔等产品，", "符合", "国家标准", []⟩
theorem rule_3b6d4c5db074_7 (e : Evidence) :
    review check_3b6d4c5db074_7 e = .unmet ↔ gap check_3b6d4c5db074_7 e :=
  gap_iff check_3b6d4c5db074_7 e
example : tests check_3b6d4c5db074_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第十九条（节选）　市、区文化和旅游主管部门应当遵循公开、公平、公正的原则，
并列原则核对
-/
def check_b5d83e6244aa_19 : Rule := ⟨.principles, "市、区文化和旅游主管部门", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_b5d83e6244aa_19 (e : Evidence) :
    review check_b5d83e6244aa_19 e = .unmet ↔ gap check_b5d83e6244aa_19 e :=
  gap_iff check_b5d83e6244aa_19 e
example : tests check_b5d83e6244aa_19 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《北京经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb
原文节选
第七条（节选）　开发区的任何单位和个人，必须遵守中华人民共和国的法律、法规和其他有关规定。
规定要求核对
-/
def check_a4db9d566f2a_7 : Rule := ⟨.provisions, "开发区的任何单位和个人，", "遵守", "中华人民共和国的法律、法规和其他有关规定", []⟩
theorem rule_a4db9d566f2a_7 (e : Evidence) :
    review check_a4db9d566f2a_7 e = .unmet ↔ gap check_a4db9d566f2a_7 e :=
  gap_iff check_a4db9d566f2a_7 e
example : tests check_a4db9d566f2a_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
