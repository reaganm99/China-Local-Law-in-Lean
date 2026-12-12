import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第三条（节选）　历史文化名城保护应当遵循科学规划、保护优先、分类管理、合理利用、共治共享、传承发展的原则，
并列原则核对
-/
def check_9c6f3c48c5e0_3 : Rule := ⟨.principles, "历史文化名城保护", "遵循", "科学规划", ["保护优先", "分类管理", "合理利用", "共治共享", "传承发展"]⟩
theorem rule_9c6f3c48c5e0_3 (e : Evidence) :
    review check_9c6f3c48c5e0_3 e = .unmet ↔ gap check_9c6f3c48c5e0_3 e :=
  gap_iff check_9c6f3c48c5e0_3 e
example : tests check_9c6f3c48c5e0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第二十二条（节选）　城墙参观游览区的设立应当符合城墙保护规划和利用方案，
规划方案核对
-/
def check_36ace71d0dac_22 : Rule := ⟨.planning, "城墙参观游览区的设立", "符合", "城墙保护规划和利用方案", []⟩
theorem rule_36ace71d0dac_22 (e : Evidence) :
    review check_36ace71d0dac_22 e = .unmet ↔ gap check_36ace71d0dac_22 e :=
  gap_iff check_36ace71d0dac_22 e
example : tests check_36ace71d0dac_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第四条（节选）　中小学、幼儿园用地应当遵循统一规划、统筹安排、合理布局、便利入学的原则。
并列原则核对
-/
def check_2b08650ee011_4 : Rule := ⟨.principles, "中小学、幼儿园用地", "遵循", "统一规划", ["统筹安排", "合理布局", "便利入学"]⟩
theorem rule_2b08650ee011_4 (e : Evidence) :
    review check_2b08650ee011_4 e = .unmet ↔ gap check_2b08650ee011_4 e :=
  gap_iff check_2b08650ee011_4 e
example : tests check_2b08650ee011_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第三条（节选）　本市供节水工作应当遵循统一规划、城乡统筹、确保安全、节水优先、综合利用的原则。
并列原则核对
-/
def check_489c86034bc0_3 : Rule := ⟨.principles, "本市供节水工作", "遵循", "统一规划", ["城乡统筹", "确保安全", "节水优先", "综合利用"]⟩
theorem rule_489c86034bc0_3 (e : Evidence) :
    review check_489c86034bc0_3 e = .unmet ↔ gap check_489c86034bc0_3 e :=
  gap_iff check_489c86034bc0_3 e
example : tests check_489c86034bc0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第二十五条（节选）　单位和个人用水应当符合国家、省节约用水的规定。
规定要求核对
-/
def check_489c86034bc0_25 : Rule := ⟨.provisions, "单位和个人用水", "符合", "国家、省节约用水的规定", []⟩
theorem rule_489c86034bc0_25 (e : Evidence) :
    review check_489c86034bc0_25 e = .unmet ↔ gap check_489c86034bc0_25 e :=
  gap_iff check_489c86034bc0_25 e
example : tests check_489c86034bc0_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第三十二条（节选）　再生水、雨水和地表水的使用应当符合景观娱乐用水、绿地灌溉、杂用水等国家标准和行业标准。
标准规范核对
-/
def check_489c86034bc0_32 : Rule := ⟨.technical, "再生水、雨水和地表水的使用", "符合", "景观娱乐用水、绿地灌溉、杂用水等国家标准和行业标准", []⟩
theorem rule_489c86034bc0_32 (e : Evidence) :
    review check_489c86034bc0_32 e = .unmet ↔ gap check_489c86034bc0_32 e :=
  gap_iff check_489c86034bc0_32 e
example : tests check_489c86034bc0_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第三十条（节选）　中医食疗养生配方、产品等应当符合食品安全有关法律、法规要求。
规定要求核对
-/
def check_afaf7c9fd468_30 : Rule := ⟨.provisions, "中医食疗养生配方、产品等", "符合", "食品安全有关法律、法规要求", []⟩
theorem rule_afaf7c9fd468_30 (e : Evidence) :
    review check_afaf7c9fd468_30 e = .unmet ↔ gap check_afaf7c9fd468_30 e :=
  gap_iff check_afaf7c9fd468_30 e
example : tests check_afaf7c9fd468_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第四十一条（节选）　技术转移活动应当遵循自愿、互利、公平、诚实信用的原则，
并列原则核对
-/
def check_69fd8b4c0f87_41 : Rule := ⟨.principles, "技术转移活动", "遵循", "自愿", ["互利", "公平", "诚实信用"]⟩
theorem rule_69fd8b4c0f87_41 (e : Evidence) :
    review check_69fd8b4c0f87_41 e = .unmet ↔ gap check_69fd8b4c0f87_41 e :=
  gap_iff check_69fd8b4c0f87_41 e
