import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《大同土林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
原文节选
第四条（节选）　大同土林的保护和管理应当坚持科学规划、统一管理、保护优先、合理利用的原则。
并列原则核对
-/
def check_441f4910760c_4 : Rule := ⟨.principles, "大同土林的保护和管理", "坚持", "科学规划", ["统一管理", "保护优先", "合理利用"]⟩
theorem rule_441f4910760c_4 (e : Evidence) :
    review check_441f4910760c_4 e = .unmet ↔ gap check_441f4910760c_4 e :=
  gap_iff check_441f4910760c_4 e
example : tests check_441f4910760c_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大同土林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
原文节选
第十三条（节选）　在大同土林保护范围内新建、改建、扩建建筑物、构筑物，建设道路、通信、电网、水网等基础设施应当符合大同土林保护规划。
规划方案核对
-/
def check_441f4910760c_13 : Rule := ⟨.planning, "在大同土林保护范围内新建、改建、扩建建筑物、构筑物，建设道路、通信、电网、水网等基础设施", "符合", "大同土林保护规划", []⟩
theorem rule_441f4910760c_13 (e : Evidence) :
    review check_441f4910760c_13 e = .unmet ↔ gap check_441f4910760c_13 e :=
  gap_iff check_441f4910760c_13 e
example : tests check_441f4910760c_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大同市企务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174346d47237b55
原文节选
第四条（节选）　实行企务公开，应当遵循法律法规的规定，
规定要求核对
-/
def check_feb4429d0b5c_4 : Rule := ⟨.provisions, "实行企务公开，", "遵循", "法律法规的规定", []⟩
theorem rule_feb4429d0b5c_4 (e : Evidence) :
    review check_feb4429d0b5c_4 e = .unmet ↔ gap check_feb4429d0b5c_4 e :=
  gap_iff check_feb4429d0b5c_4 e
example : tests check_feb4429d0b5c_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第十九条（节选）　地下工程建设应当符合工程建设安全和质量标准，
标准规范核对
-/
def check_d8950c058a24_19 : Rule := ⟨.technical, "地下工程建设", "符合", "工程建设安全和质量标准", []⟩
theorem rule_d8950c058a24_19 (e : Evidence) :
    review check_d8950c058a24_19 e = .unmet ↔ gap check_d8950c058a24_19 e :=
  gap_iff check_d8950c058a24_19 e
example : tests check_d8950c058a24_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第二十七条（节选）　大同古城保护应当坚持整体保护、重点修复、科学规划、分步实施的原则，
并列原则核对
-/
def check_f61218c63b89_27 : Rule := ⟨.principles, "大同古城保护", "坚持", "整体保护", ["重点修复", "科学规划", "分步实施"]⟩
theorem rule_f61218c63b89_27 (e : Evidence) :
    review check_f61218c63b89_27 e = .unmet ↔ gap check_f61218c63b89_27 e :=
  gap_iff check_f61218c63b89_27 e
example : tests check_f61218c63b89_27 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第十八条（节选）　生活饮用水应当符合国家规定的生活饮用水卫生标准，
标准规范核对
-/
def check_5134dad0058b_18 : Rule := ⟨.technical, "生活饮用水", "符合", "国家规定的生活饮用水卫生标准", []⟩
theorem rule_5134dad0058b_18 (e : Evidence) :
    review check_5134dad0058b_18 e = .unmet ↔ gap check_5134dad0058b_18 e :=
  gap_iff check_5134dad0058b_18 e
example : tests check_5134dad0058b_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第十条（节选）　排水设施设计应当符合国家相关技术规范，
标准规范核对
-/
def check_81893798a640_10 : Rule := ⟨.technical, "排水设施设计", "符合", "国家相关技术规范", []⟩
theorem rule_81893798a640_10 (e : Evidence) :
    review check_81893798a640_10 e = .unmet ↔ gap check_81893798a640_10 e :=
  gap_iff check_81893798a640_10 e
example : tests check_81893798a640_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第三条（节选）　大清河流域生态修复与保护应当坚持保护优先、系统修复、统筹兼顾、协同共治的原则。
并列原则核对
-/
def check_347b81e41c5a_3 : Rule := ⟨.principles, "大清河流域生态修复与保护", "坚持", "保护优先", ["系统修复", "统筹兼顾", "协同共治"]⟩
theorem rule_347b81e41c5a_3 (e : Evidence) :
    review check_347b81e41c5a_3 e = .unmet ↔ gap check_347b81e41c5a_3 e :=
  gap_iff check_347b81e41c5a_3 e
example : tests check_347b81e41c5a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第九条（节选）　学校悬挂名人画像应当符合国家教育行政部门的统一规定，
规定要求核对
-/
def check_ad8cd816021b_9 : Rule := ⟨.provisions, "学校悬挂名人画像", "符合", "国家教育行政部门的统一规定", []⟩
theorem rule_ad8cd816021b_9 (e : Evidence) :
    review check_ad8cd816021b_9 e = .unmet ↔ gap check_ad8cd816021b_9 e :=
  gap_iff check_ad8cd816021b_9 e
