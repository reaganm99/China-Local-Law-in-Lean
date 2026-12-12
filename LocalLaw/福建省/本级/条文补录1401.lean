import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第十六条（节选）　编制专项规划应当符合《平潭综合实验区总体发展规划》框架要求，
规定要求核对
-/
def check_f566009be44a_16 : Rule := ⟨.provisions, "编制专项规划", "符合", "《平潭综合实验区总体发展规划》框架要求", []⟩
theorem rule_f566009be44a_16 (e : Evidence) :
    review check_f566009be44a_16 e = .unmet ↔ gap check_f566009be44a_16 e :=
  gap_iff check_f566009be44a_16 e
example : tests check_f566009be44a_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第二十条（节选）　实验区的产业项目应当符合经国家批准的产业发展指导目录的要求。
规定要求核对
-/
def check_f566009be44a_20 : Rule := ⟨.provisions, "实验区的产业项目", "符合", "经国家批准的产业发展指导目录的要求", []⟩
theorem rule_f566009be44a_20 (e : Evidence) :
    review check_f566009be44a_20 e = .unmet ↔ gap check_f566009be44a_20 e :=
  gap_iff check_f566009be44a_20 e
example : tests check_f566009be44a_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第二十条（节选）　新建、改建、扩建的住宅区，应当符合国家无障碍设施工程建设标准。
标准规范核对
-/
def check_d74f3835b931_20 : Rule := ⟨.technical, "新建、改建、扩建的住宅区，", "符合", "国家无障碍设施工程建设标准", []⟩
theorem rule_d74f3835b931_20 (e : Evidence) :
    review check_d74f3835b931_20 e = .unmet ↔ gap check_d74f3835b931_20 e :=
  gap_iff check_d74f3835b931_20 e
example : tests check_d74f3835b931_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第三条（节选）　专利促进与保护应当遵循激励创造、有效运用、依法保护和科学管理的原则。
并列原则核对
-/
def check_cb3d125c8f0f_3 : Rule := ⟨.principles, "专利促进与保护", "遵循", "激励创造", ["有效运用", "依法保护和科学管理"]⟩
theorem rule_cb3d125c8f0f_3 (e : Evidence) :
    review check_cb3d125c8f0f_3 e = .unmet ↔ gap check_cb3d125c8f0f_3 e :=
  gap_iff check_cb3d125c8f0f_3 e
example : tests check_cb3d125c8f0f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第四条（节选）　人力资源市场建设应当坚持党委领导、政府引导、市场运作、科学规划、合理布局、规范有序的原则，
并列原则核对
-/
def check_863a85107256_4 : Rule := ⟨.principles, "人力资源市场建设", "坚持", "党委领导", ["政府引导", "市场运作", "科学规划", "合理布局", "规范有序"]⟩
theorem rule_863a85107256_4 (e : Evidence) :
    review check_863a85107256_4 e = .unmet ↔ gap check_863a85107256_4 e :=
  gap_iff check_863a85107256_4 e
example : tests check_863a85107256_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第三十五条（节选）　举办大型现场招聘会，应当遵守大型群众性活动安全管理等方面法律、法规的规定。
规定要求核对
-/
def check_863a85107256_35 : Rule := ⟨.provisions, "举办大型现场招聘会，", "遵守", "大型群众性活动安全管理等方面法律、法规的规定", []⟩
theorem rule_863a85107256_35 (e : Evidence) :
    review check_863a85107256_35 e = .unmet ↔ gap check_863a85107256_35 e :=
  gap_iff check_863a85107256_35 e
example : tests check_863a85107256_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第三条（节选）　企业和企业经营管理者从事生产和经营管理活动，应当遵守法律、法规、规章和依法制定的企业章程，
规定要求核对
-/
def check_88be323fca16_3 : Rule := ⟨.provisions, "企业和企业经营管理者从事生产和经营管理活动，", "遵守", "法律、法规、规章和依法制定的企业章程", []⟩
theorem rule_88be323fca16_3 (e : Evidence) :
    review check_88be323fca16_3 e = .unmet ↔ gap check_88be323fca16_3 e :=
  gap_iff check_88be323fca16_3 e
example : tests check_88be323fca16_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第三条（节选）　传统风貌建筑保护应当遵循科学保护、合理利用、属地管理的原则，
并列原则核对
-/
def check_541ff0189d65_3 : Rule := ⟨.principles, "传统风貌建筑保护", "遵循", "科学保护", ["合理利用", "属地管理"]⟩
theorem rule_541ff0189d65_3 (e : Evidence) :
    review check_541ff0189d65_3 e = .unmet ↔ gap check_541ff0189d65_3 e :=
  gap_iff check_541ff0189d65_3 e
example : tests check_541ff0189d65_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第三条（节选）　水泥的生产和使用应当坚持限制袋装、发展散装的原则，
并列原则核对
-/
def check_c40d9fef15ef_3 : Rule := ⟨.principles, "水泥的生产和使用", "坚持", "限制袋装", ["发展散装"]⟩
theorem rule_c40d9fef15ef_3 (e : Evidence) :
    review check_c40d9fef15ef_3 e = .unmet ↔ gap check_c40d9fef15ef_3 e :=
  gap_iff check_c40d9fef15ef_3 e
example : tests check_c40d9fef15ef_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第三条（节选）　闽台农业合作应当遵循优势互补、互利共赢、全面合作、共同发展的原则。
并列原则核对
-/
def check_ef0f175013c2_3 : Rule := ⟨.principles, "闽台农业合作", "遵循", "优势互补", ["互利共赢", "全面合作", "共同发展"]⟩
theorem rule_ef0f175013c2_3 (e : Evidence) :
    review check_ef0f175013c2_3 e = .unmet ↔ gap check_ef0f175013c2_3 e :=
  gap_iff check_ef0f175013c2_3 e
example : tests check_ef0f175013c2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第三条（节选）　闽台职业教育合作应当遵循政府推动、市场引导、优势互补、资源共享、共同发展的原则。
并列原则核对
-/
def check_52a10519b3e4_3 : Rule := ⟨.principles, "闽台职业教育合作", "遵循", "政府推动", ["市场引导", "优势互补", "资源共享", "共同发展"]⟩
theorem rule_52a10519b3e4_3 (e : Evidence) :
    review check_52a10519b3e4_3 e = .unmet ↔ gap check_52a10519b3e4_3 e :=
  gap_iff check_52a10519b3e4_3 e
example : tests check_52a10519b3e4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702c68b19146dc
原文节选
第三条（节选）　促进革命老区发展应当坚持统筹兼顾、同等优先、适当倾斜、重点扶持、分类推进、自我发展的原则，
并列原则核对
-/
def check_c2f246ebaae2_3 : Rule := ⟨.principles, "促进革命老区发展", "坚持", "统筹兼顾", ["同等优先", "适当倾斜", "重点扶持", "分类推进", "自我发展"]⟩
theorem rule_c2f246ebaae2_3 (e : Evidence) :
    review check_c2f246ebaae2_3 e = .unmet ↔ gap check_c2f246ebaae2_3 e :=
  gap_iff check_c2f246ebaae2_3 e
example : tests check_c2f246ebaae2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第二十三条（节选）　公共体育设施的设计和建设应当符合国家标准和实用、安全、科学、美观、环保等要求，
规定要求核对
-/
def check_5c63d7728e3c_23 : Rule := ⟨.provisions, "公共体育设施的设计和建设", "符合", "国家标准和实用、安全、科学、美观、环保等要求", []⟩
theorem rule_5c63d7728e3c_23 (e : Evidence) :
    review check_5c63d7728e3c_23 e = .unmet ↔ gap check_5c63d7728e3c_23 e :=
  gap_iff check_5c63d7728e3c_23 e
