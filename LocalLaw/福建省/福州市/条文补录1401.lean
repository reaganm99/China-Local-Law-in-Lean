import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第四条（节选）　立法听证活动应当遵循公开、公平、公正的原则。
并列原则核对
-/
def check_71a1000ee845_4 : Rule := ⟨.principles, "立法听证活动", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_71a1000ee845_4 (e : Evidence) :
    review check_71a1000ee845_4 e = .unmet ↔ gap check_71a1000ee845_4 e :=
  gap_iff check_71a1000ee845_4 e
example : tests check_71a1000ee845_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第二十一条（节选）　住宅专项维修资金的使用，应当遵循方便快捷、公开透明、受益和分摊相一致的原则，
并列原则核对
-/
def check_a7b399073dfb_21 : Rule := ⟨.principles, "住宅专项维修资金的使用，", "遵循", "方便快捷", ["公开透明", "受益和分摊相一致"]⟩
theorem rule_a7b399073dfb_21 (e : Evidence) :
    review check_a7b399073dfb_21 e = .unmet ↔ gap check_a7b399073dfb_21 e :=
  gap_iff check_a7b399073dfb_21 e
example : tests check_a7b399073dfb_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第四十八条（节选）　水资源开发利用项目应当符合水资源综合规划，
规划方案核对
-/
def check_7b43cc60864e_48 : Rule := ⟨.planning, "水资源开发利用项目", "符合", "水资源综合规划", []⟩
theorem rule_7b43cc60864e_48 (e : Evidence) :
    review check_7b43cc60864e_48 e = .unmet ↔ gap check_7b43cc60864e_48 e :=
  gap_iff check_7b43cc60864e_48 e
example : tests check_7b43cc60864e_48 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第五十四条（节选）　开采地下水应当遵循总量控制、优化利用、分层开采、采补平衡的原则，
并列原则核对
-/
def check_7b43cc60864e_54 : Rule := ⟨.principles, "开采地下水", "遵循", "总量控制", ["优化利用", "分层开采", "采补平衡"]⟩
theorem rule_7b43cc60864e_54 (e : Evidence) :
    review check_7b43cc60864e_54 e = .unmet ↔ gap check_7b43cc60864e_54 e :=
  gap_iff check_7b43cc60864e_54 e
example : tests check_7b43cc60864e_54 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第三条（节选）　历史文化名城保护应当遵循科学规划、严格保护、属地管理的原则，
并列原则核对
-/
def check_25f57fdafde8_3 : Rule := ⟨.principles, "历史文化名城保护", "遵循", "科学规划", ["严格保护", "属地管理"]⟩
theorem rule_25f57fdafde8_3 (e : Evidence) :
    review check_25f57fdafde8_3 e = .unmet ↔ gap check_25f57fdafde8_3 e :=
  gap_iff check_25f57fdafde8_3 e
example : tests check_25f57fdafde8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第二十条（节选）　编制城乡规划、专项规划应当遵守有关城乡规划的国家标准和技术规范，
标准规范核对
-/
def check_563a7d952d40_20 : Rule := ⟨.technical, "编制城乡规划、专项规划", "遵守", "有关城乡规划的国家标准和技术规范", []⟩
theorem rule_563a7d952d40_20 (e : Evidence) :
    review check_563a7d952d40_20 e = .unmet ↔ gap check_563a7d952d40_20 e :=
  gap_iff check_563a7d952d40_20 e
example : tests check_563a7d952d40_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第二十一条（节选）　经营者必须遵守公园管理规定。
规定要求核对
-/
def check_db2744900f6b_21 : Rule := ⟨.provisions, "经营者", "遵守", "公园管理规定", []⟩
theorem rule_db2744900f6b_21 (e : Evidence) :
    review check_db2744900f6b_21 e = .unmet ↔ gap check_db2744900f6b_21 e :=
  gap_iff check_db2744900f6b_21 e
example : tests check_db2744900f6b_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第三条（节选）　城市内河的管理应当遵循统一规划、综合治理、严格保护、合理利用的原则，
并列原则核对
-/
def check_4b6be2c98b9b_3 : Rule := ⟨.principles, "城市内河的管理", "遵循", "统一规划", ["综合治理", "严格保护", "合理利用"]⟩
theorem rule_4b6be2c98b9b_3 (e : Evidence) :
    review check_4b6be2c98b9b_3 e = .unmet ↔ gap check_4b6be2c98b9b_3 e :=
  gap_iff check_4b6be2c98b9b_3 e
example : tests check_4b6be2c98b9b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第十条（节选）　城市内河疏浚清淤、生态补水和污水截流等综合整治工程，以及在城市内河管理范围内修建码头、跨河桥梁、管线设施、景观照明设施、配套用房等工程，应当符合城市内河专项规划，
规划方案核对
-/
def check_4b6be2c98b9b_10 : Rule := ⟨.planning, "城市内河疏浚清淤、生态补水和污水截流等综合整治工程，以及在城市内河管理范围内修建码头、跨河桥梁、管线设施、景观照明设施、配套用房等工程，", "符合", "城市内河专项规划", []⟩
theorem rule_4b6be2c98b9b_10 (e : Evidence) :
    review check_4b6be2c98b9b_10 e = .unmet ↔ gap check_4b6be2c98b9b_10 e :=
  gap_iff check_4b6be2c98b9b_10 e