example : tests check_69fd8b4c0f87_41 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第四十八条（节选）　从事技术转移广告活动，必须遵守有关广告制作、发布的法律法规的规定。
规定要求核对
-/
def check_69fd8b4c0f87_48 : Rule := ⟨.provisions, "从事技术转移广告活动，", "遵守", "有关广告制作、发布的法律法规的规定", []⟩
theorem rule_69fd8b4c0f87_48 (e : Evidence) :
    review check_69fd8b4c0f87_48 e = .unmet ↔ gap check_69fd8b4c0f87_48 e :=
  gap_iff check_69fd8b4c0f87_48 e
example : tests check_69fd8b4c0f87_48 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第十九条（节选）　通过公路收费站、公路渡口的车辆和人员应当遵守收费站区、公路渡口的管理规定，
规定要求核对
-/
def check_62b28c224f87_19 : Rule := ⟨.provisions, "通过公路收费站、公路渡口的车辆和人员", "遵守", "收费站区、公路渡口的管理规定", []⟩
theorem rule_62b28c224f87_19 (e : Evidence) :
    review check_62b28c224f87_19 e = .unmet ↔ gap check_62b28c224f87_19 e :=
  gap_iff check_62b28c224f87_19 e
example : tests check_62b28c224f87_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第十三条（节选）　政府投资建设的农田水利工程应当遵守国家、省规定的相关建设程序和项目管理要求。
规定要求核对
-/
def check_48671c1c494c_13 : Rule := ⟨.provisions, "政府投资建设的农田水利工程", "遵守", "国家、省规定的相关建设程序和项目管理要求", []⟩
theorem rule_48671c1c494c_13 (e : Evidence) :
    review check_48671c1c494c_13 e = .unmet ↔ gap check_48671c1c494c_13 e :=
  gap_iff check_48671c1c494c_13 e
example : tests check_48671c1c494c_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第十条（节选）　新建市场的选址以及城市新区开发、旧城改造过程中市场建设项目应当符合本市商业网点规划。
规划方案核对
-/
def check_6b0c94a089c5_10 : Rule := ⟨.planning, "新建市场的选址以及城市新区开发、旧城改造过程中市场建设项目", "符合", "本市商业网点规划", []⟩
theorem rule_6b0c94a089c5_10 (e : Evidence) :
    review check_6b0c94a089c5_10 e = .unmet ↔ gap check_6b0c94a089c5_10 e :=
  gap_iff check_6b0c94a089c5_10 e
example : tests check_6b0c94a089c5_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第二十三条（节选）　工业废水处理产生的污泥资源化利用和无害化处置应当符合国家和地方有关规定。
规定要求核对
-/
def check_121b064c85d5_23 : Rule := ⟨.provisions, "工业废水处理产生的污泥资源化利用和无害化处置", "符合", "国家和地方有关规定", []⟩
theorem rule_121b064c85d5_23 (e : Evidence) :
    review check_121b064c85d5_23 e = .unmet ↔ gap check_121b064c85d5_23 e :=
  gap_iff check_121b064c85d5_23 e
example : tests check_121b064c85d5_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第二十条（节选）　国家公祭场所管理区内及周边建设项目的用途、布局、高度、体量等应当符合规划要求，
规划方案核对
-/
def check_b818cb4a569f_20 : Rule := ⟨.planning, "国家公祭场所管理区内及周边建设项目的用途、布局、高度、体量等", "符合", "规划要求", []⟩
theorem rule_b818cb4a569f_20 (e : Evidence) :
    review check_b818cb4a569f_20 e = .unmet ↔ gap check_b818cb4a569f_20 e :=
  gap_iff check_b818cb4a569f_20 e
example : tests check_b818cb4a569f_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第二十三条（节选）　地名标志的样式、书写内容应当符合国家标准及有关技术规范的要求。
规定要求核对
-/
def check_607306b04582_23 : Rule := ⟨.provisions, "地名标志的样式、书写内容", "符合", "国家标准及有关技术规范的要求", []⟩
theorem rule_607306b04582_23 (e : Evidence) :
    review check_607306b04582_23 e = .unmet ↔ gap check_607306b04582_23 e :=
  gap_iff check_607306b04582_23 e
example : tests check_607306b04582_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第四十八条（节选）　设置户外广告设施应当符合城市总体规划和户外广告设施设置规划，
规划方案核对
-/
def check_d8a6dd6de064_48 : Rule := ⟨.planning, "设置户外广告设施", "符合", "城市总体规划和户外广告设施设置规划", []⟩
theorem rule_d8a6dd6de064_48 (e : Evidence) :
    review check_d8a6dd6de064_48 e = .unmet ↔ gap check_d8a6dd6de064_48 e :=
  gap_iff check_d8a6dd6de064_48 e
