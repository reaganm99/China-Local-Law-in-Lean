import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第十二条（节选）　进入保护区的外国人，应当遵守有关保护区的法律、法规和规定，
规定要求核对
-/
def check_812a4f9f750c_12 : Rule := ⟨.provisions, "进入保护区的外国人，", "遵守", "有关保护区的法律、法规和规定", []⟩
theorem rule_812a4f9f750c_12 (e : Evidence) :
    review check_812a4f9f750c_12 e = .unmet ↔ gap check_812a4f9f750c_12 e :=
  gap_iff check_812a4f9f750c_12 e
example : tests check_812a4f9f750c_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第十四条（节选）　进入保护区的外国人，应当遵守有关保护区的法律、法规和规定，
规定要求核对
-/
def check_a52e78b2d8da_14 : Rule := ⟨.provisions, "进入保护区的外国人，", "遵守", "有关保护区的法律、法规和规定", []⟩
theorem rule_a52e78b2d8da_14 (e : Evidence) :
    review check_a52e78b2d8da_14 e = .unmet ↔ gap check_a52e78b2d8da_14 e :=
  gap_iff check_a52e78b2d8da_14 e
example : tests check_a52e78b2d8da_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第十九条（节选）　确需兴建的旅游景点服务设施，必须符合保护区总体规划，
规划方案核对
-/
def check_a52e78b2d8da_19 : Rule := ⟨.planning, "确需兴建的旅游景点服务设施，", "符合", "保护区总体规划", []⟩
theorem rule_a52e78b2d8da_19 (e : Evidence) :
    review check_a52e78b2d8da_19 e = .unmet ↔ gap check_a52e78b2d8da_19 e :=
  gap_iff check_a52e78b2d8da_19 e
example : tests check_a52e78b2d8da_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第三条（节选）　乡镇和街道综合行政执法工作坚持中国共产党的领导，应当遵循职权法定、权责统一、文明规范、公正公开的原则。
并列原则核对
-/
def check_d04c90d55be5_3 : Rule := ⟨.principles, "乡镇和街道综合行政执法工作坚持中国共产党的领导，", "遵循", "职权法定", ["权责统一", "文明规范", "公正公开"]⟩
theorem rule_d04c90d55be5_3 (e : Evidence) :
    review check_d04c90d55be5_3 e = .unmet ↔ gap check_d04c90d55be5_3 e :=
  gap_iff check_d04c90d55be5_3 e
example : tests check_d04c90d55be5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第三条（节选）　通过人力资源市场求职、招聘和开展人力资源服务，应当遵循合法、公平、诚实信用的原则。
并列原则核对
-/
def check_e3d8dc5376ba_3 : Rule := ⟨.principles, "通过人力资源市场求职、招聘和开展人力资源服务，", "遵循", "合法", ["公平", "诚实信用"]⟩
theorem rule_e3d8dc5376ba_3 (e : Evidence) :
    review check_e3d8dc5376ba_3 e = .unmet ↔ gap check_e3d8dc5376ba_3 e :=
  gap_iff check_e3d8dc5376ba_3 e
example : tests check_e3d8dc5376ba_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第三十一条（节选）　人力资源流动应当遵守法律、法规对服务期、从业限制、保密等方面的规定。
规定要求核对
-/
def check_e3d8dc5376ba_31 : Rule := ⟨.provisions, "人力资源流动", "遵守", "法律、法规对服务期、从业限制、保密等方面的规定", []⟩
theorem rule_e3d8dc5376ba_31 (e : Evidence) :
    review check_e3d8dc5376ba_31 e = .unmet ↔ gap check_e3d8dc5376ba_31 e :=
  gap_iff check_e3d8dc5376ba_31 e
example : tests check_e3d8dc5376ba_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第十三条（节选）　人参种植应当遵守相关法律法规以及人参标准化种植规程。
标准规范核对
-/
def check_2e4d9cf7473b_13 : Rule := ⟨.technical, "人参种植", "遵守", "相关法律法规以及人参标准化种植规程", []⟩
theorem rule_2e4d9cf7473b_13 (e : Evidence) :
    review check_2e4d9cf7473b_13 e = .unmet ↔ gap check_2e4d9cf7473b_13 e :=
  gap_iff check_2e4d9cf7473b_13 e
example : tests check_2e4d9cf7473b_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第二十条（节选）　加工和经营人参及其产品，应当符合相关质量安全标准。
标准规范核对
-/
def check_2e4d9cf7473b_20 : Rule := ⟨.technical, "加工和经营人参及其产品，", "符合", "相关质量安全标准", []⟩
theorem rule_2e4d9cf7473b_20 (e : Evidence) :
    review check_2e4d9cf7473b_20 e = .unmet ↔ gap check_2e4d9cf7473b_20 e :=
  gap_iff check_2e4d9cf7473b_20 e
example : tests check_2e4d9cf7473b_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第九条（节选）　科技成果转化各方主体应当遵守法律法规规定，
规定要求核对
-/
def check_4624ad00a18e_9 : Rule := ⟨.provisions, "科技成果转化各方主体", "遵守", "法律法规规定", []⟩
theorem rule_4624ad00a18e_9 (e : Evidence) :
    review check_4624ad00a18e_9 e = .unmet ↔ gap check_4624ad00a18e_9 e :=
  gap_iff check_4624ad00a18e_9 e
example : tests check_4624ad00a18e_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第十七条（节选）　公民参加全民健身活动，应当遵守健身场所的规章制度，
规定要求核对
-/
def check_1924b68527be_17 : Rule := ⟨.provisions, "公民参加全民健身活动，", "遵守", "健身场所的规章制度", []⟩
theorem rule_1924b68527be_17 (e : Evidence) :
    review check_1924b68527be_17 e = .unmet ↔ gap check_1924b68527be_17 e :=
  gap_iff check_1924b68527be_17 e
example : tests check_1924b68527be_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第十一条（节选）　实施公路规划应当遵循先重点、后一般的原则，
并列原则核对
-/
def check_7a7bb120f123_11 : Rule := ⟨.principles, "实施公路规划", "遵循", "先重点", ["后一般"]⟩
theorem rule_7a7bb120f123_11 (e : Evidence) :
    review check_7a7bb120f123_11 e = .unmet ↔ gap check_7a7bb120f123_11 e :=
  gap_iff check_7a7bb120f123_11 e
example : tests check_7a7bb120f123_11 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第十条（节选）　销售的农业机械零配件应当符合产品标准，
标准规范核对
-/
def check_5659c0141131_10 : Rule := ⟨.technical, "销售的农业机械零配件", "符合", "产品标准", []⟩
theorem rule_5659c0141131_10 (e : Evidence) :
    review check_5659c0141131_10 e = .unmet ↔ gap check_5659c0141131_10 e :=
  gap_iff check_5659c0141131_10 e
example : tests check_5659c0141131_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第四十条（节选）　种子广告的内容应当符合有关法律、法规的规定，
规定要求核对
-/
def check_77ac511e913e_40 : Rule := ⟨.provisions, "种子广告的内容", "符合", "有关法律、法规的规定", []⟩
theorem rule_77ac511e913e_40 (e : Evidence) :
    review check_77ac511e913e_40 e = .unmet ↔ gap check_77ac511e913e_40 e :=
  gap_iff check_77ac511e913e_40 e
