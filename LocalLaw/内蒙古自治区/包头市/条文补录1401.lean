import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文节选
第二十条（节选）　五当召的旅游开发应当遵循保护规划，
规划方案核对
-/
def check_4028106d266e_20 : Rule := ⟨.planning, "五当召的旅游开发", "遵循", "保护规划", []⟩
theorem rule_4028106d266e_20 (e : Evidence) :
    review check_4028106d266e_20 e = .unmet ↔ gap check_4028106d266e_20 e :=
  gap_iff check_4028106d266e_20 e
example : tests check_4028106d266e_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文节选
第三条（节选）　人力资源市场应当遵循公开公平、平等竞争、诚信有序、鼓励发展的原则。
并列原则核对
-/
def check_114b03176ccc_3 : Rule := ⟨.principles, "人力资源市场", "遵循", "公开公平", ["平等竞争", "诚信有序", "鼓励发展"]⟩
theorem rule_114b03176ccc_3 (e : Evidence) :
    review check_114b03176ccc_3 e = .unmet ↔ gap check_114b03176ccc_3 e :=
  gap_iff check_114b03176ccc_3 e
example : tests check_114b03176ccc_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第十七条（节选）　管道直饮水工程的建设应当符合国家有关技术规程等行业标准。
标准规范核对
-/
def check_dd076b7da067_17 : Rule := ⟨.technical, "管道直饮水工程的建设", "符合", "国家有关技术规程等行业标准", []⟩
theorem rule_dd076b7da067_17 (e : Evidence) :
    review check_dd076b7da067_17 e = .unmet ↔ gap check_dd076b7da067_17 e :=
  gap_iff check_dd076b7da067_17 e
example : tests check_dd076b7da067_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第二十条（节选）　供水设施使用的设备、管材和配件等，应当符合国家标准、行业标准、地方标准和环保要求。
规定要求核对
-/
def check_dd076b7da067_20 : Rule := ⟨.provisions, "供水设施使用的设备、管材和配件等，", "符合", "国家标准、行业标准、地方标准和环保要求", []⟩
theorem rule_dd076b7da067_20 (e : Evidence) :
    review check_dd076b7da067_20 e = .unmet ↔ gap check_dd076b7da067_20 e :=
  gap_iff check_dd076b7da067_20 e
example : tests check_dd076b7da067_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第三十九条（节选）　向居民提供生活饮用水的供水水质应当符合国家生活饮用水卫生标准。
标准规范核对
-/
def check_dd076b7da067_39 : Rule := ⟨.technical, "向居民提供生活饮用水的供水水质", "符合", "国家生活饮用水卫生标准", []⟩
theorem rule_dd076b7da067_39 (e : Evidence) :
    review check_dd076b7da067_39 e = .unmet ↔ gap check_dd076b7da067_39 e :=
  gap_iff check_dd076b7da067_39 e
example : tests check_dd076b7da067_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第十二条（节选）　再生水供水水质应当符合国家标准，
标准规范核对
-/
def check_17accc1d7e15_12 : Rule := ⟨.technical, "再生水供水水质", "符合", "国家标准", []⟩
theorem rule_17accc1d7e15_12 (e : Evidence) :
    review check_17accc1d7e15_12 e = .unmet ↔ gap check_17accc1d7e15_12 e :=
  gap_iff check_17accc1d7e15_12 e
example : tests check_17accc1d7e15_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第四条（节选）　商业网点的规划、建设，应当遵循统一规划、合理布局、行业配套、方便生活、保护环境、美化城市的原则。
并列原则核对
-/
def check_16cacf10d39e_4 : Rule := ⟨.principles, "商业网点的规划、建设，", "遵循", "统一规划", ["合理布局", "行业配套", "方便生活", "保护环境", "美化城市"]⟩
theorem rule_16cacf10d39e_4 (e : Evidence) :
    review check_16cacf10d39e_4 e = .unmet ↔ gap check_16cacf10d39e_4 e :=
  gap_iff check_16cacf10d39e_4 e