example : tests check_d8a6dd6de064_48 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第五十一条（节选）　设置户外广告设施应当符合设置技术规范、安全技术标准和管理标准，
标准规范核对
-/
def check_d8a6dd6de064_51 : Rule := ⟨.technical, "设置户外广告设施", "符合", "设置技术规范、安全技术标准和管理标准", []⟩
theorem rule_d8a6dd6de064_51 (e : Evidence) :
    review check_d8a6dd6de064_51 e = .unmet ↔ gap check_d8a6dd6de064_51 e :=
  gap_iff check_d8a6dd6de064_51 e
example : tests check_d8a6dd6de064_51 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第十四条（节选）　绿化工程和建设工程项目附属绿化工程的设计、施工、监理，应当符合有关技术标准、规范和信用信息管理规定。
规定要求核对
-/
def check_6b6011b9f5ed_14 : Rule := ⟨.provisions, "绿化工程和建设工程项目附属绿化工程的设计、施工、监理，", "符合", "有关技术标准、规范和信用信息管理规定", []⟩
theorem rule_6b6011b9f5ed_14 (e : Evidence) :
    review check_6b6011b9f5ed_14 e = .unmet ↔ gap check_6b6011b9f5ed_14 e :=
  gap_iff check_6b6011b9f5ed_14 e
example : tests check_6b6011b9f5ed_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第三十五条（节选）　特色街区内从事餐饮经营活动，应当符合食品安全标准，
标准规范核对
-/
def check_76c6519fcf02_35 : Rule := ⟨.technical, "特色街区内从事餐饮经营活动，", "符合", "食品安全标准", []⟩
theorem rule_76c6519fcf02_35 (e : Evidence) :
    review check_76c6519fcf02_35 e = .unmet ↔ gap check_76c6519fcf02_35 e :=
  gap_iff check_76c6519fcf02_35 e
example : tests check_76c6519fcf02_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第四十七条（节选）　在风景名胜区内从事餐饮等经营活动以及经依法同意设置的户外休闲设施、摊点，应当符合市容和环境卫生管理的相关规定。
规定要求核对
-/
def check_76c6519fcf02_47 : Rule := ⟨.provisions, "在风景名胜区内从事餐饮等经营活动以及经依法同意设置的户外休闲设施、摊点，", "符合", "市容和环境卫生管理的相关规定", []⟩
theorem rule_76c6519fcf02_47 (e : Evidence) :
    review check_76c6519fcf02_47 e = .unmet ↔ gap check_76c6519fcf02_47 e :=
  gap_iff check_76c6519fcf02_47 e
example : tests check_76c6519fcf02_47 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第四十九条（节选）　风景名胜区内的建（构）筑物及其附属设施应当符合风景名胜区容貌标准，
标准规范核对
-/
def check_76c6519fcf02_49 : Rule := ⟨.technical, "风景名胜区内的建（构）筑物及其附属设施", "符合", "风景名胜区容貌标准", []⟩
theorem rule_76c6519fcf02_49 (e : Evidence) :
    review check_76c6519fcf02_49 e = .unmet ↔ gap check_76c6519fcf02_49 e :=
  gap_iff check_76c6519fcf02_49 e
example : tests check_76c6519fcf02_49 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第五十三条（节选）　风景名胜区垃圾分类收集容器的设置、摆放和标识，应当符合国家、省、市环境卫生设施设置标准和生活垃圾分类标志规定，
规定要求核对
-/
def check_76c6519fcf02_53 : Rule := ⟨.provisions, "风景名胜区垃圾分类收集容器的设置、摆放和标识，", "符合", "国家、省、市环境卫生设施设置标准和生活垃圾分类标志规定", []⟩
theorem rule_76c6519fcf02_53 (e : Evidence) :
    review check_76c6519fcf02_53 e = .unmet ↔ gap check_76c6519fcf02_53 e :=
  gap_iff check_76c6519fcf02_53 e
example : tests check_76c6519fcf02_53 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第三条（节选）　家政服务活动应当遵循平等自愿、诚实守信、安全便利的原则。
并列原则核对
-/
def check_592ed8f3fb06_3 : Rule := ⟨.principles, "家政服务活动", "遵循", "平等自愿", ["诚实守信", "安全便利"]⟩
theorem rule_592ed8f3fb06_3 (e : Evidence) :
    review check_592ed8f3fb06_3 e = .unmet ↔ gap check_592ed8f3fb06_3 e :=
  gap_iff check_592ed8f3fb06_3 e
