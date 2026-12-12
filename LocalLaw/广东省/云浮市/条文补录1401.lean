import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第十三条（节选）　城市中的建筑物、构筑物、道路、园林绿化、公共设施、广告标志、照明、公共场所、城市水域、居住区等应当符合城市容貌标准，
标准规范核对
-/
def check_00aef399f7f7_13 : Rule := ⟨.technical, "城市中的建筑物、构筑物、道路、园林绿化、公共设施、广告标志、照明、公共场所、城市水域、居住区等", "符合", "城市容貌标准", []⟩
theorem rule_00aef399f7f7_13 (e : Evidence) :
    review check_00aef399f7f7_13 e = .unmet ↔ gap check_00aef399f7f7_13 e :=
  gap_iff check_00aef399f7f7_13 e
example : tests check_00aef399f7f7_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第十八条（节选）　在河道管理范围内新建、改建、扩建城镇排水与污水处理设施的，应当符合国家规定的防洪标准和其他有关的技术要求，
标准规范核对
-/
def check_a17d194bf51c_18 : Rule := ⟨.technical, "在河道管理范围内新建、改建、扩建城镇排水与污水处理设施的，", "符合", "国家规定的防洪标准和其他有关的技术要求", []⟩
theorem rule_a17d194bf51c_18 (e : Evidence) :
    review check_a17d194bf51c_18 e = .unmet ↔ gap check_a17d194bf51c_18 e :=
  gap_iff check_a17d194bf51c_18 e
example : tests check_a17d194bf51c_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第三条（节选）　村庄规划建设管理应当遵循规划先行、合理布局、因地制宜和集约发展的原则。
并列原则核对
-/
def check_598401ebae92_3 : Rule := ⟨.principles, "村庄规划建设管理", "遵循", "规划先行", ["合理布局", "因地制宜和集约发展"]⟩
theorem rule_598401ebae92_3 (e : Evidence) :
    review check_598401ebae92_3 e = .unmet ↔ gap check_598401ebae92_3 e :=
  gap_iff check_598401ebae92_3 e
example : tests check_598401ebae92_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第十二条（节选）　任何单位和个人开展各类村庄开发、保护、建设活动都应当遵守经依法批准并公布的村庄规划，
规划方案核对
-/
def check_598401ebae92_12 : Rule := ⟨.planning, "任何单位和个人开展各类村庄开发、保护、建设活动都", "遵守", "经依法批准并公布的村庄规划", []⟩
theorem rule_598401ebae92_12 (e : Evidence) :
    review check_598401ebae92_12 e = .unmet ↔ gap check_598401ebae92_12 e :=
  gap_iff check_598401ebae92_12 e
example : tests check_598401ebae92_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第十五条（节选）　清扫、收集、运输、处理生活垃圾，应当遵守国家有关生态环境保护和环境卫生管理的规定，
规定要求核对
-/
def check_00da94801d25_15 : Rule := ⟨.provisions, "清扫、收集、运输、处理生活垃圾，", "遵守", "国家有关生态环境保护和环境卫生管理的规定", []⟩
theorem rule_00da94801d25_15 (e : Evidence) :
    review check_00da94801d25_15 e = .unmet ↔ gap check_00da94801d25_15 e :=
  gap_iff check_00da94801d25_15 e
example : tests check_00da94801d25_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第十七条（节选）　畜禽养殖场所的生产设施用地、附属设施用地以及配套设施用地应当符合法律法规和设施农用地管理等规定的要求。
规定要求核对
-/
def check_212ff0d5ddb7_17 : Rule := ⟨.provisions, "畜禽养殖场所的生产设施用地、附属设施用地以及配套设施用地", "符合", "法律法规和设施农用地管理等规定的要求", []⟩
theorem rule_212ff0d5ddb7_17 (e : Evidence) :
    review check_212ff0d5ddb7_17 e = .unmet ↔ gap check_212ff0d5ddb7_17 e :=
  gap_iff check_212ff0d5ddb7_17 e
example : tests check_212ff0d5ddb7_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第十一条（节选）　建设石材废物贮存、处置的设施、场所，应当符合国家和地方的生态环境保护标准、规范。
规定要求核对
-/
def check_4f588c050059_11 : Rule := ⟨.provisions, "建设石材废物贮存、处置的设施、场所，", "符合", "国家和地方的生态环境保护标准、规范", []⟩
theorem rule_4f588c050059_11 (e : Evidence) :
    review check_4f588c050059_11 e = .unmet ↔ gap check_4f588c050059_11 e :=
  gap_iff check_4f588c050059_11 e
example : tests check_4f588c050059_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第十九条（节选）　石材生产加工经营者向大气排放污染物的，应当符合大气污染物排放标准，
标准规范核对
-/
def check_4f588c050059_19 : Rule := ⟨.technical, "石材生产加工经营者向大气排放污染物的，", "符合", "大气污染物排放标准", []⟩
theorem rule_4f588c050059_19 (e : Evidence) :
    review check_4f588c050059_19 e = .unmet ↔ gap check_4f588c050059_19 e :=
  gap_iff check_4f588c050059_19 e
example : tests check_4f588c050059_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