example : tests check_77ac511e913e_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第九条（节选）　农村供水规划应当符合国土空间总体规划，
规划方案核对
-/
def check_14a4fb4679e8_9 : Rule := ⟨.planning, "农村供水规划", "符合", "国土空间总体规划", []⟩
theorem rule_14a4fb4679e8_9 (e : Evidence) :
    review check_14a4fb4679e8_9 e = .unmet ↔ gap check_14a4fb4679e8_9 e :=
  gap_iff check_14a4fb4679e8_9 e
example : tests check_14a4fb4679e8_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第三条（节选）　农村扶贫开发应当遵循实事求是、因地制宜、协调发展的原则，
并列原则核对
-/
def check_60469e0e59da_3 : Rule := ⟨.principles, "农村扶贫开发", "遵循", "实事求是", ["因地制宜", "协调发展"]⟩
theorem rule_60469e0e59da_3 (e : Evidence) :
    review check_60469e0e59da_3 e = .unmet ↔ gap check_60469e0e59da_3 e :=
  gap_iff check_60469e0e59da_3 e
example : tests check_60469e0e59da_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第四条（节选）　订立劳动合同，应当遵循合法、公平、平等自愿、协商一致、诚实信用的原则。
并列原则核对
-/
def check_3d8c3a79e706_4 : Rule := ⟨.principles, "订立劳动合同，", "遵循", "合法", ["公平", "平等自愿", "协商一致", "诚实信用"]⟩
theorem rule_3d8c3a79e706_4 (e : Evidence) :
    review check_3d8c3a79e706_4 e = .unmet ↔ gap check_3d8c3a79e706_4 e :=
  gap_iff check_3d8c3a79e706_4 e
example : tests check_3d8c3a79e706_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第十七条（节选）　新建、改建、扩建博物馆应当符合博物馆建筑设计规范等国家标准，
标准规范核对
-/
def check_c585ace03d55_17 : Rule := ⟨.technical, "新建、改建、扩建博物馆", "符合", "博物馆建筑设计规范等国家标准", []⟩
theorem rule_c585ace03d55_17 (e : Evidence) :
    review check_c585ace03d55_17 e = .unmet ↔ gap check_c585ace03d55_17 e :=
  gap_iff check_c585ace03d55_17 e
example : tests check_c585ace03d55_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第三条（节选）　历史文化名城、名镇、名村保护应当坚持科学规划、严格保护、合理利用、传承发展的原则，
并列原则核对
-/
def check_cb72b751a051_3 : Rule := ⟨.principles, "历史文化名城、名镇、名村保护", "坚持", "科学规划", ["严格保护", "合理利用", "传承发展"]⟩
theorem rule_cb72b751a051_3 (e : Evidence) :
    review check_cb72b751a051_3 e = .unmet ↔ gap check_cb72b751a051_3 e :=
  gap_iff check_cb72b751a051_3 e
example : tests check_cb72b751a051_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第二十五条（节选）　历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑保护范围内的土地利用和建设活动，应当符合保护规划、保护方案的要求。
规定要求核对
-/
def check_cb72b751a051_25 : Rule := ⟨.provisions, "历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑保护范围内的土地利用和建设活动，", "符合", "保护规划、保护方案的要求", []⟩
theorem rule_cb72b751a051_25 (e : Evidence) :
    review check_cb72b751a051_25 e = .unmet ↔ gap check_cb72b751a051_25 e :=
  gap_iff check_cb72b751a051_25 e
example : tests check_cb72b751a051_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第二十九条（节选）　在历史文化名镇、名村以及历史文化街区、历史地段建设控制地带内新建建筑物、构筑物，应当符合保护规划确定的建设控制要求。
规定要求核对
-/
def check_cb72b751a051_29 : Rule := ⟨.provisions, "在历史文化名镇、名村以及历史文化街区、历史地段建设控制地带内新建建筑物、构筑物，", "符合", "保护规划确定的建设控制要求", []⟩
theorem rule_cb72b751a051_29 (e : Evidence) :
    review check_cb72b751a051_29 e = .unmet ↔ gap check_cb72b751a051_29 e :=
  gap_iff check_cb72b751a051_29 e
example : tests check_cb72b751a051_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第八条（节选）　国家通用语言文字的使用应当符合国家颁布的规范和标准。
标准规范核对
-/
def check_df63dd0f45c9_8 : Rule := ⟨.technical, "国家通用语言文字的使用", "符合", "国家颁布的规范和标准", []⟩
theorem rule_df63dd0f45c9_8 (e : Evidence) :
    review check_df63dd0f45c9_8 e = .unmet ↔ gap check_df63dd0f45c9_8 e :=
  gap_iff check_df63dd0f45c9_8 e
example : tests check_df63dd0f45c9_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第十一条（节选）　以汉语文出版的报纸、期刊、图书、电子出版物、音像制品等出版物应当符合国家通用语言文字的规范和标准。
标准规范核对
-/
def check_df63dd0f45c9_11 : Rule := ⟨.technical, "以汉语文出版的报纸、期刊、图书、电子出版物、音像制品等出版物", "符合", "国家通用语言文字的规范和标准", []⟩
theorem rule_df63dd0f45c9_11 (e : Evidence) :
    review check_df63dd0f45c9_11 e = .unmet ↔ gap check_df63dd0f45c9_11 e :=
  gap_iff check_df63dd0f45c9_11 e
example : tests check_df63dd0f45c9_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第十七条（节选）　汉语标点符号和汉语拼音的使用应当符合国家颁布的规范和标准。
标准规范核对
-/
def check_df63dd0f45c9_17 : Rule := ⟨.technical, "汉语标点符号和汉语拼音的使用", "符合", "国家颁布的规范和标准", []⟩
theorem rule_df63dd0f45c9_17 (e : Evidence) :
    review check_df63dd0f45c9_17 e = .unmet ↔ gap check_df63dd0f45c9_17 e :=
  gap_iff check_df63dd0f45c9_17 e
example : tests check_df63dd0f45c9_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第四十五条（节选）　开发利用地下空间，应当符合国土空间规划要求。
规划方案核对
-/
def check_818527fe48c0_45 : Rule := ⟨.planning, "开发利用地下空间，", "符合", "国土空间规划要求", []⟩
theorem rule_818527fe48c0_45 (e : Evidence) :
    review check_818527fe48c0_45 e = .unmet ↔ gap check_818527fe48c0_45 e :=
  gap_iff check_818527fe48c0_45 e
example : tests check_818527fe48c0_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第五十一条（节选）　使用集体经营性建设用地应当符合规划条件、产业准入和生态环境保护等要求。
规定要求核对
-/
def check_818527fe48c0_51 : Rule := ⟨.provisions, "使用集体经营性建设用地", "符合", "规划条件、产业准入和生态环境保护等要求", []⟩
theorem rule_818527fe48c0_51 (e : Evidence) :
    review check_818527fe48c0_51 e = .unmet ↔ gap check_818527fe48c0_51 e :=
  gap_iff check_818527fe48c0_51 e
example : tests check_818527fe48c0_51 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第六条（节选）　地方铁路规划必须符合国家铁路发展规划，
规划方案核对
-/
def check_3e23d8a78fae_6 : Rule := ⟨.planning, "地方铁路规划", "符合", "国家铁路发展规划", []⟩
theorem rule_3e23d8a78fae_6 (e : Evidence) :
    review check_3e23d8a78fae_6 e = .unmet ↔ gap check_3e23d8a78fae_6 e :=
  gap_iff check_3e23d8a78fae_6 e