example : tests check_5c63d7728e3c_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第十九条（节选）　改装后的自走式农业机械，应当符合国家安全技术标准。
标准规范核对
-/
def check_258f51bbffcd_19 : Rule := ⟨.technical, "改装后的自走式农业机械，", "符合", "国家安全技术标准", []⟩
theorem rule_258f51bbffcd_19 (e : Evidence) :
    review check_258f51bbffcd_19 e = .unmet ↔ gap check_258f51bbffcd_19 e :=
  gap_iff check_258f51bbffcd_19 e
example : tests check_258f51bbffcd_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第十七条（节选）　排放废气、烟尘和粉尘，必须符合国家和地方规定的排放标准，
标准规范核对
-/
def check_c793095b1b84_17 : Rule := ⟨.technical, "排放废气、烟尘和粉尘，", "符合", "国家和地方规定的排放标准", []⟩
theorem rule_c793095b1b84_17 (e : Evidence) :
    review check_c793095b1b84_17 e = .unmet ↔ gap check_c793095b1b84_17 e :=
  gap_iff check_c793095b1b84_17 e
example : tests check_c793095b1b84_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第二十六条（节选）　征集、收购应当遵循公平、自愿的原则。
并列原则核对
-/
def check_b7c73e090ffa_26 : Rule := ⟨.principles, "征集、收购", "遵循", "公平", ["自愿"]⟩
theorem rule_b7c73e090ffa_26 (e : Evidence) :
    review check_b7c73e090ffa_26 e = .unmet ↔ gap check_b7c73e090ffa_26 e :=
  gap_iff check_b7c73e090ffa_26 e
example : tests check_b7c73e090ffa_26 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第二十一条（节选）　华侨捐赠兴建公益事业工程项目的立项及其实施，应当符合城乡建设规划，
规划方案核对
-/
def check_6549541c9c36_21 : Rule := ⟨.planning, "华侨捐赠兴建公益事业工程项目的立项及其实施，", "符合", "城乡建设规划", []⟩
theorem rule_6549541c9c36_21 (e : Evidence) :
    review check_6549541c9c36_21 e = .unmet ↔ gap check_6549541c9c36_21 e :=
  gap_iff check_6549541c9c36_21 e
example : tests check_6549541c9c36_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第三条（节选）　历史文化名城、街区、名镇、名村，传统村落和历史建筑的保护应当遵循科学规划、严格保护的原则，
并列原则核对
-/
def check_87beb5c038b7_3 : Rule := ⟨.principles, "历史文化名城、街区、名镇、名村，传统村落和历史建筑的保护", "遵循", "科学规划", ["严格保护"]⟩
theorem rule_87beb5c038b7_3 (e : Evidence) :
    review check_87beb5c038b7_3 e = .unmet ↔ gap check_87beb5c038b7_3 e :=
  gap_iff check_87beb5c038b7_3 e
example : tests check_87beb5c038b7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第十九条（节选）　历史文化名镇、名村和传统村落的开发利用规划、建设规划应当符合保护规划的要求，
规划方案核对
-/
def check_87beb5c038b7_19 : Rule := ⟨.planning, "历史文化名镇、名村和传统村落的开发利用规划、建设规划", "符合", "保护规划的要求", []⟩
theorem rule_87beb5c038b7_19 (e : Evidence) :
    review check_87beb5c038b7_19 e = .unmet ↔ gap check_87beb5c038b7_19 e :=
  gap_iff check_87beb5c038b7_19 e
example : tests check_87beb5c038b7_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第四十条（节选）　医疗废物中转站的建设和运行应当符合卫生安全和技术规范要求。
规定要求核对
-/
def check_6ab292aad60d_40 : Rule := ⟨.provisions, "医疗废物中转站的建设和运行", "符合", "卫生安全和技术规范要求", []⟩
theorem rule_6ab292aad60d_40 (e : Evidence) :
    review check_6ab292aad60d_40 e = .unmet ↔ gap check_6ab292aad60d_40 e :=
  gap_iff check_6ab292aad60d_40 e
example : tests check_6ab292aad60d_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第十六条（节选）　地方金融组织的注册资本应当符合法律、行政法规以及国家和本省有关规定。
规定要求核对
-/
def check_1559be5bd051_16 : Rule := ⟨.provisions, "地方金融组织的注册资本", "符合", "法律、行政法规以及国家和本省有关规定", []⟩
theorem rule_1559be5bd051_16 (e : Evidence) :
    review check_1559be5bd051_16 e = .unmet ↔ gap check_1559be5bd051_16 e :=
  gap_iff check_1559be5bd051_16 e
example : tests check_1559be5bd051_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第四条（节选）　城乡供水应当遵循安全卫生、节约用水、统筹兼顾的原则，
并列原则核对
-/
def check_0188c5294eeb_4 : Rule := ⟨.principles, "城乡供水", "遵循", "安全卫生", ["节约用水", "统筹兼顾"]⟩
theorem rule_0188c5294eeb_4 (e : Evidence) :
    review check_0188c5294eeb_4 e = .unmet ↔ gap check_0188c5294eeb_4 e :=
  gap_iff check_0188c5294eeb_4 e
example : tests check_0188c5294eeb_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第十三条（节选）　生活垃圾处理设施选址应当坚持布局科学合理、节能环保、便于管理的原则。
并列原则核对
-/
def check_d29a035b8004_13 : Rule := ⟨.principles, "生活垃圾处理设施选址", "坚持", "布局科学合理", ["节能环保", "便于管理"]⟩
theorem rule_d29a035b8004_13 (e : Evidence) :
    review check_d29a035b8004_13 e = .unmet ↔ gap check_d29a035b8004_13 e :=
  gap_iff check_d29a035b8004_13 e
example : tests check_d29a035b8004_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第十三条（节选）　承担园林绿化工程设计、施工的单位，应当执行园林绿化工程设计规范和施工规程，
标准规范核对
-/
def check_437065f75dd8_13 : Rule := ⟨.technical, "承担园林绿化工程设计、施工的单位，", "执行", "园林绿化工程设计规范和施工规程", []⟩
theorem rule_437065f75dd8_13 (e : Evidence) :
    review check_437065f75dd8_13 e = .unmet ↔ gap check_437065f75dd8_13 e :=
  gap_iff check_437065f75dd8_13 e
example : tests check_437065f75dd8_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第二十三条（节选）　公共厕所、垃圾转运站、贮粪池和垃圾处理场等环境卫生设施的建设，必须符合市容环境卫生行政主管部门的有关规定。
规定要求核对
-/
def check_a67a2579b4a4_23 : Rule := ⟨.provisions, "公共厕所、垃圾转运站、贮粪池和垃圾处理场等环境卫生设施的建设，", "符合", "市容环境卫生行政主管部门的有关规定", []⟩
theorem rule_a67a2579b4a4_23 (e : Evidence) :
    review check_a67a2579b4a4_23 e = .unmet ↔ gap check_a67a2579b4a4_23 e :=
  gap_iff check_a67a2579b4a4_23 e
example : tests check_a67a2579b4a4_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第二十四条（节选）　承担环境卫生工程设计、施工的单位，应当执行环境卫生工程设计规范和施工规程，
标准规范核对
-/
def check_a67a2579b4a4_24 : Rule := ⟨.technical, "承担环境卫生工程设计、施工的单位，", "执行", "环境卫生工程设计规范和施工规程", []⟩
theorem rule_a67a2579b4a4_24 (e : Evidence) :
    review check_a67a2579b4a4_24 e = .unmet ↔ gap check_a67a2579b4a4_24 e :=
  gap_iff check_a67a2579b4a4_24 e
