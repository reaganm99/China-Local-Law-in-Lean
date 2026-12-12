import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第三十七条（节选）　雷电防护设施的建设和安装，应当遵守法律法规和国家有关标准，
标准规范核对
-/
def check_53829ec33b70_37 : Rule := ⟨.technical, "雷电防护设施的建设和安装，", "遵守", "法律法规和国家有关标准", []⟩
theorem rule_53829ec33b70_37 (e : Evidence) :
    review check_53829ec33b70_37 e = .unmet ↔ gap check_53829ec33b70_37 e :=
  gap_iff check_53829ec33b70_37 e
example : tests check_53829ec33b70_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第三条（节选）　专利工作应当遵循激励创造、有效运用、依法保护、优化服务、科学管理的原则。
并列原则核对
-/
def check_d0d27f7af7c3_3 : Rule := ⟨.principles, "专利工作", "遵循", "激励创造", ["有效运用", "依法保护", "优化服务", "科学管理"]⟩
theorem rule_d0d27f7af7c3_3 (e : Evidence) :
    review check_d0d27f7af7c3_3 e = .unmet ↔ gap check_d0d27f7af7c3_3 e :=
  gap_iff check_d0d27f7af7c3_3 e
example : tests check_d0d27f7af7c3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第三条（节选）　人力资源市场活动应当遵循合法、公开、公平、诚信的原则。
并列原则核对
-/
def check_5e84e09d7002_3 : Rule := ⟨.principles, "人力资源市场活动", "遵循", "合法", ["公开", "公平", "诚信"]⟩
theorem rule_5e84e09d7002_3 (e : Evidence) :
    review check_5e84e09d7002_3 e = .unmet ↔ gap check_5e84e09d7002_3 e :=
  gap_iff check_5e84e09d7002_3 e
example : tests check_5e84e09d7002_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第三十七条（节选）　人力资源流动，应当遵守法律、法规对服务期、从业限制、保密、个人信息保护等方面的规定。
规定要求核对
-/
def check_5e84e09d7002_37 : Rule := ⟨.provisions, "人力资源流动，", "遵守", "法律、法规对服务期、从业限制、保密、个人信息保护等方面的规定", []⟩
theorem rule_5e84e09d7002_37 (e : Evidence) :
    review check_5e84e09d7002_37 e = .unmet ↔ gap check_5e84e09d7002_37 e :=
  gap_iff check_5e84e09d7002_37 e
example : tests check_5e84e09d7002_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第三十九条（节选）　举办大型现场招聘会，应当符合《大型群众性活动安全管理条例》等法律、法规的规定。
规定要求核对
-/
def check_5e84e09d7002_39 : Rule := ⟨.provisions, "举办大型现场招聘会，", "符合", "《大型群众性活动安全管理条例》等法律、法规的规定", []⟩
theorem rule_5e84e09d7002_39 (e : Evidence) :
    review check_5e84e09d7002_39 e = .unmet ↔ gap check_5e84e09d7002_39 e :=
  gap_iff check_5e84e09d7002_39 e
example : tests check_5e84e09d7002_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第三条（节选）　建筑市场监督管理应当坚持统一开放、诚实守信、竞争有序、属地管理、分级负责的原则。
并列原则核对
-/
def check_3689c9359565_3 : Rule := ⟨.principles, "建筑市场监督管理", "坚持", "统一开放", ["诚实守信", "竞争有序", "属地管理", "分级负责"]⟩
theorem rule_3689c9359565_3 (e : Evidence) :
    review check_3689c9359565_3 e = .unmet ↔ gap check_3689c9359565_3 e :=
  gap_iff check_3689c9359565_3 e
example : tests check_3689c9359565_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c
原文节选
第五条（节选）　船舶的结构、设备、器材应当符合国家有关船舶大气污染防治的技术规范、标准，
标准规范核对
-/
def check_af2fb4a244c4_5 : Rule := ⟨.technical, "船舶的结构、设备、器材", "符合", "国家有关船舶大气污染防治的技术规范、标准", []⟩
theorem rule_af2fb4a244c4_5 (e : Evidence) :
    review check_af2fb4a244c4_5 e = .unmet ↔ gap check_af2fb4a244c4_5 e :=
  gap_iff check_af2fb4a244c4_5 e
example : tests check_af2fb4a244c4_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第三条（节选）　厉行节约、反对餐饮浪费工作应当坚持文明健康、绿色节约、政府主导、个人自律、社会监督的原则，
并列原则核对
-/
def check_18b160e79133_3 : Rule := ⟨.principles, "厉行节约、反对餐饮浪费工作", "坚持", "文明健康", ["绿色节约", "政府主导", "个人自律", "社会监督"]⟩
theorem rule_18b160e79133_3 (e : Evidence) :
    review check_18b160e79133_3 e = .unmet ↔ gap check_18b160e79133_3 e :=
  gap_iff check_18b160e79133_3 e
example : tests check_18b160e79133_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文节选
第三条（节选）　价格监督检查应当遵循合法、公正、公开的原则，
并列原则核对
-/
def check_5c978e7381f0_3 : Rule := ⟨.principles, "价格监督检查", "遵循", "合法", ["公正", "公开"]⟩
theorem rule_5c978e7381f0_3 (e : Evidence) :
    review check_5c978e7381f0_3 e = .unmet ↔ gap check_5c978e7381f0_3 e :=
  gap_iff check_5c978e7381f0_3 e
example : tests check_5c978e7381f0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省企业职工职业技能竞赛促进条例》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1
原文节选
第十一条（节选）　评审工作应当符合国家和本省有关规定，
规定要求核对
-/
def check_a2bb8f6914d8_11 : Rule := ⟨.provisions, "评审工作", "符合", "国家和本省有关规定", []⟩
theorem rule_a2bb8f6914d8_11 (e : Evidence) :
    review check_a2bb8f6914d8_11 e = .unmet ↔ gap check_a2bb8f6914d8_11 e :=
  gap_iff check_a2bb8f6914d8_11 e
example : tests check_a2bb8f6914d8_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第四条（节选）　开展集体协商、订立集体合同，应当遵循合法、公平、平等自愿、协商一致、诚实信用的原则，
并列原则核对
-/
def check_2e375e61cdda_4 : Rule := ⟨.principles, "开展集体协商、订立集体合同，", "遵循", "合法", ["公平", "平等自愿", "协商一致", "诚实信用"]⟩
theorem rule_2e375e61cdda_4 (e : Evidence) :
    review check_2e375e61cdda_4 e = .unmet ↔ gap check_2e375e61cdda_4 e :=
  gap_iff check_2e375e61cdda_4 e
example : tests check_2e375e61cdda_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第三条（节选）　行政审批应当遵循依法依规、公开公正、便民高效的原则。
并列原则核对
-/
def check_cf896130120c_3 : Rule := ⟨.principles, "行政审批", "遵循", "依法依规", ["公开公正", "便民高效"]⟩
theorem rule_cf896130120c_3 (e : Evidence) :
    review check_cf896130120c_3 e = .unmet ↔ gap check_cf896130120c_3 e :=
  gap_iff check_cf896130120c_3 e
example : tests check_cf896130120c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文节选
第八条（节选）　体育设施的规划和建设应当遵循统筹安排、合理布局、规范实用、方便群众的原则。
并列原则核对
-/
def check_d0ae82183e88_8 : Rule := ⟨.principles, "体育设施的规划和建设", "遵循", "统筹安排", ["合理布局", "规范实用", "方便群众"]⟩
theorem rule_d0ae82183e88_8 (e : Evidence) :
    review check_d0ae82183e88_8 e = .unmet ↔ gap check_d0ae82183e88_8 e :=
  gap_iff check_d0ae82183e88_8 e
example : tests check_d0ae82183e88_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第三条（节选）　供热应当遵循统一规划、配套建设、保障安全、节能环保、规范服务的原则。
并列原则核对
-/
def check_cd7fc4f3f073_3 : Rule := ⟨.principles, "供热", "遵循", "统一规划", ["配套建设", "保障安全", "节能环保", "规范服务"]⟩
theorem rule_cd7fc4f3f073_3 (e : Evidence) :
    review check_cd7fc4f3f073_3 e = .unmet ↔ gap check_cd7fc4f3f073_3 e :=
  gap_iff check_cd7fc4f3f073_3 e