example : tests check_ad8cd816021b_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第三十二条（节选）　安装工程的设计和施工，应当执行国家有关设计和施工技术标准，
标准规范核对
-/
def check_945a181b61ed_32 : Rule := ⟨.technical, "安装工程的设计和施工，", "执行", "国家有关设计和施工技术标准", []⟩
theorem rule_945a181b61ed_32 (e : Evidence) :
    review check_945a181b61ed_32 e = .unmet ↔ gap check_945a181b61ed_32 e :=
  gap_iff check_945a181b61ed_32 e
example : tests check_945a181b61ed_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第十二条（节选）　新建建筑工程项目，应当执行建筑节能强制性标准；
标准规范核对
-/
def check_f8c9cf8043e2_12 : Rule := ⟨.technical, "新建建筑工程项目，", "执行", "建筑节能强制性标准", []⟩
theorem rule_f8c9cf8043e2_12 (e : Evidence) :
    review check_f8c9cf8043e2_12 e = .unmet ↔ gap check_f8c9cf8043e2_12 e :=
  gap_iff check_f8c9cf8043e2_12 e
example : tests check_f8c9cf8043e2_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第四条（节选）　御河流域生态保护应当坚持统一规划、保护优先、因地制宜、科学修复的原则。
并列原则核对
-/
def check_d55b51104188_4 : Rule := ⟨.principles, "御河流域生态保护", "坚持", "统一规划", ["保护优先", "因地制宜", "科学修复"]⟩
theorem rule_d55b51104188_4 (e : Evidence) :
    review check_d55b51104188_4 e = .unmet ↔ gap check_d55b51104188_4 e :=
  gap_iff check_d55b51104188_4 e
example : tests check_d55b51104188_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第十四条（节选）　现场搅拌混凝土的，其粉尘、噪声、废水排放应当符合国家环境保护的标准。
标准规范核对
-/
def check_7eb7bb3d4109_14 : Rule := ⟨.technical, "现场搅拌混凝土的，其粉尘、噪声、废水排放", "符合", "国家环境保护的标准", []⟩
theorem rule_7eb7bb3d4109_14 (e : Evidence) :
    review check_7eb7bb3d4109_14 e = .unmet ↔ gap check_7eb7bb3d4109_14 e :=
  gap_iff check_7eb7bb3d4109_14 e
example : tests check_7eb7bb3d4109_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第三十三条（节选）　利用自然保护区等自然资源开发旅游项目，应当遵守有关法律、法规的规定，
规定要求核对
-/
def check_6749ea80942f_33 : Rule := ⟨.provisions, "利用自然保护区等自然资源开发旅游项目，", "遵守", "有关法律、法规的规定", []⟩
theorem rule_6749ea80942f_33 (e : Evidence) :
    review check_6749ea80942f_33 e = .unmet ↔ gap check_6749ea80942f_33 e :=
  gap_iff check_6749ea80942f_33 e
example : tests check_6749ea80942f_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第三十四条（节选）　利用古城、古镇以及其他历史人文景观等历史文化资源开发旅游项目，应当坚持保护优先、合理利用的原则，
并列原则核对
-/
def check_6749ea80942f_34 : Rule := ⟨.principles, "利用古城、古镇以及其他历史人文景观等历史文化资源开发旅游项目，", "坚持", "保护优先", ["合理利用"]⟩
theorem rule_6749ea80942f_34 (e : Evidence) :
    review check_6749ea80942f_34 e = .unmet ↔ gap check_6749ea80942f_34 e :=
  gap_iff check_6749ea80942f_34 e
example : tests check_6749ea80942f_34 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第三条（节选）　智慧城市建设应当遵循城乡一体、突显特色、政府引领、市场运作、开放共享、惠民便民、创新驱动、保障安全的原则。
并列原则核对
-/
def check_e5835f755be7_3 : Rule := ⟨.principles, "智慧城市建设", "遵循", "城乡一体", ["突显特色", "政府引领", "市场运作", "开放共享", "惠民便民", "创新驱动", "保障安全"]⟩
theorem rule_e5835f755be7_3 (e : Evidence) :
    review check_e5835f755be7_3 e = .unmet ↔ gap check_e5835f755be7_3 e :=
  gap_iff check_e5835f755be7_3 e
example : tests check_e5835f755be7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文节选
第十三条（节选）　外地转入本市的机动车辆，必须符合国家新车注册排放标准，
标准规范核对
-/
def check_cdff58aa8f4d_13 : Rule := ⟨.technical, "外地转入本市的机动车辆，", "符合", "国家新车注册排放标准", []⟩
theorem rule_cdff58aa8f4d_13 (e : Evidence) :
    review check_cdff58aa8f4d_13 e = .unmet ↔ gap check_cdff58aa8f4d_13 e :=
  gap_iff check_cdff58aa8f4d_13 e
example : tests check_cdff58aa8f4d_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文节选
第十五条（节选）　区域气象观测站的气象探测环境应当符合国家有关标准，
标准规范核对
-/
def check_1559e72d6e75_15 : Rule := ⟨.technical, "区域气象观测站的气象探测环境", "符合", "国家有关标准", []⟩
theorem rule_1559e72d6e75_15 (e : Evidence) :
    review check_1559e72d6e75_15 e = .unmet ↔ gap check_1559e72d6e75_15 e :=
  gap_iff check_1559e72d6e75_15 e