example : tests check_592ed8f3fb06_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第十九条（节选）　鉴定的程序、方法和鉴定报告应当符合国家、行业、地方相关标准和规范。
规定要求核对
-/
def check_6d2f56e34b06_19 : Rule := ⟨.provisions, "鉴定的程序、方法和鉴定报告", "符合", "国家、行业、地方相关标准和规范", []⟩
theorem rule_6d2f56e34b06_19 (e : Evidence) :
    review check_6d2f56e34b06_19 e = .unmet ↔ gap check_6d2f56e34b06_19 e :=
  gap_iff check_6d2f56e34b06_19 e
example : tests check_6d2f56e34b06_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第五十一条（节选）　农民自建三层以上住宅以及其他农村房屋应当符合国家建筑工程安全标准，
标准规范核对
-/
def check_6d2f56e34b06_51 : Rule := ⟨.technical, "农民自建三层以上住宅以及其他农村房屋", "符合", "国家建筑工程安全标准", []⟩
theorem rule_6d2f56e34b06_51 (e : Evidence) :
    review check_6d2f56e34b06_51 e = .unmet ↔ gap check_6d2f56e34b06_51 e :=
  gap_iff check_6d2f56e34b06_51 e
example : tests check_6d2f56e34b06_51 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第十二条（节选）　排水设施建设所用材料应当符合国家有关标准和设计要求，
规定要求核对
-/
def check_6c0d80ebec7c_12 : Rule := ⟨.provisions, "排水设施建设所用材料", "符合", "国家有关标准和设计要求", []⟩
theorem rule_6c0d80ebec7c_12 (e : Evidence) :
    review check_6c0d80ebec7c_12 e = .unmet ↔ gap check_6c0d80ebec7c_12 e :=
  gap_iff check_6c0d80ebec7c_12 e
example : tests check_6c0d80ebec7c_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市政府投资建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
原文节选
第三条（节选）　政府投资建设项目审计监督应当遵循依法、独立、公正、效率的原则。
并列原则核对
-/
def check_b57331b048d5_3 : Rule := ⟨.principles, "政府投资建设项目审计监督", "遵循", "依法", ["独立", "公正", "效率"]⟩
theorem rule_b57331b048d5_3 (e : Evidence) :
    review check_b57331b048d5_3 e = .unmet ↔ gap check_b57331b048d5_3 e :=
  gap_iff check_b57331b048d5_3 e
example : tests check_b57331b048d5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第三十九条（节选）　发展乡村旅游应当遵循政府引导、市场运作、村民自愿的原则，
并列原则核对
-/
def check_f4392cc579cb_39 : Rule := ⟨.principles, "发展乡村旅游", "遵循", "政府引导", ["市场运作", "村民自愿"]⟩
theorem rule_f4392cc579cb_39 (e : Evidence) :
    review check_f4392cc579cb_39 e = .unmet ↔ gap check_f4392cc579cb_39 e :=
  gap_iff check_f4392cc579cb_39 e
example : tests check_f4392cc579cb_39 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第十七条（节选）　民用建筑工程项目的设计方案、初步设计和施工图设计文件应当符合民用建筑节能强制性标准。
标准规范核对
-/
def check_4ac63fd6c002_17 : Rule := ⟨.technical, "民用建筑工程项目的设计方案、初步设计和施工图设计文件", "符合", "民用建筑节能强制性标准", []⟩
theorem rule_4ac63fd6c002_17 (e : Evidence) :
    review check_4ac63fd6c002_17 e = .unmet ↔ gap check_4ac63fd6c002_17 e :=
  gap_iff check_4ac63fd6c002_17 e
example : tests check_4ac63fd6c002_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第八条（节选）　水库管理和保护规划应当符合国土空间规划、流域区域综合规划，
规划方案核对
-/
def check_92795730f937_8 : Rule := ⟨.planning, "水库管理和保护规划", "符合", "国土空间规划、流域区域综合规划", []⟩
theorem rule_92795730f937_8 (e : Evidence) :
    review check_92795730f937_8 e = .unmet ↔ gap check_92795730f937_8 e :=
  gap_iff check_92795730f937_8 e
example : tests check_92795730f937_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第二十条（节选）　水库的利用应当坚持生态优先、绿色发展、科学规划、合理有序的原则，
并列原则核对
-/
def check_92795730f937_20 : Rule := ⟨.principles, "水库的利用", "坚持", "生态优先", ["绿色发展", "科学规划", "合理有序"]⟩
theorem rule_92795730f937_20 (e : Evidence) :
    review check_92795730f937_20 e = .unmet ↔ gap check_92795730f937_20 e :=
  gap_iff check_92795730f937_20 e