example : tests check_cd7fc4f3f073_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第五条（节选）　水泥的生产和使用应当坚持发展散装、限制袋装的原则，
并列原则核对
-/
def check_9a942f8bab6c_5 : Rule := ⟨.principles, "水泥的生产和使用", "坚持", "发展散装", ["限制袋装"]⟩
theorem rule_9a942f8bab6c_5 (e : Evidence) :
    review check_9a942f8bab6c_5 e = .unmet ↔ gap check_9a942f8bab6c_5 e :=
  gap_iff check_9a942f8bab6c_5 e
example : tests check_9a942f8bab6c_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第二十六条（节选）　散装水泥、预拌混凝土和预拌砂浆专用车辆驾驶人应当遵守道路交通安全和道路运输法律、法规的规定，
规定要求核对
-/
def check_9a942f8bab6c_26 : Rule := ⟨.provisions, "散装水泥、预拌混凝土和预拌砂浆专用车辆驾驶人", "遵守", "道路交通安全和道路运输法律、法规的规定", []⟩
theorem rule_9a942f8bab6c_26 (e : Evidence) :
    review check_9a942f8bab6c_26 e = .unmet ↔ gap check_9a942f8bab6c_26 e :=
  gap_iff check_9a942f8bab6c_26 e
example : tests check_9a942f8bab6c_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第三条（节选）　绿色建筑发展应当坚持统筹规划、政府推动、市场引导、全面推进、突出重点的原则。
并列原则核对
-/
def check_a3771ea957b4_3 : Rule := ⟨.principles, "绿色建筑发展", "坚持", "统筹规划", ["政府推动", "市场引导", "全面推进", "突出重点"]⟩
theorem rule_a3771ea957b4_3 (e : Evidence) :
    review check_a3771ea957b4_3 e = .unmet ↔ gap check_a3771ea957b4_3 e :=
  gap_iff check_a3771ea957b4_3 e
example : tests check_a3771ea957b4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第三十条（节选）　实施全装修方式开发销售、出租的商品房，室内环境指标应当符合国家和本省相关标准。
标准规范核对
-/
def check_a3771ea957b4_30 : Rule := ⟨.technical, "实施全装修方式开发销售、出租的商品房，室内环境指标", "符合", "国家和本省相关标准", []⟩
theorem rule_a3771ea957b4_30 (e : Evidence) :
    review check_a3771ea957b4_30 e = .unmet ↔ gap check_a3771ea957b4_30 e :=
  gap_iff check_a3771ea957b4_30 e
example : tests check_a3771ea957b4_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第三条（节选）　信息化发展应当遵循统筹规划、资源共享、需求主导、实用高效、融合创新、保障安全的原则。
并列原则核对
-/
def check_c9b994ca9f88_3 : Rule := ⟨.principles, "信息化发展", "遵循", "统筹规划", ["资源共享", "需求主导", "实用高效", "融合创新", "保障安全"]⟩
theorem rule_c9b994ca9f88_3 (e : Evidence) :
    review check_c9b994ca9f88_3 e = .unmet ↔ gap check_c9b994ca9f88_3 e :=
  gap_iff check_c9b994ca9f88_3 e
example : tests check_c9b994ca9f88_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第九条（节选）　信息化发展专项规划应当符合本行政区域信息化发展规划。
规划方案核对
-/
def check_c9b994ca9f88_9 : Rule := ⟨.planning, "信息化发展专项规划", "符合", "本行政区域信息化发展规划", []⟩
theorem rule_c9b994ca9f88_9 (e : Evidence) :
    review check_c9b994ca9f88_9 e = .unmet ↔ gap check_c9b994ca9f88_9 e :=
  gap_iff check_c9b994ca9f88_9 e
example : tests check_c9b994ca9f88_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第三十条（节选）　政务部门以及具有公共管理和服务职能的企业事业单位采集数据，应当坚持一个数据一个来源和谁采集、谁更新、谁负责的原则，
并列原则核对
-/
def check_c9b994ca9f88_30 : Rule := ⟨.principles, "政务部门以及具有公共管理和服务职能的企业事业单位采集数据，", "坚持", "一个数据一个来源和谁采集", ["谁更新", "谁负责"]⟩
theorem rule_c9b994ca9f88_30 (e : Evidence) :
    review check_c9b994ca9f88_30 e = .unmet ↔ gap check_c9b994ca9f88_30 e :=
  gap_iff check_c9b994ca9f88_30 e
example : tests check_c9b994ca9f88_30 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第三十一条（节选）　网络运营者收集、使用个人信息，应当遵循合法、正当、必要的原则，
并列原则核对
-/
def check_c9b994ca9f88_31 : Rule := ⟨.principles, "网络运营者收集、使用个人信息，", "遵循", "合法", ["正当", "必要"]⟩
theorem rule_c9b994ca9f88_31 (e : Evidence) :
    review check_c9b994ca9f88_31 e = .unmet ↔ gap check_c9b994ca9f88_31 e :=
  gap_iff check_c9b994ca9f88_31 e
example : tests check_c9b994ca9f88_31 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第四条（节选）　辅警管理应当遵循依法规范、责权明晰、严格监督、合理保障和谁使用、谁管理、谁负责的原则。
并列原则核对
-/
def check_b4cb86695b0f_4 : Rule := ⟨.principles, "辅警管理", "遵循", "依法规范", ["责权明晰", "严格监督", "合理保障和谁使用", "谁管理", "谁负责"]⟩
theorem rule_b4cb86695b0f_4 (e : Evidence) :
    review check_b4cb86695b0f_4 e = .unmet ↔ gap check_b4cb86695b0f_4 e :=
  gap_iff check_b4cb86695b0f_4 e
example : tests check_b4cb86695b0f_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第二十二条（节选）　农业机械作业服务组织和个人提供的农业机械作业服务应当符合农业机械作业质量标准，
标准规范核对
-/
def check_f7dd40b06231_22 : Rule := ⟨.technical, "农业机械作业服务组织和个人提供的农业机械作业服务", "符合", "农业机械作业质量标准", []⟩
theorem rule_f7dd40b06231_22 (e : Evidence) :
    review check_f7dd40b06231_22 e = .unmet ↔ gap check_f7dd40b06231_22 e :=
  gap_iff check_f7dd40b06231_22 e
example : tests check_f7dd40b06231_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第三十八条（节选）　农民合作社自办农产品加工业，选址应当符合土地利用总体规划和城乡规划，
规划方案核对
-/
def check_93c79d4d222c_38 : Rule := ⟨.planning, "农民合作社自办农产品加工业，选址", "符合", "土地利用总体规划和城乡规划", []⟩
theorem rule_93c79d4d222c_38 (e : Evidence) :
    review check_93c79d4d222c_38 e = .unmet ↔ gap check_93c79d4d222c_38 e :=
  gap_iff check_93c79d4d222c_38 e
example : tests check_93c79d4d222c_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第七条（节选）　报道医疗纠纷应当遵守有关法律、法规、规章的规定，
规定要求核对
-/
def check_fe38963de0b1_7 : Rule := ⟨.provisions, "报道医疗纠纷", "遵守", "有关法律、法规、规章的规定", []⟩
theorem rule_fe38963de0b1_7 (e : Evidence) :
    review check_fe38963de0b1_7 e = .unmet ↔ gap check_fe38963de0b1_7 e :=
  gap_iff check_fe38963de0b1_7 e
example : tests check_fe38963de0b1_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第十二条（节选）　营利性的金融机构开展业务，应当遵循公平、竞争的原则，
并列原则核对
-/
def check_6cd6b81ec9d7_12 : Rule := ⟨.principles, "营利性的金融机构开展业务，", "遵循", "公平", ["竞争"]⟩
theorem rule_6cd6b81ec9d7_12 (e : Evidence) :
    review check_6cd6b81ec9d7_12 e = .unmet ↔ gap check_6cd6b81ec9d7_12 e :=
  gap_iff check_6cd6b81ec9d7_12 e
example : tests check_6cd6b81ec9d7_12 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第十九条（节选）　印制商品条码必须执行有关商品条码的国家标准。
标准规范核对
-/
def check_a64179e8574b_19 : Rule := ⟨.technical, "印制商品条码", "执行", "有关商品条码的国家标准", []⟩
theorem rule_a64179e8574b_19 (e : Evidence) :
    review check_a64179e8574b_19 e = .unmet ↔ gap check_a64179e8574b_19 e :=
  gap_iff check_a64179e8574b_19 e
example : tests check_a64179e8574b_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第三条（节选）　国土保护和治理应当坚持科学规划、源头管控、保护优先、综合治理的原则。
并列原则核对
-/
def check_205d0eab00a0_3 : Rule := ⟨.principles, "国土保护和治理", "坚持", "科学规划", ["源头管控", "保护优先", "综合治理"]⟩
theorem rule_205d0eab00a0_3 (e : Evidence) :
    review check_205d0eab00a0_3 e = .unmet ↔ gap check_205d0eab00a0_3 e :=
  gap_iff check_205d0eab00a0_3 e