example : tests check_a67a2579b4a4_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第八条（节选）　排放大气污染物的企业事业单位和其他生产经营者应当遵守法律、法规的规定，
规定要求核对
-/
def check_451fcd34a361_8 : Rule := ⟨.provisions, "排放大气污染物的企业事业单位和其他生产经营者", "遵守", "法律、法规的规定", []⟩
theorem rule_451fcd34a361_8 (e : Evidence) :
    review check_451fcd34a361_8 e = .unmet ↔ gap check_451fcd34a361_8 e :=
  gap_iff check_451fcd34a361_8 e
example : tests check_451fcd34a361_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第三十条（节选）　在本省生产、销售、进口、使用的煤炭，应当符合国家和本省关于煤炭硫分、灰分、重金属等含量的要求。
规定要求核对
-/
def check_451fcd34a361_30 : Rule := ⟨.provisions, "在本省生产、销售、进口、使用的煤炭，", "符合", "国家和本省关于煤炭硫分、灰分、重金属等含量的要求", []⟩
theorem rule_451fcd34a361_30 (e : Evidence) :
    review check_451fcd34a361_30 e = .unmet ↔ gap check_451fcd34a361_30 e :=
  gap_iff check_451fcd34a361_30 e
example : tests check_451fcd34a361_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第三十九条（节选）　接受委托的第三方，应当遵守法律、法规以及相关技术标准。
标准规范核对
-/
def check_451fcd34a361_39 : Rule := ⟨.technical, "接受委托的第三方，", "遵守", "法律、法规以及相关技术标准", []⟩
theorem rule_451fcd34a361_39 (e : Evidence) :
    review check_451fcd34a361_39 e = .unmet ↔ gap check_451fcd34a361_39 e :=
  gap_iff check_451fcd34a361_39 e
example : tests check_451fcd34a361_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第五十五条（节选）　新购置机动车应当符合国家和本省阶段性机动车污染物排放标准。
标准规范核对
-/
def check_451fcd34a361_55 : Rule := ⟨.technical, "新购置机动车", "符合", "国家和本省阶段性机动车污染物排放标准", []⟩
theorem rule_451fcd34a361_55 (e : Evidence) :
    review check_451fcd34a361_55 e = .unmet ↔ gap check_451fcd34a361_55 e :=
  gap_iff check_451fcd34a361_55 e
example : tests check_451fcd34a361_55 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第六条（节选）　确认见义勇为，应当遵循公开、公平和公正的原则。
并列原则核对
-/
def check_0f8ef197873c_6 : Rule := ⟨.principles, "确认见义勇为，", "遵循", "公开", ["公平和公正"]⟩
theorem rule_0f8ef197873c_6 (e : Evidence) :
    review check_0f8ef197873c_6 e = .unmet ↔ gap check_0f8ef197873c_6 e :=
  gap_iff check_0f8ef197873c_6 e
example : tests check_0f8ef197873c_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第九条（节选）　用人单位应当遵守国家有关女职工禁忌从事的劳动范围的规定，
规定要求核对
-/
def check_6c1afcf18f76_9 : Rule := ⟨.provisions, "用人单位", "遵守", "国家有关女职工禁忌从事的劳动范围的规定", []⟩
theorem rule_6c1afcf18f76_9 (e : Evidence) :
    review check_6c1afcf18f76_9 e = .unmet ↔ gap check_6c1afcf18f76_9 e :=
  gap_iff check_6c1afcf18f76_9 e
example : tests check_6c1afcf18f76_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第二十七条（节选）　建设工程的建设、勘察、设计、施工、工程监理、质量检测等单位应当遵守建设工程安全生产法律、法规和强制性标准规定，
规定要求核对
-/
def check_9fd29a9da5cc_27 : Rule := ⟨.provisions, "建设工程的建设、勘察、设计、施工、工程监理、质量检测等单位", "遵守", "建设工程安全生产法律、法规和强制性标准规定", []⟩
theorem rule_9fd29a9da5cc_27 (e : Evidence) :
    review check_9fd29a9da5cc_27 e = .unmet ↔ gap check_9fd29a9da5cc_27 e :=
  gap_iff check_9fd29a9da5cc_27 e
example : tests check_9fd29a9da5cc_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第三十七条（节选）　生产经营单位组织无人驾驶航空器等低空飞行物的飞行活动，应当遵守有关法律、法规和规章制度，
规定要求核对
-/
def check_9fd29a9da5cc_37 : Rule := ⟨.provisions, "生产经营单位组织无人驾驶航空器等低空飞行物的飞行活动，", "遵守", "有关法律、法规和规章制度", []⟩
theorem rule_9fd29a9da5cc_37 (e : Evidence) :
    review check_9fd29a9da5cc_37 e = .unmet ↔ gap check_9fd29a9da5cc_37 e :=
  gap_iff check_9fd29a9da5cc_37 e
example : tests check_9fd29a9da5cc_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第二十八条（节选）　宗教活动场所在建筑物、构筑物外部设置宗教标识物，应当符合法律、法规规定，
规定要求核对
-/
def check_ac423f2b220e_28 : Rule := ⟨.provisions, "宗教活动场所在建筑物、构筑物外部设置宗教标识物，", "符合", "法律、法规规定", []⟩
theorem rule_ac423f2b220e_28 (e : Evidence) :
    review check_ac423f2b220e_28 e = .unmet ↔ gap check_ac423f2b220e_28 e :=
  gap_iff check_ac423f2b220e_28 e
example : tests check_ac423f2b220e_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第三十八条（节选）　外省宗教教职人员到本省担任主要教职的，应当符合国家有关规定，
规定要求核对
-/
def check_ac423f2b220e_38 : Rule := ⟨.provisions, "外省宗教教职人员到本省担任主要教职的，", "符合", "国家有关规定", []⟩
theorem rule_ac423f2b220e_38 (e : Evidence) :
    review check_ac423f2b220e_38 e = .unmet ↔ gap check_ac423f2b220e_38 e :=
  gap_iff check_ac423f2b220e_38 e
example : tests check_ac423f2b220e_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第三条（节选）　规划区内的建设活动应当符合规划要求。
规划方案核对
-/
def check_8bb9819fece5_3 : Rule := ⟨.planning, "规划区内的建设活动", "符合", "规划要求", []⟩
theorem rule_8bb9819fece5_3 (e : Evidence) :
    review check_8bb9819fece5_3 e = .unmet ↔ gap check_8bb9819fece5_3 e :=
  gap_iff check_8bb9819fece5_3 e
example : tests check_8bb9819fece5_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第二十一条（节选）　风景名胜区内的镇、乡、村庄规划，应当符合风景名胜区规划。
规划方案核对
-/
def check_8bb9819fece5_21 : Rule := ⟨.planning, "风景名胜区内的镇、乡、村庄规划，", "符合", "风景名胜区规划", []⟩
theorem rule_8bb9819fece5_21 (e : Evidence) :
    review check_8bb9819fece5_21 e = .unmet ↔ gap check_8bb9819fece5_21 e :=
  gap_iff check_8bb9819fece5_21 e
example : tests check_8bb9819fece5_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第三十二条（节选）　渔港建设应当符合省渔港布局与建设规划。
规划方案核对
-/
def check_8324ad2d5752_32 : Rule := ⟨.planning, "渔港建设", "符合", "省渔港布局与建设规划", []⟩
theorem rule_8324ad2d5752_32 (e : Evidence) :
    review check_8324ad2d5752_32 e = .unmet ↔ gap check_8324ad2d5752_32 e :=
  gap_iff check_8324ad2d5752_32 e
example : tests check_8324ad2d5752_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第二十条（节选）　矿山企业职工应当遵守有关矿山安全的法律、法规和企业规章制度，
规定要求核对
-/
def check_536d3066d874_20 : Rule := ⟨.provisions, "矿山企业职工", "遵守", "有关矿山安全的法律、法规和企业规章制度", []⟩
theorem rule_536d3066d874_20 (e : Evidence) :
    review check_536d3066d874_20 e = .unmet ↔ gap check_536d3066d874_20 e :=
  gap_iff check_536d3066d874_20 e