example : tests check_92795730f937_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第二十五条（节选）　在水库管理范围内开展水上休闲、水上运动等文化旅游体育活动，应当符合水库管理和保护规划，
规划方案核对
-/
def check_92795730f937_25 : Rule := ⟨.planning, "在水库管理范围内开展水上休闲、水上运动等文化旅游体育活动，", "符合", "水库管理和保护规划", []⟩
theorem rule_92795730f937_25 (e : Evidence) :
    review check_92795730f937_25 e = .unmet ↔ gap check_92795730f937_25 e :=
  gap_iff check_92795730f937_25 e
example : tests check_92795730f937_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第三条（节选）　汤山旅游资源保护和利用应当遵循统一规划、保护优先、合理利用的原则。
并列原则核对
-/
def check_4e05b612cca1_3 : Rule := ⟨.principles, "汤山旅游资源保护和利用", "遵循", "统一规划", ["保护优先", "合理利用"]⟩
theorem rule_4e05b612cca1_3 (e : Evidence) :
    review check_4e05b612cca1_3 e = .unmet ↔ gap check_4e05b612cca1_3 e :=
  gap_iff check_4e05b612cca1_3 e
example : tests check_4e05b612cca1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第十条（节选）　汤山旅游资源保护规划应当符合城市总体规划、土地利用总体规划，
规划方案核对
-/
def check_4e05b612cca1_10 : Rule := ⟨.planning, "汤山旅游资源保护规划", "符合", "城市总体规划、土地利用总体规划", []⟩
theorem rule_4e05b612cca1_10 (e : Evidence) :
    review check_4e05b612cca1_10 e = .unmet ↔ gap check_4e05b612cca1_10 e :=
  gap_iff check_4e05b612cca1_10 e
example : tests check_4e05b612cca1_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第十三条（节选）　保护范围内进行各类开发建设，应当符合汤山旅游资源保护规划。
规划方案核对
-/
def check_4e05b612cca1_13 : Rule := ⟨.planning, "保护范围内进行各类开发建设，", "符合", "汤山旅游资源保护规划", []⟩
theorem rule_4e05b612cca1_13 (e : Evidence) :
    review check_4e05b612cca1_13 e = .unmet ↔ gap check_4e05b612cca1_13 e :=
  gap_iff check_4e05b612cca1_13 e
example : tests check_4e05b612cca1_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第十五条（节选）　汤山温泉资源的保护和管理，应当遵循统一规划、合理配置、集约节约的原则，
并列原则核对
-/
def check_4e05b612cca1_15 : Rule := ⟨.principles, "汤山温泉资源的保护和管理，", "遵循", "统一规划", ["合理配置", "集约节约"]⟩
theorem rule_4e05b612cca1_15 (e : Evidence) :
    review check_4e05b612cca1_15 e = .unmet ↔ gap check_4e05b612cca1_15 e :=
  gap_iff check_4e05b612cca1_15 e
example : tests check_4e05b612cca1_15 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第十七条（节选）　在汤山温泉资源保护区内新建、改建、扩建温泉开采项目，应当符合汤山旅游资源保护规划，
规划方案核对
-/
def check_4e05b612cca1_17 : Rule := ⟨.planning, "在汤山温泉资源保护区内新建、改建、扩建温泉开采项目，", "符合", "汤山旅游资源保护规划", []⟩
theorem rule_4e05b612cca1_17 (e : Evidence) :
    review check_4e05b612cca1_17 e = .unmet ↔ gap check_4e05b612cca1_17 e :=
  gap_iff check_4e05b612cca1_17 e
example : tests check_4e05b612cca1_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第十八条（节选）　业主、物业使用人应当遵守有关消防法律、法规的规定，
规定要求核对
-/
def check_46663b52e1c9_18 : Rule := ⟨.provisions, "业主、物业使用人", "遵守", "有关消防法律、法规的规定", []⟩
theorem rule_46663b52e1c9_18 (e : Evidence) :
    review check_46663b52e1c9_18 e = .unmet ↔ gap check_46663b52e1c9_18 e :=
  gap_iff check_46663b52e1c9_18 e
example : tests check_46663b52e1c9_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第三十一条（节选）　城乡建设应当符合消防法律、法规以及消防规划和消防技术标准的要求。
规定要求核对
-/
def check_46663b52e1c9_31 : Rule := ⟨.provisions, "城乡建设", "符合", "消防法律、法规以及消防规划和消防技术标准的要求", []⟩
theorem rule_46663b52e1c9_31 (e : Evidence) :
    review check_46663b52e1c9_31 e = .unmet ↔ gap check_46663b52e1c9_31 e :=
  gap_iff check_46663b52e1c9_31 e