example : tests check_205d0eab00a0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第五十条（节选）　农村村民建住宅，应当符合县（市）、乡（镇）国土空间总体规划和村庄规划，
规划方案核对
-/
def check_ee9f3207d4c1_50 : Rule := ⟨.planning, "农村村民建住宅，", "符合", "县（市）、乡（镇）国土空间总体规划和村庄规划", []⟩
theorem rule_ee9f3207d4c1_50 (e : Evidence) :
    review check_ee9f3207d4c1_50 e = .unmet ↔ gap check_ee9f3207d4c1_50 e :=
  gap_iff check_ee9f3207d4c1_50 e
example : tests check_ee9f3207d4c1_50 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第三十三条（节选）　实施土壤污染风险管控和修复应当符合国家和本省规定的期限和要求。
规定要求核对
-/
def check_81c1a6dd6b79_33 : Rule := ⟨.provisions, "实施土壤污染风险管控和修复", "符合", "国家和本省规定的期限和要求", []⟩
theorem rule_81c1a6dd6b79_33 (e : Evidence) :
    review check_81c1a6dd6b79_33 e = .unmet ↔ gap check_81c1a6dd6b79_33 e :=
  gap_iff check_81c1a6dd6b79_33 e
example : tests check_81c1a6dd6b79_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第三条（节选）　地下水管理应当遵循统筹规划、综合治理、节约优先、全面保护、总量控制、采补平衡的原则。
并列原则核对
-/
def check_128de23a49b2_3 : Rule := ⟨.principles, "地下水管理", "遵循", "统筹规划", ["综合治理", "节约优先", "全面保护", "总量控制", "采补平衡"]⟩
theorem rule_128de23a49b2_3 (e : Evidence) :
    review check_128de23a49b2_3 e = .unmet ↔ gap check_128de23a49b2_3 e :=
  gap_iff check_128de23a49b2_3 e
example : tests check_128de23a49b2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第七条（节选）　地方铁路建设应当符合地方铁路发展规划，
规划方案核对
-/
def check_7f664a7cd69b_7 : Rule := ⟨.planning, "地方铁路建设", "符合", "地方铁路发展规划", []⟩
theorem rule_7f664a7cd69b_7 (e : Evidence) :
    review check_7f664a7cd69b_7 e = .unmet ↔ gap check_7f664a7cd69b_7 e :=
  gap_iff check_7f664a7cd69b_7 e
example : tests check_7f664a7cd69b_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第十六条（节选）　地方铁路的建设、勘察、设计、施工和工程监理，应当遵守国家和本省建设工程质量管理的规定，
规定要求核对
-/
def check_7f664a7cd69b_16 : Rule := ⟨.provisions, "地方铁路的建设、勘察、设计、施工和工程监理，", "遵守", "国家和本省建设工程质量管理的规定", []⟩
theorem rule_7f664a7cd69b_16 (e : Evidence) :
    review check_7f664a7cd69b_16 e = .unmet ↔ gap check_7f664a7cd69b_16 e :=
  gap_iff check_7f664a7cd69b_16 e
example : tests check_7f664a7cd69b_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第五条（节选）　勘查和开发利用地热资源，应当坚持统一规划、科学勘查、合理布局、分层开采、综合利用和保护环境的原则。
并列原则核对
-/
def check_a3371e1abf57_5 : Rule := ⟨.principles, "勘查和开发利用地热资源，", "坚持", "统一规划", ["科学勘查", "合理布局", "分层开采", "综合利用和保护环境"]⟩
theorem rule_a3371e1abf57_5 (e : Evidence) :
    review check_a3371e1abf57_5 e = .unmet ↔ gap check_a3371e1abf57_5 e :=
  gap_iff check_a3371e1abf57_5 e
example : tests check_a3371e1abf57_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第三条（节选）　地质勘查应当遵守科学规划、合理布局、综合勘查、统一管理和公平竞争的原则。
并列原则核对
-/
def check_edd9a7f1d50c_3 : Rule := ⟨.principles, "地质勘查", "遵守", "科学规划", ["合理布局", "综合勘查", "统一管理和公平竞争"]⟩
theorem rule_edd9a7f1d50c_3 (e : Evidence) :
    review check_edd9a7f1d50c_3 e = .unmet ↔ gap check_edd9a7f1d50c_3 e :=
  gap_iff check_edd9a7f1d50c_3 e
example : tests check_edd9a7f1d50c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第十三条（节选）　生活垃圾处理设施选址应当坚持布局科学合理、严守生态保护红线、兼顾区域统筹的原则，
并列原则核对
-/
def check_8b9a2175b1ed_13 : Rule := ⟨.principles, "生活垃圾处理设施选址", "坚持", "布局科学合理", ["严守生态保护红线", "兼顾区域统筹"]⟩
theorem rule_8b9a2175b1ed_13 (e : Evidence) :
    review check_8b9a2175b1ed_13 e = .unmet ↔ gap check_8b9a2175b1ed_13 e :=
  gap_iff check_8b9a2175b1ed_13 e
example : tests check_8b9a2175b1ed_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第三十一条（节选）　清扫、收集、运输、处理城乡生活垃圾，应当遵守国家有关生态环境保护和环境卫生管理的规定，
规定要求核对
-/
def check_8b9a2175b1ed_31 : Rule := ⟨.provisions, "清扫、收集、运输、处理城乡生活垃圾，", "遵守", "国家有关生态环境保护和环境卫生管理的规定", []⟩
theorem rule_8b9a2175b1ed_31 (e : Evidence) :
    review check_8b9a2175b1ed_31 e = .unmet ↔ gap check_8b9a2175b1ed_31 e :=
  gap_iff check_8b9a2175b1ed_31 e