example : tests check_4b6be2c98b9b_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第四条（节选）　户外广告设置应当坚持统一规划、规范设置、严格管理的原则，
并列原则核对
-/
def check_b3f0046e0a4e_4 : Rule := ⟨.principles, "户外广告设置", "坚持", "统一规划", ["规范设置", "严格管理"]⟩
theorem rule_b3f0046e0a4e_4 (e : Evidence) :
    review check_b3f0046e0a4e_4 e = .unmet ↔ gap check_b3f0046e0a4e_4 e :=
  gap_iff check_b3f0046e0a4e_4 e
example : tests check_b3f0046e0a4e_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第二十四条（节选）　户外广告设计应当符合有关规划、技术规范、市容标准、道路交通安全规范以及节能环保要求，
规定要求核对
-/
def check_b3f0046e0a4e_24 : Rule := ⟨.provisions, "户外广告设计", "符合", "有关规划、技术规范、市容标准、道路交通安全规范以及节能环保要求", []⟩
theorem rule_b3f0046e0a4e_24 (e : Evidence) :
    review check_b3f0046e0a4e_24 e = .unmet ↔ gap check_b3f0046e0a4e_24 e :=
  gap_iff check_b3f0046e0a4e_24 e
example : tests check_b3f0046e0a4e_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第九条（节选）　焚化时应当遵守环保、卫生法律、法规的规定，
规定要求核对
-/
def check_76ae26ece708_9 : Rule := ⟨.provisions, "焚化时", "遵守", "环保、卫生法律、法规的规定", []⟩
theorem rule_76ae26ece708_9 (e : Evidence) :
    review check_76ae26ece708_9 e = .unmet ↔ gap check_76ae26ece708_9 e :=
  gap_iff check_76ae26ece708_9 e
example : tests check_76ae26ece708_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第六条（节选）　河道滩地开发利用，应当符合防洪岸线规划和河道整治规划，
规划方案核对
-/
def check_934be0f954a0_6 : Rule := ⟨.planning, "河道滩地开发利用，", "符合", "防洪岸线规划和河道整治规划", []⟩
theorem rule_934be0f954a0_6 (e : Evidence) :
    review check_934be0f954a0_6 e = .unmet ↔ gap check_934be0f954a0_6 e :=
  gap_iff check_934be0f954a0_6 e
example : tests check_934be0f954a0_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第三十九条（节选）　建设海上风电场、海上养殖平台、海上文旅、海上体育等涉海项目，其规划选址应当符合国土空间规划，
规划方案核对
-/
def check_229fb5a4feb6_39 : Rule := ⟨.planning, "建设海上风电场、海上养殖平台、海上文旅、海上体育等涉海项目，其规划选址", "符合", "国土空间规划", []⟩
theorem rule_229fb5a4feb6_39 (e : Evidence) :
    review check_229fb5a4feb6_39 e = .unmet ↔ gap check_229fb5a4feb6_39 e :=
  gap_iff check_229fb5a4feb6_39 e
example : tests check_229fb5a4feb6_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第二十七条（节选）　公共场所、公共建筑、居民住宅区配套建设的电动自行车、电动摩托车和电动汽车停放场所和充电设施应当符合消防技术标准，
标准规范核对
-/
def check_31bbeea1599a_27 : Rule := ⟨.technical, "公共场所、公共建筑、居民住宅区配套建设的电动自行车、电动摩托车和电动汽车停放场所和充电设施", "符合", "消防技术标准", []⟩
theorem rule_31bbeea1599a_27 (e : Evidence) :
    review check_31bbeea1599a_27 e = .unmet ↔ gap check_31bbeea1599a_27 e :=
  gap_iff check_31bbeea1599a_27 e
example : tests check_31bbeea1599a_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第九条（节选）　燃气工程的设计、施工，必须符合国家颁布的技术规范和质量标准，
标准规范核对
-/
def check_101afdfa5aa6_9 : Rule := ⟨.technical, "燃气工程的设计、施工，", "符合", "国家颁布的技术规范和质量标准", []⟩
theorem rule_101afdfa5aa6_9 (e : Evidence) :
    review check_101afdfa5aa6_9 e = .unmet ↔ gap check_101afdfa5aa6_9 e :=
  gap_iff check_101afdfa5aa6_9 e
example : tests check_101afdfa5aa6_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第十九条（节选）　燃气的压力、质量、计量必须符合国家有关标准，
标准规范核对
-/
def check_101afdfa5aa6_19 : Rule := ⟨.technical, "燃气的压力、质量、计量", "符合", "国家有关标准", []⟩
theorem rule_101afdfa5aa6_19 (e : Evidence) :
    review check_101afdfa5aa6_19 e = .unmet ↔ gap check_101afdfa5aa6_19 e :=
  gap_iff check_101afdfa5aa6_19 e
