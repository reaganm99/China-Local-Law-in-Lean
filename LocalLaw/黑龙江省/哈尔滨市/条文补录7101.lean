import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第一条（节选）　为了加强东北抗联文化的保护和传承，弘扬东北抗联精神，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_99afa30fb275_1 : Rule :=
  ⟨"加强东北抗联文化的保护和传承", "弘扬东北抗联精神", ["培育和践行社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等法律法规"), (some "结合本市实际")⟩
theorem rule_99afa30fb275_1 (e : Evidence) :
    review check_99afa30fb275_1 e = .allSupported ↔ aligned check_99afa30fb275_1 e :=
  allSupported_iff check_99afa30fb275_1 e
example : tests check_99afa30fb275_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市中央大街步行街区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7
原文节选
第一条（节选）　为了加强中央大街步行街区管理和服务，保护利用城市历史文化，促进中央大街步行街区高质量发展，根据《历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e068ee31c40a_1 : Rule :=
  ⟨"加强中央大街步行街区管理和服务", "保护利用城市历史文化", ["促进中央大街步行街区高质量发展"], (some "根据《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e068ee31c40a_1 (e : Evidence) :
    review check_e068ee31c40a_1 e = .allSupported ↔ aligned check_e068ee31c40a_1 e :=
  allSupported_iff check_e068ee31c40a_1 e
example : tests check_e068ee31c40a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第一条（节选）　为了规范地方立法活动，完善地方立法程序，提高立法质量，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《黑龙江省人民代表大会及其常务委员会立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bfd4409ecff7_1 : Rule :=
  ⟨"规范地方立法活动", "完善地方立法程序", ["提高立法质量"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《黑龙江省人民代表大会及其常务委员会立法条例》"), (some "结合本市实际")⟩
theorem rule_bfd4409ecff7_1 (e : Evidence) :
    review check_bfd4409ecff7_1 e = .allSupported ↔ aligned check_bfd4409ecff7_1 e :=
  allSupported_iff check_bfd4409ecff7_1 e
example : tests check_bfd4409ecff7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第一条（节选）　为保障和促进全民体育健身活动的开展，增强公民体质，根据《中华人民共和国体育法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9caed8fef630_1 : Rule :=
  ⟨"保障和促进全民体育健身活动的开展", "增强公民体质", [], (some "根据《中华人民共和国体育法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9caed8fef630_1 (e : Evidence) :
    review check_9caed8fef630_1 e = .allSupported ↔ aligned check_9caed8fef630_1 e :=
  allSupported_iff check_9caed8fef630_1 e
example : tests check_9caed8fef630_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文节选
第一条（节选）　为了改善农村环境卫生，提高农村居民生活质量，建设宜居宜业和美乡村，根据《中华人民共和国乡村振兴促进法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_88a5f9195744_1 : Rule :=
  ⟨"改善农村环境卫生", "提高农村居民生活质量", ["建设宜居宜业和美乡村"], (some "根据《中华人民共和国乡村振兴促进法》等法律法规"), (some "结合本市实际")⟩
theorem rule_88a5f9195744_1 (e : Evidence) :
    review check_88a5f9195744_1 e = .allSupported ↔ aligned check_88a5f9195744_1 e :=
  allSupported_iff check_88a5f9195744_1 e
example : tests check_88a5f9195744_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第一条（节选）　为了规范和加强劳动保障监察工作，维护劳动者和用人单位的合法权益，促进经济发展与社会稳定，根据劳动保障有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0827004afcca_1 : Rule :=
  ⟨"规范和加强劳动保障监察工作", "维护劳动者和用人单位的合法权益", ["促进经济发展与社会稳定"], (some "根据劳动保障有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0827004afcca_1 (e : Evidence) :
    review check_0827004afcca_1 e = .allSupported ↔ aligned check_0827004afcca_1 e :=
  allSupported_iff check_0827004afcca_1 e
example : tests check_0827004afcca_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第一条（节选）　为了加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_74a9f6ad62ef_1 : Rule :=
  ⟨"加强城乡规划管理", "协调城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_74a9f6ad62ef_1 (e : Evidence) :
    review check_74a9f6ad62ef_1 e = .allSupported ↔ aligned check_74a9f6ad62ef_1 e :=
  allSupported_iff check_74a9f6ad62ef_1 e
example : tests check_74a9f6ad62ef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第一条（节选）　为了加强城市供水用水管理，保障城市供水安全，维护用户和供水单位的合法权益，根据《中华人民共和国水法》《城市供水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5631913bfe46_1 : Rule :=
  ⟨"加强城市供水用水管理", "保障城市供水安全", ["维护用户和供水单位的合法权益"], (some "根据《中华人民共和国水法》《城市供水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5631913bfe46_1 (e : Evidence) :
    review check_5631913bfe46_1 e = .allSupported ↔ aligned check_5631913bfe46_1 e :=
  allSupported_iff check_5631913bfe46_1 e
example : tests check_5631913bfe46_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第一条（节选）　为加强城市公共汽车、电车和轮渡船客运管理，规范营运秩序，提高服务质量，维护乘客、经营者和从业人员的合法权益，促进公共交通事业健康发展，根据有关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b5fb1aad4ce3_1 : Rule :=
  ⟨"加强城市公共汽车、电车和轮渡船客运管理", "规范营运秩序", ["提高服务质量", "维护乘客、经营者和从业人员的合法权益", "促进公共交通事业健康发展"], (some "根据有关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_b5fb1aad4ce3_1 (e : Evidence) :
    review check_b5fb1aad4ce3_1 e = .allSupported ↔ aligned check_b5fb1aad4ce3_1 e :=
  allSupported_iff check_b5fb1aad4ce3_1 e
example : tests check_b5fb1aad4ce3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第一条（节选）　为了加强城市排水与污水处理的管理，保障城市排水与污水处理设施安全运行，保护公民生命、财产安全和公共安全，根据《中华人民共和国水污染防治法》《城镇排水与污水处理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_36aa82c3d685_1 : Rule :=
  ⟨"加强城市排水与污水处理的管理", "保障城市排水与污水处理设施安全运行", ["保护公民生命、财产安全和公共安全"], (some "根据《中华人民共和国水污染防治法》《城镇排水与污水处理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_36aa82c3d685_1 (e : Evidence) :
    review check_36aa82c3d685_1 e = .allSupported ↔ aligned check_36aa82c3d685_1 e :=
  allSupported_iff check_36aa82c3d685_1 e
example : tests check_36aa82c3d685_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第一条（节选）　为了规范城市轨道交通管理，促进城市轨道交通建设和发展，保障城市轨道交通秩序和运营安全，维护乘客合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8bb90a4ad258_1 : Rule :=
  ⟨"规范城市轨道交通管理", "促进城市轨道交通建设和发展", ["保障城市轨道交通秩序和运营安全", "维护乘客合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_8bb90a4ad258_1 (e : Evidence) :
    review check_8bb90a4ad258_1 e = .allSupported ↔ aligned check_8bb90a4ad258_1 e :=
  allSupported_iff check_8bb90a4ad258_1 e
example : tests check_8bb90a4ad258_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文节选
第一条（节选）　为了规范城市道路机动车停车秩序，改善停车环境和道路交通状况，合理引导停车需求，根据《中华人民共和国道路交通安全法》《黑龙江省道路交通安全条例》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_cad4bcf4d01a_1 : Rule :=
  ⟨"规范城市道路机动车停车秩序", "改善停车环境和道路交通状况", ["合理引导停车需求"], (some "根据《中华人民共和国道路交通安全法》《黑龙江省道路交通安全条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cad4bcf4d01a_1 (e : Evidence) :
    review check_cad4bcf4d01a_1 e = .allSupported ↔ aligned check_cad4bcf4d01a_1 e :=
  allSupported_iff check_cad4bcf4d01a_1 e
example : tests check_cad4bcf4d01a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第一条（节选）　为加强城市道路管理，保障城市道路完好，发挥城市道路功能，促进城市经济和社会发展，根据国务院《城市道路管理条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_764f5b15458f_1 : Rule :=
  ⟨"加强城市道路管理", "保障城市道路完好", ["发挥城市道路功能", "促进城市经济和社会发展"], (some "根据国务院《城市道路管理条例》"), (some "结合本市实际")⟩
theorem rule_764f5b15458f_1 (e : Evidence) :
    review check_764f5b15458f_1 e = .allSupported ↔ aligned check_764f5b15458f_1 e :=
  allSupported_iff check_764f5b15458f_1 e
example : tests check_764f5b15458f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市城市道路限制交通若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f6eeae251efa
原文节选
第一条（节选）　为了规范城市道路限制交通活动，维护交通秩序和安全，保障行人和车辆合法通行权利，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》和《黑龙江省道路交通安全条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_1f4e67c5cacd_1 : Rule :=
  ⟨"规范城市道路限制交通活动", "维护交通秩序和安全", ["保障行人和车辆合法通行权利"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》和《黑龙江省道路交通安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1f4e67c5cacd_1 (e : Evidence) :
    review check_1f4e67c5cacd_1 e = .allSupported ↔ aligned check_1f4e67c5cacd_1 e :=
  allSupported_iff check_1f4e67c5cacd_1 e
example : tests check_1f4e67c5cacd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第一条（节选）　为了维护和保障妇女合法权益，促进男女平等，根据《中华人民共和国妇女权益保障法》、《黑龙江省实施〈中华人民共和国妇女权益保障法〉办法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7cb2c352e524_1 : Rule :=
  ⟨"维护和保障妇女合法权益", "促进男女平等", [], (some "根据《中华人民共和国妇女权益保障法》、《黑龙江省实施〈中华人民共和国妇女权益保障法〉办法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7cb2c352e524_1 (e : Evidence) :
    review check_7cb2c352e524_1 e = .allSupported ↔ aligned check_7cb2c352e524_1 e :=
  allSupported_iff check_7cb2c352e524_1 e
example : tests check_7cb2c352e524_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文节选
第一条（节选）　为了加强学校食品安全管理，保障学生身体健康，根据《中华人民共和国食品安全法》《黑龙江省食品安全条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_1d5d10721ebf_1 : Rule :=
  ⟨"加强学校食品安全管理", "保障学生身体健康", [], (some "根据《中华人民共和国食品安全法》《黑龙江省食品安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1d5d10721ebf_1 (e : Evidence) :
    review check_1d5d10721ebf_1 e = .allSupported ↔ aligned check_1d5d10721ebf_1 e :=
  allSupported_iff check_1d5d10721ebf_1 e
example : tests check_1d5d10721ebf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第一条（节选）　为了规范客运出租汽车管理，维护客运出租汽车市场秩序，保障乘客、驾驶员和经营者的合法权益，促进客运出租汽车行业健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cde91cab2cd8_1 : Rule :=
  ⟨"规范客运出租汽车管理", "维护客运出租汽车市场秩序", ["保障乘客、驾驶员和经营者的合法权益", "促进客运出租汽车行业健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cde91cab2cd8_1 (e : Evidence) :
    review check_cde91cab2cd8_1 e = .allSupported ↔ aligned check_cde91cab2cd8_1 e :=
  allSupported_iff check_cde91cab2cd8_1 e
example : tests check_cde91cab2cd8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市寒冷季节室外劳动保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017c210072971559
原文节选
第一条（节选）　为了促进寒冷季节室外劳动保护工作，保障室外劳动者的身体健康等合法权益，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_9922a33d71d1_1 : Rule :=
  ⟨"促进寒冷季节室外劳动保护工作", "保障室外劳动者的身体健康等合法权益", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9922a33d71d1_1 (e : Evidence) :
    review check_9922a33d71d1_1 e = .allSupported ↔ aligned check_9922a33d71d1_1 e :=
  allSupported_iff check_9922a33d71d1_1 e
example : tests check_9922a33d71d1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文节选
第一条（节选）　为促进散装水泥和预拌混凝土发展应用，节约资源，保护和改善环境，保证建设工程质量，推进建筑业技术进步，根据《中华人民共和国节约能源法》《中华人民共和国清洁生产促进法》《中华人民共和国建筑法》等有关法律规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_09fb2516b39b_1 : Rule :=
  ⟨"促进散装水泥和预拌混凝土发展应用", "节约资源", ["保护和改善环境", "保证建设工程质量", "推进建筑业技术进步"], (some "根据《中华人民共和国节约能源法》《中华人民共和国清洁生产促进法》《中华人民共和国建筑法》等有关法律规定"), (some "结合本市实际")⟩
theorem rule_09fb2516b39b_1 (e : Evidence) :
    review check_09fb2516b39b_1 e = .allSupported ↔ aligned check_09fb2516b39b_1 e :=
  allSupported_iff check_09fb2516b39b_1 e
example : tests check_09fb2516b39b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第一条（节选）　为了规范房地产经纪活动，保护房地产经纪活动当事人合法权益，根据《中华人民共和国民法典》《中华人民共和国城市房地产管理法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_149080b38a14_1 : Rule :=
  ⟨"规范房地产经纪活动", "保护房地产经纪活动当事人合法权益", [], (some "根据《中华人民共和国民法典》《中华人民共和国城市房地产管理法》等法律法规"), (some "结合本市实际")⟩
theorem rule_149080b38a14_1 (e : Evidence) :
    review check_149080b38a14_1 e = .allSupported ↔ aligned check_149080b38a14_1 e :=
  allSupported_iff check_149080b38a14_1 e
example : tests check_149080b38a14_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第一条（节选）　为了加强房屋使用安全管理，保护公民、法人和其他组织的合法权益，维护公共安全，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5c720787244a_1 : Rule :=
  ⟨"加强房屋使用安全管理", "保护公民、法人和其他组织的合法权益", ["维护公共安全"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5c720787244a_1 (e : Evidence) :
    review check_5c720787244a_1 e = .allSupported ↔ aligned check_5c720787244a_1 e :=
  allSupported_iff check_5c720787244a_1 e
example : tests check_5c720787244a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文节选
第一条（节选）　为了规范改造后老旧住宅小区物业管理活动，巩固老旧住宅小区改造成果，改善居民的生活和工作环境，提升居民居住幸福感，根据《中华人民共和国民法典》、《物业管理条例》、《黑龙江省住宅物业管理条例》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_335e4d9a679b_1 : Rule :=
  ⟨"规范改造后老旧住宅小区物业管理活动", "巩固老旧住宅小区改造成果", ["改善居民的生活和工作环境", "提升居民居住幸福感"], (some "根据《中华人民共和国民法典》、《物业管理条例》、《黑龙江省住宅物业管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_335e4d9a679b_1 (e : Evidence) :
    review check_335e4d9a679b_1 e = .allSupported ↔ aligned check_335e4d9a679b_1 e :=
  allSupported_iff check_335e4d9a679b_1 e
example : tests check_335e4d9a679b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第一条（节选）　为了促进机动车停车场的建设和发展，加强机动车停车场管理，改善停车环境及道路交通状况，根据《中华人民共和国道路交通安全法》、《中华人民共和国城乡规划法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5bb1250bb6e6_1 : Rule :=
  ⟨"促进机动车停车场的建设和发展", "加强机动车停车场管理", ["改善停车环境及道路交通状况"], (some "根据《中华人民共和国道路交通安全法》、《中华人民共和国城乡规划法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5bb1250bb6e6_1 (e : Evidence) :
    review check_5bb1250bb6e6_1 e = .allSupported ↔ aligned check_5bb1250bb6e6_1 e :=
  allSupported_iff check_5bb1250bb6e6_1 e
example : tests check_5bb1250bb6e6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第一条（节选）　为了加强松花江新发饮用水水源保护，保障饮用水安全，维护公众健康，根据《中华人民共和国水污染防治法》、《黑龙江省水污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_56d712278cb2_1 : Rule :=
  ⟨"加强松花江新发饮用水水源保护", "保障饮用水安全", ["维护公众健康"], (some "根据《中华人民共和国水污染防治法》、《黑龙江省水污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_56d712278cb2_1 (e : Evidence) :
    review check_56d712278cb2_1 e = .allSupported ↔ aligned check_56d712278cb2_1 e :=
  allSupported_iff check_56d712278cb2_1 e
example : tests check_56d712278cb2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第一条（节选）　为了科学利用松花江沿江旅游资源，提升松花江旅游品牌形象，推动旅游经济高质量发展，实现一江居中、南北互动、两岸繁荣，根据《中华人民共和国旅游法》、《黑龙江省促进旅游业发展条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f97717d27600_1 : Rule :=
  ⟨"科学利用松花江沿江旅游资源", "提升松花江旅游品牌形象", ["推动旅游经济高质量发展", "实现一江居中、南北互动、两岸繁荣"], (some "根据《中华人民共和国旅游法》、《黑龙江省促进旅游业发展条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_f97717d27600_1 (e : Evidence) :
    review check_f97717d27600_1 e = .allSupported ↔ aligned check_f97717d27600_1 e :=
  allSupported_iff check_f97717d27600_1 e
example : tests check_f97717d27600_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文节选
第一条（节选）　为了加强校车安全管理，保障乘坐校车学生人身安全，根据《校车安全管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ed2472ebe6fb_1 : Rule :=
  ⟨"加强校车安全管理", "保障乘坐校车学生人身安全", [], (some "根据《校车安全管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ed2472ebe6fb_1 (e : Evidence) :
    review check_ed2472ebe6fb_1 e = .allSupported ↔ aligned check_ed2472ebe6fb_1 e :=
  allSupported_iff check_ed2472ebe6fb_1 e
example : tests check_ed2472ebe6fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第一条（节选）　为了保障民营企业公平参与市场竞争，维护民营企业合法权益，促进民营企业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_afde33c0db01_1 : Rule :=
  ⟨"保障民营企业公平参与市场竞争", "维护民营企业合法权益", ["促进民营企业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_afde33c0db01_1 (e : Evidence) :
    review check_afde33c0db01_1 e = .allSupported ↔ aligned check_afde33c0db01_1 e :=
  allSupported_iff check_afde33c0db01_1 e
example : tests check_afde33c0db01_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善城镇人居环境，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》《黑龙江省城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c24cfc0948b1_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善城镇人居环境", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》《黑龙江省城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c24cfc0948b1_1 (e : Evidence) :
    review check_c24cfc0948b1_1 e = .allSupported ↔ aligned check_c24cfc0948b1_1 e :=
  allSupported_iff check_c24cfc0948b1_1 e
example : tests check_c24cfc0948b1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第一条（节选）　为了加强电梯安全管理，预防电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7772e4cc1411_1 : Rule :=
  ⟨"加强电梯安全管理", "预防电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7772e4cc1411_1 (e : Evidence) :
    review check_7772e4cc1411_1 e = .allSupported ↔ aligned check_7772e4cc1411_1 e :=
  allSupported_iff check_7772e4cc1411_1 e
example : tests check_7772e4cc1411_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第一条（节选）　为促进社会信用体系建设，提升社会诚信水平，营造诚实守信的社会环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_94544702489d_1 : Rule :=
  ⟨"促进社会信用体系建设", "提升社会诚信水平", ["营造诚实守信的社会环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_94544702489d_1 (e : Evidence) :
    review check_94544702489d_1 e = .allSupported ↔ aligned check_94544702489d_1 e :=
  allSupported_iff check_94544702489d_1 e
example : tests check_94544702489d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第一条（节选）　为了规范立法听证活动，促进地方立法工作的民主化和科学化，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》的有关规定，结合我市实际，制定本规定。
并列立法目的与制定依据
-/
def check_38db80434386_1 : Rule :=
  ⟨"规范立法听证活动", "促进地方立法工作的民主化和科学化", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》的有关规定"), (some "结合我市实际")⟩
theorem rule_38db80434386_1 (e : Evidence) :
    review check_38db80434386_1 e = .allSupported ↔ aligned check_38db80434386_1 e :=
  allSupported_iff check_38db80434386_1 e
example : tests check_38db80434386_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文节选
第一条（节选）　为了加强金上京遗址的保护，传承中华历史文化，根据《中华人民共和国文物保护法》《黑龙江省文物管理条例》等有关法律、法规，结合本地实际，制定本条例。
并列立法目的与制定依据
-/
def check_0413cc6581f6_1 : Rule :=
  ⟨"加强金上京遗址的保护", "传承中华历史文化", [], (some "根据《中华人民共和国文物保护法》《黑龙江省文物管理条例》等有关法律、法规"), (some "结合本地实际")⟩
theorem rule_0413cc6581f6_1 (e : Evidence) :
    review check_0413cc6581f6_1 e = .allSupported ↔ aligned check_0413cc6581f6_1 e :=
  allSupported_iff check_0413cc6581f6_1 e
example : tests check_0413cc6581f6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