example : tests check_16cacf10d39e_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第二十一条（节选）　在商业中心和商业街区范围内新建和改建的工程，应当符合商业中心和商业街区规划要求。
规划方案核对
-/
def check_16cacf10d39e_21 : Rule := ⟨.planning, "在商业中心和商业街区范围内新建和改建的工程，", "符合", "商业中心和商业街区规划要求", []⟩
theorem rule_16cacf10d39e_21 (e : Evidence) :
    review check_16cacf10d39e_21 e = .unmet ↔ gap check_16cacf10d39e_21 e :=
  gap_iff check_16cacf10d39e_21 e
example : tests check_16cacf10d39e_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第二十三条（节选）　地名标志的样式、布局、书写内容，应当符合国家标准及有关技术规范的要求。
规定要求核对
-/
def check_be39493878b4_23 : Rule := ⟨.provisions, "地名标志的样式、布局、书写内容，", "符合", "国家标准及有关技术规范的要求", []⟩
theorem rule_be39493878b4_23 (e : Evidence) :
    review check_be39493878b4_23 e = .unmet ↔ gap check_be39493878b4_23 e :=
  gap_iff check_be39493878b4_23 e
example : tests check_be39493878b4_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第三十五条（节选）　因公共利益确需开发利用的，应当符合国家有关建设规范，
标准规范核对
-/
def check_4bcc27febdad_35 : Rule := ⟨.technical, "因公共利益确需开发利用的，", "符合", "国家有关建设规范", []⟩
theorem rule_4bcc27febdad_35 (e : Evidence) :
    review check_4bcc27febdad_35 e = .unmet ↔ gap check_4bcc27febdad_35 e :=
  gap_iff check_4bcc27febdad_35 e
example : tests check_4bcc27febdad_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第三十七条（节选）　依法实行规划许可制度，各项建设用地和建设工程应当符合城乡规划，
规划方案核对
-/
def check_4bcc27febdad_37 : Rule := ⟨.planning, "依法实行规划许可制度，各项建设用地和建设工程", "符合", "城乡规划", []⟩
theorem rule_4bcc27febdad_37 (e : Evidence) :
    review check_4bcc27febdad_37 e = .unmet ↔ gap check_4bcc27febdad_37 e :=
  gap_iff check_4bcc27febdad_37 e
example : tests check_4bcc27febdad_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第十五条（节选）　房地产开发项目的建设必须遵守国家有关技术标准、规范。
规定要求核对
-/
def check_8b7e46a3ca14_15 : Rule := ⟨.provisions, "房地产开发项目的建设", "遵守", "国家有关技术标准、规范", []⟩
theorem rule_8b7e46a3ca14_15 (e : Evidence) :
    review check_8b7e46a3ca14_15 e = .unmet ↔ gap check_8b7e46a3ca14_15 e :=
  gap_iff check_8b7e46a3ca14_15 e
example : tests check_8b7e46a3ca14_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第四十三条（节选）　城市更新既有建筑改造的，应当符合安全、消防等法律、法规和强制性标准，
标准规范核对
-/
def check_ece0151f5db6_43 : Rule := ⟨.technical, "城市更新既有建筑改造的，", "符合", "安全、消防等法律、法规和强制性标准", []⟩
theorem rule_ece0151f5db6_43 (e : Evidence) :
    review check_ece0151f5db6_43 e = .unmet ↔ gap check_ece0151f5db6_43 e :=
  gap_iff check_ece0151f5db6_43 e
