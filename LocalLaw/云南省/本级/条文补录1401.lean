import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第三条（节选）　专利促进与保护工作应当遵循激励创造、有效运用、依法保护、科学管理的原则。
并列原则核对
-/
def check_8db0bf5a8a17_3 : Rule := ⟨.principles, "专利促进与保护工作", "遵循", "激励创造", ["有效运用", "依法保护", "科学管理"]⟩
theorem rule_8db0bf5a8a17_3 (e : Evidence) :
    review check_8db0bf5a8a17_3 e = .unmet ↔ gap check_8db0bf5a8a17_3 e :=
  gap_iff check_8db0bf5a8a17_3 e
example : tests check_8db0bf5a8a17_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第二十一条（节选）　中药材的种植养殖、采集、贮存、加工以及中药饮片炮制应当符合有关标准、技术规范和管理规定。
规定要求核对
-/
def check_e0158d0e7f7b_21 : Rule := ⟨.provisions, "中药材的种植养殖、采集、贮存、加工以及中药饮片炮制", "符合", "有关标准、技术规范和管理规定", []⟩
theorem rule_e0158d0e7f7b_21 (e : Evidence) :
    review check_e0158d0e7f7b_21 e = .unmet ↔ gap check_e0158d0e7f7b_21 e :=
  gap_iff check_e0158d0e7f7b_21 e
example : tests check_e0158d0e7f7b_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第十六条（节选）　中小企业发展基金和各级人民政府出资设立的各类产业基金、创业投资基金，应当遵循政府引导、市场运作和专业管理的原则，
并列原则核对
-/
def check_4c7f832d92d2_16 : Rule := ⟨.principles, "中小企业发展基金和各级人民政府出资设立的各类产业基金、创业投资基金，", "遵循", "政府引导", ["市场运作和专业管理"]⟩
theorem rule_4c7f832d92d2_16 (e : Evidence) :
    review check_4c7f832d92d2_16 e = .unmet ↔ gap check_4c7f832d92d2_16 e :=
  gap_iff check_4c7f832d92d2_16 e
example : tests check_4c7f832d92d2_16 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第四条（节选）　丽江古城的保护管理，应当遵循科学规划、有效保护、合理利用、严格管理的原则。
并列原则核对
-/
def check_94c6a4fb732b_4 : Rule := ⟨.principles, "丽江古城的保护管理，", "遵循", "科学规划", ["有效保护", "合理利用", "严格管理"]⟩
theorem rule_94c6a4fb732b_4 (e : Evidence) :
    review check_94c6a4fb732b_4 e = .unmet ↔ gap check_94c6a4fb732b_4 e :=
  gap_iff check_94c6a4fb732b_4 e
example : tests check_94c6a4fb732b_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e92f6a2887
原文节选
第七条（节选）　体育设施的建设，应当遵循统筹安排、因地制宜、合理布局、规范实用、方便群众的原则。
并列原则核对
-/
def check_700b1c6fe47b_7 : Rule := ⟨.principles, "体育设施的建设，", "遵循", "统筹安排", ["因地制宜", "合理布局", "规范实用", "方便群众"]⟩
theorem rule_700b1c6fe47b_7 (e : Evidence) :
    review check_700b1c6fe47b_7 e = .unmet ↔ gap check_700b1c6fe47b_7 e :=
  gap_iff check_700b1c6fe47b_7 e
example : tests check_700b1c6fe47b_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第四条（节选）　促进民族自治地方科学技术进步应当坚持因地制宜、分类指导、发挥优势的原则，
并列原则核对
-/
def check_7a5747c9611a_4 : Rule := ⟨.principles, "促进民族自治地方科学技术进步", "坚持", "因地制宜", ["分类指导", "发挥优势"]⟩
theorem rule_7a5747c9611a_4 (e : Evidence) :
    review check_7a5747c9611a_4 e = .unmet ↔ gap check_7a5747c9611a_4 e :=
  gap_iff check_7a5747c9611a_4 e
example : tests check_7a5747c9611a_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第十七条（节选）　全民健身体育设施应当符合国家质量标准和安全标准。
标准规范核对
-/
def check_f94b97ff836f_17 : Rule := ⟨.technical, "全民健身体育设施", "符合", "国家质量标准和安全标准", []⟩
theorem rule_f94b97ff836f_17 (e : Evidence) :
    review check_f94b97ff836f_17 e = .unmet ↔ gap check_f94b97ff836f_17 e :=
  gap_iff check_f94b97ff836f_17 e
example : tests check_f94b97ff836f_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第四条（节选）　警务辅助人员管理应当遵循依法规范、权责明晰、合理保障、严格监督和谁使用、谁管理、谁负责的原则。
并列原则核对
-/
def check_78a7762085a8_4 : Rule := ⟨.principles, "警务辅助人员管理", "遵循", "依法规范", ["权责明晰", "合理保障", "严格监督和谁使用", "谁管理", "谁负责"]⟩
theorem rule_78a7762085a8_4 (e : Evidence) :
    review check_78a7762085a8_4 e = .unmet ↔ gap check_78a7762085a8_4 e :=
  gap_iff check_78a7762085a8_4 e
example : tests check_78a7762085a8_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第十一条（节选）　警务辅助人员的招聘应当遵循公开、公平、公正、竞争、择优的原则，
并列原则核对
-/
def check_78a7762085a8_11 : Rule := ⟨.principles, "警务辅助人员的招聘", "遵循", "公开", ["公平", "公正", "竞争", "择优"]⟩
theorem rule_78a7762085a8_11 (e : Evidence) :
    review check_78a7762085a8_11 e = .unmet ↔ gap check_78a7762085a8_11 e :=
  gap_iff check_78a7762085a8_11 e
example : tests check_78a7762085a8_11 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第十条（节选）　农业机械作业时，其安全技术状态及安全设施，必须符合国家规定的农业机械运行安全技术条件和标准。
标准规范核对
-/
def check_20cb3e65ad13_10 : Rule := ⟨.technical, "农业机械作业时，其安全技术状态及安全设施，", "符合", "国家规定的农业机械运行安全技术条件和标准", []⟩
theorem rule_20cb3e65ad13_10 (e : Evidence) :
    review check_20cb3e65ad13_10 e = .unmet ↔ gap check_20cb3e65ad13_10 e :=
  gap_iff check_20cb3e65ad13_10 e
example : tests check_20cb3e65ad13_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第二十条（节选）　从事农业机械作业服务的单位和个人必须执行县级以上农业机械管理部门制定的农业机械作业质量标准，
标准规范核对
-/
def check_98bcad48424e_20 : Rule := ⟨.technical, "从事农业机械作业服务的单位和个人", "执行", "县级以上农业机械管理部门制定的农业机械作业质量标准", []⟩
theorem rule_98bcad48424e_20 (e : Evidence) :
    review check_98bcad48424e_20 e = .unmet ↔ gap check_98bcad48424e_20 e :=
  gap_iff check_98bcad48424e_20 e