example : tests check_1559e72d6e75_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第三条（节选）　水资源管理应当遵循科学规划、节水优先、全面保护、合理开发、可持续利用的原则。
并列原则核对
-/
def check_479b0ee48358_3 : Rule := ⟨.principles, "水资源管理", "遵循", "科学规划", ["节水优先", "全面保护", "合理开发", "可持续利用"]⟩
theorem rule_479b0ee48358_3 (e : Evidence) :
    review check_479b0ee48358_3 e = .unmet ↔ gap check_479b0ee48358_3 e :=
  gap_iff check_479b0ee48358_3 e
example : tests check_479b0ee48358_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
原文节选
第三条（节选）　泉域水资源保护应当遵循全面保护、合理开发、节水优先、系统治理、可持续发展的原则。
并列原则核对
-/
def check_0d75c8bb2881_3 : Rule := ⟨.principles, "泉域水资源保护", "遵循", "全面保护", ["合理开发", "节水优先", "系统治理", "可持续发展"]⟩
theorem rule_0d75c8bb2881_3 (e : Evidence) :
    review check_0d75c8bb2881_3 e = .unmet ↔ gap check_0d75c8bb2881_3 e :=
  gap_iff check_0d75c8bb2881_3 e
example : tests check_0d75c8bb2881_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第十三条（节选）　建筑施工搭建的临时建筑物、构筑物，应当符合有关消防技术标准和管理规定。
规定要求核对
-/
def check_117594f21418_13 : Rule := ⟨.provisions, "建筑施工搭建的临时建筑物、构筑物，", "符合", "有关消防技术标准和管理规定", []⟩
theorem rule_117594f21418_13 (e : Evidence) :
    review check_117594f21418_13 e = .unmet ↔ gap check_117594f21418_13 e :=
  gap_iff check_117594f21418_13 e
example : tests check_117594f21418_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大同市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
原文节选
第三条（节选）　湿地保护应当坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则，
并列原则核对
-/
def check_cf50ac249548_3 : Rule := ⟨.principles, "湿地保护", "坚持", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用"]⟩
theorem rule_cf50ac249548_3 (e : Evidence) :
    review check_cf50ac249548_3 e = .unmet ↔ gap check_cf50ac249548_3 e :=
  gap_iff check_cf50ac249548_3 e
example : tests check_cf50ac249548_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文节选
第八条（节选）　餐厨废弃物收集、处置设施工程建设的设计、施工、验收、运营管理应当遵守《餐厨垃圾处理技术规范》的规定。
规定要求核对
-/
def check_484ceb686cc5_8 : Rule := ⟨.provisions, "餐厨废弃物收集、处置设施工程建设的设计、施工、验收、运营管理", "遵守", "《餐厨垃圾处理技术规范》的规定", []⟩
theorem rule_484ceb686cc5_8 (e : Evidence) :
    review check_484ceb686cc5_8 e = .unmet ↔ gap check_484ceb686cc5_8 e :=
  gap_iff check_484ceb686cc5_8 e
example : tests check_484ceb686cc5_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《大同火山群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c
原文节选
第十三条（节选）　大同火山群内的开发建设和生产经营活动，应当符合大同火山群保护规划，
规划方案核对
-/
def check_1fa4be074cf1_13 : Rule := ⟨.planning, "大同火山群内的开发建设和生产经营活动，", "符合", "大同火山群保护规划", []⟩
theorem rule_1fa4be074cf1_13 (e : Evidence) :
    review check_1fa4be074cf1_13 e = .unmet ↔ gap check_1fa4be074cf1_13 e :=
  gap_iff check_1fa4be074cf1_13 e
example : tests check_1fa4be074cf1_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第七条（节选）　在景区内的单位和个人应当遵守恒山风景名胜区规划，
规划方案核对
-/
def check_3c85cd6c83a1_7 : Rule := ⟨.planning, "在景区内的单位和个人", "遵守", "恒山风景名胜区规划", []⟩
theorem rule_3c85cd6c83a1_7 (e : Evidence) :
    review check_3c85cd6c83a1_7 e = .unmet ↔ gap check_3c85cd6c83a1_7 e :=
  gap_iff check_3c85cd6c83a1_7 e
example : tests check_3c85cd6c83a1_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第八条（节选）　恒山风景名胜区保护范围内的村庄和集镇规划应当符合恒山风景名胜区总体规划，
规划方案核对
-/
def check_3c85cd6c83a1_8 : Rule := ⟨.planning, "恒山风景名胜区保护范围内的村庄和集镇规划", "符合", "恒山风景名胜区总体规划", []⟩
theorem rule_3c85cd6c83a1_8 (e : Evidence) :
    review check_3c85cd6c83a1_8 e = .unmet ↔ gap check_3c85cd6c83a1_8 e :=
  gap_iff check_3c85cd6c83a1_8 e
example : tests check_3c85cd6c83a1_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