example : tests check_536d3066d874_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文节选
第十条（节选）　广播电视设施的建设应当符合城乡规划，
规划方案核对
-/
def check_568a48b678f6_10 : Rule := ⟨.planning, "广播电视设施的建设", "符合", "城乡规划", []⟩
theorem rule_568a48b678f6_10 (e : Evidence) :
    review check_568a48b678f6_10 e = .unmet ↔ gap check_568a48b678f6_10 e :=
  gap_iff check_568a48b678f6_10 e
example : tests check_568a48b678f6_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第三十七条（节选）　房屋安全鉴定机构的鉴定报告是认定房屋安全状况的依据，应当符合国家、行业、地方相关标准和规范。
规定要求核对
-/
def check_acc8978a5a84_37 : Rule := ⟨.provisions, "房屋安全鉴定机构的鉴定报告是认定房屋安全状况的依据，", "符合", "国家、行业、地方相关标准和规范", []⟩
theorem rule_acc8978a5a84_37 (e : Evidence) :
    review check_acc8978a5a84_37 e = .unmet ↔ gap check_acc8978a5a84_37 e :=
  gap_iff check_acc8978a5a84_37 e
example : tests check_acc8978a5a84_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第三条（节选）　招标投标活动应当遵循公开、公平、公正和诚实信用的原则。
并列原则核对
-/
def check_e6718b0a6d5c_3 : Rule := ⟨.principles, "招标投标活动", "遵循", "公开", ["公平", "公正和诚实信用"]⟩
theorem rule_e6718b0a6d5c_3 (e : Evidence) :
    review check_e6718b0a6d5c_3 e = .unmet ↔ gap check_e6718b0a6d5c_3 e :=
  gap_iff check_e6718b0a6d5c_3 e
example : tests check_e6718b0a6d5c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第十一条（节选）　旅游开发应当遵守有关法律法规，
规定要求核对
-/
def check_50df47bf24e8_11 : Rule := ⟨.provisions, "旅游开发", "遵守", "有关法律法规", []⟩
theorem rule_50df47bf24e8_11 (e : Evidence) :
    review check_50df47bf24e8_11 e = .unmet ↔ gap check_50df47bf24e8_11 e :=
  gap_iff check_50df47bf24e8_11 e
example : tests check_50df47bf24e8_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第十三条（节选）　指配和使用无线电频率，必须遵守国家有关频率管理的规定。
规定要求核对
-/
def check_e46d7b36361b_13 : Rule := ⟨.provisions, "指配和使用无线电频率，", "遵守", "国家有关频率管理的规定", []⟩
theorem rule_e46d7b36361b_13 (e : Evidence) :
    review check_e46d7b36361b_13 e = .unmet ↔ gap check_e46d7b36361b_13 e :=
  gap_iff check_e46d7b36361b_13 e
example : tests check_e46d7b36361b_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第十九条（节选）　研制、生产、进口、销售和维修的无线电发射设备，其工作频率、功率、占用带宽和杂散发射指标必须符合国家无线电管理的有关规定。
规定要求核对
-/
def check_e46d7b36361b_19 : Rule := ⟨.provisions, "研制、生产、进口、销售和维修的无线电发射设备，其工作频率、功率、占用带宽和杂散发射指标", "符合", "国家无线电管理的有关规定", []⟩
theorem rule_e46d7b36361b_19 (e : Evidence) :
    review check_e46d7b36361b_19 e = .unmet ↔ gap check_e46d7b36361b_19 e :=
  gap_iff check_e46d7b36361b_19 e
example : tests check_e46d7b36361b_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第十五条（节选）　村镇的各项建设，包括新建、改建、扩建村镇的住宅、公共建筑、生产建筑、基础设施等各项建设，必须符合村镇规划，
规划方案核对
-/
def check_75a7ddc08d4e_15 : Rule := ⟨.planning, "村镇的各项建设，包括新建、改建、扩建村镇的住宅、公共建筑、生产建筑、基础设施等各项建设，", "符合", "村镇规划", []⟩
theorem rule_75a7ddc08d4e_15 (e : Evidence) :
    review check_75a7ddc08d4e_15 e = .unmet ↔ gap check_75a7ddc08d4e_15 e :=
  gap_iff check_75a7ddc08d4e_15 e
example : tests check_75a7ddc08d4e_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第二十三条（节选）　建设工程的设计和施工必须执行国务院有关主管部门关于农村建筑设计防火规范的规定。
规定要求核对
-/
def check_75a7ddc08d4e_23 : Rule := ⟨.provisions, "建设工程的设计和施工", "执行", "国务院有关主管部门关于农村建筑设计防火规范的规定", []⟩
theorem rule_75a7ddc08d4e_23 (e : Evidence) :
    review check_75a7ddc08d4e_23 e = .unmet ↔ gap check_75a7ddc08d4e_23 e :=
  gap_iff check_75a7ddc08d4e_23 e
example : tests check_75a7ddc08d4e_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第十四条（节选）　村庄（居民点）、生产加工等场所的建筑外观、建筑风格、环境景观和配套设施等，应当符合国家公园规划和村庄规划要求，
规划方案核对
-/
def check_3111ea86d4ef_14 : Rule := ⟨.planning, "村庄（居民点）、生产加工等场所的建筑外观、建筑风格、环境景观和配套设施等，", "符合", "国家公园规划和村庄规划要求", []⟩
theorem rule_3111ea86d4ef_14 (e : Evidence) :
    review check_3111ea86d4ef_14 e = .unmet ↔ gap check_3111ea86d4ef_14 e :=
  gap_iff check_3111ea86d4ef_14 e
example : tests check_3111ea86d4ef_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第三十九条（节选）　在武夷山国家公园内从事经营活动的，应当符合国家公园规划以及世界文化和自然遗产保护的要求，
规定要求核对
-/
def check_3111ea86d4ef_39 : Rule := ⟨.provisions, "在武夷山国家公园内从事经营活动的，", "符合", "国家公园规划以及世界文化和自然遗产保护的要求", []⟩
theorem rule_3111ea86d4ef_39 (e : Evidence) :
    review check_3111ea86d4ef_39 e = .unmet ↔ gap check_3111ea86d4ef_39 e :=
  gap_iff check_3111ea86d4ef_39 e
example : tests check_3111ea86d4ef_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第七条（节选）　从事气候资源利用活动，应当遵守国家有关法律法规和规范、标准、规程，
标准规范核对
-/
def check_2f2ccac6d2cf_7 : Rule := ⟨.technical, "从事气候资源利用活动，", "遵守", "国家有关法律法规和规范、标准、规程", []⟩
theorem rule_2f2ccac6d2cf_7 (e : Evidence) :
    review check_2f2ccac6d2cf_7 e = .unmet ↔ gap check_2f2ccac6d2cf_7 e :=
  gap_iff check_2f2ccac6d2cf_7 e
example : tests check_2f2ccac6d2cf_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第十一条（节选）　气候资源探测应当执行国家规定的气象探测方法、标准和规范，
规定要求核对
-/
def check_2f2ccac6d2cf_11 : Rule := ⟨.provisions, "气候资源探测", "执行", "国家规定的气象探测方法、标准和规范", []⟩
theorem rule_2f2ccac6d2cf_11 (e : Evidence) :
    review check_2f2ccac6d2cf_11 e = .unmet ↔ gap check_2f2ccac6d2cf_11 e :=
  gap_iff check_2f2ccac6d2cf_11 e