example : tests check_98bcad48424e_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第十三条（节选）　向农业生产者提供农药、肥料和作为肥料的城镇垃圾、污泥，必须符合国家有关标准。
标准规范核对
-/
def check_5daa6db1bd0f_13 : Rule := ⟨.technical, "向农业生产者提供农药、肥料和作为肥料的城镇垃圾、污泥，", "符合", "国家有关标准", []⟩
theorem rule_5daa6db1bd0f_13 (e : Evidence) :
    review check_5daa6db1bd0f_13 e = .unmet ↔ gap check_5daa6db1bd0f_13 e :=
  gap_iff check_5daa6db1bd0f_13 e
example : tests check_5daa6db1bd0f_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第十四条（节选）　使用农药应当符合国家有关农药安全使用的规定和标准。
标准规范核对
-/
def check_5daa6db1bd0f_14 : Rule := ⟨.technical, "使用农药", "符合", "国家有关农药安全使用的规定和标准", []⟩
theorem rule_5daa6db1bd0f_14 (e : Evidence) :
    review check_5daa6db1bd0f_14 e = .unmet ↔ gap check_5daa6db1bd0f_14 e :=
  gap_iff check_5daa6db1bd0f_14 e
example : tests check_5daa6db1bd0f_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第十三条（节选）　安全防护设施、警示标志的设置应当符合国家和本省有关标准。
标准规范核对
-/
def check_d68e3d3cfcfe_13 : Rule := ⟨.technical, "安全防护设施、警示标志的设置", "符合", "国家和本省有关标准", []⟩
theorem rule_d68e3d3cfcfe_13 (e : Evidence) :
    review check_d68e3d3cfcfe_13 e = .unmet ↔ gap check_d68e3d3cfcfe_13 e :=
  gap_iff check_d68e3d3cfcfe_13 e
example : tests check_d68e3d3cfcfe_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第三十条（节选）　历史文化名城、名镇、名村、名街保护范围内的土地利用和各项建设，应当符合经批准的保护规划和保护详细规划。
规划方案核对
-/
def check_de6d0d43c97f_30 : Rule := ⟨.planning, "历史文化名城、名镇、名村、名街保护范围内的土地利用和各项建设，", "符合", "经批准的保护规划和保护详细规划", []⟩
theorem rule_de6d0d43c97f_30 (e : Evidence) :
    review check_de6d0d43c97f_30 e = .unmet ↔ gap check_de6d0d43c97f_30 e :=
  gap_iff check_de6d0d43c97f_30 e
example : tests check_de6d0d43c97f_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文节选
第三条（节选）　发展新型墙体材料应当遵循技术创新、保护土地、资源综合利用、清洁生产、节能环保和因地制宜的原则。
并列原则核对
-/
def check_224995b3831f_3 : Rule := ⟨.principles, "发展新型墙体材料", "遵循", "技术创新", ["保护土地", "资源综合利用", "清洁生产", "节能环保和因地制宜"]⟩
theorem rule_224995b3831f_3 (e : Evidence) :
    review check_224995b3831f_3 e = .unmet ↔ gap check_224995b3831f_3 e :=
  gap_iff check_224995b3831f_3 e
example : tests check_224995b3831f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文节选
第三条（节选）　古茶树的保护管理和研究利用应当遵循保护优先、科学管理、有序开发、可持续发展的原则，
并列原则核对
-/
def check_7728ff36266a_3 : Rule := ⟨.principles, "古茶树的保护管理和研究利用", "遵循", "保护优先", ["科学管理", "有序开发", "可持续发展"]⟩
theorem rule_7728ff36266a_3 (e : Evidence) :
    review check_7728ff36266a_3 e = .unmet ↔ gap check_7728ff36266a_3 e :=
  gap_iff check_7728ff36266a_3 e
example : tests check_7728ff36266a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第六条（节选）　司法鉴定活动应当遵循科学、客观、公正的原则，
并列原则核对
-/
def check_1e78d0a27883_6 : Rule := ⟨.principles, "司法鉴定活动", "遵循", "科学", ["客观", "公正"]⟩
theorem rule_1e78d0a27883_6 (e : Evidence) :
    review check_1e78d0a27883_6 e = .unmet ↔ gap check_1e78d0a27883_6 e :=
  gap_iff check_1e78d0a27883_6 e
example : tests check_1e78d0a27883_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第三十九条（节选）　清扫、收集、运输、处理城乡生活垃圾，应当遵守国家有关环境保护和环境卫生管理的规定，
规定要求核对
-/
def check_88f520676101_39 : Rule := ⟨.provisions, "清扫、收集、运输、处理城乡生活垃圾，", "遵守", "国家有关环境保护和环境卫生管理的规定", []⟩
theorem rule_88f520676101_39 (e : Evidence) :
    review check_88f520676101_39 e = .unmet ↔ gap check_88f520676101_39 e :=
  gap_iff check_88f520676101_39 e
example : tests check_88f520676101_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第十条（节选）　国家公园的设立应当符合云南省国家公园发展规划和云南省国家公园地方标准，
标准规范核对
-/
def check_2a1f5f75a109_10 : Rule := ⟨.technical, "国家公园的设立", "符合", "云南省国家公园发展规划和云南省国家公园地方标准", []⟩
theorem rule_2a1f5f75a109_10 (e : Evidence) :
    review check_2a1f5f75a109_10 e = .unmet ↔ gap check_2a1f5f75a109_10 e :=
  gap_iff check_2a1f5f75a109_10 e
example : tests check_2a1f5f75a109_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第五十条（节选）　县级以上人民政府土地储备机构的设立和管理应当符合国家和省人民政府的相关规定。
规定要求核对
-/
def check_05f6355fd45e_50 : Rule := ⟨.provisions, "县级以上人民政府土地储备机构的设立和管理", "符合", "国家和省人民政府的相关规定", []⟩
theorem rule_05f6355fd45e_50 (e : Evidence) :
    review check_05f6355fd45e_50 e = .unmet ↔ gap check_05f6355fd45e_50 e :=
  gap_iff check_05f6355fd45e_50 e
example : tests check_05f6355fd45e_50 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第四条（节选）　土地使用权人从事土地开发利用活动，企业事业单位和其他生产经营者从事生产经营活动，应当遵守生态文明建设法律法规，
规定要求核对
-/
def check_ab2f3d2a2ddd_4 : Rule := ⟨.provisions, "土地使用权人从事土地开发利用活动，企业事业单位和其他生产经营者从事生产经营活动，", "遵守", "生态文明建设法律法规", []⟩
theorem rule_ab2f3d2a2ddd_4 (e : Evidence) :
    review check_ab2f3d2a2ddd_4 e = .unmet ↔ gap check_ab2f3d2a2ddd_4 e :=
  gap_iff check_ab2f3d2a2ddd_4 e