example : tests check_8b9a2175b1ed_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，
并列原则核对
-/
def check_0713ee63705a_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["合理布局", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_0713ee63705a_3 (e : Evidence) :
    review check_0713ee63705a_3 e = .unmet ↔ gap check_0713ee63705a_3 e :=
  gap_iff check_0713ee63705a_3 e
example : tests check_0713ee63705a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第二十条（节选）　单独编制的区域性交通、生态环境保护、绿化、供水、排水、污水处理、供热、燃气、电力、通信、综合防灾等专项规划，应当符合城镇体系规划的总体要求，
规定要求核对
-/
def check_0713ee63705a_20 : Rule := ⟨.provisions, "单独编制的区域性交通、生态环境保护、绿化、供水、排水、污水处理、供热、燃气、电力、通信、综合防灾等专项规划，", "符合", "城镇体系规划的总体要求", []⟩
theorem rule_0713ee63705a_20 (e : Evidence) :
    review check_0713ee63705a_20 e = .unmet ↔ gap check_0713ee63705a_20 e :=
  gap_iff check_0713ee63705a_20 e
example : tests check_0713ee63705a_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第六十四条（节选）　城镇体系规划、城市总体规划、镇总体规划的修改应当符合有关法律、行政法规和国家的规定，
规定要求核对
-/
def check_0713ee63705a_64 : Rule := ⟨.provisions, "城镇体系规划、城市总体规划、镇总体规划的修改", "符合", "有关法律、行政法规和国家的规定", []⟩
theorem rule_0713ee63705a_64 (e : Evidence) :
    review check_0713ee63705a_64 e = .unmet ↔ gap check_0713ee63705a_64 e :=
  gap_iff check_0713ee63705a_64 e
example : tests check_0713ee63705a_64 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第四条（节选）　城市地下管网规划、建设和管理，应当遵循科学规划、统筹建设、信息共享、动态监管、安全运行、落实责任的原则。
并列原则核对
-/
def check_18369956bb4f_4 : Rule := ⟨.principles, "城市地下管网规划、建设和管理，", "遵循", "科学规划", ["统筹建设", "信息共享", "动态监管", "安全运行", "落实责任"]⟩
theorem rule_18369956bb4f_4 (e : Evidence) :
    review check_18369956bb4f_4 e = .unmet ↔ gap check_18369956bb4f_4 e :=
  gap_iff check_18369956bb4f_4 e
example : tests check_18369956bb4f_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第十一条（节选）　各类城市地下管线的布局、敷设应当符合城市地下管网综合规划、地下管线专项规划和有关技术标准、规范的要求。
规定要求核对
-/
def check_18369956bb4f_11 : Rule := ⟨.provisions, "各类城市地下管线的布局、敷设", "符合", "城市地下管网综合规划、地下管线专项规划和有关技术标准、规范的要求", []⟩
theorem rule_18369956bb4f_11 (e : Evidence) :
    review check_18369956bb4f_11 e = .unmet ↔ gap check_18369956bb4f_11 e :=
  gap_iff check_18369956bb4f_11 e
example : tests check_18369956bb4f_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第三十四条（节选）　综合管廊的建设应当符合国家和省内有关技术标准、规范，
规定要求核对
-/
def check_18369956bb4f_34 : Rule := ⟨.provisions, "综合管廊的建设", "符合", "国家和省内有关技术标准、规范", []⟩
theorem rule_18369956bb4f_34 (e : Evidence) :
    review check_18369956bb4f_34 e = .unmet ↔ gap check_18369956bb4f_34 e :=
  gap_iff check_18369956bb4f_34 e
example : tests check_18369956bb4f_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第四十七条（节选）　船舶向大气排放污染物，应当符合有关排放标准，
标准规范核对
-/
def check_72943cdb3206_47 : Rule := ⟨.technical, "船舶向大气排放污染物，", "符合", "有关排放标准", []⟩
theorem rule_72943cdb3206_47 (e : Evidence) :
    review check_72943cdb3206_47 e = .unmet ↔ gap check_72943cdb3206_47 e :=
  gap_iff check_72943cdb3206_47 e
example : tests check_72943cdb3206_47 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第三条（节选）　大运河文化遗产保护利用应当坚持保护优先、科学规划、活态传承、合理利用、分级管理的原则，
并列原则核对
-/
def check_c9a2d7f9d701_3 : Rule := ⟨.principles, "大运河文化遗产保护利用", "坚持", "保护优先", ["科学规划", "活态传承", "合理利用", "分级管理"]⟩
theorem rule_c9a2d7f9d701_3 (e : Evidence) :
    review check_c9a2d7f9d701_3 e = .unmet ↔ gap check_c9a2d7f9d701_3 e :=
  gap_iff check_c9a2d7f9d701_3 e
example : tests check_c9a2d7f9d701_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第三十八条（节选）　大运河文化遗产利用应当坚持科学、适度、持续、合理的原则，
并列原则核对
-/
def check_c9a2d7f9d701_38 : Rule := ⟨.principles, "大运河文化遗产利用", "坚持", "科学", ["适度", "持续", "合理"]⟩
theorem rule_c9a2d7f9d701_38 (e : Evidence) :
    review check_c9a2d7f9d701_38 e = .unmet ↔ gap check_c9a2d7f9d701_38 e :=
  gap_iff check_c9a2d7f9d701_38 e
example : tests check_c9a2d7f9d701_38 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第十条（节选）　学生应当遵守所在学校的安全管理制度，
规定要求核对
-/
def check_e731cc5329d4_10 : Rule := ⟨.provisions, "学生", "遵守", "所在学校的安全管理制度", []⟩
theorem rule_e731cc5329d4_10 (e : Evidence) :
    review check_e731cc5329d4_10 e = .unmet ↔ gap check_e731cc5329d4_10 e :=
  gap_iff check_e731cc5329d4_10 e
example : tests check_e731cc5329d4_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第十五条（节选）　学生在校学习和生活期间，应当遵守学校纪律和规章制度，
规定要求核对
-/
def check_f9114d1f9da8_15 : Rule := ⟨.provisions, "学生在校学习和生活期间，", "遵守", "学校纪律和规章制度", []⟩
theorem rule_f9114d1f9da8_15 (e : Evidence) :
    review check_f9114d1f9da8_15 e = .unmet ↔ gap check_f9114d1f9da8_15 e :=
  gap_iff check_f9114d1f9da8_15 e
example : tests check_f9114d1f9da8_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第十七条（节选）　学校的建设应当符合国家和本省有关建设工程抗震设防、防洪等安全和环境保护的规定，
规定要求核对
-/
def check_f9114d1f9da8_17 : Rule := ⟨.provisions, "学校的建设", "符合", "国家和本省有关建设工程抗震设防、防洪等安全和环境保护的规定", []⟩
theorem rule_f9114d1f9da8_17 (e : Evidence) :
    review check_f9114d1f9da8_17 e = .unmet ↔ gap check_f9114d1f9da8_17 e :=
  gap_iff check_f9114d1f9da8_17 e
example : tests check_f9114d1f9da8_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第十三条（节选）　汉语文出版物、国家机关公文应当符合国家关于普通话、规范汉字、汉语拼音、标点符号、数字用法的规范和标准。
标准规范核对
-/
def check_e8c2bda906c2_13 : Rule := ⟨.technical, "汉语文出版物、国家机关公文", "符合", "国家关于普通话、规范汉字、汉语拼音、标点符号、数字用法的规范和标准", []⟩
theorem rule_e8c2bda906c2_13 (e : Evidence) :
    review check_e8c2bda906c2_13 e = .unmet ↔ gap check_e8c2bda906c2_13 e :=
  gap_iff check_e8c2bda906c2_13 e
example : tests check_e8c2bda906c2_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第十四条（节选）　使用标点符号和汉语拼音，应当符合国家《标点符号用法》、《汉语拼音方案》和《汉语拼音正词法基本规则》的规定。
规定要求核对
-/
def check_e8c2bda906c2_14 : Rule := ⟨.provisions, "使用标点符号和汉语拼音，", "符合", "国家《标点符号用法》、《汉语拼音方案》和《汉语拼音正词法基本规则》的规定", []⟩
theorem rule_e8c2bda906c2_14 (e : Evidence) :
    review check_e8c2bda906c2_14 e = .unmet ↔ gap check_e8c2bda906c2_14 e :=
  gap_iff check_e8c2bda906c2_14 e
example : tests check_e8c2bda906c2_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第三条（节选）　招标投标活动应当遵循公开、公平、公正和诚实信用的原则。
并列原则核对
-/
def check_8362e02d1fea_3 : Rule := ⟨.principles, "招标投标活动", "遵循", "公开", ["公平", "公正和诚实信用"]⟩
theorem rule_8362e02d1fea_3 (e : Evidence) :
    review check_8362e02d1fea_3 e = .unmet ↔ gap check_8362e02d1fea_3 e :=
  gap_iff check_8362e02d1fea_3 e
example : tests check_8362e02d1fea_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第十四条（节选）　在历史文化名城和历史文化街区、村镇内进行工程建设，应当符合历史文化名城和历史文化街区、村镇的保护规划，
规划方案核对
-/
def check_b2b559d2d279_14 : Rule := ⟨.planning, "在历史文化名城和历史文化街区、村镇内进行工程建设，", "符合", "历史文化名城和历史文化街区、村镇的保护规划", []⟩
theorem rule_b2b559d2d279_14 (e : Evidence) :
    review check_b2b559d2d279_14 e = .unmet ↔ gap check_b2b559d2d279_14 e :=
  gap_iff check_b2b559d2d279_14 e
example : tests check_b2b559d2d279_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第十一条（节选）　建设水工程必须符合流域综合规划。
规划方案核对
-/
def check_68cbbe0d7045_11 : Rule := ⟨.planning, "建设水工程", "符合", "流域综合规划", []⟩
theorem rule_68cbbe0d7045_11 (e : Evidence) :
    review check_68cbbe0d7045_11 e = .unmet ↔ gap check_68cbbe0d7045_11 e :=
  gap_iff check_68cbbe0d7045_11 e
example : tests check_68cbbe0d7045_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第七条（节选）　河流防洪规划和区域防洪规划必须符合国务院批准的海河流域综合规划，
规划方案核对
-/
def check_b1dc87ef592f_7 : Rule := ⟨.planning, "河流防洪规划和区域防洪规划", "符合", "国务院批准的海河流域综合规划", []⟩
theorem rule_b1dc87ef592f_7 (e : Evidence) :
    review check_b1dc87ef592f_7 e = .unmet ↔ gap check_b1dc87ef592f_7 e :=
  gap_iff check_b1dc87ef592f_7 e
example : tests check_b1dc87ef592f_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第十二条（节选）　在河道、淀泊上建防洪工程和其他水工程、水电站等，应当符合防洪规划要求，
规划方案核对
-/
def check_b1dc87ef592f_12 : Rule := ⟨.planning, "在河道、淀泊上建防洪工程和其他水工程、水电站等，", "符合", "防洪规划要求", []⟩
theorem rule_b1dc87ef592f_12 (e : Evidence) :
    review check_b1dc87ef592f_12 e = .unmet ↔ gap check_b1dc87ef592f_12 e :=
  gap_iff check_b1dc87ef592f_12 e
example : tests check_b1dc87ef592f_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第十八条（节选）　公共管理服务机构履行职责需要收集公共数据的，应当坚持一数一源、标准统一和谁收集、谁更新、谁负责的原则，
并列原则核对
-/
def check_85c95cf21135_18 : Rule := ⟨.principles, "公共管理服务机构履行职责需要收集公共数据的，", "坚持", "一数一源", ["标准统一和谁收集", "谁更新", "谁负责"]⟩
theorem rule_85c95cf21135_18 (e : Evidence) :
    review check_85c95cf21135_18 e = .unmet ↔ gap check_85c95cf21135_18 e :=
  gap_iff check_85c95cf21135_18 e
example : tests check_85c95cf21135_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第三条（节选）　文明行为促进工作应当坚持个人自律、社会共治、奖惩结合、统筹推进的原则，
并列原则核对
-/
def check_011995cd4a72_3 : Rule := ⟨.principles, "文明行为促进工作", "坚持", "个人自律", ["社会共治", "奖惩结合", "统筹推进"]⟩
theorem rule_011995cd4a72_3 (e : Evidence) :
    review check_011995cd4a72_3 e = .unmet ↔ gap check_011995cd4a72_3 e :=
  gap_iff check_011995cd4a72_3 e
example : tests check_011995cd4a72_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第十一条（节选）　编制新能源发展相关规划应当遵循创新引领、科学布局、有序发展、分步实施、多元协同、绿色高效的原则，
并列原则核对
-/
def check_d5f07b27a876_11 : Rule := ⟨.principles, "编制新能源发展相关规划", "遵循", "创新引领", ["科学布局", "有序发展", "分步实施", "多元协同", "绿色高效"]⟩
theorem rule_d5f07b27a876_11 (e : Evidence) :
    review check_d5f07b27a876_11 e = .unmet ↔ gap check_d5f07b27a876_11 e :=
  gap_iff check_d5f07b27a876_11 e
example : tests check_d5f07b27a876_11 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第四十八条（节选）　从事新能源调查、开发、利用的单位和个人应当遵守有关安全生产、职业健康、生态环境保护等法律法规，
规定要求核对
-/
def check_d5f07b27a876_48 : Rule := ⟨.provisions, "从事新能源调查、开发、利用的单位和个人", "遵守", "有关安全生产、职业健康、生态环境保护等法律法规", []⟩
theorem rule_d5f07b27a876_48 (e : Evidence) :
    review check_d5f07b27a876_48 e = .unmet ↔ gap check_d5f07b27a876_48 e :=
  gap_iff check_d5f07b27a876_48 e
example : tests check_d5f07b27a876_48 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第二十三条（节选）　依法出让国有旅游资源经营权，应当遵循公开、公平和公正的原则，
并列原则核对
-/
def check_a2d6edecef1c_23 : Rule := ⟨.principles, "依法出让国有旅游资源经营权，", "遵循", "公开", ["公平和公正"]⟩
theorem rule_a2d6edecef1c_23 (e : Evidence) :
    review check_a2d6edecef1c_23 e = .unmet ↔ gap check_a2d6edecef1c_23 e :=
  gap_iff check_a2d6edecef1c_23 e
example : tests check_a2d6edecef1c_23 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第三十五条（节选）　旅游经营者提供的旅游产品、服务和设施，应当符合国家标准、行业标准和地方标准。
标准规范核对
-/
def check_a2d6edecef1c_35 : Rule := ⟨.technical, "旅游经营者提供的旅游产品、服务和设施，", "符合", "国家标准、行业标准和地方标准", []⟩
theorem rule_a2d6edecef1c_35 (e : Evidence) :
    review check_a2d6edecef1c_35 e = .unmet ↔ gap check_a2d6edecef1c_35 e :=
  gap_iff check_a2d6edecef1c_35 e
example : tests check_a2d6edecef1c_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第十二条（节选）　在村镇规划区内进行建设，必须符合村镇规划。
规划方案核对
-/
def check_b963c3a0416f_12 : Rule := ⟨.planning, "在村镇规划区内进行建设，", "符合", "村镇规划", []⟩
theorem rule_b963c3a0416f_12 (e : Evidence) :
    review check_b963c3a0416f_12 e = .unmet ↔ gap check_b963c3a0416f_12 e :=
  gap_iff check_b963c3a0416f_12 e
example : tests check_b963c3a0416f_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第十八条（节选）　临近公路建筑物的边缘与公路边沟外缘的间距，应当符合国家和本省的有关规定。
规定要求核对
-/
def check_b963c3a0416f_18 : Rule := ⟨.provisions, "临近公路建筑物的边缘与公路边沟外缘的间距，", "符合", "国家和本省的有关规定", []⟩
theorem rule_b963c3a0416f_18 (e : Evidence) :
    review check_b963c3a0416f_18 e = .unmet ↔ gap check_b963c3a0416f_18 e :=
  gap_iff check_b963c3a0416f_18 e
example : tests check_b963c3a0416f_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第二十条（节选）　农村居民住宅设计应当符合紧凑、合理、卫生和安全的要求。
规定要求核对
-/
def check_b963c3a0416f_20 : Rule := ⟨.provisions, "农村居民住宅设计", "符合", "紧凑、合理、卫生和安全的要求", []⟩
theorem rule_b963c3a0416f_20 (e : Evidence) :
    review check_b963c3a0416f_20 e = .unmet ↔ gap check_b963c3a0416f_20 e :=
  gap_iff check_b963c3a0416f_20 e
example : tests check_b963c3a0416f_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第四十九条（节选）　档案馆和机关、团体、企业事业单位以及其他组织开展传统载体档案数字化工作，应当符合国家档案主管部门及保密行政管理部门的有关规定，
规定要求核对
-/
def check_eba6ccc7c2d7_49 : Rule := ⟨.provisions, "档案馆和机关、团体、企业事业单位以及其他组织开展传统载体档案数字化工作，", "符合", "国家档案主管部门及保密行政管理部门的有关规定", []⟩
theorem rule_eba6ccc7c2d7_49 (e : Evidence) :
    review check_eba6ccc7c2d7_49 e = .unmet ↔ gap check_eba6ccc7c2d7_49 e :=
  gap_iff check_eba6ccc7c2d7_49 e
example : tests check_eba6ccc7c2d7_49 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第十七条（节选）　用于建筑装饰装修的材料、构配件和设备应当符合安全标准和国家相关要求，
规定要求核对
-/
def check_a922e41480ae_17 : Rule := ⟨.provisions, "用于建筑装饰装修的材料、构配件和设备", "符合", "安全标准和国家相关要求", []⟩
theorem rule_a922e41480ae_17 (e : Evidence) :
    review check_a922e41480ae_17 e = .unmet ↔ gap check_a922e41480ae_17 e :=
  gap_iff check_a922e41480ae_17 e
example : tests check_a922e41480ae_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第三条（节选）　民用机场发展应当坚持安全第一、协同高效、保障有力、服务优质的原则。
并列原则核对
-/
def check_31b9e74b77e8_3 : Rule := ⟨.principles, "民用机场发展", "坚持", "安全第一", ["协同高效", "保障有力", "服务优质"]⟩
theorem rule_31b9e74b77e8_3 (e : Evidence) :
    review check_31b9e74b77e8_3 e = .unmet ↔ gap check_31b9e74b77e8_3 e :=
  gap_iff check_31b9e74b77e8_3 e
example : tests check_31b9e74b77e8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第六十一条（节选）　投诉举报应当遵守法律、法规和有关规定，
规定要求核对
-/
def check_f6a8a87281b7_61 : Rule := ⟨.provisions, "投诉举报", "遵守", "法律、法规和有关规定", []⟩
theorem rule_f6a8a87281b7_61 (e : Evidence) :
    review check_f6a8a87281b7_61 e = .unmet ↔ gap check_f6a8a87281b7_61 e :=
  gap_iff check_f6a8a87281b7_61 e
example : tests check_f6a8a87281b7_61 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第二十一条（节选）　在城市规划范围内确定井位，应当符合城市规划的要求。
规划方案核对
-/
def check_7c2b09fcee1e_21 : Rule := ⟨.planning, "在城市规划范围内确定井位，", "符合", "城市规划的要求", []⟩
theorem rule_7c2b09fcee1e_21 (e : Evidence) :
    review check_7c2b09fcee1e_21 e = .unmet ↔ gap check_7c2b09fcee1e_21 e :=
  gap_iff check_7c2b09fcee1e_21 e
example : tests check_7c2b09fcee1e_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第九条（节选）　各类水文测站的建设应当符合水文规划和水文专业规划的要求。
规划方案核对
-/
def check_27b0267123e0_9 : Rule := ⟨.planning, "各类水文测站的建设", "符合", "水文规划和水文专业规划的要求", []⟩
theorem rule_27b0267123e0_9 (e : Evidence) :
    review check_27b0267123e0_9 e = .unmet ↔ gap check_27b0267123e0_9 e :=
  gap_iff check_27b0267123e0_9 e
example : tests check_27b0267123e0_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第三十七条（节选）　接受委托的第三方进行水污染防治，应当遵守环境保护法律法规和相关技术标准。
标准规范核对
-/
def check_2fc163dd2369_37 : Rule := ⟨.technical, "接受委托的第三方进行水污染防治，", "遵守", "环境保护法律法规和相关技术标准", []⟩
theorem rule_2fc163dd2369_37 (e : Evidence) :
    review check_2fc163dd2369_37 e = .unmet ↔ gap check_2fc163dd2369_37 e :=
  gap_iff check_2fc163dd2369_37 e
example : tests check_2fc163dd2369_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第十八条（节选）　在永定河流域建设跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线、取水、排水等工程设施，应当符合防洪标准和其他技术要求，
标准规范核对
-/
def check_6f3c9167d9fc_18 : Rule := ⟨.technical, "在永定河流域建设跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线、取水、排水等工程设施，", "符合", "防洪标准和其他技术要求", []⟩
theorem rule_6f3c9167d9fc_18 (e : Evidence) :
    review check_6f3c9167d9fc_18 e = .unmet ↔ gap check_6f3c9167d9fc_18 e :=
  gap_iff check_6f3c9167d9fc_18 e
example : tests check_6f3c9167d9fc_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第二十四条（节选）　测绘成果生产、保管、利用单位收集、利用个人信息，应当遵守法律、法规关于个人信息保护的规定。
规定要求核对
-/
def check_cd176c1254da_24 : Rule := ⟨.provisions, "测绘成果生产、保管、利用单位收集、利用个人信息，", "遵守", "法律、法规关于个人信息保护的规定", []⟩
theorem rule_cd176c1254da_24 (e : Evidence) :
    review check_cd176c1254da_24 e = .unmet ↔ gap check_cd176c1254da_24 e :=
  gap_iff check_cd176c1254da_24 e
example : tests check_cd176c1254da_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第三十条（节选）　地图的编制、出版、展示、登载及更新应当遵守国家和省有关地图编制标准、地图内容表示、地图审核的规定。
规定要求核对
-/
def check_cd176c1254da_30 : Rule := ⟨.provisions, "地图的编制、出版、展示、登载及更新", "遵守", "国家和省有关地图编制标准、地图内容表示、地图审核的规定", []⟩
theorem rule_cd176c1254da_30 (e : Evidence) :
    review check_cd176c1254da_30 e = .unmet ↔ gap check_cd176c1254da_30 e :=
  gap_iff check_cd176c1254da_30 e
example : tests check_cd176c1254da_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第五条（节选）　海域使用应当符合海洋功能区划和海域使用规划，
规划方案核对
-/
def check_67c069c82dd8_5 : Rule := ⟨.planning, "海域使用", "符合", "海洋功能区划和海域使用规划", []⟩
theorem rule_67c069c82dd8_5 (e : Evidence) :
    review check_67c069c82dd8_5 e = .unmet ↔ gap check_67c069c82dd8_5 e :=
  gap_iff check_67c069c82dd8_5 e
example : tests check_67c069c82dd8_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第三十八条（节选）　在输油、输气管线中心线两侧安全距离内的建筑，应当符合消防技术标准。
标准规范核对
-/
def check_7f6d626aee9b_38 : Rule := ⟨.technical, "在输油、输气管线中心线两侧安全距离内的建筑，", "符合", "消防技术标准", []⟩
theorem rule_7f6d626aee9b_38 (e : Evidence) :
    review check_7f6d626aee9b_38 e = .unmet ↔ gap check_7f6d626aee9b_38 e :=
  gap_iff check_7f6d626aee9b_38 e
example : tests check_7f6d626aee9b_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文节选
第四条（节选）　价格认定应当遵循依法、公正、科学、高效的原则。
并列原则核对
-/
def check_a2ba1dbb9968_4 : Rule := ⟨.principles, "价格认定", "遵循", "依法", ["公正", "科学", "高效"]⟩
theorem rule_a2ba1dbb9968_4 (e : Evidence) :
    review check_a2ba1dbb9968_4 e = .unmet ↔ gap check_a2ba1dbb9968_4 e :=
  gap_iff check_a2ba1dbb9968_4 e
example : tests check_a2ba1dbb9968_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第三条（节选）　港口发展应当坚持统筹规划、安全便捷、智慧绿色、协同高效的原则，
并列原则核对
-/
def check_eec7fa385f1c_3 : Rule := ⟨.principles, "港口发展", "坚持", "统筹规划", ["安全便捷", "智慧绿色", "协同高效"]⟩
theorem rule_eec7fa385f1c_3 (e : Evidence) :
    review check_eec7fa385f1c_3 e = .unmet ↔ gap check_eec7fa385f1c_3 e :=
  gap_iff check_eec7fa385f1c_3 e
example : tests check_eec7fa385f1c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第十条（节选）　全省港口布局规划应当符合全国港口布局规划。
规划方案核对
-/
def check_eec7fa385f1c_10 : Rule := ⟨.planning, "全省港口布局规划", "符合", "全国港口布局规划", []⟩
theorem rule_eec7fa385f1c_10 (e : Evidence) :
    review check_eec7fa385f1c_10 e = .unmet ↔ gap check_eec7fa385f1c_10 e :=
  gap_iff check_eec7fa385f1c_10 e
example : tests check_eec7fa385f1c_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第九条（节选）　港口建设应当遵守环境保护相关法律法规和政策要求，
规定要求核对
-/
def check_abfd3a490c9c_9 : Rule := ⟨.provisions, "港口建设", "遵守", "环境保护相关法律法规和政策要求", []⟩
theorem rule_abfd3a490c9c_9 (e : Evidence) :
    review check_abfd3a490c9c_9 e = .unmet ↔ gap check_abfd3a490c9c_9 e :=
  gap_iff check_abfd3a490c9c_9 e
example : tests check_abfd3a490c9c_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第十二条（节选）　港口设置入海排污口应当符合国土空间用途管制要求、海洋功能区划、海洋生态环境保护规划。
规划方案核对
-/
def check_abfd3a490c9c_12 : Rule := ⟨.planning, "港口设置入海排污口", "符合", "国土空间用途管制要求、海洋功能区划、海洋生态环境保护规划", []⟩
theorem rule_abfd3a490c9c_12 (e : Evidence) :
    review check_abfd3a490c9c_12 e = .unmet ↔ gap check_abfd3a490c9c_12 e :=
  gap_iff check_abfd3a490c9c_12 e
example : tests check_abfd3a490c9c_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第三十三条（节选）　船舶化学品洗舱水的排放、接收、转运、处理应当符合法律法规和有关标准的要求。
规定要求核对
-/
def check_abfd3a490c9c_33 : Rule := ⟨.provisions, "船舶化学品洗舱水的排放、接收、转运、处理", "符合", "法律法规和有关标准的要求", []⟩
theorem rule_abfd3a490c9c_33 (e : Evidence) :
    review check_abfd3a490c9c_33 e = .unmet ↔ gap check_abfd3a490c9c_33 e :=
  gap_iff check_abfd3a490c9c_33 e
example : tests check_abfd3a490c9c_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第三条（节选）　湿地保护应当坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则，
并列原则核对
-/
def check_a1e3bca57542_3 : Rule := ⟨.principles, "湿地保护", "坚持", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用"]⟩
theorem rule_a1e3bca57542_3 (e : Evidence) :
    review check_a1e3bca57542_3 e = .unmet ↔ gap check_a1e3bca57542_3 e :=
  gap_iff check_a1e3bca57542_3 e
example : tests check_a1e3bca57542_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第四十四条（节选）　改动方案应当符合燃气发展规划，
规划方案核对
-/
def check_b321c6bf1871_44 : Rule := ⟨.planning, "改动方案", "符合", "燃气发展规划", []⟩
theorem rule_b321c6bf1871_44 (e : Evidence) :
    review check_b321c6bf1871_44 e = .unmet ↔ gap check_b321c6bf1871_44 e :=
  gap_iff check_b321c6bf1871_44 e
example : tests check_b321c6bf1871_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第十四条（节选）　任何单位排放废水、废渣、废气，应当符合国家规定的排放标准。
标准规范核对
-/
def check_b40629d06a8d_14 : Rule := ⟨.technical, "任何单位排放废水、废渣、废气，", "符合", "国家规定的排放标准", []⟩
theorem rule_b40629d06a8d_14 (e : Evidence) :
    review check_b40629d06a8d_14 e = .unmet ↔ gap check_b40629d06a8d_14 e :=
  gap_iff check_b40629d06a8d_14 e
example : tests check_b40629d06a8d_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第二十五条（节选）　杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物的药品、器械应当符合国家规定标准。
标准规范核对
-/
def check_b40629d06a8d_25 : Rule := ⟨.technical, "杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物的药品、器械", "符合", "国家规定标准", []⟩
theorem rule_b40629d06a8d_25 (e : Evidence) :
    review check_b40629d06a8d_25 e = .unmet ↔ gap check_b40629d06a8d_25 e :=
  gap_iff check_b40629d06a8d_25 e
example : tests check_b40629d06a8d_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第二十六条（节选）　血站向医疗机构提供的血液，应当符合国家规定的标准和要求。
规定要求核对
-/
def check_f605177db084_26 : Rule := ⟨.provisions, "血站向医疗机构提供的血液，", "符合", "国家规定的标准和要求", []⟩
theorem rule_f605177db084_26 (e : Evidence) :
    review check_f605177db084_26 e = .unmet ↔ gap check_f605177db084_26 e :=
  gap_iff check_f605177db084_26 e
example : tests check_f605177db084_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第八条（节选）　电信设施建设应当遵循统筹规划、先进高端、市场运作、资源共享、安全可靠的原则，
并列原则核对
-/
def check_a9ba5b68939c_8 : Rule := ⟨.principles, "电信设施建设", "遵循", "统筹规划", ["先进高端", "市场运作", "资源共享", "安全可靠"]⟩
theorem rule_a9ba5b68939c_8 (e : Evidence) :
    review check_a9ba5b68939c_8 e = .unmet ↔ gap check_a9ba5b68939c_8 e :=
  gap_iff check_a9ba5b68939c_8 e
example : tests check_a9ba5b68939c_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第十一条（节选）　电信设施建设应当符合电信设施建设专项规划，
规划方案核对
-/
def check_a9ba5b68939c_11 : Rule := ⟨.planning, "电信设施建设", "符合", "电信设施建设专项规划", []⟩
theorem rule_a9ba5b68939c_11 (e : Evidence) :
    review check_a9ba5b68939c_11 e = .unmet ↔ gap check_a9ba5b68939c_11 e :=
  gap_iff check_a9ba5b68939c_11 e
example : tests check_a9ba5b68939c_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第十七条（节选）　电信设施建设应当符合国家电磁辐射安全标准。
标准规范核对
-/
def check_a9ba5b68939c_17 : Rule := ⟨.technical, "电信设施建设", "符合", "国家电磁辐射安全标准", []⟩
theorem rule_a9ba5b68939c_17 (e : Evidence) :
    review check_a9ba5b68939c_17 e = .unmet ↔ gap check_a9ba5b68939c_17 e :=
  gap_iff check_a9ba5b68939c_17 e
example : tests check_a9ba5b68939c_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第十三条（节选）　编制全省电力发展规划、电力专项规划应当符合国土空间规划，
规划方案核对
-/
def check_7cba8fe9d43a_13 : Rule := ⟨.planning, "编制全省电力发展规划、电力专项规划", "符合", "国土空间规划", []⟩
theorem rule_7cba8fe9d43a_13 (e : Evidence) :
    review check_7cba8fe9d43a_13 e = .unmet ↔ gap check_7cba8fe9d43a_13 e :=
  gap_iff check_7cba8fe9d43a_13 e
example : tests check_7cba8fe9d43a_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第二十七条（节选）　电力企业应当遵守国家有关法律、法规、行业技术标准以及电网调度管理规程、电气设备运行规程，
标准规范核对
-/
def check_7cba8fe9d43a_27 : Rule := ⟨.technical, "电力企业", "遵守", "国家有关法律、法规、行业技术标准以及电网调度管理规程、电气设备运行规程", []⟩
theorem rule_7cba8fe9d43a_27 (e : Evidence) :
    review check_7cba8fe9d43a_27 e = .unmet ↔ gap check_7cba8fe9d43a_27 e :=
  gap_iff check_7cba8fe9d43a_27 e
example : tests check_7cba8fe9d43a_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第三条（节选）　电动自行车管理应当遵循科学规划、依法规范，
规定要求核对
-/
def check_5929cc01053f_3 : Rule := ⟨.provisions, "电动自行车管理", "遵循", "科学规划、依法规范", []⟩
theorem rule_5929cc01053f_3 (e : Evidence) :
    review check_5929cc01053f_3 e = .unmet ↔ gap check_5929cc01053f_3 e :=
  gap_iff check_5929cc01053f_3 e
example : tests check_5929cc01053f_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第八条（节选）　生产、进口用于国内销售的电动自行车的最高时速、整车质量、外形尺寸等应当符合强制性国家标准。
标准规范核对
-/
def check_5929cc01053f_8 : Rule := ⟨.technical, "生产、进口用于国内销售的电动自行车的最高时速、整车质量、外形尺寸等", "符合", "强制性国家标准", []⟩
theorem rule_5929cc01053f_8 (e : Evidence) :
    review check_5929cc01053f_8 e = .unmet ↔ gap check_5929cc01053f_8 e :=
  gap_iff check_5929cc01053f_8 e
example : tests check_5929cc01053f_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第十九条（节选）　畜禽定点屠宰厂（点）应当执行国家待宰静养有关标准，
标准规范核对
-/
def check_66b50374a6d6_19 : Rule := ⟨.technical, "畜禽定点屠宰厂（点）", "执行", "国家待宰静养有关标准", []⟩
theorem rule_66b50374a6d6_19 (e : Evidence) :
    review check_66b50374a6d6_19 e = .unmet ↔ gap check_66b50374a6d6_19 e :=
  gap_iff check_66b50374a6d6_19 e
example : tests check_66b50374a6d6_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第三十四条（节选）　废水、废气、废物和噪声的排放，应当符合国家生态环境保护有关规定。
规定要求核对
-/
def check_66b50374a6d6_34 : Rule := ⟨.provisions, "废水、废气、废物和噪声的排放，", "符合", "国家生态环境保护有关规定", []⟩
theorem rule_66b50374a6d6_34 (e : Evidence) :
    review check_66b50374a6d6_34 e = .unmet ↔ gap check_66b50374a6d6_34 e :=
  gap_iff check_66b50374a6d6_34 e
example : tests check_66b50374a6d6_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第三条（节选）　知识产权保护和促进工作应当遵循激励创造、有效运用、依法保护、科学管理、优化服务的原则。
并列原则核对
-/
def check_e6bc2931737d_3 : Rule := ⟨.principles, "知识产权保护和促进工作", "遵循", "激励创造", ["有效运用", "依法保护", "科学管理", "优化服务"]⟩
theorem rule_e6bc2931737d_3 (e : Evidence) :
    review check_e6bc2931737d_3 e = .unmet ↔ gap check_e6bc2931737d_3 e :=
  gap_iff check_e6bc2931737d_3 e
example : tests check_e6bc2931737d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省社区矫正若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45eb733d72d1
原文节选
第十六条（节选）　社区矫正对象在社区矫正期间应当遵守法律法规和相关规定，
规定要求核对
-/
def check_6a4ee9848080_16 : Rule := ⟨.provisions, "社区矫正对象在社区矫正期间", "遵守", "法律法规和相关规定", []⟩
theorem rule_6a4ee9848080_16 (e : Evidence) :
    review check_6a4ee9848080_16 e = .unmet ↔ gap check_6a4ee9848080_16 e :=
  gap_iff check_6a4ee9848080_16 e
example : tests check_6a4ee9848080_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省网络虚假信息治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd70198838fb9c124d1
原文节选
第三条（节选）　网络虚假信息治理应当遵循属地管理、多方协同、综合施策、标本兼治的原则。
并列原则核对
-/
def check_995bdd4c388d_3 : Rule := ⟨.principles, "网络虚假信息治理", "遵循", "属地管理", ["多方协同", "综合施策", "标本兼治"]⟩
theorem rule_995bdd4c388d_3 (e : Evidence) :
    review check_995bdd4c388d_3 e = .unmet ↔ gap check_995bdd4c388d_3 e :=
  gap_iff check_995bdd4c388d_3 e
example : tests check_995bdd4c388d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第三十八条（节选）　原料水的利用率应当符合国家有关标准，
标准规范核对
-/
def check_353a25516855_38 : Rule := ⟨.technical, "原料水的利用率", "符合", "国家有关标准", []⟩
theorem rule_353a25516855_38 (e : Evidence) :
    review check_353a25516855_38 e = .unmet ↔ gap check_353a25516855_38 e :=
  gap_iff check_353a25516855_38 e
example : tests check_353a25516855_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第三条（节选）　行政执法监督应当坚持实事求是、合法公正、程序正当、违法必究的原则，
并列原则核对
-/
def check_a9b7f9daf9b9_3 : Rule := ⟨.principles, "行政执法监督", "坚持", "实事求是", ["合法公正", "程序正当", "违法必究"]⟩
theorem rule_a9b7f9daf9b9_3 (e : Evidence) :
    review check_a9b7f9daf9b9_3 e = .unmet ↔ gap check_a9b7f9daf9b9_3 e :=
  gap_iff check_a9b7f9daf9b9_3 e
example : tests check_a9b7f9daf9b9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第四条（节选）　行政许可的设定、实施和监督，应当遵循依法、公开、公平、公正、便民、高效和权责一致的原则。
并列原则核对
-/
def check_2575c7f92102_4 : Rule := ⟨.principles, "行政许可的设定、实施和监督，", "遵循", "依法", ["公开", "公平", "公正", "便民", "高效和权责一致"]⟩
theorem rule_2575c7f92102_4 (e : Evidence) :
    review check_2575c7f92102_4 e = .unmet ↔ gap check_2575c7f92102_4 e :=
  gap_iff check_2575c7f92102_4 e
example : tests check_2575c7f92102_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第三条（节选）　道路运输业发展应当遵循统筹规划、科学发展、节能环保、安全便捷的原则，
并列原则核对
-/
def check_58bf283e4050_3 : Rule := ⟨.principles, "道路运输业发展", "遵循", "统筹规划", ["科学发展", "节能环保", "安全便捷"]⟩
theorem rule_58bf283e4050_3 (e : Evidence) :
    review check_58bf283e4050_3 e = .unmet ↔ gap check_58bf283e4050_3 e :=
  gap_iff check_58bf283e4050_3 e
example : tests check_58bf283e4050_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第六条（节选）　外商投资道路运输经营、道路运输相关业务应当符合我国法律、行政法规和相关规定。
规定要求核对
-/
def check_58bf283e4050_6 : Rule := ⟨.provisions, "外商投资道路运输经营、道路运输相关业务", "符合", "我国法律、行政法规和相关规定", []⟩
theorem rule_58bf283e4050_6 (e : Evidence) :
    review check_58bf283e4050_6 e = .unmet ↔ gap check_58bf283e4050_6 e :=
  gap_iff check_58bf283e4050_6 e
example : tests check_58bf283e4050_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第三十条（节选）　快递运单应当符合国家标准。
标准规范核对
-/
def check_65ee4754b1f2_30 : Rule := ⟨.technical, "快递运单", "符合", "国家标准", []⟩
theorem rule_65ee4754b1f2_30 (e : Evidence) :
    review check_65ee4754b1f2_30 e = .unmet ↔ gap check_65ee4754b1f2_30 e :=
  gap_iff check_65ee4754b1f2_30 e
example : tests check_65ee4754b1f2_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第三十七条（节选）　邮政企业、快递企业及其从业人员应当遵守国家和省的有关规定，
规定要求核对
-/
def check_65ee4754b1f2_37 : Rule := ⟨.provisions, "邮政企业、快递企业及其从业人员", "遵守", "国家和省的有关规定", []⟩
theorem rule_65ee4754b1f2_37 (e : Evidence) :
    review check_65ee4754b1f2_37 e = .unmet ↔ gap check_65ee4754b1f2_37 e :=
  gap_iff check_65ee4754b1f2_37 e
example : tests check_65ee4754b1f2_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第三十七条（节选）　在参观游览区内设置服务项目，应当符合长城保护总体规划的要求。
规划方案核对
-/
def check_ef59704e481b_37 : Rule := ⟨.planning, "在参观游览区内设置服务项目，", "符合", "长城保护总体规划的要求", []⟩
theorem rule_ef59704e481b_37 (e : Evidence) :
    review check_ef59704e481b_37 e = .unmet ↔ gap check_ef59704e481b_37 e :=
  gap_iff check_ef59704e481b_37 e
example : tests check_ef59704e481b_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第十一条（节选）　风景名胜区规划应当符合国土空间规划，
规划方案核对
-/
def check_f177ee929501_11 : Rule := ⟨.planning, "风景名胜区规划", "符合", "国土空间规划", []⟩
theorem rule_f177ee929501_11 (e : Evidence) :
    review check_f177ee929501_11 e = .unmet ↔ gap check_f177ee929501_11 e :=
  gap_iff check_f177ee929501_11 e
example : tests check_f177ee929501_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第十四条（节选）　风景名胜区内风景名胜区详细规划编制范围外的镇规划、乡规划和村庄规划，应当符合风景名胜区总体规划。
规划方案核对
-/
def check_f177ee929501_14 : Rule := ⟨.planning, "风景名胜区内风景名胜区详细规划编制范围外的镇规划、乡规划和村庄规划，", "符合", "风景名胜区总体规划", []⟩
theorem rule_f177ee929501_14 (e : Evidence) :
    review check_f177ee929501_14 e = .unmet ↔ gap check_f177ee929501_14 e :=
  gap_iff check_f177ee929501_14 e
example : tests check_f177ee929501_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第十五条（节选）　风景名胜区以及外围保护地带内的单位和个人，应当遵守经批准的风景名胜区规划，
规划方案核对
-/
def check_f177ee929501_15 : Rule := ⟨.planning, "风景名胜区以及外围保护地带内的单位和个人，", "遵守", "经批准的风景名胜区规划", []⟩
theorem rule_f177ee929501_15 (e : Evidence) :
    review check_f177ee929501_15 e = .unmet ↔ gap check_f177ee929501_15 e :=
  gap_iff check_f177ee929501_15 e
example : tests check_f177ee929501_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第三十三条（节选）　风景名胜区门票收入的管理和使用应当遵守国家有关规定。
规定要求核对
-/
def check_f177ee929501_33 : Rule := ⟨.provisions, "风景名胜区门票收入的管理和使用", "遵守", "国家有关规定", []⟩
theorem rule_f177ee929501_33 (e : Evidence) :
    review check_f177ee929501_33 e = .unmet ↔ gap check_f177ee929501_33 e :=
  gap_iff check_f177ee929501_33 e
example : tests check_f177ee929501_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第二十四条（节选）　小作坊生产加工预包装食品，应当符合食品安全法律、法规和食品安全国家标准对预包装食品标签的要求。
规定要求核对
-/
def check_aa22771d1c87_24 : Rule := ⟨.provisions, "小作坊生产加工预包装食品，", "符合", "食品安全法律、法规和食品安全国家标准对预包装食品标签的要求", []⟩
theorem rule_aa22771d1c87_24 (e : Evidence) :
    review check_aa22771d1c87_24 e = .unmet ↔ gap check_aa22771d1c87_24 e :=
  gap_iff check_aa22771d1c87_24 e
example : tests check_aa22771d1c87_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第八条（节选）　用于加工碘盐的食盐和碘酸钾必须符合国家卫生标准，
标准规范核对
-/
def check_47ccbc2a936c_8 : Rule := ⟨.technical, "用于加工碘盐的食盐和碘酸钾", "符合", "国家卫生标准", []⟩
theorem rule_47ccbc2a936c_8 (e : Evidence) :
    review check_47ccbc2a936c_8 e = .unmet ↔ gap check_47ccbc2a936c_8 e :=
  gap_iff check_47ccbc2a936c_8 e
example : tests check_47ccbc2a936c_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第二十四条（节选）　在轨道快线车站、车厢、隧道、站前广场等范围内设置广告、商业设施的，应当符合相关法律、法规的规定，
规定要求核对
-/
def check_0c61d0d66c1f_24 : Rule := ⟨.provisions, "在轨道快线车站、车厢、隧道、站前广场等范围内设置广告、商业设施的，", "符合", "相关法律、法规的规定", []⟩
theorem rule_0c61d0d66c1f_24 (e : Evidence) :
    review check_0c61d0d66c1f_24 e = .unmet ↔ gap check_0c61d0d66c1f_24 e :=
  gap_iff check_0c61d0d66c1f_24 e
example : tests check_0c61d0d66c1f_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