example : tests check_ece0151f5db6_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市城镇开发边界管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4
原文节选
第六条（节选）　城镇开发边界的划定应当遵循底线约束、科学评估、因地制宜的原则。
并列原则核对
-/
def check_6b6085fcc2d8_6 : Rule := ⟨.principles, "城镇开发边界的划定", "遵循", "底线约束", ["科学评估", "因地制宜"]⟩
theorem rule_6b6085fcc2d8_6 (e : Evidence) :
    review check_6b6085fcc2d8_6 e = .unmet ↔ gap check_6b6085fcc2d8_6 e :=
  gap_iff check_6b6085fcc2d8_6 e
example : tests check_6b6085fcc2d8_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《包头市城镇开发边界管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4
原文节选
第七条（节选）　城镇开发边界的划定应当符合国家、自治区相关法律、法规和技术规范。
标准规范核对
-/
def check_6b6085fcc2d8_7 : Rule := ⟨.technical, "城镇开发边界的划定", "符合", "国家、自治区相关法律、法规和技术规范", []⟩
theorem rule_6b6085fcc2d8_7 (e : Evidence) :
    review check_6b6085fcc2d8_7 e = .unmet ↔ gap check_6b6085fcc2d8_7 e :=
  gap_iff check_6b6085fcc2d8_7 e
example : tests check_6b6085fcc2d8_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第十二条（节选）　单位和个人投资建设市政设施应当符合市政设施专项规划。
规划方案核对
-/
def check_2adbdcce9b70_12 : Rule := ⟨.planning, "单位和个人投资建设市政设施", "符合", "市政设施专项规划", []⟩
theorem rule_2adbdcce9b70_12 (e : Evidence) :
    review check_2adbdcce9b70_12 e = .unmet ↔ gap check_2adbdcce9b70_12 e :=
  gap_iff check_2adbdcce9b70_12 e
example : tests check_2adbdcce9b70_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第十四条（节选）　城市道路建设的规模、布局应当符合国家建设标准和国土空间总体规划，
规划方案核对
-/
def check_2adbdcce9b70_14 : Rule := ⟨.planning, "城市道路建设的规模、布局", "符合", "国家建设标准和国土空间总体规划", []⟩
theorem rule_2adbdcce9b70_14 (e : Evidence) :
    review check_2adbdcce9b70_14 e = .unmet ↔ gap check_2adbdcce9b70_14 e :=
  gap_iff check_2adbdcce9b70_14 e
example : tests check_2adbdcce9b70_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第三十条（节选）　设置停车场和施划停车泊位应当遵循便民利民、公开透明、科学合理和保障道路交通有序、安全、畅通的原则，
并列原则核对
-/
def check_2adbdcce9b70_30 : Rule := ⟨.principles, "设置停车场和施划停车泊位", "遵循", "便民利民", ["公开透明", "科学合理和保障道路交通有序", "安全", "畅通"]⟩
theorem rule_2adbdcce9b70_30 (e : Evidence) :
    review check_2adbdcce9b70_30 e = .unmet ↔ gap check_2adbdcce9b70_30 e :=
  gap_iff check_2adbdcce9b70_30 e
example : tests check_2adbdcce9b70_30 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第五十七条（节选）　城市照明设施应当符合国家以及地方节能和环保有关技术规范，
标准规范核对
-/
def check_2adbdcce9b70_57 : Rule := ⟨.technical, "城市照明设施", "符合", "国家以及地方节能和环保有关技术规范", []⟩
theorem rule_2adbdcce9b70_57 (e : Evidence) :
    review check_2adbdcce9b70_57 e = .unmet ↔ gap check_2adbdcce9b70_57 e :=
  gap_iff check_2adbdcce9b70_57 e
example : tests check_2adbdcce9b70_57 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文节选
第四条（节选）　建筑垃圾管理应当遵循减量化、资源化、无害化和谁产生谁负责的原则，
并列原则核对
-/
def check_93474a5f59a9_4 : Rule := ⟨.principles, "建筑垃圾管理", "遵循", "减量化", ["资源化", "无害化和谁产生谁负责"]⟩
theorem rule_93474a5f59a9_4 (e : Evidence) :
    review check_93474a5f59a9_4 e = .unmet ↔ gap check_93474a5f59a9_4 e :=
  gap_iff check_93474a5f59a9_4 e