example : tests check_ab2f3d2a2ddd_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文节选
第四条（节选）　地方志工作应当坚持依法修志、存真求实、确保质量的原则。
并列原则核对
-/
def check_d100e2576239_4 : Rule := ⟨.principles, "地方志工作", "坚持", "依法修志", ["存真求实", "确保质量"]⟩
theorem rule_d100e2576239_4 (e : Evidence) :
    review check_d100e2576239_4 e = .unmet ↔ gap check_d100e2576239_4 e :=
  gap_iff check_d100e2576239_4 e
example : tests check_d100e2576239_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循城乡统筹、科学规划、合理布局、节约土地、集约发展和先规划后建设的原则，
并列原则核对
-/
def check_bba0e05a6b9b_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["科学规划", "合理布局", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_bba0e05a6b9b_3 (e : Evidence) :
    review check_bba0e05a6b9b_3 e = .unmet ↔ gap check_bba0e05a6b9b_3 e :=
  gap_iff check_bba0e05a6b9b_3 e
example : tests check_bba0e05a6b9b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第十三条（节选）　公民、法人和其他组织面向学龄前儿童开发的广播影视、图书报刊、音像制品、游戏软件以及教具和玩具等文化产品，应当符合儿童身心发展规律和国家规定的安全卫生标准。
标准规范核对
-/
def check_f8a63c1ff232_13 : Rule := ⟨.technical, "公民、法人和其他组织面向学龄前儿童开发的广播影视、图书报刊、音像制品、游戏软件以及教具和玩具等文化产品，", "符合", "儿童身心发展规律和国家规定的安全卫生标准", []⟩
theorem rule_f8a63c1ff232_13 (e : Evidence) :
    review check_f8a63c1ff232_13 e = .unmet ↔ gap check_f8a63c1ff232_13 e :=
  gap_iff check_f8a63c1ff232_13 e
example : tests check_f8a63c1ff232_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第七条（节选）　学生、教职员工应当遵守法律、法规和国家有关学校安全管理的规定，
规定要求核对
-/
def check_97b28c9ae061_7 : Rule := ⟨.provisions, "学生、教职员工", "遵守", "法律、法规和国家有关学校安全管理的规定", []⟩
theorem rule_97b28c9ae061_7 (e : Evidence) :
    review check_97b28c9ae061_7 e = .unmet ↔ gap check_97b28c9ae061_7 e :=
  gap_iff check_97b28c9ae061_7 e
example : tests check_97b28c9ae061_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第四十一条（节选）　学校安全事故处理应当遵循依法、客观、公正、合理的原则。
并列原则核对
-/
def check_97b28c9ae061_41 : Rule := ⟨.principles, "学校安全事故处理", "遵循", "依法", ["客观", "公正", "合理"]⟩
theorem rule_97b28c9ae061_41 (e : Evidence) :
    review check_97b28c9ae061_41 e = .unmet ↔ gap check_97b28c9ae061_41 e :=
  gap_iff check_97b28c9ae061_41 e
example : tests check_97b28c9ae061_41 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第二十八条（节选）　公共场所的安全通道、安全标志等安全设施，应当符合有关法律、法规和标准的规定。
规定要求核对
-/
def check_2f23ad7f1a9c_28 : Rule := ⟨.provisions, "公共场所的安全通道、安全标志等安全设施，", "符合", "有关法律、法规和标准的规定", []⟩
theorem rule_2f23ad7f1a9c_28 (e : Evidence) :
    review check_2f23ad7f1a9c_28 e = .unmet ↔ gap check_2f23ad7f1a9c_28 e :=
  gap_iff check_2f23ad7f1a9c_28 e
example : tests check_2f23ad7f1a9c_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第三十七条（节选）　互联网宗教信息服务的内容应当符合有关法律、法规、规章和宗教事务管理的相关规定。
规定要求核对
-/
def check_e4e4c62831a2_37 : Rule := ⟨.provisions, "互联网宗教信息服务的内容", "符合", "有关法律、法规、规章和宗教事务管理的相关规定", []⟩
theorem rule_e4e4c62831a2_37 (e : Evidence) :
    review check_e4e4c62831a2_37 e = .unmet ↔ gap check_e4e4c62831a2_37 e :=
  gap_iff check_e4e4c62831a2_37 e
example : tests check_e4e4c62831a2_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第二十七条（节选）　涉及动物实验伦理问题和物种安全的工作，应当符合国家有关规定。
规定要求核对
-/
def check_401aef5601ea_27 : Rule := ⟨.provisions, "涉及动物实验伦理问题和物种安全的工作，", "符合", "国家有关规定", []⟩
theorem rule_401aef5601ea_27 (e : Evidence) :
    review check_401aef5601ea_27 e = .unmet ↔ gap check_401aef5601ea_27 e :=
  gap_iff check_401aef5601ea_27 e
example : tests check_401aef5601ea_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第二十四条（节选）　从事招标代理的单位，应当执行国家和省有关建设工程招标投标的管理规定。
规定要求核对
-/
def check_5ef6de54a6c4_24 : Rule := ⟨.provisions, "从事招标代理的单位，", "执行", "国家和省有关建设工程招标投标的管理规定", []⟩
theorem rule_5ef6de54a6c4_24 (e : Evidence) :
    review check_5ef6de54a6c4_24 e = .unmet ↔ gap check_5ef6de54a6c4_24 e :=
  gap_iff check_5ef6de54a6c4_24 e
example : tests check_5ef6de54a6c4_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第三十一条（节选）　建设工程的勘察、设计应当执行国家有关标准和规范，
规定要求核对
-/
def check_5ef6de54a6c4_31 : Rule := ⟨.provisions, "建设工程的勘察、设计", "执行", "国家有关标准和规范", []⟩
theorem rule_5ef6de54a6c4_31 (e : Evidence) :
    review check_5ef6de54a6c4_31 e = .unmet ↔ gap check_5ef6de54a6c4_31 e :=
  gap_iff check_5ef6de54a6c4_31 e
example : tests check_5ef6de54a6c4_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第二十一条（节选）　建设工程勘察、设计收费应当符合国家建设工程勘察、设计收费标准。
标准规范核对
-/
def check_15849bb47fa9_21 : Rule := ⟨.technical, "建设工程勘察、设计收费", "符合", "国家建设工程勘察、设计收费标准", []⟩
theorem rule_15849bb47fa9_21 (e : Evidence) :
    review check_15849bb47fa9_21 e = .unmet ↔ gap check_15849bb47fa9_21 e :=
  gap_iff check_15849bb47fa9_21 e
example : tests check_15849bb47fa9_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第十五条（节选）　承担地震安全性评价的单位，应当符合国家有关从业要求，
规定要求核对
-/
def check_6f45621a6835_15 : Rule := ⟨.provisions, "承担地震安全性评价的单位，", "符合", "国家有关从业要求", []⟩
theorem rule_6f45621a6835_15 (e : Evidence) :
    review check_6f45621a6835_15 e = .unmet ↔ gap check_6f45621a6835_15 e :=
  gap_iff check_6f45621a6835_15 e
example : tests check_6f45621a6835_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第十九条（节选）　城乡房屋建筑工程的选址，应当符合抗震防灾规划的要求。
规划方案核对
-/
def check_6f45621a6835_19 : Rule := ⟨.planning, "城乡房屋建筑工程的选址，", "符合", "抗震防灾规划的要求", []⟩
theorem rule_6f45621a6835_19 (e : Evidence) :
    review check_6f45621a6835_19 e = .unmet ↔ gap check_6f45621a6835_19 e :=
  gap_iff check_6f45621a6835_19 e
example : tests check_6f45621a6835_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第四条（节选）　开展慈善活动，应当遵循合法、自愿、诚信、非营利的原则，
并列原则核对
-/
def check_df51939f6279_4 : Rule := ⟨.principles, "开展慈善活动，", "遵循", "合法", ["自愿", "诚信", "非营利"]⟩
theorem rule_df51939f6279_4 (e : Evidence) :
    review check_df51939f6279_4 e = .unmet ↔ gap check_df51939f6279_4 e :=
  gap_iff check_df51939f6279_4 e
example : tests check_df51939f6279_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第十七条（节选）　举办技术交易会应当遵守国家有关技术交易会的规定。
规定要求核对
-/
def check_082ac1a05497_17 : Rule := ⟨.provisions, "举办技术交易会", "遵守", "国家有关技术交易会的规定", []⟩
theorem rule_082ac1a05497_17 (e : Evidence) :
    review check_082ac1a05497_17 e = .unmet ↔ gap check_082ac1a05497_17 e :=
  gap_iff check_082ac1a05497_17 e
example : tests check_082ac1a05497_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第二十一条（节选）　技术商品的广告必须符合国家法律、法规有关广告管理的规定，
规定要求核对
-/
def check_082ac1a05497_21 : Rule := ⟨.provisions, "技术商品的广告", "符合", "国家法律、法规有关广告管理的规定", []⟩
theorem rule_082ac1a05497_21 (e : Evidence) :
    review check_082ac1a05497_21 e = .unmet ↔ gap check_082ac1a05497_21 e :=
  gap_iff check_082ac1a05497_21 e
example : tests check_082ac1a05497_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文节选
第三条（节选）　水泥生产和使用应当坚持发展散装、限制袋装的原则，
并列原则核对
-/
def check_8d5c6e2b6953_3 : Rule := ⟨.principles, "水泥生产和使用", "坚持", "发展散装", ["限制袋装"]⟩
theorem rule_8d5c6e2b6953_3 (e : Evidence) :
    review check_8d5c6e2b6953_3 e = .unmet ↔ gap check_8d5c6e2b6953_3 e :=
  gap_iff check_8d5c6e2b6953_3 e
example : tests check_8d5c6e2b6953_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文节选
第二十条（节选）　新建、扩建、改建预拌混凝土、预拌砂浆生产项目应当符合全省散装水泥发展和应用专项规划、当地散装水泥发展和应用实施方案，
规划方案核对
-/
def check_8d5c6e2b6953_20 : Rule := ⟨.planning, "新建、扩建、改建预拌混凝土、预拌砂浆生产项目", "符合", "全省散装水泥发展和应用专项规划、当地散装水泥发展和应用实施方案", []⟩
theorem rule_8d5c6e2b6953_20 (e : Evidence) :
    review check_8d5c6e2b6953_20 e = .unmet ↔ gap check_8d5c6e2b6953_20 e :=
  gap_iff check_8d5c6e2b6953_20 e
example : tests check_8d5c6e2b6953_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第二十二条（节选）　旅游景区、旅游饭店等主要旅游要素项目的新建、改建、扩建，应当符合旅游发展规划。
规划方案核对
-/
def check_2b4b74dd4243_22 : Rule := ⟨.planning, "旅游景区、旅游饭店等主要旅游要素项目的新建、改建、扩建，", "符合", "旅游发展规划", []⟩
theorem rule_2b4b74dd4243_22 (e : Evidence) :
    review check_2b4b74dd4243_22 e = .unmet ↔ gap check_2b4b74dd4243_22 e :=
  gap_iff check_2b4b74dd4243_22 e
example : tests check_2b4b74dd4243_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第二十五条（节选）　国有旅游资源经营权依法出让的，应当遵循公开、公平和公正的原则，
并列原则核对
-/
def check_2b4b74dd4243_25 : Rule := ⟨.principles, "国有旅游资源经营权依法出让的，", "遵循", "公开", ["公平和公正"]⟩
theorem rule_2b4b74dd4243_25 (e : Evidence) :
    review check_2b4b74dd4243_25 e = .unmet ↔ gap check_2b4b74dd4243_25 e :=
  gap_iff check_2b4b74dd4243_25 e
example : tests check_2b4b74dd4243_25 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第二十一条（节选）　无线电管理机构审批无线电专用通信网，应当遵循节约频率资源、有利于无线电电磁环境保护的原则，
并列原则核对
-/
def check_7de1530649c5_21 : Rule := ⟨.principles, "无线电管理机构审批无线电专用通信网，", "遵循", "节约频率资源", ["有利于无线电电磁环境保护"]⟩
theorem rule_7de1530649c5_21 (e : Evidence) :
    review check_7de1530649c5_21 e = .unmet ↔ gap check_7de1530649c5_21 e :=
  gap_iff check_7de1530649c5_21 e
example : tests check_7de1530649c5_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第十八条（节选）　星云湖流域国土空间开发利用活动应当符合星云湖流域国土空间保护和科学利用专项规划要求，
规划方案核对
-/
def check_ca9129c41251_18 : Rule := ⟨.planning, "星云湖流域国土空间开发利用活动", "符合", "星云湖流域国土空间保护和科学利用专项规划要求", []⟩
theorem rule_ca9129c41251_18 (e : Evidence) :
    review check_ca9129c41251_18 e = .unmet ↔ gap check_ca9129c41251_18 e :=
  gap_iff check_ca9129c41251_18 e
example : tests check_ca9129c41251_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第二十七条（节选）　入湖船只及人员应当遵守水上交通安全管理的有关规定，
规定要求核对
-/
def check_ca9129c41251_27 : Rule := ⟨.provisions, "入湖船只及人员", "遵守", "水上交通安全管理的有关规定", []⟩
theorem rule_ca9129c41251_27 (e : Evidence) :
    review check_ca9129c41251_27 e = .unmet ↔ gap check_ca9129c41251_27 e :=
  gap_iff check_ca9129c41251_27 e
example : tests check_ca9129c41251_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第十九条（节选）　保护区内新建的电力、通信等设施，应当符合保护区规划，
规划方案核对
-/
def check_073a43434952_19 : Rule := ⟨.planning, "保护区内新建的电力、通信等设施，", "符合", "保护区规划", []⟩
theorem rule_073a43434952_19 (e : Evidence) :
    review check_073a43434952_19 e = .unmet ↔ gap check_073a43434952_19 e :=
  gap_iff check_073a43434952_19 e
example : tests check_073a43434952_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第七条（节选）　街巷与地块的空间环境设计，应当符合城市控制性详细规划、修建性详细规划。
规划方案核对
-/
def check_9374027db797_7 : Rule := ⟨.planning, "街巷与地块的空间环境设计，", "符合", "城市控制性详细规划、修建性详细规划", []⟩
theorem rule_9374027db797_7 (e : Evidence) :
    review check_9374027db797_7 e = .unmet ↔ gap check_9374027db797_7 e :=
  gap_iff check_9374027db797_7 e
example : tests check_9374027db797_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第十六条（节选）　城市绿化应当符合城市绿地系统规划。
规划方案核对
-/
def check_9374027db797_16 : Rule := ⟨.planning, "城市绿化", "符合", "城市绿地系统规划", []⟩
theorem rule_9374027db797_16 (e : Evidence) :
    review check_9374027db797_16 e = .unmet ↔ gap check_9374027db797_16 e :=
  gap_iff check_9374027db797_16 e
example : tests check_9374027db797_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第二十六条（节选）　城市景观照明应当符合城市照明专项规划和技术规范的要求，
规定要求核对
-/
def check_9374027db797_26 : Rule := ⟨.provisions, "城市景观照明", "符合", "城市照明专项规划和技术规范的要求", []⟩
theorem rule_9374027db797_26 (e : Evidence) :
    review check_9374027db797_26 e = .unmet ↔ gap check_9374027db797_26 e :=
  gap_iff check_9374027db797_26 e
example : tests check_9374027db797_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第十七条（节选）　城市给排水设施建设应当符合城市规划要求，
规划方案核对
-/
def check_1b5e79f708cb_17 : Rule := ⟨.planning, "城市给排水设施建设", "符合", "城市规划要求", []⟩
theorem rule_1b5e79f708cb_17 (e : Evidence) :
    review check_1b5e79f708cb_17 e = .unmet ↔ gap check_1b5e79f708cb_17 e :=
  gap_iff check_1b5e79f708cb_17 e
example : tests check_1b5e79f708cb_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第十八条（节选）　二次供水设施建设应当符合国家标准和卫生要求，
规定要求核对
-/
def check_1b5e79f708cb_18 : Rule := ⟨.provisions, "二次供水设施建设", "符合", "国家标准和卫生要求", []⟩
theorem rule_1b5e79f708cb_18 (e : Evidence) :
    review check_1b5e79f708cb_18 e = .unmet ↔ gap check_1b5e79f708cb_18 e :=
  gap_iff check_1b5e79f708cb_18 e
example : tests check_1b5e79f708cb_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第十八条（节选）　杞麓湖流域国土空间开发利用活动应当符合杞麓湖流域国土空间保护和科学利用专项规划要求，
规划方案核对
-/
def check_3987c82b6028_18 : Rule := ⟨.planning, "杞麓湖流域国土空间开发利用活动", "符合", "杞麓湖流域国土空间保护和科学利用专项规划要求", []⟩
theorem rule_3987c82b6028_18 (e : Evidence) :
    review check_3987c82b6028_18 e = .unmet ↔ gap check_3987c82b6028_18 e :=
  gap_iff check_3987c82b6028_18 e
example : tests check_3987c82b6028_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第二十七条（节选）　入湖船只应当遵守水上交通安全管理的有关规定，
规定要求核对
-/
def check_3987c82b6028_27 : Rule := ⟨.provisions, "入湖船只", "遵守", "水上交通安全管理的有关规定", []⟩
theorem rule_3987c82b6028_27 (e : Evidence) :
    review check_3987c82b6028_27 e = .unmet ↔ gap check_3987c82b6028_27 e :=
  gap_iff check_3987c82b6028_27 e
example : tests check_3987c82b6028_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第三十七条（节选）　杞麓湖流域畜禽养殖应当符合畜牧业发展规划、畜禽养殖污染防治规划。
规划方案核对
-/
def check_3987c82b6028_37 : Rule := ⟨.planning, "杞麓湖流域畜禽养殖", "符合", "畜牧业发展规划、畜禽养殖污染防治规划", []⟩
theorem rule_3987c82b6028_37 (e : Evidence) :
    review check_3987c82b6028_37 e = .unmet ↔ gap check_3987c82b6028_37 e :=
  gap_iff check_3987c82b6028_37 e
example : tests check_3987c82b6028_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第三十五条（节选）　档案利用者应当遵守保密法律法规和档案利用的规定，
规定要求核对
-/
def check_771023c484ae_35 : Rule := ⟨.provisions, "档案利用者", "遵守", "保密法律法规和档案利用的规定", []⟩
theorem rule_771023c484ae_35 (e : Evidence) :
    review check_771023c484ae_35 e = .unmet ↔ gap check_771023c484ae_35 e :=
  gap_iff check_771023c484ae_35 e
example : tests check_771023c484ae_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第三十一条（节选）　机场驻场单位在机场控制区、机场公共区的建筑物、构筑物上设置标志、标识应当符合国家有关规定；
规定要求核对
-/
def check_bbc689f75d0d_31 : Rule := ⟨.provisions, "机场驻场单位在机场控制区、机场公共区的建筑物、构筑物上设置标志、标识", "符合", "国家有关规定", []⟩
theorem rule_bbc689f75d0d_31 (e : Evidence) :
    review check_bbc689f75d0d_31 e = .unmet ↔ gap check_bbc689f75d0d_31 e :=
  gap_iff check_bbc689f75d0d_31 e
example : tests check_bbc689f75d0d_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第四十条（节选）　在机场控制区和机场公共区从事经营活动的单位和个人，应当遵守机场管理的有关规定，
规定要求核对
-/
def check_bbc689f75d0d_40 : Rule := ⟨.provisions, "在机场控制区和机场公共区从事经营活动的单位和个人，", "遵守", "机场管理的有关规定", []⟩
theorem rule_bbc689f75d0d_40 (e : Evidence) :
    review check_bbc689f75d0d_40 e = .unmet ↔ gap check_bbc689f75d0d_40 e :=
  gap_iff check_bbc689f75d0d_40 e
example : tests check_bbc689f75d0d_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
原文节选
第十三条（节选）　气候资源探测及其资料的收集、处理、存储、传输、发布等，应当符合国家有关标准、技术规范和保密规定。
规定要求核对
-/
def check_4ee527aa9bcb_13 : Rule := ⟨.provisions, "气候资源探测及其资料的收集、处理、存储、传输、发布等，", "符合", "国家有关标准、技术规范和保密规定", []⟩
theorem rule_4ee527aa9bcb_13 (e : Evidence) :
    review check_4ee527aa9bcb_13 e = .unmet ↔ gap check_4ee527aa9bcb_13 e :=
  gap_iff check_4ee527aa9bcb_13 e
example : tests check_4ee527aa9bcb_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第十八条（节选）　传统村落各类项目必须符合传统村落保护发展规划要求，
规划方案核对
-/
def check_73344a18beca_18 : Rule := ⟨.planning, "传统村落各类项目", "符合", "传统村落保护发展规划要求", []⟩
theorem rule_73344a18beca_18 (e : Evidence) :
    review check_73344a18beca_18 e = .unmet ↔ gap check_73344a18beca_18 e :=
  gap_iff check_73344a18beca_18 e
example : tests check_73344a18beca_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第二十六条（节选）　在绿色发展区新建、改建、扩建项目，应当符合泸沽湖保护和利用规划，
规划方案核对
-/
def check_73344a18beca_26 : Rule := ⟨.planning, "在绿色发展区新建、改建、扩建项目，", "符合", "泸沽湖保护和利用规划", []⟩
theorem rule_73344a18beca_26 (e : Evidence) :
    review check_73344a18beca_26 e = .unmet ↔ gap check_73344a18beca_26 e :=
  gap_iff check_73344a18beca_26 e
example : tests check_73344a18beca_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第二十八条（节选）　在泸沽湖流域内设置户外广告、牌匾、灯箱、宣传栏、标语标牌等，应当符合专项规划、技术规定和有关要求。
规定要求核对
-/
def check_73344a18beca_28 : Rule := ⟨.provisions, "在泸沽湖流域内设置户外广告、牌匾、灯箱、宣传栏、标语标牌等，", "符合", "专项规划、技术规定和有关要求", []⟩
theorem rule_73344a18beca_28 (e : Evidence) :
    review check_73344a18beca_28 e = .unmet ↔ gap check_73344a18beca_28 e :=
  gap_iff check_73344a18beca_28 e
example : tests check_73344a18beca_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第二十四条（节选）　编制地图，应当执行国家有关地图编制标准，
标准规范核对
-/
def check_b472300564e1_24 : Rule := ⟨.technical, "编制地图，", "执行", "国家有关地图编制标准", []⟩
theorem rule_b472300564e1_24 (e : Evidence) :
    review check_b472300564e1_24 e = .unmet ↔ gap check_b472300564e1_24 e :=
  gap_iff check_b472300564e1_24 e
example : tests check_b472300564e1_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第二十八条（节选）　历史文化名城、名镇、名村、名街和用于经营活动的民宅应当符合消防安全要求，
规定要求核对
-/
def check_0495550ab552_28 : Rule := ⟨.provisions, "历史文化名城、名镇、名村、名街和用于经营活动的民宅", "符合", "消防安全要求", []⟩
theorem rule_0495550ab552_28 (e : Evidence) :
    review check_0495550ab552_28 e = .unmet ↔ gap check_0495550ab552_28 e :=
  gap_iff check_0495550ab552_28 e
example : tests check_0495550ab552_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第三十条（节选）　湿地资源的利用，应当符合有关规划，
规划方案核对
-/
def check_bef07a7c59a9_30 : Rule := ⟨.planning, "湿地资源的利用，", "符合", "有关规划", []⟩
theorem rule_bef07a7c59a9_30 (e : Evidence) :
    review check_bef07a7c59a9_30 e = .unmet ↔ gap check_bef07a7c59a9_30 e :=
  gap_iff check_bef07a7c59a9_30 e
example : tests check_bef07a7c59a9_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第三十二条（节选）　人工修复自然湿地应当符合国家和本省有关湿地保护的标准和技术规范。
标准规范核对
-/
def check_bef07a7c59a9_32 : Rule := ⟨.technical, "人工修复自然湿地", "符合", "国家和本省有关湿地保护的标准和技术规范", []⟩
theorem rule_bef07a7c59a9_32 (e : Evidence) :
    review check_bef07a7c59a9_32 e = .unmet ↔ gap check_bef07a7c59a9_32 e :=
  gap_iff check_bef07a7c59a9_32 e
example : tests check_bef07a7c59a9_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第三条（节选）　燃气管理应当坚持统筹规划、保障安全、确保供应、规范服务、节能环保的原则。
并列原则核对
-/
def check_945afbc0a546_3 : Rule := ⟨.principles, "燃气管理", "坚持", "统筹规划", ["保障安全", "确保供应", "规范服务", "节能环保"]⟩
theorem rule_945afbc0a546_3 (e : Evidence) :
    review check_945afbc0a546_3 e = .unmet ↔ gap check_945afbc0a546_3 e :=
  gap_iff check_945afbc0a546_3 e
example : tests check_945afbc0a546_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第三十条（节选）　燃气销售价格和相关服务收费项目、标准的制定、调整，应当遵守法律、行政法规和有关政策的规定。
规定要求核对
-/
def check_945afbc0a546_30 : Rule := ⟨.provisions, "燃气销售价格和相关服务收费项目、标准的制定、调整，", "遵守", "法律、行政法规和有关政策的规定", []⟩
theorem rule_945afbc0a546_30 (e : Evidence) :
    review check_945afbc0a546_30 e = .unmet ↔ gap check_945afbc0a546_30 e :=
  gap_iff check_945afbc0a546_30 e
example : tests check_945afbc0a546_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第四十一条（节选）　本省行政区域内安装的燃气燃烧器具应当符合国家质量标准，
标准规范核对
-/
def check_945afbc0a546_41 : Rule := ⟨.technical, "本省行政区域内安装的燃气燃烧器具", "符合", "国家质量标准", []⟩
theorem rule_945afbc0a546_41 (e : Evidence) :
    review check_945afbc0a546_41 e = .unmet ↔ gap check_945afbc0a546_41 e :=
  gap_iff check_945afbc0a546_41 e
example : tests check_945afbc0a546_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第七条（节选）　城市管理综合行政执法人员履行职责时，应当遵循合法、公开、公正、文明、高效的原则，
并列原则核对
-/
def check_b9e686adc1df_7 : Rule := ⟨.principles, "城市管理综合行政执法人员履行职责时，", "遵循", "合法", ["公开", "公正", "文明", "高效"]⟩
theorem rule_b9e686adc1df_7 (e : Evidence) :
    review check_b9e686adc1df_7 e = .unmet ↔ gap check_b9e686adc1df_7 e :=
  gap_iff check_b9e686adc1df_7 e
example : tests check_b9e686adc1df_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第十三条（节选）　现场搅拌混凝土应当符合国家有关标准和要求，
规定要求核对
-/
def check_b9e686adc1df_13 : Rule := ⟨.provisions, "现场搅拌混凝土", "符合", "国家有关标准和要求", []⟩
theorem rule_b9e686adc1df_13 (e : Evidence) :
    review check_b9e686adc1df_13 e = .unmet ↔ gap check_b9e686adc1df_13 e :=
  gap_iff check_b9e686adc1df_13 e
example : tests check_b9e686adc1df_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第十条（节选）　电信设施建设应当遵循统筹规划、优化配置、资源共享、破除垄断的原则，
并列原则核对
-/
def check_8c89f888c171_10 : Rule := ⟨.principles, "电信设施建设", "遵循", "统筹规划", ["优化配置", "资源共享", "破除垄断"]⟩
theorem rule_8c89f888c171_10 (e : Evidence) :
    review check_8c89f888c171_10 e = .unmet ↔ gap check_8c89f888c171_10 e :=
  gap_iff check_8c89f888c171_10 e
example : tests check_8c89f888c171_10 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第十六条（节选）　其设计、建设应当符合国家有关标准，
标准规范核对
-/
def check_8c89f888c171_16 : Rule := ⟨.technical, "其设计、建设", "符合", "国家有关标准", []⟩
theorem rule_8c89f888c171_16 (e : Evidence) :
    review check_8c89f888c171_16 e = .unmet ↔ gap check_8c89f888c171_16 e :=
  gap_iff check_8c89f888c171_16 e
example : tests check_8c89f888c171_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第十八条（节选）　电信设施应当符合国家电磁辐射安全标准。
标准规范核对
-/
def check_8c89f888c171_18 : Rule := ⟨.technical, "电信设施", "符合", "国家电磁辐射安全标准", []⟩
theorem rule_8c89f888c171_18 (e : Evidence) :
    review check_8c89f888c171_18 e = .unmet ↔ gap check_8c89f888c171_18 e :=
  gap_iff check_8c89f888c171_18 e
example : tests check_8c89f888c171_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第四条（节选）　社会信用体系建设应当遵循政府推动、社会共建、信息共享、奖惩结合、保护权益、强化应用的原则。
并列原则核对
-/
def check_646339c1cae0_4 : Rule := ⟨.principles, "社会信用体系建设", "遵循", "政府推动", ["社会共建", "信息共享", "奖惩结合", "保护权益", "强化应用"]⟩
theorem rule_646339c1cae0_4 (e : Evidence) :
    review check_646339c1cae0_4 e = .unmet ↔ gap check_646339c1cae0_4 e :=
  gap_iff check_646339c1cae0_4 e
example : tests check_646339c1cae0_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第八条（节选）　社会信用信息的采集、归集、公开、共享、查询、修复、使用等活动，应当遵循合法、客观、正当、必要、安全的原则，
并列原则核对
-/
def check_646339c1cae0_8 : Rule := ⟨.principles, "社会信用信息的采集、归集、公开、共享、查询、修复、使用等活动，", "遵循", "合法", ["客观", "正当", "必要", "安全"]⟩
theorem rule_646339c1cae0_8 (e : Evidence) :
    review check_646339c1cae0_8 e = .unmet ↔ gap check_646339c1cae0_8 e :=
  gap_iff check_646339c1cae0_8 e
example : tests check_646339c1cae0_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第四十三条（节选）　市场信用服务机构提供信用产品和信用服务，应当遵循合法、客观、公正、审慎、安全的原则，
并列原则核对
-/
def check_646339c1cae0_43 : Rule := ⟨.principles, "市场信用服务机构提供信用产品和信用服务，", "遵循", "合法", ["客观", "公正", "审慎", "安全"]⟩
theorem rule_646339c1cae0_43 (e : Evidence) :
    review check_646339c1cae0_43 e = .unmet ↔ gap check_646339c1cae0_43 e :=
  gap_iff check_646339c1cae0_43 e
example : tests check_646339c1cae0_43 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第十六条（节选）　程海流域国土空间开发利用活动应当符合程海流域国土空间保护和科学利用专项规划要求，
规划方案核对
-/
def check_aa0082819e1f_16 : Rule := ⟨.planning, "程海流域国土空间开发利用活动", "符合", "程海流域国土空间保护和科学利用专项规划要求", []⟩
theorem rule_aa0082819e1f_16 (e : Evidence) :
    review check_aa0082819e1f_16 e = .unmet ↔ gap check_aa0082819e1f_16 e :=
  gap_iff check_aa0082819e1f_16 e
example : tests check_aa0082819e1f_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文节选
第十五条（节选）　捐赠、征集、收购应当遵循平等自愿、公平、公正的原则。
并列原则核对
-/
def check_74fbb3b67dc7_15 : Rule := ⟨.principles, "捐赠、征集、收购", "遵循", "平等自愿", ["公平", "公正"]⟩
theorem rule_74fbb3b67dc7_15 (e : Evidence) :
    review check_74fbb3b67dc7_15 e = .unmet ↔ gap check_74fbb3b67dc7_15 e :=
  gap_iff check_74fbb3b67dc7_15 e
example : tests check_74fbb3b67dc7_15 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第四十六条（节选）　为老年人设计的居住建筑，应当满足老年人对居住场所的安全、卫生、便利、舒适和无障碍等基本要求。
规定要求核对
-/
def check_7f478852bd49_46 : Rule := ⟨.provisions, "为老年人设计的居住建筑，", "满足", "老年人对居住场所的安全、卫生、便利、舒适和无障碍等基本要求", []⟩
theorem rule_7f478852bd49_46 (e : Evidence) :
    review check_7f478852bd49_46 e = .unmet ↔ gap check_7f478852bd49_46 e :=
  gap_iff check_7f478852bd49_46 e
example : tests check_7f478852bd49_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文节选
第三条（节选）　职业技能鉴定应当遵循客观、公正、公开、科学、规范的原则。
并列原则核对
-/
def check_e4a7f96d9fec_3 : Rule := ⟨.principles, "职业技能鉴定", "遵循", "客观", ["公正", "公开", "科学", "规范"]⟩
theorem rule_e4a7f96d9fec_3 (e : Evidence) :
    review check_e4a7f96d9fec_3 e = .unmet ↔ gap check_e4a7f96d9fec_3 e :=
  gap_iff check_e4a7f96d9fec_3 e
example : tests check_e4a7f96d9fec_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第七条（节选）　职工应当遵守企业、事业单位依法制定的规章制度，
规定要求核对
-/
def check_70e25de10976_7 : Rule := ⟨.provisions, "职工", "遵守", "企业、事业单位依法制定的规章制度", []⟩
theorem rule_70e25de10976_7 (e : Evidence) :
    review check_70e25de10976_7 e = .unmet ↔ gap check_70e25de10976_7 e :=
  gap_iff check_70e25de10976_7 e
example : tests check_70e25de10976_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文节选
第三条（节选）　节约用水工作应当遵循统一规划、综合利用、总量控制、定额管理的原则，
并列原则核对
-/
def check_61bb90e5f8bb_3 : Rule := ⟨.principles, "节约用水工作", "遵循", "统一规划", ["综合利用", "总量控制", "定额管理"]⟩
theorem rule_61bb90e5f8bb_3 (e : Evidence) :
    review check_61bb90e5f8bb_3 e = .unmet ↔ gap check_61bb90e5f8bb_3 e :=
  gap_iff check_61bb90e5f8bb_3 e
example : tests check_61bb90e5f8bb_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441524038b
原文节选
第五条（节选）　生产高能耗产品的单位，应当遵守国家及本省公布的单位产品能耗限额的规定。
规定要求核对
-/
def check_cd5dce7ffe4d_5 : Rule := ⟨.provisions, "生产高能耗产品的单位，", "遵守", "国家及本省公布的单位产品能耗限额的规定", []⟩
theorem rule_cd5dce7ffe4d_5 (e : Evidence) :
    review check_cd5dce7ffe4d_5 e = .unmet ↔ gap check_cd5dce7ffe4d_5 e :=
  gap_iff check_cd5dce7ffe4d_5 e
example : tests check_cd5dce7ffe4d_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第二十五条（节选）　排放污染物，应当符合污染物排放标准、重点污染物排放总量控制指标、排污许可管理和有关法律、法规、规章的要求。
规定要求核对
-/
def check_b8ffb56a6d1d_25 : Rule := ⟨.provisions, "排放污染物，", "符合", "污染物排放标准、重点污染物排放总量控制指标、排污许可管理和有关法律、法规、规章的要求", []⟩
theorem rule_b8ffb56a6d1d_25 (e : Evidence) :
    review check_b8ffb56a6d1d_25 e = .unmet ↔ gap check_b8ffb56a6d1d_25 e :=
  gap_iff check_b8ffb56a6d1d_25 e
example : tests check_b8ffb56a6d1d_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第三条（节选）　道路交通安全工作应当遵循依法管理、方便群众的原则。
并列原则核对
-/
def check_3448b42a8954_3 : Rule := ⟨.principles, "道路交通安全工作", "遵循", "依法管理", ["方便群众"]⟩
theorem rule_3448b42a8954_3 (e : Evidence) :
    review check_3448b42a8954_3 e = .unmet ↔ gap check_3448b42a8954_3 e :=
  gap_iff check_3448b42a8954_3 e
example : tests check_3448b42a8954_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第九条（节选）　从事道路运输及相关业务的经营者应当遵守国家有关安全生产的各项规定，
规定要求核对
-/
def check_6110da471c08_9 : Rule := ⟨.provisions, "从事道路运输及相关业务的经营者", "遵守", "国家有关安全生产的各项规定", []⟩
theorem rule_6110da471c08_9 (e : Evidence) :
    review check_6110da471c08_9 e = .unmet ↔ gap check_6110da471c08_9 e :=
  gap_iff check_6110da471c08_9 e
example : tests check_6110da471c08_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第四十八条（节选）　恢复重建规划采用的抗震设防要求应当符合国家有关标准和规定。
规定要求核对
-/
def check_d4cbab675a47_48 : Rule := ⟨.provisions, "恢复重建规划采用的抗震设防要求", "符合", "国家有关标准和规定", []⟩
theorem rule_d4cbab675a47_48 (e : Evidence) :
    review check_d4cbab675a47_48 e = .unmet ↔ gap check_d4cbab675a47_48 e :=
  gap_iff check_d4cbab675a47_48 e
example : tests check_d4cbab675a47_48 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第十七条（节选）　阳宗海水污染防治、生态环境保护、水资源保护和利用、旅游、环湖景观、综合交通、市政基础设施、绿化等专项规划应当符合阳宗海保护治理规划的要求。
规划方案核对
-/
def check_a6c1c93fcfac_17 : Rule := ⟨.planning, "阳宗海水污染防治、生态环境保护、水资源保护和利用、旅游、环湖景观、综合交通、市政基础设施、绿化等专项规划", "符合", "阳宗海保护治理规划的要求", []⟩
theorem rule_a6c1c93fcfac_17 (e : Evidence) :
    review check_a6c1c93fcfac_17 e = .unmet ↔ gap check_a6c1c93fcfac_17 e :=
  gap_iff check_a6c1c93fcfac_17 e
example : tests check_a6c1c93fcfac_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第二十五条（节选）　放生陆生野生动物应当遵守国家有关规定。
规定要求核对
-/
def check_70c04c95a4c5_25 : Rule := ⟨.provisions, "放生陆生野生动物", "遵守", "国家有关规定", []⟩
theorem rule_70c04c95a4c5_25 (e : Evidence) :
    review check_70c04c95a4c5_25 e = .unmet ↔ gap check_70c04c95a4c5_25 e :=
  gap_iff check_70c04c95a4c5_25 e
example : tests check_70c04c95a4c5_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第十五条（节选）　风景名胜区内的建设项目应当符合经批准的风景名胜区规划。
规划方案核对
-/
def check_4527826d65d0_15 : Rule := ⟨.planning, "风景名胜区内的建设项目", "符合", "经批准的风景名胜区规划", []⟩
theorem rule_4527826d65d0_15 (e : Evidence) :
    review check_4527826d65d0_15 e = .unmet ↔ gap check_4527826d65d0_15 e :=
  gap_iff check_4527826d65d0_15 e
example : tests check_4527826d65d0_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第十九条（节选）　在风景名胜区内设立的各类主题公园，其建设项目应当符合风景名胜区规划，
规划方案核对
-/
def check_4527826d65d0_19 : Rule := ⟨.planning, "在风景名胜区内设立的各类主题公园，其建设项目", "符合", "风景名胜区规划", []⟩
theorem rule_4527826d65d0_19 (e : Evidence) :
    review check_4527826d65d0_19 e = .unmet ↔ gap check_4527826d65d0_19 e :=
  gap_iff check_4527826d65d0_19 e
example : tests check_4527826d65d0_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第二十七条（节选）　风景名胜区内涉及自然资源保护、利用、管理和文物保护以及自然保护区管理的，还应当执行国家有关法律、法规的规定。
规定要求核对
-/
def check_4527826d65d0_27 : Rule := ⟨.provisions, "风景名胜区内涉及自然资源保护、利用、管理和文物保护以及自然保护区管理的，还", "执行", "国家有关法律、法规的规定", []⟩
theorem rule_4527826d65d0_27 (e : Evidence) :
    review check_4527826d65d0_27 e = .unmet ↔ gap check_4527826d65d0_27 e :=
  gap_iff check_4527826d65d0_27 e
example : tests check_4527826d65d0_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云南省龙陵黄龙玉资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d176681117
原文节选
第四条（节选）　龙陵黄龙玉资源的管理，应当坚持保护资源和环境、统一规划、合理开采、综合利用的原则，
并列原则核对
-/
def check_abaa2ad4b8a0_4 : Rule := ⟨.principles, "龙陵黄龙玉资源的管理，", "坚持", "保护资源和环境", ["统一规划", "合理开采", "综合利用"]⟩
theorem rule_abaa2ad4b8a0_4 (e : Evidence) :
    review check_abaa2ad4b8a0_4 e = .unmet ↔ gap check_abaa2ad4b8a0_4 e :=
  gap_iff check_abaa2ad4b8a0_4 e
example : tests check_abaa2ad4b8a0_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