example : tests check_46663b52e1c9_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第三十六条（节选）　施工现场搭建的临时建筑物、构筑物，应当符合消防技术标准和管理规定。
规定要求核对
-/
def check_46663b52e1c9_36 : Rule := ⟨.provisions, "施工现场搭建的临时建筑物、构筑物，", "符合", "消防技术标准和管理规定", []⟩
theorem rule_46663b52e1c9_36 (e : Evidence) :
    review check_46663b52e1c9_36 e = .unmet ↔ gap check_46663b52e1c9_36 e :=
  gap_iff check_46663b52e1c9_36 e
example : tests check_46663b52e1c9_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第三条（节选）　燃气工作应当遵循统筹规划、保障安全、确保供应、规范服务、节能环保、智慧高效的原则。
并列原则核对
-/
def check_13a148e8e314_3 : Rule := ⟨.principles, "燃气工作", "遵循", "统筹规划", ["保障安全", "确保供应", "规范服务", "节能环保", "智慧高效"]⟩
theorem rule_13a148e8e314_3 (e : Evidence) :
    review check_13a148e8e314_3 e = .unmet ↔ gap check_13a148e8e314_3 e :=
  gap_iff check_13a148e8e314_3 e
example : tests check_13a148e8e314_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第二十六条（节选）　医疗机构应当遵循科学、合理的原则，
并列原则核对
-/
def check_64ce80d6b047_26 : Rule := ⟨.principles, "医疗机构", "遵循", "科学", ["合理"]⟩
theorem rule_64ce80d6b047_26 (e : Evidence) :
    review check_64ce80d6b047_26 e = .unmet ↔ gap check_64ce80d6b047_26 e :=
  gap_iff check_64ce80d6b047_26 e
example : tests check_64ce80d6b047_26 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第二十三条（节选）　在景区游览的游客，应当遵守景区游览管理规定，
规定要求核对
-/
def check_9cf3b30dee67_23 : Rule := ⟨.provisions, "在景区游览的游客，", "遵守", "景区游览管理规定", []⟩
theorem rule_9cf3b30dee67_23 (e : Evidence) :
    review check_9cf3b30dee67_23 e = .unmet ↔ gap check_9cf3b30dee67_23 e :=
  gap_iff check_9cf3b30dee67_23 e
example : tests check_9cf3b30dee67_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第三十四条（节选）　在玄武湖公园从事经营活动的单位和个人，其经营场所、地点和服务项目，应当符合玄武湖公园经营网点规划，
规划方案核对
-/
def check_9cf3b30dee67_34 : Rule := ⟨.planning, "在玄武湖公园从事经营活动的单位和个人，其经营场所、地点和服务项目，", "符合", "玄武湖公园经营网点规划", []⟩
theorem rule_9cf3b30dee67_34 (e : Evidence) :
    review check_9cf3b30dee67_34 e = .unmet ↔ gap check_9cf3b30dee67_34 e :=
  gap_iff check_9cf3b30dee67_34 e
example : tests check_9cf3b30dee67_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第三十五条（节选）　景区内从事食品销售、餐饮服务等经营活动，应当符合安全、卫生和环境保护的要求。
规定要求核对
-/
def check_9cf3b30dee67_35 : Rule := ⟨.provisions, "景区内从事食品销售、餐饮服务等经营活动，", "符合", "安全、卫生和环境保护的要求", []⟩
theorem rule_9cf3b30dee67_35 (e : Evidence) :
    review check_9cf3b30dee67_35 e = .unmet ↔ gap check_9cf3b30dee67_35 e :=
  gap_iff check_9cf3b30dee67_35 e
example : tests check_9cf3b30dee67_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第十八条（节选）　生产者、销售者和经营者应当执行国家有关标准的强制性要求，
规定要求核对
-/
def check_ed9d801dc2e4_18 : Rule := ⟨.provisions, "生产者、销售者和经营者", "执行", "国家有关标准的强制性要求", []⟩
theorem rule_ed9d801dc2e4_18 (e : Evidence) :
    review check_ed9d801dc2e4_18 e = .unmet ↔ gap check_ed9d801dc2e4_18 e :=
  gap_iff check_ed9d801dc2e4_18 e
example : tests check_ed9d801dc2e4_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第二十五条（节选）　生活垃圾分类收集容器的设置、摆放和标识应当符合国家、省、市环境卫生设施设置标准和生活垃圾分类标志规定。
规定要求核对
-/
def check_ed9d801dc2e4_25 : Rule := ⟨.provisions, "生活垃圾分类收集容器的设置、摆放和标识", "符合", "国家、省、市环境卫生设施设置标准和生活垃圾分类标志规定", []⟩
theorem rule_ed9d801dc2e4_25 (e : Evidence) :
    review check_ed9d801dc2e4_25 e = .unmet ↔ gap check_ed9d801dc2e4_25 e :=
  gap_iff check_ed9d801dc2e4_25 e