example : tests check_2f2ccac6d2cf_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第二十七条（节选）　风能、太阳能等气候资源利用应当符合生态保护红线、生态环境保护和可再生能源发展规划的要求。
规划方案核对
-/
def check_2f2ccac6d2cf_27 : Rule := ⟨.planning, "风能、太阳能等气候资源利用", "符合", "生态保护红线、生态环境保护和可再生能源发展规划的要求", []⟩
theorem rule_2f2ccac6d2cf_27 (e : Evidence) :
    review check_2f2ccac6d2cf_27 e = .unmet ↔ gap check_2f2ccac6d2cf_27 e :=
  gap_iff check_2f2ccac6d2cf_27 e
example : tests check_2f2ccac6d2cf_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第二十四条（节选）　各类建（构）筑物、场所和设施安装雷电防护装置应当符合国家有关防雷标准的规定。
规定要求核对
-/
def check_3ff2f7382de5_24 : Rule := ⟨.provisions, "各类建（构）筑物、场所和设施安装雷电防护装置", "符合", "国家有关防雷标准的规定", []⟩
theorem rule_3ff2f7382de5_24 (e : Evidence) :
    review check_3ff2f7382de5_24 e = .unmet ↔ gap check_3ff2f7382de5_24 e :=
  gap_iff check_3ff2f7382de5_24 e
example : tests check_3ff2f7382de5_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第三条（节选）　水土保持工作应当坚持谁开发谁保护、谁造成水土流失谁治理、谁影响水土保持功能谁补偿、谁承包治理谁受益的原则。
并列原则核对
-/
def check_2b2492101078_3 : Rule := ⟨.principles, "水土保持工作", "坚持", "谁开发谁保护", ["谁造成水土流失谁治理", "谁影响水土保持功能谁补偿", "谁承包治理谁受益"]⟩
theorem rule_2b2492101078_3 (e : Evidence) :
    review check_2b2492101078_3 e = .unmet ↔ gap check_2b2492101078_3 e :=
  gap_iff check_2b2492101078_3 e
example : tests check_2b2492101078_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第三十六条（节选）　从事水土保持监测的机构和人员，应当遵守国家有关技术标准、规范和规程，
标准规范核对
-/
def check_2b2492101078_36 : Rule := ⟨.technical, "从事水土保持监测的机构和人员，", "遵守", "国家有关技术标准、规范和规程", []⟩
theorem rule_2b2492101078_36 (e : Evidence) :
    review check_2b2492101078_36 e = .unmet ↔ gap check_2b2492101078_36 e :=
  gap_iff check_2b2492101078_36 e
example : tests check_2b2492101078_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第三十八条（节选）　接收、转移、处置船舶污染物，应当符合船舶污染物接收处理和危险废物转移管理的有关规定。
规定要求核对
-/
def check_b68f96ee18c7_38 : Rule := ⟨.provisions, "接收、转移、处置船舶污染物，", "符合", "船舶污染物接收处理和危险废物转移管理的有关规定", []⟩
theorem rule_b68f96ee18c7_38 (e : Evidence) :
    review check_b68f96ee18c7_38 e = .unmet ↔ gap check_b68f96ee18c7_38 e :=
  gap_iff check_b68f96ee18c7_38 e
example : tests check_b68f96ee18c7_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第三条（节选）　保护、开发、利用、配置、节约、管理水资源，应当坚持全面规划、生态优先、统筹兼顾、标本兼治、综合利用、科学配置、讲求效益的原则，
并列原则核对
-/
def check_2cd644869775_3 : Rule := ⟨.principles, "保护、开发、利用、配置、节约、管理水资源，", "坚持", "全面规划", ["生态优先", "统筹兼顾", "标本兼治", "综合利用", "科学配置", "讲求效益"]⟩
theorem rule_2cd644869775_3 (e : Evidence) :
    review check_2cd644869775_3 e = .unmet ↔ gap check_2cd644869775_3 e :=
  gap_iff check_2cd644869775_3 e
example : tests check_2cd644869775_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第十三条（节选）　建设水工程应当符合流域综合规划、防洪规划和生态保护要求，
规定要求核对
-/
def check_2cd644869775_13 : Rule := ⟨.provisions, "建设水工程", "符合", "流域综合规划、防洪规划和生态保护要求", []⟩
theorem rule_2cd644869775_13 (e : Evidence) :
    review check_2cd644869775_13 e = .unmet ↔ gap check_2cd644869775_13 e :=
  gap_iff check_2cd644869775_13 e
example : tests check_2cd644869775_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第三条（节选）　河道保护管理应当遵循全面规划、生态优先、统筹兼顾、系统治理、合理利用的原则，
并列原则核对
-/
def check_798fa7fb70fa_3 : Rule := ⟨.principles, "河道保护管理", "遵循", "全面规划", ["生态优先", "统筹兼顾", "系统治理", "合理利用"]⟩
theorem rule_798fa7fb70fa_3 (e : Evidence) :
    review check_798fa7fb70fa_3 e = .unmet ↔ gap check_798fa7fb70fa_3 e :=
  gap_iff check_798fa7fb70fa_3 e
example : tests check_798fa7fb70fa_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第十一条（节选）　河道规划应当符合流域综合规划、江河防洪规划。
规划方案核对
-/
def check_798fa7fb70fa_11 : Rule := ⟨.planning, "河道规划", "符合", "流域综合规划、江河防洪规划", []⟩
theorem rule_798fa7fb70fa_11 (e : Evidence) :
    review check_798fa7fb70fa_11 e = .unmet ↔ gap check_798fa7fb70fa_11 e :=
  gap_iff check_798fa7fb70fa_11 e
example : tests check_798fa7fb70fa_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第二十九条（节选）　利用河道进行蓄水、引水、供水、航运、水力发电、渔业养殖等涉水、涉河活动，应当符合有关规划和水功能区保护的要求。
规定要求核对
-/
def check_798fa7fb70fa_29 : Rule := ⟨.provisions, "利用河道进行蓄水、引水、供水、航运、水力发电、渔业养殖等涉水、涉河活动，", "符合", "有关规划和水功能区保护的要求", []⟩
theorem rule_798fa7fb70fa_29 (e : Evidence) :
    review check_798fa7fb70fa_29 e = .unmet ↔ gap check_798fa7fb70fa_29 e :=
  gap_iff check_798fa7fb70fa_29 e
example : tests check_798fa7fb70fa_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第三十条（节选）　在河道管理范围内建设防洪工程和其他涉水工程，应当符合流域综合规划和防洪规划，
规划方案核对
-/
def check_798fa7fb70fa_30 : Rule := ⟨.planning, "在河道管理范围内建设防洪工程和其他涉水工程，", "符合", "流域综合规划和防洪规划", []⟩
theorem rule_798fa7fb70fa_30 (e : Evidence) :
    review check_798fa7fb70fa_30 e = .unmet ↔ gap check_798fa7fb70fa_30 e :=
  gap_iff check_798fa7fb70fa_30 e
example : tests check_798fa7fb70fa_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第三十一条（节选）　在河道管理范围内建设跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线、取水口、排污口、航道整治、河滩公园等涉河建设项目，应当符合防洪要求、河道专业规划和相关技术规范、标准，
标准规范核对
-/
def check_798fa7fb70fa_31 : Rule := ⟨.technical, "在河道管理范围内建设跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线、取水口、排污口、航道整治、河滩公园等涉河建设项目，", "符合", "防洪要求、河道专业规划和相关技术规范、标准", []⟩
theorem rule_798fa7fb70fa_31 (e : Evidence) :
    review check_798fa7fb70fa_31 e = .unmet ↔ gap check_798fa7fb70fa_31 e :=
  gap_iff check_798fa7fb70fa_31 e
example : tests check_798fa7fb70fa_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第三条（节选）　货物运输应当遵循安全生产规定，
规定要求核对
-/
def check_a068e8f87dec_3 : Rule := ⟨.provisions, "货物运输", "遵循", "安全生产规定", []⟩
theorem rule_a068e8f87dec_3 (e : Evidence) :
    review check_a068e8f87dec_3 e = .unmet ↔ gap check_a068e8f87dec_3 e :=
  gap_iff check_a068e8f87dec_3 e