example : tests check_101afdfa5aa6_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市环境噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7
原文节选
第九条（节选）　已建成项目产生的环境噪声应当符合所在区域环境噪声的排放标准，
标准规范核对
-/
def check_64e94754a8af_9 : Rule := ⟨.technical, "已建成项目产生的环境噪声", "符合", "所在区域环境噪声的排放标准", []⟩
theorem rule_64e94754a8af_9 (e : Evidence) :
    review check_64e94754a8af_9 e = .unmet ↔ gap check_64e94754a8af_9 e :=
  gap_iff check_64e94754a8af_9 e
example : tests check_64e94754a8af_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第二十四条（节选）　生活垃圾分类处置设施的建设应当符合国家和本省、市有关标准、技术规范，
标准规范核对
-/
def check_f7489d76a3d3_24 : Rule := ⟨.technical, "生活垃圾分类处置设施的建设", "符合", "国家和本省、市有关标准、技术规范", []⟩
theorem rule_f7489d76a3d3_24 (e : Evidence) :
    review check_f7489d76a3d3_24 e = .unmet ↔ gap check_f7489d76a3d3_24 e :=
  gap_iff check_f7489d76a3d3_24 e
example : tests check_f7489d76a3d3_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第三十二条（节选）　劳动合同必须符合中国有关法律、法规、规章。
规定要求核对
-/
def check_de5e858c9b1f_32 : Rule := ⟨.provisions, "劳动合同", "符合", "中国有关法律、法规、规章", []⟩
theorem rule_de5e858c9b1f_32 (e : Evidence) :
    review check_de5e858c9b1f_32 e = .unmet ↔ gap check_de5e858c9b1f_32 e :=
  gap_iff check_de5e858c9b1f_32 e
example : tests check_de5e858c9b1f_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第四条（节选）　轨道交通管理应当遵循统一规划、安全运营、规范服务的原则。
并列原则核对
-/
def check_c1c8ed7b74ac_4 : Rule := ⟨.principles, "轨道交通管理", "遵循", "统一规划", ["安全运营", "规范服务"]⟩
theorem rule_c1c8ed7b74ac_4 (e : Evidence) :
    review check_c1c8ed7b74ac_4 e = .unmet ↔ gap check_c1c8ed7b74ac_4 e :=
  gap_iff check_c1c8ed7b74ac_4 e
example : tests check_c1c8ed7b74ac_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第十一条（节选）　轨道交通规划应当符合国民经济和社会发展规划，
规划方案核对
-/
def check_c1c8ed7b74ac_11 : Rule := ⟨.planning, "轨道交通规划", "符合", "国民经济和社会发展规划", []⟩
theorem rule_c1c8ed7b74ac_11 (e : Evidence) :
    review check_c1c8ed7b74ac_11 e = .unmet ↔ gap check_c1c8ed7b74ac_11 e :=
  gap_iff check_c1c8ed7b74ac_11 e
example : tests check_c1c8ed7b74ac_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第三十条（节选）　风景名胜区门票及其他收费项目应当执行价格管理部门核定的标准，
标准规范核对
-/
def check_f0449ff03fe0_30 : Rule := ⟨.technical, "风景名胜区门票及其他收费项目", "执行", "价格管理部门核定的标准", []⟩
theorem rule_f0449ff03fe0_30 (e : Evidence) :
    review check_f0449ff03fe0_30 e = .unmet ↔ gap check_f0449ff03fe0_30 e :=
  gap_iff check_f0449ff03fe0_30 e
example : tests check_f0449ff03fe0_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第二条（节选）　本办法所称的质量安全是指食用农产品的质量必须符合保障人体健康和生命安全的要求。
规定要求核对
-/
def check_f6bc89bb9f93_2 : Rule := ⟨.provisions, "本办法所称的质量安全是指食用农产品的质量", "符合", "保障人体健康和生命安全的要求", []⟩
theorem rule_f6bc89bb9f93_2 (e : Evidence) :
    review check_f6bc89bb9f93_2 e = .unmet ↔ gap check_f6bc89bb9f93_2 e :=
  gap_iff check_f6bc89bb9f93_2 e
example : tests check_f6bc89bb9f93_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第八条（节选）　食用农产品生产基地、大中型食用农产品加工企业应当执行食用农产品质量安全标准，
标准规范核对
-/
def check_f6bc89bb9f93_8 : Rule := ⟨.technical, "食用农产品生产基地、大中型食用农产品加工企业", "执行", "食用农产品质量安全标准", []⟩
theorem rule_f6bc89bb9f93_8 (e : Evidence) :
    review check_f6bc89bb9f93_8 e = .unmet ↔ gap check_f6bc89bb9f93_8 e :=
  gap_iff check_f6bc89bb9f93_8 e
example : tests check_f6bc89bb9f93_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