example : tests check_3e23d8a78fae_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第十三条（节选）　地方铁路建设必须符合地方铁路规划。
规划方案核对
-/
def check_3e23d8a78fae_13 : Rule := ⟨.planning, "地方铁路建设", "符合", "地方铁路规划", []⟩
theorem rule_3e23d8a78fae_13 (e : Evidence) :
    review check_3e23d8a78fae_13 e = .unmet ↔ gap check_3e23d8a78fae_13 e :=
  gap_iff check_3e23d8a78fae_13 e
example : tests check_3e23d8a78fae_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第二十八条（节选）　地方铁路企业使用的旅客车票、行李票、包裹票和货物运单应当符合国家和省的有关规定。
规定要求核对
-/
def check_3e23d8a78fae_28 : Rule := ⟨.provisions, "地方铁路企业使用的旅客车票、行李票、包裹票和货物运单", "符合", "国家和省的有关规定", []⟩
theorem rule_3e23d8a78fae_28 (e : Evidence) :
    review check_3e23d8a78fae_28 e = .unmet ↔ gap check_3e23d8a78fae_28 e :=
  gap_iff check_3e23d8a78fae_28 e
example : tests check_3e23d8a78fae_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，
并列原则核对
-/
def check_65f2c8c814b3_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["合理布局", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_65f2c8c814b3_3 (e : Evidence) :
    review check_65f2c8c814b3_3 e = .unmet ↔ gap check_65f2c8c814b3_3 e :=
  gap_iff check_65f2c8c814b3_3 e
example : tests check_65f2c8c814b3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第十二条（节选）　编制城乡规划应当遵守有关法律、法规及相关标准、规范。
规定要求核对
-/
def check_65f2c8c814b3_12 : Rule := ⟨.provisions, "编制城乡规划", "遵守", "有关法律、法规及相关标准、规范", []⟩
theorem rule_65f2c8c814b3_12 (e : Evidence) :
    review check_65f2c8c814b3_12 e = .unmet ↔ gap check_65f2c8c814b3_12 e :=
  gap_iff check_65f2c8c814b3_12 e
example : tests check_65f2c8c814b3_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第二十四条（节选）　修建性详细规划应当符合控制性详细规划。
规划方案核对
-/
def check_65f2c8c814b3_24 : Rule := ⟨.planning, "修建性详细规划", "符合", "控制性详细规划", []⟩
theorem rule_65f2c8c814b3_24 (e : Evidence) :
    review check_65f2c8c814b3_24 e = .unmet ↔ gap check_65f2c8c814b3_24 e :=
  gap_iff check_65f2c8c814b3_24 e
example : tests check_65f2c8c814b3_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第二十八条（节选）　风景名胜区和自然保护区的规划、建设和管理，应当遵守有关法律、法规和国家、省的有关规定。
规定要求核对
-/
def check_65f2c8c814b3_28 : Rule := ⟨.provisions, "风景名胜区和自然保护区的规划、建设和管理，", "遵守", "有关法律、法规和国家、省的有关规定", []⟩
theorem rule_65f2c8c814b3_28 (e : Evidence) :
    review check_65f2c8c814b3_28 e = .unmet ↔ gap check_65f2c8c814b3_28 e :=
  gap_iff check_65f2c8c814b3_28 e
example : tests check_65f2c8c814b3_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第九条（节选）　新建、改建、扩建的城市供热工程，必须符合城市供热规划，
规划方案核对
-/
def check_1e8b5130c80e_9 : Rule := ⟨.planning, "新建、改建、扩建的城市供热工程，", "符合", "城市供热规划", []⟩
theorem rule_1e8b5130c80e_9 (e : Evidence) :
    review check_1e8b5130c80e_9 e = .unmet ↔ gap check_1e8b5130c80e_9 e :=
  gap_iff check_1e8b5130c80e_9 e
example : tests check_1e8b5130c80e_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第十四条（节选）　供用热合同的格式和内容，应当符合国家和省的有关规定。
规定要求核对
-/
def check_1e8b5130c80e_14 : Rule := ⟨.provisions, "供用热合同的格式和内容，", "符合", "国家和省的有关规定", []⟩
theorem rule_1e8b5130c80e_14 (e : Evidence) :
    review check_1e8b5130c80e_14 e = .unmet ↔ gap check_1e8b5130c80e_14 e :=
  gap_iff check_1e8b5130c80e_14 e
example : tests check_1e8b5130c80e_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第十八条（节选）　申请线路经营许可应当符合城市交通运输主管部门规定的线路运营方案要求，
规定要求核对
-/
def check_4f7b9d5e80c3_18 : Rule := ⟨.provisions, "申请线路经营许可", "符合", "城市交通运输主管部门规定的线路运营方案要求", []⟩
theorem rule_4f7b9d5e80c3_18 (e : Evidence) :
    review check_4f7b9d5e80c3_18 e = .unmet ↔ gap check_4f7b9d5e80c3_18 e :=
  gap_iff check_4f7b9d5e80c3_18 e
example : tests check_4f7b9d5e80c3_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第三条（节选）　城镇饮用水水源保护应当遵循统一规划、保护优先、综合防治、保障安全的原则。
并列原则核对
-/
def check_38d11e89674b_3 : Rule := ⟨.principles, "城镇饮用水水源保护", "遵循", "统一规划", ["保护优先", "综合防治", "保障安全"]⟩
theorem rule_38d11e89674b_3 (e : Evidence) :
    review check_38d11e89674b_3 e = .unmet ↔ gap check_38d11e89674b_3 e :=
  gap_iff check_38d11e89674b_3 e
example : tests check_38d11e89674b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第十六条（节选）　城镇饮用水水源地一级保护区、二级保护区和准保护区水质必须符合国家规定的标准。
标准规范核对
-/
def check_38d11e89674b_16 : Rule := ⟨.technical, "城镇饮用水水源地一级保护区、二级保护区和准保护区水质", "符合", "国家规定的标准", []⟩
theorem rule_38d11e89674b_16 (e : Evidence) :
    review check_38d11e89674b_16 e = .unmet ↔ gap check_38d11e89674b_16 e :=
  gap_iff check_38d11e89674b_16 e
example : tests check_38d11e89674b_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第二十三条（节选）　行政机关、公共企事业单位的公共数据平台及相关信息系统，应当符合全省数字化基础设施统筹规划和公共数据共享开放要求，
规定要求核对
-/
def check_d64efb7df639_23 : Rule := ⟨.provisions, "行政机关、公共企事业单位的公共数据平台及相关信息系统，", "符合", "全省数字化基础设施统筹规划和公共数据共享开放要求", []⟩
theorem rule_d64efb7df639_23 (e : Evidence) :
    review check_d64efb7df639_23 e = .unmet ↔ gap check_d64efb7df639_23 e :=
  gap_iff check_d64efb7df639_23 e
example : tests check_d64efb7df639_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第十五条（节选）　企业事业单位和其他生产经营者生产、进口、销售机动车船和非道路移动机械使用的燃料,应当符合有关燃料标准；
标准规范核对
-/
def check_0ca52f429a69_15 : Rule := ⟨.technical, "企业事业单位和其他生产经营者生产、进口、销售机动车船和非道路移动机械使用的燃料,", "符合", "有关燃料标准", []⟩
theorem rule_0ca52f429a69_15 (e : Evidence) :
    review check_0ca52f429a69_15 e = .unmet ↔ gap check_0ca52f429a69_15 e :=
  gap_iff check_0ca52f429a69_15 e
example : tests check_0ca52f429a69_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第二十条（节选）　宗教活动场所的建筑高度应当符合所在地人民政府及有关部门的规定，
规定要求核对
-/
def check_60fdad97aa85_20 : Rule := ⟨.provisions, "宗教活动场所的建筑高度", "符合", "所在地人民政府及有关部门的规定", []⟩
theorem rule_60fdad97aa85_20 (e : Evidence) :
    review check_60fdad97aa85_20 e = .unmet ↔ gap check_60fdad97aa85_20 e :=
  gap_iff check_60fdad97aa85_20 e
example : tests check_60fdad97aa85_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第三十三条（节选）　互联网宗教信息服务的内容应当符合有关法律、法规、规章和宗教事务管理的相关规定。
规定要求核对
-/
def check_60fdad97aa85_33 : Rule := ⟨.provisions, "互联网宗教信息服务的内容", "符合", "有关法律、法规、规章和宗教事务管理的相关规定", []⟩
theorem rule_60fdad97aa85_33 (e : Evidence) :
    review check_60fdad97aa85_33 e = .unmet ↔ gap check_60fdad97aa85_33 e :=
  gap_iff check_60fdad97aa85_33 e
example : tests check_60fdad97aa85_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第三条（节选）　开发、利用、节约、保护水资源和防治水害，应当遵循全面规划、统筹兼顾、标本兼治、综合利用、讲求效益的原则，
并列原则核对
-/
def check_417957edae3a_3 : Rule := ⟨.principles, "开发、利用、节约、保护水资源和防治水害，", "遵循", "全面规划", ["统筹兼顾", "标本兼治", "综合利用", "讲求效益"]⟩
theorem rule_417957edae3a_3 (e : Evidence) :
    review check_417957edae3a_3 e = .unmet ↔ gap check_417957edae3a_3 e :=
  gap_iff check_417957edae3a_3 e
example : tests check_417957edae3a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第十一条（节选）　开发水资源应当遵循先开发地表水资源、后开发地下水资源的原则。
并列原则核对
-/
def check_417957edae3a_11 : Rule := ⟨.principles, "开发水资源", "遵循", "先开发地表水资源", ["后开发地下水资源"]⟩
theorem rule_417957edae3a_11 (e : Evidence) :
    review check_417957edae3a_11 e = .unmet ↔ gap check_417957edae3a_11 e :=
  gap_iff check_417957edae3a_11 e
example : tests check_417957edae3a_11 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第六条（节选）　矿山建设工程的设计文件必须符合有关矿山安全的法律、法规、规程和行业技术规范，
标准规范核对
-/
def check_6661b50fcd3a_6 : Rule := ⟨.technical, "矿山建设工程的设计文件", "符合", "有关矿山安全的法律、法规、规程和行业技术规范", []⟩
theorem rule_6661b50fcd3a_6 (e : Evidence) :
    review check_6661b50fcd3a_6 e = .unmet ↔ gap check_6661b50fcd3a_6 e :=
  gap_iff check_6661b50fcd3a_6 e
example : tests check_6661b50fcd3a_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第十条（节选）　矿山开采必须符合国家和省有关劳动安全设施与劳动安全卫生条件的规定，
规定要求核对
-/
def check_6661b50fcd3a_10 : Rule := ⟨.provisions, "矿山开采", "符合", "国家和省有关劳动安全设施与劳动安全卫生条件的规定", []⟩
theorem rule_6661b50fcd3a_10 (e : Evidence) :
    review check_6661b50fcd3a_10 e = .unmet ↔ gap check_6661b50fcd3a_10 e :=
  gap_iff check_6661b50fcd3a_10 e
example : tests check_6661b50fcd3a_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第三条（节选）　道路交通安全工作，应当遵循依法管理、方便群众的原则，
并列原则核对
-/
def check_cf489207f45e_3 : Rule := ⟨.principles, "道路交通安全工作，", "遵循", "依法管理", ["方便群众"]⟩
theorem rule_cf489207f45e_3 (e : Evidence) :
    review check_cf489207f45e_3 e = .unmet ↔ gap check_cf489207f45e_3 e :=
  gap_iff check_cf489207f45e_3 e
example : tests check_cf489207f45e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第四条（节选）　公民举行集会、游行、示威，必须遵守宪法、法律、法规的有关规定，
规定要求核对
-/
def check_2a25dc7ad2b1_4 : Rule := ⟨.provisions, "公民举行集会、游行、示威，", "遵守", "宪法、法律、法规的有关规定", []⟩
theorem rule_2a25dc7ad2b1_4 (e : Evidence) :
    review check_2a25dc7ad2b1_4 e = .unmet ↔ gap check_2a25dc7ad2b1_4 e :=
  gap_iff check_2a25dc7ad2b1_4 e
example : tests check_2a25dc7ad2b1_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文节选
第十七条（节选）　架（铺）设广播电视传输线路应当符合国土空间规划和环境保护的要求。
规定要求核对
-/
def check_68763c07e918_17 : Rule := ⟨.provisions, "架（铺）设广播电视传输线路", "符合", "国土空间规划和环境保护的要求", []⟩
theorem rule_68763c07e918_17 (e : Evidence) :
    review check_68763c07e918_17 e = .unmet ↔ gap check_68763c07e918_17 e :=
  gap_iff check_68763c07e918_17 e
example : tests check_68763c07e918_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第三条（节选）　建筑市场活动应当遵循合法经营、公平竞争、诚实守信的原则。
并列原则核对
-/
def check_251b2e9bf458_3 : Rule := ⟨.principles, "建筑市场活动", "遵循", "合法经营", ["公平竞争", "诚实守信"]⟩
theorem rule_251b2e9bf458_3 (e : Evidence) :
    review check_251b2e9bf458_3 e = .unmet ↔ gap check_251b2e9bf458_3 e :=
  gap_iff check_251b2e9bf458_3 e
example : tests check_251b2e9bf458_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第四条（节选）　勘察设计活动应当遵守有关法律法规，
规定要求核对
-/
def check_35b941641280_4 : Rule := ⟨.provisions, "勘察设计活动", "遵守", "有关法律法规", []⟩
theorem rule_35b941641280_4 (e : Evidence) :
    review check_35b941641280_4 e = .unmet ↔ gap check_35b941641280_4 e :=
  gap_iff check_35b941641280_4 e
example : tests check_35b941641280_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第十四条（节选）　建设工程勘察设计发包方与承包方应当执行国家有关建设工程勘察费、设计费的规定。
规定要求核对
-/
def check_35b941641280_14 : Rule := ⟨.provisions, "建设工程勘察设计发包方与承包方", "执行", "国家有关建设工程勘察费、设计费的规定", []⟩
theorem rule_35b941641280_14 (e : Evidence) :
    review check_35b941641280_14 e = .unmet ↔ gap check_35b941641280_14 e :=
  gap_iff check_35b941641280_14 e
example : tests check_35b941641280_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第十五条（节选）　民用建筑勘察设计文件编制应当符合省人民政府住房和城乡建设主管部门规定的电、热、水、气、有线广播电视和通讯等基本使用功能要求。
规定要求核对
-/
def check_35b941641280_15 : Rule := ⟨.provisions, "民用建筑勘察设计文件编制", "符合", "省人民政府住房和城乡建设主管部门规定的电、热、水、气、有线广播电视和通讯等基本使用功能要求", []⟩
theorem rule_35b941641280_15 (e : Evidence) :
    review check_35b941641280_15 e = .unmet ↔ gap check_35b941641280_15 e :=
  gap_iff check_35b941641280_15 e
example : tests check_35b941641280_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第四条（节选）　志愿服务活动应当遵循自愿、无偿、利他的原则。
并列原则核对
-/
def check_00447b73b3b8_4 : Rule := ⟨.principles, "志愿服务活动", "遵循", "自愿", ["无偿", "利他"]⟩
theorem rule_00447b73b3b8_4 (e : Evidence) :
    review check_00447b73b3b8_4 e = .unmet ↔ gap check_00447b73b3b8_4 e :=
  gap_iff check_00447b73b3b8_4 e
example : tests check_00447b73b3b8_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第三条（节选）　开展慈善活动，应当遵循合法、自愿、诚信、非营利的原则，
并列原则核对
-/
def check_5fa4f7e55716_3 : Rule := ⟨.principles, "开展慈善活动，", "遵循", "合法", ["自愿", "诚信", "非营利"]⟩
theorem rule_5fa4f7e55716_3 (e : Evidence) :
    review check_5fa4f7e55716_3 e = .unmet ↔ gap check_5fa4f7e55716_3 e :=
  gap_iff check_5fa4f7e55716_3 e
example : tests check_5fa4f7e55716_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第三条（节选）　旅游业发展应当遵循政府主导、科学规划、市场运作、突出特色和可持续发展的原则，
并列原则核对
-/
def check_919056f00d1e_3 : Rule := ⟨.principles, "旅游业发展", "遵循", "政府主导", ["科学规划", "市场运作", "突出特色和可持续发展"]⟩
theorem rule_919056f00d1e_3 (e : Evidence) :
    review check_919056f00d1e_3 e = .unmet ↔ gap check_919056f00d1e_3 e :=
  gap_iff check_919056f00d1e_3 e
example : tests check_919056f00d1e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第六十五条（节选）　旅游者在参加边境旅游时，应当遵守接壤国法律法规，
规定要求核对
-/
def check_919056f00d1e_65 : Rule := ⟨.provisions, "旅游者在参加边境旅游时，", "遵守", "接壤国法律法规", []⟩
theorem rule_919056f00d1e_65 (e : Evidence) :
    review check_919056f00d1e_65 e = .unmet ↔ gap check_919056f00d1e_65 e :=
  gap_iff check_919056f00d1e_65 e
example : tests check_919056f00d1e_65 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第十七条（节选）　边境地区设置、使用无线电台（站），应当遵守国际无线电规则和国家间无线电双边协议规定。
规定要求核对
-/
def check_f7d5f7ad694b_17 : Rule := ⟨.provisions, "边境地区设置、使用无线电台（站），", "遵守", "国际无线电规则和国家间无线电双边协议规定", []⟩
theorem rule_f7d5f7ad694b_17 (e : Evidence) :
    review check_f7d5f7ad694b_17 e = .unmet ↔ gap check_f7d5f7ad694b_17 e :=
  gap_iff check_f7d5f7ad694b_17 e
example : tests check_f7d5f7ad694b_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第三十四条（节选）　工业、科学、医疗、信息技术设备、电气化运输系统、高压电力线以及其他电器装置产生的无线电波辐射，应当符合国家强制性标准和国家无线电管理规定，
规定要求核对
-/
def check_f7d5f7ad694b_34 : Rule := ⟨.provisions, "工业、科学、医疗、信息技术设备、电气化运输系统、高压电力线以及其他电器装置产生的无线电波辐射，", "符合", "国家强制性标准和国家无线电管理规定", []⟩
theorem rule_f7d5f7ad694b_34 (e : Evidence) :
    review check_f7d5f7ad694b_34 e = .unmet ↔ gap check_f7d5f7ad694b_34 e :=
  gap_iff check_f7d5f7ad694b_34 e
example : tests check_f7d5f7ad694b_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第三十五条（节选）　设置、使用公众移动通信干扰、屏蔽器材，应当符合国家有关规定。
规定要求核对
-/
def check_f7d5f7ad694b_35 : Rule := ⟨.provisions, "设置、使用公众移动通信干扰、屏蔽器材，", "符合", "国家有关规定", []⟩
theorem rule_f7d5f7ad694b_35 (e : Evidence) :
    review check_f7d5f7ad694b_35 e = .unmet ↔ gap check_f7d5f7ad694b_35 e :=
  gap_iff check_f7d5f7ad694b_35 e
example : tests check_f7d5f7ad694b_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第二条（节选）　未成年人应当遵守法律法规及社会公共道德规范，
规定要求核对
-/
def check_b606c4ec4455_2 : Rule := ⟨.provisions, "未成年人", "遵守", "法律法规及社会公共道德规范", []⟩
theorem rule_b606c4ec4455_2 (e : Evidence) :
    review check_b606c4ec4455_2 e = .unmet ↔ gap check_b606c4ec4455_2 e :=
  gap_iff check_b606c4ec4455_2 e
example : tests check_b606c4ec4455_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第三条（节选）　村民委员会的选举，应当坚持公平、公正、公开的原则。
并列原则核对
-/
def check_7844bf58a150_3 : Rule := ⟨.principles, "村民委员会的选举，", "坚持", "公平", ["公正", "公开"]⟩
theorem rule_7844bf58a150_3 (e : Evidence) :
    review check_7844bf58a150_3 e = .unmet ↔ gap check_7844bf58a150_3 e :=
  gap_iff check_7844bf58a150_3 e
example : tests check_7844bf58a150_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第四条（节选）　村镇规划建设，应当坚持合理布局、节约用地的原则，
并列原则核对
-/
def check_19385eb33238_4 : Rule := ⟨.principles, "村镇规划建设，", "坚持", "合理布局", ["节约用地"]⟩
theorem rule_19385eb33238_4 (e : Evidence) :
    review check_19385eb33238_4 e = .unmet ↔ gap check_19385eb33238_4 e :=
  gap_iff check_19385eb33238_4 e
example : tests check_19385eb33238_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第三十八条（节选）　植树造林必须遵守造林技术规程，
标准规范核对
-/
def check_686679d1da66_38 : Rule := ⟨.technical, "植树造林", "遵守", "造林技术规程", []⟩
theorem rule_686679d1da66_38 (e : Evidence) :
    review check_686679d1da66_38 e = .unmet ↔ gap check_686679d1da66_38 e :=
  gap_iff check_686679d1da66_38 e
example : tests check_686679d1da66_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第十三条（节选）　在乡级以上人民政府所在的城市（镇）开展产科服务的医疗保健机构，应当符合医疗保健机构设置规划要求，
规划方案核对
-/
def check_ef929c25537b_13 : Rule := ⟨.planning, "在乡级以上人民政府所在的城市（镇）开展产科服务的医疗保健机构，", "符合", "医疗保健机构设置规划要求", []⟩
theorem rule_ef929c25537b_13 (e : Evidence) :
    review check_ef929c25537b_13 e = .unmet ↔ gap check_ef929c25537b_13 e :=
  gap_iff check_ef929c25537b_13 e
example : tests check_ef929c25537b_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第九条（节选）　企业生产新研发的民用建筑节能产品与新型墙体材料应当符合国家和省规定的标准。
标准规范核对
-/
def check_c31abd5f85ef_9 : Rule := ⟨.technical, "企业生产新研发的民用建筑节能产品与新型墙体材料", "符合", "国家和省规定的标准", []⟩
theorem rule_c31abd5f85ef_9 (e : Evidence) :
    review check_c31abd5f85ef_9 e = .unmet ↔ gap check_c31abd5f85ef_9 e :=
  gap_iff check_c31abd5f85ef_9 e
example : tests check_c31abd5f85ef_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第十条（节选）　机场新建、改建、扩建工程项目，应当符合机场总体规划。
规划方案核对
-/
def check_91b31d7a41ce_10 : Rule := ⟨.planning, "机场新建、改建、扩建工程项目，", "符合", "机场总体规划", []⟩
theorem rule_91b31d7a41ce_10 (e : Evidence) :
    review check_91b31d7a41ce_10 e = .unmet ↔ gap check_91b31d7a41ce_10 e :=
  gap_iff check_91b31d7a41ce_10 e
example : tests check_91b31d7a41ce_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第十二条（节选）　在机场内设置广告的，应当符合机场广告设置规划，
规划方案核对
-/
def check_91b31d7a41ce_12 : Rule := ⟨.planning, "在机场内设置广告的，", "符合", "机场广告设置规划", []⟩
theorem rule_91b31d7a41ce_12 (e : Evidence) :
    review check_91b31d7a41ce_12 e = .unmet ↔ gap check_91b31d7a41ce_12 e :=
  gap_iff check_91b31d7a41ce_12 e
example : tests check_91b31d7a41ce_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第八条（节选）　任何组织和个人使用气象数据，应当遵守法律法规和国家有关规定，
规定要求核对
-/
def check_948b9a0cbd3d_8 : Rule := ⟨.provisions, "任何组织和个人使用气象数据，", "遵守", "法律法规和国家有关规定", []⟩
theorem rule_948b9a0cbd3d_8 (e : Evidence) :
    review check_948b9a0cbd3d_8 e = .unmet ↔ gap check_948b9a0cbd3d_8 e :=
  gap_iff check_948b9a0cbd3d_8 e
example : tests check_948b9a0cbd3d_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第十二条（节选）　气象台站进行气象探测和气象仪器设备安装、使用、检定、维修，必须执行国家、省有关气象技术规范、检定规程和行业标准，
标准规范核对
-/
def check_9f629c603d43_12 : Rule := ⟨.technical, "气象台站进行气象探测和气象仪器设备安装、使用、检定、维修，", "执行", "国家、省有关气象技术规范、检定规程和行业标准", []⟩
theorem rule_9f629c603d43_12 (e : Evidence) :
    review check_9f629c603d43_12 e = .unmet ↔ gap check_9f629c603d43_12 e :=
  gap_iff check_9f629c603d43_12 e
example : tests check_9f629c603d43_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第三十二条（节选）　技术标准未规定的，以及大气环境影响评价使用的气象资料，应当符合国家气象技术标准。
标准规范核对
-/
def check_9f629c603d43_32 : Rule := ⟨.technical, "技术标准未规定的，以及大气环境影响评价使用的气象资料，", "符合", "国家气象技术标准", []⟩
theorem rule_9f629c603d43_32 (e : Evidence) :
    review check_9f629c603d43_32 e = .unmet ↔ gap check_9f629c603d43_32 e :=
  gap_iff check_9f629c603d43_32 e
example : tests check_9f629c603d43_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第三十二条（节选）　各类建（构）筑物、场所和设施安装雷电防护装置应当符合国家有关防雷标准的规定。
规定要求核对
-/
def check_fa80754e2ce7_32 : Rule := ⟨.provisions, "各类建（构）筑物、场所和设施安装雷电防护装置", "符合", "国家有关防雷标准的规定", []⟩
theorem rule_fa80754e2ce7_32 (e : Evidence) :
    review check_fa80754e2ce7_32 e = .unmet ↔ gap check_fa80754e2ce7_32 e :=
  gap_iff check_fa80754e2ce7_32 e
example : tests check_fa80754e2ce7_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第八条（节选）　水网建设规划应当符合国土空间规划要求，
规划方案核对
-/
def check_c24229e3dc52_8 : Rule := ⟨.planning, "水网建设规划", "符合", "国土空间规划要求", []⟩
theorem rule_c24229e3dc52_8 (e : Evidence) :
    review check_c24229e3dc52_8 e = .unmet ↔ gap check_c24229e3dc52_8 e :=
  gap_iff check_c24229e3dc52_8 e
example : tests check_c24229e3dc52_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第四条（节选）　水能资源的开发利用，应当坚持统筹规划、合理开发、保护生态、统一管理的原则。
并列原则核对
-/
def check_a85a2dc4d327_4 : Rule := ⟨.principles, "水能资源的开发利用，", "坚持", "统筹规划", ["合理开发", "保护生态", "统一管理"]⟩
theorem rule_a85a2dc4d327_4 (e : Evidence) :
    review check_a85a2dc4d327_4 e = .unmet ↔ gap check_a85a2dc4d327_4 e :=
  gap_iff check_a85a2dc4d327_4 e
example : tests check_a85a2dc4d327_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第二十一条（节选）　水能资源开发利用建设项目应当符合法律、法规的规定和行业技术标准，
标准规范核对
-/
def check_a85a2dc4d327_21 : Rule := ⟨.technical, "水能资源开发利用建设项目", "符合", "法律、法规的规定和行业技术标准", []⟩
theorem rule_a85a2dc4d327_21 (e : Evidence) :
    review check_a85a2dc4d327_21 e = .unmet ↔ gap check_a85a2dc4d327_21 e :=
  gap_iff check_a85a2dc4d327_21 e
example : tests check_a85a2dc4d327_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第七条（节选）　从事运输的船舶应当符合国家和省有关技术规范的规定，
规定要求核对
-/
def check_b768892dad70_7 : Rule := ⟨.provisions, "从事运输的船舶", "符合", "国家和省有关技术规范的规定", []⟩
theorem rule_b768892dad70_7 (e : Evidence) :
    review check_b768892dad70_7 e = .unmet ↔ gap check_b768892dad70_7 e :=
  gap_iff check_b768892dad70_7 e
example : tests check_b768892dad70_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第十二条（节选）　港口总体规划区内港口岸线的使用，应当符合港口规划，
规划方案核对
-/
def check_b768892dad70_12 : Rule := ⟨.planning, "港口总体规划区内港口岸线的使用，", "符合", "港口规划", []⟩
theorem rule_b768892dad70_12 (e : Evidence) :
    review check_b768892dad70_12 e = .unmet ↔ gap check_b768892dad70_12 e :=
  gap_iff check_b768892dad70_12 e
example : tests check_b768892dad70_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第二十二条（节选）　交通运输主管部门进行航道整治，应当符合防洪安全要求，
规定要求核对
-/
def check_01dab53e3469_22 : Rule := ⟨.provisions, "交通运输主管部门进行航道整治，", "符合", "防洪安全要求", []⟩
theorem rule_01dab53e3469_22 (e : Evidence) :
    review check_01dab53e3469_22 e = .unmet ↔ gap check_01dab53e3469_22 e :=
  gap_iff check_01dab53e3469_22 e
example : tests check_01dab53e3469_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第三十三条（节选）　乡规划、村庄规划和村民住宅建设，应当符合消防安全要求。
规定要求核对
-/
def check_25a3e998ed82_33 : Rule := ⟨.provisions, "乡规划、村庄规划和村民住宅建设，", "符合", "消防安全要求", []⟩
theorem rule_25a3e998ed82_33 (e : Evidence) :
    review check_25a3e998ed82_33 e = .unmet ↔ gap check_25a3e998ed82_33 e :=
  gap_iff check_25a3e998ed82_33 e
example : tests check_25a3e998ed82_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第三十七条（节选）　专职消防队的建立，应当符合国家有关规定，
规定要求核对
-/
def check_25a3e998ed82_37 : Rule := ⟨.provisions, "专职消防队的建立，", "符合", "国家有关规定", []⟩
theorem rule_25a3e998ed82_37 (e : Evidence) :
    review check_25a3e998ed82_37 e = .unmet ↔ gap check_25a3e998ed82_37 e :=
  gap_iff check_25a3e998ed82_37 e
example : tests check_25a3e998ed82_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文节选
第十六条（节选）　生产清真肉类及其制品的企业和个人，应当执行清真食品进货进料及制作规程。
标准规范核对
-/
def check_218f4dce1bfa_16 : Rule := ⟨.technical, "生产清真肉类及其制品的企业和个人，", "执行", "清真食品进货进料及制作规程", []⟩
theorem rule_218f4dce1bfa_16 (e : Evidence) :
    review check_218f4dce1bfa_16 e = .unmet ↔ gap check_218f4dce1bfa_16 e :=
  gap_iff check_218f4dce1bfa_16 e
example : tests check_218f4dce1bfa_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第三条（节选）　湿地保护应当坚持保护优先、严格管理、系统治理、科学修复、合理利用、持续发展的原则，
并列原则核对
-/
def check_09d8848d4898_3 : Rule := ⟨.principles, "湿地保护", "坚持", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用", "持续发展"]⟩
theorem rule_09d8848d4898_3 (e : Evidence) :
    review check_09d8848d4898_3 e = .unmet ↔ gap check_09d8848d4898_3 e :=
  gap_iff check_09d8848d4898_3 e
example : tests check_09d8848d4898_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第十条（节选）　新建、扩建、改建燃气工程，应当符合国家和行业技术标准要求，
规定要求核对
-/
def check_9211ee88d043_10 : Rule := ⟨.provisions, "新建、扩建、改建燃气工程，", "符合", "国家和行业技术标准要求", []⟩
theorem rule_9211ee88d043_10 (e : Evidence) :
    review check_9211ee88d043_10 e = .unmet ↔ gap check_9211ee88d043_10 e :=
  gap_iff check_9211ee88d043_10 e
example : tests check_9211ee88d043_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第九条（节选）　业主应当遵守法律、法规规定，
规定要求核对
-/
def check_98bb4f2a7df6_9 : Rule := ⟨.provisions, "业主", "遵守", "法律、法规规定", []⟩
theorem rule_98bb4f2a7df6_9 (e : Evidence) :
    review check_98bb4f2a7df6_9 e = .unmet ↔ gap check_98bb4f2a7df6_9 e :=
  gap_iff check_98bb4f2a7df6_9 e
example : tests check_98bb4f2a7df6_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第十四条（节选）　公民医疗临床用血时，应当执行国家统一收费标准，
标准规范核对
-/
def check_470db5baf8b0_14 : Rule := ⟨.technical, "公民医疗临床用血时，", "执行", "国家统一收费标准", []⟩
theorem rule_470db5baf8b0_14 (e : Evidence) :
    review check_470db5baf8b0_14 e = .unmet ↔ gap check_470db5baf8b0_14 e :=
  gap_iff check_470db5baf8b0_14 e
example : tests check_470db5baf8b0_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第六条（节选）　饮用水和涉水产品应当符合国家卫生标准和卫生规范。
规定要求核对
-/
def check_b95ea75c776f_6 : Rule := ⟨.provisions, "饮用水和涉水产品", "符合", "国家卫生标准和卫生规范", []⟩
theorem rule_b95ea75c776f_6 (e : Evidence) :
    review check_b95ea75c776f_6 e = .unmet ↔ gap check_b95ea75c776f_6 e :=
  gap_iff check_b95ea75c776f_6 e
example : tests check_b95ea75c776f_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第二十条（节选）　管道直饮水和现场制售饮用水供水水质应当符合饮用净水水质标准。
标准规范核对
-/
def check_b95ea75c776f_20 : Rule := ⟨.technical, "管道直饮水和现场制售饮用水供水水质", "符合", "饮用净水水质标准", []⟩
theorem rule_b95ea75c776f_20 (e : Evidence) :
    review check_b95ea75c776f_20 e = .unmet ↔ gap check_b95ea75c776f_20 e :=
  gap_iff check_b95ea75c776f_20 e
example : tests check_b95ea75c776f_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第六条（节选）　电力设施保护应当符合电力发展规划的有关要求。
规定要求核对
-/
def check_d70b7ebaa6e2_6 : Rule := ⟨.provisions, "电力设施保护", "符合", "电力发展规划的有关要求", []⟩
theorem rule_d70b7ebaa6e2_6 (e : Evidence) :
    review check_d70b7ebaa6e2_6 e = .unmet ↔ gap check_d70b7ebaa6e2_6 e :=
  gap_iff check_d70b7ebaa6e2_6 e
example : tests check_d70b7ebaa6e2_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第三条（节选）　知识产权保护和促进工作应当遵循激励创造、有效运用、依法保护、科学管理、优化服务的原则。
并列原则核对
-/
def check_ac3a896e93af_3 : Rule := ⟨.principles, "知识产权保护和促进工作", "遵循", "激励创造", ["有效运用", "依法保护", "科学管理", "优化服务"]⟩
theorem rule_ac3a896e93af_3 (e : Evidence) :
    review check_ac3a896e93af_3 e = .unmet ↔ gap check_ac3a896e93af_3 e :=
  gap_iff check_ac3a896e93af_3 e
example : tests check_ac3a896e93af_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第十条（节选）　向评审机构或评审专家提供的矿产资源储量报告，必须符合国家标准和规范。
规定要求核对
-/
def check_958672ca2485_10 : Rule := ⟨.provisions, "向评审机构或评审专家提供的矿产资源储量报告，", "符合", "国家标准和规范", []⟩
theorem rule_958672ca2485_10 (e : Evidence) :
    review check_958672ca2485_10 e = .unmet ↔ gap check_958672ca2485_10 e :=
  gap_iff check_958672ca2485_10 e
example : tests check_958672ca2485_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第三十三条（节选）　开采矿产资源，必须遵守国家劳动安全卫生规定，
规定要求核对
-/
def check_14d6367da2ce_33 : Rule := ⟨.provisions, "开采矿产资源，", "遵守", "国家劳动安全卫生规定", []⟩
theorem rule_14d6367da2ce_33 (e : Evidence) :
    review check_14d6367da2ce_33 e = .unmet ↔ gap check_14d6367da2ce_33 e :=
  gap_iff check_14d6367da2ce_33 e
example : tests check_14d6367da2ce_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第十三条（节选）　从事粮食加工的经营者应当执行国家有关标准，
标准规范核对
-/
def check_48e77c1b2f4f_13 : Rule := ⟨.technical, "从事粮食加工的经营者", "执行", "国家有关标准", []⟩
theorem rule_48e77c1b2f4f_13 (e : Evidence) :
    review check_48e77c1b2f4f_13 e = .unmet ↔ gap check_48e77c1b2f4f_13 e :=
  gap_iff check_48e77c1b2f4f_13 e
example : tests check_48e77c1b2f4f_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第二十八条（节选）　红色资源的修缮、修复、复制、拓印、保养，应当遵循尊重原貌、最小干预的原则，
并列原则核对
-/
def check_72d025b3457e_28 : Rule := ⟨.principles, "红色资源的修缮、修复、复制、拓印、保养，", "遵循", "尊重原貌", ["最小干预"]⟩
theorem rule_72d025b3457e_28 (e : Evidence) :
    review check_72d025b3457e_28 e = .unmet ↔ gap check_72d025b3457e_28 e :=
  gap_iff check_72d025b3457e_28 e
example : tests check_72d025b3457e_28 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第三十九条（节选）　全装修使用的材料和产品，应当符合保障人体健康和人身、财产安全的标准。
标准规范核对
-/
def check_f4c0d6af6ef0_39 : Rule := ⟨.technical, "全装修使用的材料和产品，", "符合", "保障人体健康和人身、财产安全的标准", []⟩
theorem rule_f4c0d6af6ef0_39 (e : Evidence) :
    review check_f4c0d6af6ef0_39 e = .unmet ↔ gap check_f4c0d6af6ef0_39 e :=
  gap_iff check_f4c0d6af6ef0_39 e
example : tests check_f4c0d6af6ef0_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第四条（节选）　开展校企合作应当坚持立德树人、依法实施、平等自愿、互利互惠的原则，
并列原则核对
-/
def check_0cf2fb8e93ea_4 : Rule := ⟨.principles, "开展校企合作", "坚持", "立德树人", ["依法实施", "平等自愿", "互利互惠"]⟩
theorem rule_0cf2fb8e93ea_4 (e : Evidence) :
    review check_0cf2fb8e93ea_4 e = .unmet ↔ gap check_0cf2fb8e93ea_4 e :=
  gap_iff check_0cf2fb8e93ea_4 e
example : tests check_0cf2fb8e93ea_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第十八条（节选）　企业安排学生实习，应当符合安全生产、劳动保护、职业卫生以及未成年工特殊保护、女职工劳动保护等规定，
规定要求核对
-/
def check_0cf2fb8e93ea_18 : Rule := ⟨.provisions, "企业安排学生实习，", "符合", "安全生产、劳动保护、职业卫生以及未成年工特殊保护、女职工劳动保护等规定", []⟩
theorem rule_0cf2fb8e93ea_18 (e : Evidence) :
    review check_0cf2fb8e93ea_18 e = .unmet ↔ gap check_0cf2fb8e93ea_18 e :=
  gap_iff check_0cf2fb8e93ea_18 e
example : tests check_0cf2fb8e93ea_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第二十三条（节选）　建筑工程的建设、设计、审图、施工和监理等单位应当遵守建筑节能标准。
标准规范核对
-/
def check_208942c30fe6_23 : Rule := ⟨.technical, "建筑工程的建设、设计、审图、施工和监理等单位", "遵守", "建筑节能标准", []⟩
theorem rule_208942c30fe6_23 (e : Evidence) :
    review check_208942c30fe6_23 e = .unmet ↔ gap check_208942c30fe6_23 e :=
  gap_iff check_208942c30fe6_23 e
example : tests check_208942c30fe6_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第四条（节选）　行政执法监督应当坚持分级负责、合法公正、违法必纠的原则。
并列原则核对
-/
def check_bf93147cfd79_4 : Rule := ⟨.principles, "行政执法监督", "坚持", "分级负责", ["合法公正", "违法必纠"]⟩
theorem rule_bf93147cfd79_4 (e : Evidence) :
    review check_bf93147cfd79_4 e = .unmet ↔ gap check_bf93147cfd79_4 e :=
  gap_iff check_bf93147cfd79_4 e
example : tests check_bf93147cfd79_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第六十一条（节选）　水资源开发利用应当符合流域和区域水资源综合规划，
规划方案核对
-/
def check_219ff7648ca9_61 : Rule := ⟨.planning, "水资源开发利用", "符合", "流域和区域水资源综合规划", []⟩
theorem rule_219ff7648ca9_61 (e : Evidence) :
    review check_219ff7648ca9_61 e = .unmet ↔ gap check_219ff7648ca9_61 e :=
  gap_iff check_219ff7648ca9_61 e
example : tests check_219ff7648ca9_61 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第三十二条（节选）　旅客及其他进站人员应当遵守有关安全管理规定，
规定要求核对
-/
def check_72b5d14dd88c_32 : Rule := ⟨.provisions, "旅客及其他进站人员", "遵守", "有关安全管理规定", []⟩
theorem rule_72b5d14dd88c_32 (e : Evidence) :
    review check_72b5d14dd88c_32 e = .unmet ↔ gap check_72b5d14dd88c_32 e :=
  gap_iff check_72b5d14dd88c_32 e
example : tests check_72b5d14dd88c_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第二十八条（节选）　评估机构进行森林、林木和林地的资产评估，必须遵守国家规定的森林资源资产评估技术规范。
标准规范核对
-/
def check_97747815740f_28 : Rule := ⟨.technical, "评估机构进行森林、林木和林地的资产评估，", "遵守", "国家规定的森林资源资产评估技术规范", []⟩
theorem rule_97747815740f_28 (e : Evidence) :
    review check_97747815740f_28 e = .unmet ↔ gap check_97747815740f_28 e :=
  gap_iff check_97747815740f_28 e
example : tests check_97747815740f_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第十二条（节选）　矿泉水水源样品采集、保存、送检以及测试，应当执行国家饮用天然矿泉水检验方法的规定。
规定要求核对
-/
def check_c29aecaf7aab_12 : Rule := ⟨.provisions, "矿泉水水源样品采集、保存、送检以及测试，", "执行", "国家饮用天然矿泉水检验方法的规定", []⟩
theorem rule_c29aecaf7aab_12 (e : Evidence) :
    review check_c29aecaf7aab_12 e = .unmet ↔ gap check_c29aecaf7aab_12 e :=
  gap_iff check_c29aecaf7aab_12 e
example : tests check_c29aecaf7aab_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第二十七条（节选）　在保护范围和控制地带内设置的展示服务项目，应当符合保护规划的要求，
规划方案核对
-/
def check_37f9f0266aea_27 : Rule := ⟨.planning, "在保护范围和控制地带内设置的展示服务项目，", "符合", "保护规划的要求", []⟩
theorem rule_37f9f0266aea_27 (e : Evidence) :
    review check_37f9f0266aea_27 e = .unmet ↔ gap check_37f9f0266aea_27 e :=
  gap_iff check_37f9f0266aea_27 e
example : tests check_37f9f0266aea_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第十四条（节选）　保护区的土地利用和工程建设项目应当符合保护区总体规划。
规划方案核对
-/
def check_9c86af92abd7_14 : Rule := ⟨.planning, "保护区的土地利用和工程建设项目", "符合", "保护区总体规划", []⟩
theorem rule_9c86af92abd7_14 (e : Evidence) :
    review check_9c86af92abd7_14 e = .unmet ↔ gap check_9c86af92abd7_14 e :=
  gap_iff check_9c86af92abd7_14 e
example : tests check_9c86af92abd7_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第十二条（节选）　在合作区投资经营应当符合法律法规相关规定，
规定要求核对
-/
def check_5f28983519d0_12 : Rule := ⟨.provisions, "在合作区投资经营", "符合", "法律法规相关规定", []⟩
theorem rule_5f28983519d0_12 (e : Evidence) :
    review check_5f28983519d0_12 e = .unmet ↔ gap check_5f28983519d0_12 e :=
  gap_iff check_5f28983519d0_12 e
example : tests check_5f28983519d0_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文节选
第八条（节选）　劳动合同的订立、变更、解除、终止，必须符合国家和省有关法律、法规的规定。
规定要求核对
-/
def check_c55ebd8bb030_8 : Rule := ⟨.provisions, "劳动合同的订立、变更、解除、终止，", "符合", "国家和省有关法律、法规的规定", []⟩
theorem rule_c55ebd8bb030_8 (e : Evidence) :
    review check_c55ebd8bb030_8 e = .unmet ↔ gap check_c55ebd8bb030_8 e :=
  gap_iff check_c55ebd8bb030_8 e
example : tests check_c55ebd8bb030_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