example : tests check_a068e8f87dec_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第十条（节选）　企业生产、销售的货物运输车辆外廓尺寸、轴荷、质量限值等应当符合国家机动车安全技术标准，
标准规范核对
-/
def check_a068e8f87dec_10 : Rule := ⟨.technical, "企业生产、销售的货物运输车辆外廓尺寸、轴荷、质量限值等", "符合", "国家机动车安全技术标准", []⟩
theorem rule_a068e8f87dec_10 (e : Evidence) :
    review check_a068e8f87dec_10 e = .unmet ↔ gap check_a068e8f87dec_10 e :=
  gap_iff check_a068e8f87dec_10 e
example : tests check_a068e8f87dec_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第二十一条（节选）　经科学论证，在具备游览条件的防护林内开展旅游经营活动的，应当遵守国家和本省有关规定，
规定要求核对
-/
def check_dadd7591e1dd_21 : Rule := ⟨.provisions, "经科学论证，在具备游览条件的防护林内开展旅游经营活动的，", "遵守", "国家和本省有关规定", []⟩
theorem rule_dadd7591e1dd_21 (e : Evidence) :
    review check_dadd7591e1dd_21 e = .unmet ↔ gap check_dadd7591e1dd_21 e :=
  gap_iff check_dadd7591e1dd_21 e
example : tests check_dadd7591e1dd_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第九条（节选）　从事测绘地理信息活动，应当执行国家和省有关测绘地理信息技术规范和标准。
标准规范核对
-/
def check_5ca802163610_9 : Rule := ⟨.technical, "从事测绘地理信息活动，", "执行", "国家和省有关测绘地理信息技术规范和标准", []⟩
theorem rule_5ca802163610_9 (e : Evidence) :
    review check_5ca802163610_9 e = .unmet ↔ gap check_5ca802163610_9 e :=
  gap_iff check_5ca802163610_9 e
example : tests check_5ca802163610_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第四十六条（节选）　任何单位和个人采集、存储、传输、处理和使用地理信息，应当遵守法律、法规有关保密和个人信息保护规定，
规定要求核对
-/
def check_5ca802163610_46 : Rule := ⟨.provisions, "任何单位和个人采集、存储、传输、处理和使用地理信息，", "遵守", "法律、法规有关保密和个人信息保护规定", []⟩
theorem rule_5ca802163610_46 (e : Evidence) :
    review check_5ca802163610_46 e = .unmet ↔ gap check_5ca802163610_46 e :=
  gap_iff check_5ca802163610_46 e
example : tests check_5ca802163610_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第六条（节选）　编制、修改海域使用规划应当坚持科学规划、总量控制、提高利用效率和可持续利用的原则，
并列原则核对
-/
def check_5d90097a694d_6 : Rule := ⟨.principles, "编制、修改海域使用规划", "坚持", "科学规划", ["总量控制", "提高利用效率和可持续利用"]⟩
theorem rule_5d90097a694d_6 (e : Evidence) :
    review check_5d90097a694d_6 e = .unmet ↔ gap check_5d90097a694d_6 e :=
  gap_iff check_5d90097a694d_6 e
example : tests check_5d90097a694d_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第十一条（节选）　海岸带保护与利用规划应当符合主体功能区规划、生态保护红线、海洋功能区划、土地利用总体规划，
规划方案核对
-/
def check_f2574a4b8563_11 : Rule := ⟨.planning, "海岸带保护与利用规划", "符合", "主体功能区规划、生态保护红线、海洋功能区划、土地利用总体规划", []⟩
theorem rule_f2574a4b8563_11 (e : Evidence) :
    review check_f2574a4b8563_11 e = .unmet ↔ gap check_f2574a4b8563_11 e :=
  gap_iff check_f2574a4b8563_11 e
example : tests check_f2574a4b8563_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第二十八条（节选）　任何单位和个人在海岸带范围内从事生产经营活动，应当符合所在区域的环境标准和有关法律、法规的规定，
规定要求核对
-/
def check_f2574a4b8563_28 : Rule := ⟨.provisions, "任何单位和个人在海岸带范围内从事生产经营活动，", "符合", "所在区域的环境标准和有关法律、法规的规定", []⟩
theorem rule_f2574a4b8563_28 (e : Evidence) :
    review check_f2574a4b8563_28 e = .unmet ↔ gap check_f2574a4b8563_28 e :=
  gap_iff check_f2574a4b8563_28 e
example : tests check_f2574a4b8563_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第三条（节选）　海岸治安管理工作应当坚持党委领导、政府负责、部门联动、社会共治、高效便民的原则。
并列原则核对
-/
def check_2a297d8fe7c6_3 : Rule := ⟨.principles, "海岸治安管理工作", "坚持", "党委领导", ["政府负责", "部门联动", "社会共治", "高效便民"]⟩
theorem rule_2a297d8fe7c6_3 (e : Evidence) :
    review check_2a297d8fe7c6_3 e = .unmet ↔ gap check_2a297d8fe7c6_3 e :=
  gap_iff check_2a297d8fe7c6_3 e
example : tests check_2a297d8fe7c6_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第二十一条（节选）　搭建的临时建筑、临时设施应当符合消防安全技术规范要求。
规定要求核对
-/
def check_ef8e53219b83_21 : Rule := ⟨.provisions, "搭建的临时建筑、临时设施", "符合", "消防安全技术规范要求", []⟩
theorem rule_ef8e53219b83_21 (e : Evidence) :
    review check_ef8e53219b83_21 e = .unmet ↔ gap check_ef8e53219b83_21 e :=
  gap_iff check_ef8e53219b83_21 e
example : tests check_ef8e53219b83_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第二十五条（节选）　建筑物供配电设施、燃气管道的配置和设置，应当符合消防技术标准和管理规定。
规定要求核对
-/
def check_ef8e53219b83_25 : Rule := ⟨.provisions, "建筑物供配电设施、燃气管道的配置和设置，", "符合", "消防技术标准和管理规定", []⟩
theorem rule_ef8e53219b83_25 (e : Evidence) :
    review check_ef8e53219b83_25 e = .unmet ↔ gap check_ef8e53219b83_25 e :=
  gap_iff check_ef8e53219b83_25 e
example : tests check_ef8e53219b83_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第十条（节选）　在港口规划区内，建设建筑物、构筑物及其他设施应当符合港口总体规划和港区控制性详细规划。
规划方案核对
-/
def check_5ab1fd097ab2_10 : Rule := ⟨.planning, "在港口规划区内，建设建筑物、构筑物及其他设施", "符合", "港口总体规划和港区控制性详细规划", []⟩
theorem rule_5ab1fd097ab2_10 (e : Evidence) :
    review check_5ab1fd097ab2_10 e = .unmet ↔ gap check_5ab1fd097ab2_10 e :=
  gap_iff check_5ab1fd097ab2_10 e
example : tests check_5ab1fd097ab2_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第二十四条（节选）　港口行政管理部门实施港口经营许可，应当遵循公开、公正、公平的原则。
并列原则核对
-/
def check_5ab1fd097ab2_24 : Rule := ⟨.principles, "港口行政管理部门实施港口经营许可，", "遵循", "公开", ["公正", "公平"]⟩
theorem rule_5ab1fd097ab2_24 (e : Evidence) :
    review check_5ab1fd097ab2_24 e = .unmet ↔ gap check_5ab1fd097ab2_24 e :=
  gap_iff check_5ab1fd097ab2_24 e
