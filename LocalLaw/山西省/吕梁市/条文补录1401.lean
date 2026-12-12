import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第十条（节选）　建筑物改变功能的，停车设施应当符合改变功能后的建筑物配建停车设施标准。
标准规范核对
-/
def check_c0ab153d938a_10 : Rule := ⟨.technical, "建筑物改变功能的，停车设施", "符合", "改变功能后的建筑物配建停车设施标准", []⟩
theorem rule_c0ab153d938a_10 (e : Evidence) :
    review check_c0ab153d938a_10 e = .unmet ↔ gap check_c0ab153d938a_10 e :=
  gap_iff check_c0ab153d938a_10 e
example : tests check_c0ab153d938a_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第三条（节选）　机动车和非道路移动机械排气污染防治应当遵循源头治理、防控结合、分类监管、标本兼治的原则。
并列原则核对
-/
def check_5b4100ec8d2b_3 : Rule := ⟨.principles, "机动车和非道路移动机械排气污染防治", "遵循", "源头治理", ["防控结合", "分类监管", "标本兼治"]⟩
theorem rule_5b4100ec8d2b_3 (e : Evidence) :
    review check_5b4100ec8d2b_3 e = .unmet ↔ gap check_5b4100ec8d2b_3 e :=
  gap_iff check_5b4100ec8d2b_3 e
example : tests check_5b4100ec8d2b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文节选
第三条（节选）　水源保护和管理应当遵循科学规划、保护优先、综合治理、生态补偿、确保安全的原则。
并列原则核对
-/
def check_d1f860fe7ac5_3 : Rule := ⟨.principles, "水源保护和管理", "遵循", "科学规划", ["保护优先", "综合治理", "生态补偿", "确保安全"]⟩
theorem rule_d1f860fe7ac5_3 (e : Evidence) :
    review check_d1f860fe7ac5_3 e = .unmet ↔ gap check_d1f860fe7ac5_3 e :=
  gap_iff check_d1f860fe7ac5_3 e
example : tests check_d1f860fe7ac5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第八条（节选）　河道治理、水域岸线保护利用等规划应当符合国土空间规划、流域综合规划、防洪规划和生态保护红线管控要求，
规定要求核对
-/
def check_18b4a453138b_8 : Rule := ⟨.provisions, "河道治理、水域岸线保护利用等规划", "符合", "国土空间规划、流域综合规划、防洪规划和生态保护红线管控要求", []⟩
theorem rule_18b4a453138b_8 (e : Evidence) :
    review check_18b4a453138b_8 e = .unmet ↔ gap check_18b4a453138b_8 e :=
  gap_iff check_18b4a453138b_8 e
example : tests check_18b4a453138b_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第十一条（节选）　河道治理应当符合国家规定的防洪标准、输水标准、生态标准和其他有关技术要求，
标准规范核对
-/
def check_18b4a453138b_11 : Rule := ⟨.technical, "河道治理", "符合", "国家规定的防洪标准、输水标准、生态标准和其他有关技术要求", []⟩
theorem rule_18b4a453138b_11 (e : Evidence) :
    review check_18b4a453138b_11 e = .unmet ↔ gap check_18b4a453138b_11 e :=
  gap_iff check_18b4a453138b_11 e
example : tests check_18b4a453138b_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第二十四条（节选）　堤顶、戗台、护堤地兼做公路的，应当符合堤防和道路技术标准，
标准规范核对
-/
def check_18b4a453138b_24 : Rule := ⟨.technical, "堤顶、戗台、护堤地兼做公路的，", "符合", "堤防和道路技术标准", []⟩
theorem rule_18b4a453138b_24 (e : Evidence) :
    review check_18b4a453138b_24 e = .unmet ↔ gap check_18b4a453138b_24 e :=
  gap_iff check_18b4a453138b_24 e
example : tests check_18b4a453138b_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第四条（节选）　电动自行车的管理应当遵循依法管理、方便群众、保障安全、协同共治的原则。
并列原则核对
-/
def check_a5576143d476_4 : Rule := ⟨.principles, "电动自行车的管理", "遵循", "依法管理", ["方便群众", "保障安全", "协同共治"]⟩
theorem rule_a5576143d476_4 (e : Evidence) :
    review check_a5576143d476_4 e = .unmet ↔ gap check_a5576143d476_4 e :=
  gap_iff check_a5576143d476_4 e
example : tests check_a5576143d476_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第十条（节选）　本市生产、销售的电动自行车应当符合国家标准。
标准规范核对
-/
def check_a5576143d476_10 : Rule := ⟨.technical, "本市生产、销售的电动自行车", "符合", "国家标准", []⟩
theorem rule_a5576143d476_10 (e : Evidence) :
    review check_a5576143d476_10 e = .unmet ↔ gap check_a5576143d476_10 e :=
  gap_iff check_a5576143d476_10 e
example : tests check_a5576143d476_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文节选
第二条（节选）　碛口古镇保护应当遵循科学规划、统一管理、严格保护、合理利用的原则。
并列原则核对
-/
def check_f835dac31e6c_2 : Rule := ⟨.principles, "碛口古镇保护", "遵循", "科学规划", ["统一管理", "严格保护", "合理利用"]⟩
theorem rule_f835dac31e6c_2 (e : Evidence) :
    review check_f835dac31e6c_2 e = .unmet ↔ gap check_f835dac31e6c_2 e :=
  gap_iff check_f835dac31e6c_2 e
example : tests check_f835dac31e6c_2 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文节选
第九条（节选）　古镇内的电力、消防、通信、防洪、供排水、有线电视等设施建设应当符合古镇保护规划的要求。
规划方案核对
-/
def check_f835dac31e6c_9 : Rule := ⟨.planning, "古镇内的电力、消防、通信、防洪、供排水、有线电视等设施建设", "符合", "古镇保护规划的要求", []⟩
theorem rule_f835dac31e6c_9 (e : Evidence) :
    review check_f835dac31e6c_9 e = .unmet ↔ gap check_f835dac31e6c_9 e :=
  gap_iff check_f835dac31e6c_9 e
example : tests check_f835dac31e6c_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第三条（节选）　禁牧休牧应当遵循统筹规划、保护优先、因地制宜、严格监管、兼顾民生的原则。
并列原则核对
-/
def check_8d38ffc76a67_3 : Rule := ⟨.principles, "禁牧休牧", "遵循", "统筹规划", ["保护优先", "因地制宜", "严格监管", "兼顾民生"]⟩
theorem rule_8d38ffc76a67_3 (e : Evidence) :
    review check_8d38ffc76a67_3 e = .unmet ↔ gap check_8d38ffc76a67_3 e :=
  gap_iff check_8d38ffc76a67_3 e
example : tests check_8d38ffc76a67_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第十二条（节选）　新建建筑应当符合国家、省、市建筑节能标准，
标准规范核对
-/
def check_a3c4bd92e616_12 : Rule := ⟨.technical, "新建建筑", "符合", "国家、省、市建筑节能标准", []⟩
theorem rule_a3c4bd92e616_12 (e : Evidence) :
    review check_a3c4bd92e616_12 e = .unmet ↔ gap check_a3c4bd92e616_12 e :=
  gap_iff check_a3c4bd92e616_12 e
example : tests check_a3c4bd92e616_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