example : tests check_93474a5f59a9_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第二十二条（节选）　雷电防护装置检测单位及其工作人员从事雷电防护装置检测活动，应当遵守国家、行业和地方有关技术规范和标准；
标准规范核对
-/
def check_fbcaefad7311_22 : Rule := ⟨.technical, "雷电防护装置检测单位及其工作人员从事雷电防护装置检测活动，", "遵守", "国家、行业和地方有关技术规范和标准", []⟩
theorem rule_fbcaefad7311_22 (e : Evidence) :
    review check_fbcaefad7311_22 e = .unmet ↔ gap check_fbcaefad7311_22 e :=
  gap_iff check_fbcaefad7311_22 e
example : tests check_fbcaefad7311_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
原文节选
第八条（节选）　水资源专业规划应当符合水资源综合规划，
规划方案核对
-/
def check_58721e56d333_8 : Rule := ⟨.planning, "水资源专业规划", "符合", "水资源综合规划", []⟩
theorem rule_58721e56d333_8 (e : Evidence) :
    review check_58721e56d333_8 e = .unmet ↔ gap check_58721e56d333_8 e :=
  gap_iff check_58721e56d333_8 e
example : tests check_58721e56d333_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第八条（节选）　河道整治应当符合国家、自治区规定的防洪标准和其他有关技术要求。
标准规范核对
-/
def check_882f73f9d970_8 : Rule := ⟨.technical, "河道整治", "符合", "国家、自治区规定的防洪标准和其他有关技术要求", []⟩
theorem rule_882f73f9d970_8 (e : Evidence) :
    review check_882f73f9d970_8 e = .unmet ↔ gap check_882f73f9d970_8 e :=
  gap_iff check_882f73f9d970_8 e
example : tests check_882f73f9d970_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第二十三条（节选）　建设跨河、穿河、穿堤、临河的桥梁、道路、管道、缆线、取水、排水等工程设施以及其他建（构）筑物，应当符合防洪标准、岸线规划和其他技术要求，
标准规范核对
-/
def check_882f73f9d970_23 : Rule := ⟨.technical, "建设跨河、穿河、穿堤、临河的桥梁、道路、管道、缆线、取水、排水等工程设施以及其他建（构）筑物，", "符合", "防洪标准、岸线规划和其他技术要求", []⟩
theorem rule_882f73f9d970_23 (e : Evidence) :
    review check_882f73f9d970_23 e = .unmet ↔ gap check_882f73f9d970_23 e :=
  gap_iff check_882f73f9d970_23 e
example : tests check_882f73f9d970_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第五条（节选）　燃气事业的发展应当遵循统一规划、合理布局、多种气源协调平衡和结构优化的原则。
并列原则核对
-/
def check_7ab5320e6888_5 : Rule := ⟨.principles, "燃气事业的发展", "遵循", "统一规划", ["合理布局", "多种气源协调平衡和结构优化"]⟩
theorem rule_7ab5320e6888_5 (e : Evidence) :
    review check_7ab5320e6888_5 e = .unmet ↔ gap check_7ab5320e6888_5 e :=
  gap_iff check_7ab5320e6888_5 e
example : tests check_7ab5320e6888_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第二十五条（节选）　进入城中草原的人员，应当遵守城中草原管理制度，
规定要求核对
-/
def check_36e36358ffd1_25 : Rule := ⟨.provisions, "进入城中草原的人员，", "遵守", "城中草原管理制度", []⟩
theorem rule_36e36358ffd1_25 (e : Evidence) :
    review check_36e36358ffd1_25 e = .unmet ↔ gap check_36e36358ffd1_25 e :=
  gap_iff check_36e36358ffd1_25 e
example : tests check_36e36358ffd1_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