example : tests check_5ab1fd097ab2_24 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第三条（节选）　燃气工作应当坚持统筹规划、合理布局、安全第一、确保供应、方便群众、节能高效和规范服务的原则。
并列原则核对
-/
def check_1289ae3a3fe4_3 : Rule := ⟨.principles, "燃气工作", "坚持", "统筹规划", ["合理布局", "安全第一", "确保供应", "方便群众", "节能高效和规范服务"]⟩
theorem rule_1289ae3a3fe4_3 (e : Evidence) :
    review check_1289ae3a3fe4_3 e = .unmet ↔ gap check_1289ae3a3fe4_3 e :=
  gap_iff check_1289ae3a3fe4_3 e
example : tests check_1289ae3a3fe4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第十三条（节选）　因特殊原因确需调整的，应当坚持增减平衡、不影响整体生态功能、保持集中连片的原则，
并列原则核对
-/
def check_f4396bc09c9d_13 : Rule := ⟨.principles, "因特殊原因确需调整的，", "坚持", "增减平衡", ["不影响整体生态功能", "保持集中连片"]⟩
theorem rule_f4396bc09c9d_13 (e : Evidence) :
    review check_f4396bc09c9d_13 e = .unmet ↔ gap check_f4396bc09c9d_13 e :=
  gap_iff check_f4396bc09c9d_13 e
example : tests check_f4396bc09c9d_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第三条（节选）　知识产权保护和促进应当遵循激励创新、有效运用、依法保护、科学管理、优化服务的原则。
并列原则核对
-/
def check_1a181ee11d8c_3 : Rule := ⟨.principles, "知识产权保护和促进", "遵循", "激励创新", ["有效运用", "依法保护", "科学管理", "优化服务"]⟩
theorem rule_1a181ee11d8c_3 (e : Evidence) :
    review check_1a181ee11d8c_3 e = .unmet ↔ gap check_1a181ee11d8c_3 e :=
  gap_iff check_1a181ee11d8c_3 e
example : tests check_1a181ee11d8c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第三条（节选）　社会信用体系建设应当坚持党委领导、政府引导、社会共建、依法治理、权益保护、奖惩结合的原则。
并列原则核对
-/
def check_57dff31da651_3 : Rule := ⟨.principles, "社会信用体系建设", "坚持", "党委领导", ["政府引导", "社会共建", "依法治理", "权益保护", "奖惩结合"]⟩
theorem rule_57dff31da651_3 (e : Evidence) :
    review check_57dff31da651_3 e = .unmet ↔ gap check_57dff31da651_3 e :=
  gap_iff check_57dff31da651_3 e
example : tests check_57dff31da651_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第二十条（节选）　销售的种子应当符合国家标准、行业标准和省地方标准，
标准规范核对
-/
def check_8bdf4ba8a836_20 : Rule := ⟨.technical, "销售的种子", "符合", "国家标准、行业标准和省地方标准", []⟩
theorem rule_8bdf4ba8a836_20 (e : Evidence) :
    review check_8bdf4ba8a836_20 e = .unmet ↔ gap check_8bdf4ba8a836_20 e :=
  gap_iff check_8bdf4ba8a836_20 e
example : tests check_8bdf4ba8a836_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第四十三条（节选）　作为食用用途粮食的运输和装卸，应当符合食品安全要求。
规定要求核对
-/
def check_3eec6a90b5bc_43 : Rule := ⟨.provisions, "作为食用用途粮食的运输和装卸，", "符合", "食品安全要求", []⟩
theorem rule_3eec6a90b5bc_43 (e : Evidence) :
    review check_3eec6a90b5bc_43 e = .unmet ↔ gap check_3eec6a90b5bc_43 e :=
  gap_iff check_3eec6a90b5bc_43 e
example : tests check_3eec6a90b5bc_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第十七条（节选）　地方统计调查项目应当执行国家统计标准，
标准规范核对
-/
def check_94ec5413429e_17 : Rule := ⟨.technical, "地方统计调查项目", "执行", "国家统计标准", []⟩
theorem rule_94ec5413429e_17 (e : Evidence) :
    review check_94ec5413429e_17 e = .unmet ↔ gap check_94ec5413429e_17 e :=
  gap_iff check_94ec5413429e_17 e
example : tests check_94ec5413429e_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第三条（节选）　绿色建筑发展应当遵循政府引导、统筹规划、节约资源、因地制宜的原则。
并列原则核对
-/
def check_86fe564a3c5e_3 : Rule := ⟨.principles, "绿色建筑发展", "遵循", "政府引导", ["统筹规划", "节约资源", "因地制宜"]⟩
theorem rule_86fe564a3c5e_3 (e : Evidence) :
    review check_86fe564a3c5e_3 e = .unmet ↔ gap check_86fe564a3c5e_3 e :=
  gap_iff check_86fe564a3c5e_3 e
example : tests check_86fe564a3c5e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第三十三条（节选）　全装修成品住房的装修材料，应当符合保障人体健康和人身、财产安全的标准。
标准规范核对
-/
def check_86fe564a3c5e_33 : Rule := ⟨.technical, "全装修成品住房的装修材料，", "符合", "保障人体健康和人身、财产安全的标准", []⟩
theorem rule_86fe564a3c5e_33 (e : Evidence) :
    review check_86fe564a3c5e_33 e = .unmet ↔ gap check_86fe564a3c5e_33 e :=
  gap_iff check_86fe564a3c5e_33 e
example : tests check_86fe564a3c5e_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第四十二条（节选）　从事养老服务的机构和社会化组织的设施设备、人员配备和服务质量应当符合国家和本省相关标准、规范。
规定要求核对
-/
def check_852b3b54a213_42 : Rule := ⟨.provisions, "从事养老服务的机构和社会化组织的设施设备、人员配备和服务质量", "符合", "国家和本省相关标准、规范", []⟩
theorem rule_852b3b54a213_42 (e : Evidence) :
    review check_852b3b54a213_42 e = .unmet ↔ gap check_852b3b54a213_42 e :=
  gap_iff check_852b3b54a213_42 e
example : tests check_852b3b54a213_42 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第五十八条（节选）　专门为老年人设计的居住建筑，应当符合老年人居住建筑设计标准，
标准规范核对
-/
def check_852b3b54a213_58 : Rule := ⟨.technical, "专门为老年人设计的居住建筑，", "符合", "老年人居住建筑设计标准", []⟩
theorem rule_852b3b54a213_58 (e : Evidence) :
    review check_852b3b54a213_58 e = .unmet ↔ gap check_852b3b54a213_58 e :=
  gap_iff check_852b3b54a213_58 e
example : tests check_852b3b54a213_58 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第六条（节选）　航道规划应当符合港口规划、海洋功能区划、江河流域综合规划，
规划方案核对
-/
def check_8279be21f511_6 : Rule := ⟨.planning, "航道规划", "符合", "港口规划、海洋功能区划、江河流域综合规划", []⟩
theorem rule_8279be21f511_6 (e : Evidence) :
    review check_8279be21f511_6 e = .unmet ↔ gap check_8279be21f511_6 e :=
  gap_iff check_8279be21f511_6 e
example : tests check_8279be21f511_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第九条（节选）　航道、航道设施以及与通航有关的设施等项目建设应当符合航道规划，
规划方案核对
-/
def check_8279be21f511_9 : Rule := ⟨.planning, "航道、航道设施以及与通航有关的设施等项目建设", "符合", "航道规划", []⟩
theorem rule_8279be21f511_9 (e : Evidence) :
    review check_8279be21f511_9 e = .unmet ↔ gap check_8279be21f511_9 e :=
  gap_iff check_8279be21f511_9 e
example : tests check_8279be21f511_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第十六条（节选）　开发利用可通航水域的滩涂(荒滩)，应当符合航道规划，
规划方案核对
-/
def check_8279be21f511_16 : Rule := ⟨.planning, "开发利用可通航水域的滩涂(荒滩)，", "符合", "航道规划", []⟩
theorem rule_8279be21f511_16 (e : Evidence) :
    review check_8279be21f511_16 e = .unmet ↔ gap check_8279be21f511_16 e :=
  gap_iff check_8279be21f511_16 e