example : tests check_ed9d801dc2e4_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第三条（节选）　知识产权促进和保护工作应当遵循激励创造、强化运用、严格保护、科学管理和优化服务的原则。
并列原则核对
-/
def check_719bc0378481_3 : Rule := ⟨.principles, "知识产权促进和保护工作", "遵循", "激励创造", ["强化运用", "严格保护", "科学管理和优化服务"]⟩
theorem rule_719bc0378481_3 (e : Evidence) :
    review check_719bc0378481_3 e = .unmet ↔ gap check_719bc0378481_3 e :=
  gap_iff check_719bc0378481_3 e
example : tests check_719bc0378481_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第六十六条（节选）　从事科学技术活动，应当遵守科学技术活动管理规范。
标准规范核对
-/
def check_3287e27298cb_66 : Rule := ⟨.technical, "从事科学技术活动，", "遵守", "科学技术活动管理规范", []⟩
theorem rule_3287e27298cb_66 (e : Evidence) :
    review check_3287e27298cb_66 e = .unmet ↔ gap check_3287e27298cb_66 e :=
  gap_iff check_3287e27298cb_66 e
example : tests check_3287e27298cb_66 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第三十九条（节选）　公民、法人和其他组织查阅、利用管线信息，应当遵守国家有关保密规定，
规定要求核对
-/
def check_6713cf1183f8_39 : Rule := ⟨.provisions, "公民、法人和其他组织查阅、利用管线信息，", "遵守", "国家有关保密规定", []⟩
theorem rule_6713cf1183f8_39 (e : Evidence) :
    review check_6713cf1183f8_39 e = .unmet ↔ gap check_6713cf1183f8_39 e :=
  gap_iff check_6713cf1183f8_39 e
example : tests check_6713cf1183f8_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第四条（节选）　景区保护和管理应当遵循统一规划、保护优先、合理利用的原则，
并列原则核对
-/
def check_f727755933b9_4 : Rule := ⟨.principles, "景区保护和管理", "遵循", "统一规划", ["保护优先", "合理利用"]⟩
theorem rule_f727755933b9_4 (e : Evidence) :
    review check_f727755933b9_4 e = .unmet ↔ gap check_f727755933b9_4 e :=
  gap_iff check_f727755933b9_4 e
example : tests check_f727755933b9_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第十二条（节选）　改建、扩建景区内现有建（构）筑物以及其他设施的，应当符合景区规划，
规划方案核对
-/
def check_f727755933b9_12 : Rule := ⟨.planning, "改建、扩建景区内现有建（构）筑物以及其他设施的，", "符合", "景区规划", []⟩
theorem rule_f727755933b9_12 (e : Evidence) :
    review check_f727755933b9_12 e = .unmet ↔ gap check_f727755933b9_12 e :=
  gap_iff check_f727755933b9_12 e
example : tests check_f727755933b9_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第二十四条（节选）　利用景区资源应当符合景区规划，
规划方案核对
-/
def check_f727755933b9_24 : Rule := ⟨.planning, "利用景区资源", "符合", "景区规划", []⟩
theorem rule_f727755933b9_24 (e : Evidence) :
    review check_f727755933b9_24 e = .unmet ↔ gap check_f727755933b9_24 e :=
  gap_iff check_f727755933b9_24 e
example : tests check_f727755933b9_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第二十三条（节选）　涉及航道的桥梁、码头建设应当符合相关规划，
规划方案核对
-/
def check_24d951f38b16_23 : Rule := ⟨.planning, "涉及航道的桥梁、码头建设", "符合", "相关规划", []⟩
theorem rule_24d951f38b16_23 (e : Evidence) :
    review check_24d951f38b16_23 e = .unmet ↔ gap check_24d951f38b16_23 e :=
  gap_iff check_24d951f38b16_23 e
example : tests check_24d951f38b16_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第三十四条（节选）　在航道上实施疏浚、清障作业，应当符合航道疏浚、清障技术规范，
标准规范核对
-/
def check_24d951f38b16_34 : Rule := ⟨.technical, "在航道上实施疏浚、清障作业，", "符合", "航道疏浚、清障技术规范", []⟩
theorem rule_24d951f38b16_34 (e : Evidence) :
    review check_24d951f38b16_34 e = .unmet ↔ gap check_24d951f38b16_34 e :=
  gap_iff check_24d951f38b16_34 e
example : tests check_24d951f38b16_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第三十五条（节选）　在航道内采挖砂石、泥土，应当符合航道安全的要求，
规定要求核对
-/
def check_24d951f38b16_35 : Rule := ⟨.provisions, "在航道内采挖砂石、泥土，", "符合", "航道安全的要求", []⟩
theorem rule_24d951f38b16_35 (e : Evidence) :
    review check_24d951f38b16_35 e = .unmet ↔ gap check_24d951f38b16_35 e :=
  gap_iff check_24d951f38b16_35 e