example : tests check_8279be21f511_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第二十四条（节选）　新建、改建、扩建建筑工程，其建设、设计、审图、施工、监理等单位应当遵守国家、行业和地方的建筑节能标准，
标准规范核对
-/
def check_d3d7983851b4_24 : Rule := ⟨.technical, "新建、改建、扩建建筑工程，其建设、设计、审图、施工、监理等单位", "遵守", "国家、行业和地方的建筑节能标准", []⟩
theorem rule_d3d7983851b4_24 (e : Evidence) :
    review check_d3d7983851b4_24 e = .unmet ↔ gap check_d3d7983851b4_24 e :=
  gap_iff check_d3d7983851b4_24 e
example : tests check_d3d7983851b4_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第四条（节选）　行政执法应当遵循职权法定、权责统一、公平公正、程序正当、文明规范、高效便民的原则。
并列原则核对
-/
def check_10af3cef6da8_4 : Rule := ⟨.principles, "行政执法", "遵循", "职权法定", ["权责统一", "公平公正", "程序正当", "文明规范", "高效便民"]⟩
theorem rule_10af3cef6da8_4 (e : Evidence) :
    review check_10af3cef6da8_4 e = .unmet ↔ gap check_10af3cef6da8_4 e :=
  gap_iff check_10af3cef6da8_4 e
example : tests check_10af3cef6da8_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第三条（节选）　发展道路运输应当遵循统筹规划、合理引导、安全便捷、节能环保的原则，
并列原则核对
-/
def check_5a4237eca946_3 : Rule := ⟨.principles, "发展道路运输", "遵循", "统筹规划", ["合理引导", "安全便捷", "节能环保"]⟩
theorem rule_5a4237eca946_3 (e : Evidence) :
    review check_5a4237eca946_3 e = .unmet ↔ gap check_5a4237eca946_3 e :=
  gap_iff check_5a4237eca946_3 e
example : tests check_5a4237eca946_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省长乐海蚌资源增殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811fd6f5284
原文节选
第三条（节选）　长乐海蚌资源保护应当遵循统一管理、科学育捕、强化保护的原则。
并列原则核对
-/
def check_fe853cffe6c2_3 : Rule := ⟨.principles, "长乐海蚌资源保护", "遵循", "统一管理", ["科学育捕", "强化保护"]⟩
theorem rule_fe853cffe6c2_3 (e : Evidence) :
    review check_fe853cffe6c2_3 e = .unmet ↔ gap check_fe853cffe6c2_3 e :=
  gap_iff check_fe853cffe6c2_3 e
example : tests check_fe853cffe6c2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省闽台关系档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916e1f640542ea
原文节选
第十一条（节选）　认定工作应当遵循客观、公正、科学的原则，
并列原则核对
-/
def check_ed8422b99659_11 : Rule := ⟨.principles, "认定工作", "遵循", "客观", ["公正", "科学"]⟩
theorem rule_ed8422b99659_11 (e : Evidence) :
    review check_ed8422b99659_11 e = .unmet ↔ gap check_ed8422b99659_11 e :=
  gap_iff check_ed8422b99659_11 e
example : tests check_ed8422b99659_11 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第三条（节选）　闽江、九龙江流域保护管理，应当坚持统筹协调、科学规划、创新驱动、系统治理的原则。
并列原则核对
-/
def check_c69bb6a47609_3 : Rule := ⟨.principles, "闽江、九龙江流域保护管理，", "坚持", "统筹协调", ["科学规划", "创新驱动", "系统治理"]⟩
theorem rule_c69bb6a47609_3 (e : Evidence) :
    review check_c69bb6a47609_3 e = .unmet ↔ gap check_c69bb6a47609_3 e :=
  gap_iff check_c69bb6a47609_3 e
example : tests check_c69bb6a47609_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第十三条（节选）　闽江、九龙江流域各种专项规划应当符合国土空间规划的相关要求。
规定要求核对
-/
def check_c69bb6a47609_13 : Rule := ⟨.provisions, "闽江、九龙江流域各种专项规划", "符合", "国土空间规划的相关要求", []⟩
theorem rule_c69bb6a47609_13 (e : Evidence) :
    review check_c69bb6a47609_13 e = .unmet ↔ gap check_c69bb6a47609_13 e :=
  gap_iff check_c69bb6a47609_13 e
example : tests check_c69bb6a47609_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第十二条（节选）　专用地震监测台网和强震动监测设施的建设应当符合国家技术标准，
标准规范核对
-/
def check_184ed64d7549_12 : Rule := ⟨.technical, "专用地震监测台网和强震动监测设施的建设", "符合", "国家技术标准", []⟩
theorem rule_184ed64d7549_12 (e : Evidence) :
    review check_184ed64d7549_12 e = .unmet ↔ gap check_184ed64d7549_12 e :=
  gap_iff check_184ed64d7549_12 e
example : tests check_184ed64d7549_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第十四条（节选）　风景名胜区内的镇、乡、村庄规划，应当符合风景名胜区规划。
规划方案核对
-/
def check_73e408255b19_14 : Rule := ⟨.planning, "风景名胜区内的镇、乡、村庄规划，", "符合", "风景名胜区规划", []⟩
theorem rule_73e408255b19_14 (e : Evidence) :
    review check_73e408255b19_14 e = .unmet ↔ gap check_73e408255b19_14 e :=
  gap_iff check_73e408255b19_14 e
example : tests check_73e408255b19_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第二十条（节选）　风景名胜区内的单位、居民、经营者和游客应当遵守风景名胜区的管理规定，
规定要求核对
-/
def check_73e408255b19_20 : Rule := ⟨.provisions, "风景名胜区内的单位、居民、经营者和游客", "遵守", "风景名胜区的管理规定", []⟩
theorem rule_73e408255b19_20 (e : Evidence) :
    review check_73e408255b19_20 e = .unmet ↔ gap check_73e408255b19_20 e :=
  gap_iff check_73e408255b19_20 e
example : tests check_73e408255b19_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第二十三条（节选）　风景名胜区内建设项目应当符合风景名胜区规划。
规划方案核对
-/
def check_73e408255b19_23 : Rule := ⟨.planning, "风景名胜区内建设项目", "符合", "风景名胜区规划", []⟩
theorem rule_73e408255b19_23 (e : Evidence) :
    review check_73e408255b19_23 e = .unmet ↔ gap check_73e408255b19_23 e :=
  gap_iff check_73e408255b19_23 e
example : tests check_73e408255b19_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第四十四条（节选）　风景名胜区内的游览车、索道与缆车、竹排、游船、扶梯、电梯等设施设备，应当符合相关安全标准，
标准规范核对
-/
def check_73e408255b19_44 : Rule := ⟨.technical, "风景名胜区内的游览车、索道与缆车、竹排、游船、扶梯、电梯等设施设备，", "符合", "相关安全标准", []⟩
theorem rule_73e408255b19_44 (e : Evidence) :
    review check_73e408255b19_44 e = .unmet ↔ gap check_73e408255b19_44 e :=
  gap_iff check_73e408255b19_44 e
example : tests check_73e408255b19_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第三十三条（节选）　农村集体聚餐的举办场所应当符合食品安全要求，
规定要求核对
-/
def check_13c31f72871c_33 : Rule := ⟨.provisions, "农村集体聚餐的举办场所", "符合", "食品安全要求", []⟩
theorem rule_13c31f72871c_33 (e : Evidence) :
    review check_13c31f72871c_33 e = .unmet ↔ gap check_13c31f72871c_33 e :=
  gap_iff check_13c31f72871c_33 e
example : tests check_13c31f72871c_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