example : tests check_24d951f38b16_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第十条（节选）　盲道的设置应当符合国家标准。
标准规范核对
-/
def check_e3b6f3942ad4_10 : Rule := ⟨.technical, "盲道的设置", "符合", "国家标准", []⟩
theorem rule_e3b6f3942ad4_10 (e : Evidence) :
    review check_e3b6f3942ad4_10 e = .unmet ↔ gap check_e3b6f3942ad4_10 e :=
  gap_iff check_e3b6f3942ad4_10 e
example : tests check_e3b6f3942ad4_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第二十九条（节选）　在本市从事互联网租赁自行车经营的企业，应当符合国家、省和本市有关规定，
规定要求核对
-/
def check_e3b6f3942ad4_29 : Rule := ⟨.provisions, "在本市从事互联网租赁自行车经营的企业，", "符合", "国家、省和本市有关规定", []⟩
theorem rule_e3b6f3942ad4_29 (e : Evidence) :
    review check_e3b6f3942ad4_29 e = .unmet ↔ gap check_e3b6f3942ad4_29 e :=
  gap_iff check_e3b6f3942ad4_29 e
example : tests check_e3b6f3942ad4_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第五十一条（节选）　交通信用管理应当遵循客观、公正、准确、便利的原则，
并列原则核对
-/
def check_e3b6f3942ad4_51 : Rule := ⟨.principles, "交通信用管理", "遵循", "客观", ["公正", "准确", "便利"]⟩
theorem rule_e3b6f3942ad4_51 (e : Evidence) :
    review check_e3b6f3942ad4_51 e = .unmet ↔ gap check_e3b6f3942ad4_51 e :=
  gap_iff check_e3b6f3942ad4_51 e
example : tests check_e3b6f3942ad4_51 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第十一条（节选）　信报箱的设置应当符合国家标准。
标准规范核对
-/
def check_263f170233a2_11 : Rule := ⟨.technical, "信报箱的设置", "符合", "国家标准", []⟩
theorem rule_263f170233a2_11 (e : Evidence) :
    review check_263f170233a2_11 e = .unmet ↔ gap check_263f170233a2_11 e :=
  gap_iff check_263f170233a2_11 e
example : tests check_263f170233a2_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第十四条（节选）　邮政企业、快递企业服务专用车辆应当符合国家、省、市道路交通安全法律、法规的规定，
规定要求核对
-/
def check_263f170233a2_14 : Rule := ⟨.provisions, "邮政企业、快递企业服务专用车辆", "符合", "国家、省、市道路交通安全法律、法规的规定", []⟩
theorem rule_263f170233a2_14 (e : Evidence) :
    review check_263f170233a2_14 e = .unmet ↔ gap check_263f170233a2_14 e :=
  gap_iff check_263f170233a2_14 e
example : tests check_263f170233a2_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第十条（节选）　长江岸线保护详细规划应当符合长江流域发展规划、国土空间规划以及长江岸线保护和开发利用总体规划，
规划方案核对
-/
def check_44474dc3f795_10 : Rule := ⟨.planning, "长江岸线保护详细规划", "符合", "长江流域发展规划、国土空间规划以及长江岸线保护和开发利用总体规划", []⟩
theorem rule_44474dc3f795_10 (e : Evidence) :
    review check_44474dc3f795_10 e = .unmet ↔ gap check_44474dc3f795_10 e :=
  gap_iff check_44474dc3f795_10 e
example : tests check_44474dc3f795_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第十一条（节选）　岸线分区管理和用途管制应当符合长江岸线保护和开发利用总体规划以及生态保护红线管控要求。
规定要求核对
-/
def check_44474dc3f795_11 : Rule := ⟨.provisions, "岸线分区管理和用途管制", "符合", "长江岸线保护和开发利用总体规划以及生态保护红线管控要求", []⟩
theorem rule_44474dc3f795_11 (e : Evidence) :
    review check_44474dc3f795_11 e = .unmet ↔ gap check_44474dc3f795_11 e :=
  gap_iff check_44474dc3f795_11 e
example : tests check_44474dc3f795_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第二十一条（节选）　长江桥梁隧道收取通行费应当符合国家、省有关规定。
规定要求核对
-/
def check_0bd80b8b2bd0_21 : Rule := ⟨.provisions, "长江桥梁隧道收取通行费", "符合", "国家、省有关规定", []⟩
theorem rule_0bd80b8b2bd0_21 (e : Evidence) :
    review check_0bd80b8b2bd0_21 e = .unmet ↔ gap check_0bd80b8b2bd0_21 e :=
  gap_iff check_0bd80b8b2bd0_21 e
example : tests check_0bd80b8b2bd0_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
