import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《河南省义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0149d896ae4
原文节选
第二条（节选）　本条例所称义务植树，是指有植树义务的公民在指定场地无报酬参加的植树劳动或者其他绿化劳动。
本法规术语与完整定义的双向比对
-/
def check_cc9f9c34a959_2 : Rule :=
  ⟨"义务植树", "有植树义务的公民在指定场地无报酬参加的植树劳动或者其他绿化劳动"⟩
theorem rule_cc9f9c34a959_2 (e : Review) :
    assess check_cc9f9c34a959_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cc9f9c34a959_2.term = .yes ∧
      ((e.description check_cc9f9c34a959_2.meaning = .yes ∧ e.usage check_cc9f9c34a959_2.term = .no) ∨
       (e.description check_cc9f9c34a959_2.meaning = .no ∧ e.usage check_cc9f9c34a959_2.term = .yes)) :=
  conflict_iff check_cc9f9c34a959_2 e
example : tests check_cc9f9c34a959_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第二条（节选）　本规定所称重大事项，是指本行政区域内政治、经济、教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、民政、社会保障、民族等工作中带有全局性、根本性、长远性的事项和项目，以及关系群众切身利益、社会普遍关注的重大事项和项目。
本法规术语与完整定义的双向比对
-/
def check_3f32698cdd79_2 : Rule :=
  ⟨"重大事项", "本行政区域内政治、经济、教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、民政、社会保障、民族等工作中带有全局性、根本性、长远性的事项和项目，以及关系群众切身利益、社会普遍关注的重大事项和项目"⟩
theorem rule_3f32698cdd79_2 (e : Review) :
    assess check_3f32698cdd79_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3f32698cdd79_2.term = .yes ∧
      ((e.description check_3f32698cdd79_2.meaning = .yes ∧ e.usage check_3f32698cdd79_2.term = .no) ∨
       (e.description check_3f32698cdd79_2.meaning = .no ∧ e.usage check_3f32698cdd79_2.term = .yes)) :=
  conflict_iff check_3f32698cdd79_2 e
example : tests check_3f32698cdd79_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第十条（节选）　本条例所称公共文化设施，是指用于提供公共文化服务的建筑物、场地和设备，主要包括图书馆、博物馆、文化馆、美术馆、非物质文化遗产馆、科技馆、纪念馆、体育场所、工人文化宫、青少年宫、妇女儿童活动中心、老年人活动中心、乡镇街道和村社区基层综合性文化服务中心、农家书屋、职工书屋、公共阅报栏、广播电视播出传输覆盖设施、公共数字文化服务点等。
本法规术语与完整定义的双向比对
-/
def check_b66457cdcfc8_10 : Rule :=
  ⟨"公共文化设施", "用于提供公共文化服务的建筑物、场地和设备，主要包括图书馆、博物馆、文化馆、美术馆、非物质文化遗产馆、科技馆、纪念馆、体育场所、工人文化宫、青少年宫、妇女儿童活动中心、老年人活动中心、乡镇街道和村社区基层综合性文化服务中心、农家书屋、职工书屋、公共阅报栏、广播电视播出传输覆盖设施、公共数字文化服务点等"⟩
theorem rule_b66457cdcfc8_10 (e : Review) :
    assess check_b66457cdcfc8_10 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b66457cdcfc8_10.term = .yes ∧
      ((e.description check_b66457cdcfc8_10.meaning = .yes ∧ e.usage check_b66457cdcfc8_10.term = .no) ∨
       (e.description check_b66457cdcfc8_10.meaning = .no ∧ e.usage check_b66457cdcfc8_10.term = .yes)) :=
  conflict_iff check_b66457cdcfc8_10 e
example : tests check_b66457cdcfc8_10 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第四十四条（节选）　本条例所称滥收费用，是指经营者超出商品价款以外的收费项目或标准收取费用。
本法规术语与完整定义的双向比对
-/
def check_3f887d66067d_44 : Rule :=
  ⟨"滥收费用", "经营者超出商品价款以外的收费项目或标准收取费用"⟩
theorem rule_3f887d66067d_44 (e : Review) :
    assess check_3f887d66067d_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3f887d66067d_44.term = .yes ∧
      ((e.description check_3f887d66067d_44.meaning = .yes ∧ e.usage check_3f887d66067d_44.term = .no) ∨
       (e.description check_3f887d66067d_44.meaning = .no ∧ e.usage check_3f887d66067d_44.term = .yes)) :=
  conflict_iff check_3f887d66067d_44 e
example : tests check_3f887d66067d_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第二条（节选）　本条例所称地方铁路，是指由本省投资、筹资建设并由地方人民政府管理的铁路。
本法规术语与完整定义的双向比对
-/
def check_0a94fb1f6351_2 : Rule :=
  ⟨"地方铁路", "由本省投资、筹资建设并由地方人民政府管理的铁路"⟩
theorem rule_0a94fb1f6351_2 (e : Review) :
    assess check_0a94fb1f6351_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0a94fb1f6351_2.term = .yes ∧
      ((e.description check_0a94fb1f6351_2.meaning = .yes ∧ e.usage check_0a94fb1f6351_2.term = .no) ∨
       (e.description check_0a94fb1f6351_2.meaning = .no ∧ e.usage check_0a94fb1f6351_2.term = .yes)) :=
  conflict_iff check_0a94fb1f6351_2 e
example : tests check_0a94fb1f6351_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第四十二条（节选）　本条例所称地方铁路运输企业是指省、省辖市、县（市）属的地方铁路局、分局、处和公司。
本法规术语与完整定义的双向比对
-/
def check_0a94fb1f6351_42 : Rule :=
  ⟨"地方铁路运输企业", "省、省辖市、县（市）属的地方铁路局、分局、处和公司"⟩
theorem rule_0a94fb1f6351_42 (e : Review) :
    assess check_0a94fb1f6351_42 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0a94fb1f6351_42.term = .yes ∧
      ((e.description check_0a94fb1f6351_42.meaning = .yes ∧ e.usage check_0a94fb1f6351_42.term = .no) ∨
       (e.description check_0a94fb1f6351_42.meaning = .no ∧ e.usage check_0a94fb1f6351_42.term = .yes)) :=
  conflict_iff check_0a94fb1f6351_42 e
example : tests check_0a94fb1f6351_42 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第四十五条（节选）　本办法所称主要河道，是指淮河干流、史灌河、洪汝河、沙颍河、澧河、北汝河、贾鲁河、唐白河、伊洛河、卫河共产主义渠、涡河、惠济河、金堤河等河道。
本法规术语与完整定义的双向比对
-/
def check_3241d34b8d9a_45 : Rule :=
  ⟨"主要河道", "淮河干流、史灌河、洪汝河、沙颍河、澧河、北汝河、贾鲁河、唐白河、伊洛河、卫河共产主义渠、涡河、惠济河、金堤河等河道"⟩
theorem rule_3241d34b8d9a_45 (e : Review) :
    assess check_3241d34b8d9a_45 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3241d34b8d9a_45.term = .yes ∧
      ((e.description check_3241d34b8d9a_45.meaning = .yes ∧ e.usage check_3241d34b8d9a_45.term = .no) ∨
       (e.description check_3241d34b8d9a_45.meaning = .no ∧ e.usage check_3241d34b8d9a_45.term = .yes)) :=
  conflict_iff check_3241d34b8d9a_45 e
example : tests check_3241d34b8d9a_45 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第四十一条（节选）　本办法所称黄河滩区，是指黄河流域河道管理范围内具有行洪、滞洪、沉沙功能，由于历史原因形成的有群众居住、耕种的滩地，是滩区人民赖以生存的家园。
本法规术语与完整定义的双向比对
-/
def check_4cc19201a494_41 : Rule :=
  ⟨"黄河滩区", "黄河流域河道管理范围内具有行洪、滞洪、沉沙功能，由于历史原因形成的有群众居住、耕种的滩地，是滩区人民赖以生存的家园"⟩
theorem rule_4cc19201a494_41 (e : Review) :
    assess check_4cc19201a494_41 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4cc19201a494_41.term = .yes ∧
      ((e.description check_4cc19201a494_41.meaning = .yes ∧ e.usage check_4cc19201a494_41.term = .no) ∨
       (e.description check_4cc19201a494_41.meaning = .no ∧ e.usage check_4cc19201a494_41.term = .yes)) :=
  conflict_iff check_4cc19201a494_41 e
example : tests check_4cc19201a494_41 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第二十六条（节选）　本条例所称数字产业化，是指通过数字技术的市场化应用，将数字化的知识和信息转化为生产要素，推动数字产业的形成和发展。
本法规术语与完整定义的双向比对
-/
def check_377cd21f679c_26 : Rule :=
  ⟨"数字产业化", "通过数字技术的市场化应用，将数字化的知识和信息转化为生产要素，推动数字产业的形成和发展"⟩
theorem rule_377cd21f679c_26 (e : Review) :
    assess check_377cd21f679c_26 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_377cd21f679c_26.term = .yes ∧
      ((e.description check_377cd21f679c_26.meaning = .yes ∧ e.usage check_377cd21f679c_26.term = .no) ∨
       (e.description check_377cd21f679c_26.meaning = .no ∧ e.usage check_377cd21f679c_26.term = .yes)) :=
  conflict_iff check_377cd21f679c_26 e
example : tests check_377cd21f679c_26 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第三十七条（节选）　本条例所称产业数字化，是指应用数字技术和数据资源为传统产业带来的产出增加和效率提升，是数字技术与实体经济的融合，包括智慧农业、智能制造、智能建造、智慧物流、智慧文旅、数字金融、数字商贸等数字化应用。
本法规术语与完整定义的双向比对
-/
def check_377cd21f679c_37 : Rule :=
  ⟨"产业数字化", "应用数字技术和数据资源为传统产业带来的产出增加和效率提升，是数字技术与实体经济的融合，包括智慧农业、智能制造、智能建造、智慧物流、智慧文旅、数字金融、数字商贸等数字化应用"⟩
theorem rule_377cd21f679c_37 (e : Review) :
    assess check_377cd21f679c_37 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_377cd21f679c_37.term = .yes ∧
      ((e.description check_377cd21f679c_37.meaning = .yes ∧ e.usage check_377cd21f679c_37.term = .no) ∨
       (e.description check_377cd21f679c_37.meaning = .no ∧ e.usage check_377cd21f679c_37.term = .yes)) :=
  conflict_iff check_377cd21f679c_37 e
example : tests check_377cd21f679c_37 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第四十六条（节选）　本条例所称林区，是指本省行政区域内的山区、丘陵区和平原地区的国有、集体林场及成片林地。
本法规术语与完整定义的双向比对
-/
def check_af5eaa2da33e_46 : Rule :=
  ⟨"林区", "本省行政区域内的山区、丘陵区和平原地区的国有、集体林场及成片林地"⟩
theorem rule_af5eaa2da33e_46 (e : Review) :
    assess check_af5eaa2da33e_46 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_af5eaa2da33e_46.term = .yes ∧
      ((e.description check_af5eaa2da33e_46.meaning = .yes ∧ e.usage check_af5eaa2da33e_46.term = .no) ∨
       (e.description check_af5eaa2da33e_46.meaning = .no ∧ e.usage check_af5eaa2da33e_46.term = .yes)) :=
  conflict_iff check_af5eaa2da33e_46 e
example : tests check_af5eaa2da33e_46 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第四十四条（节选）　本办法所称丧事承办人，是指死者的亲属。
本法规术语与完整定义的双向比对
-/
def check_64bafba1d763_44 : Rule :=
  ⟨"丧事承办人", "死者的亲属"⟩
theorem rule_64bafba1d763_44 (e : Review) :
    assess check_64bafba1d763_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_64bafba1d763_44.term = .yes ∧
      ((e.description check_64bafba1d763_44.meaning = .yes ∧ e.usage check_64bafba1d763_44.term = .no) ∨
       (e.description check_64bafba1d763_44.meaning = .no ∧ e.usage check_64bafba1d763_44.term = .yes)) :=
  conflict_iff check_64bafba1d763_44 e
example : tests check_64bafba1d763_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第三十一条（节选）　本条例所称水文测站，是指在河流上或者流域内设立的，按一定技术标准经常收集并提供水文要素的各种水文观测现场的总称。
本法规术语与完整定义的双向比对
-/
def check_458597ad7836_31 : Rule :=
  ⟨"水文测站", "在河流上或者流域内设立的，按一定技术标准经常收集并提供水文要素的各种水文观测现场的总称"⟩
theorem rule_458597ad7836_31 (e : Review) :
    assess check_458597ad7836_31 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_458597ad7836_31.term = .yes ∧
      ((e.description check_458597ad7836_31.meaning = .yes ∧ e.usage check_458597ad7836_31.term = .no) ∨
       (e.description check_458597ad7836_31.meaning = .no ∧ e.usage check_458597ad7836_31.term = .yes)) :=
  conflict_iff check_458597ad7836_31 e
example : tests check_458597ad7836_31 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第三条（节选）　本条例所称烟草专卖品，是指卷烟、雪茄烟、烟丝、复烤烟叶、烟叶、卷烟纸、滤嘴棒、烟用丝束、烟草专用机械。
本法规术语与完整定义的双向比对
-/
def check_c80d7d012819_3 : Rule :=
  ⟨"烟草专卖品", "卷烟、雪茄烟、烟丝、复烤烟叶、烟叶、卷烟纸、滤嘴棒、烟用丝束、烟草专用机械"⟩
theorem rule_c80d7d012819_3 (e : Review) :
    assess check_c80d7d012819_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c80d7d012819_3.term = .yes ∧
      ((e.description check_c80d7d012819_3.meaning = .yes ∧ e.usage check_c80d7d012819_3.term = .no) ∨
       (e.description check_c80d7d012819_3.meaning = .no ∧ e.usage check_c80d7d012819_3.term = .yes)) :=
  conflict_iff check_c80d7d012819_3 e
example : tests check_c80d7d012819_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第二条（节选）　本条例所称科学技术进步，是指科学研究和技术开发，科学技术成果应用和推广，传统产业的技术改造，技术引进和消化、吸收、创新，高新技术及其产业发展，科学技术知识普及和提高等活动。
本法规术语与完整定义的双向比对
-/
def check_5f8c0b41b568_2 : Rule :=
  ⟨"科学技术进步", "科学研究和技术开发，科学技术成果应用和推广，传统产业的技术改造，技术引进和消化、吸收、创新，高新技术及其产业发展，科学技术知识普及和提高等活动"⟩
theorem rule_5f8c0b41b568_2 (e : Review) :
    assess check_5f8c0b41b568_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5f8c0b41b568_2.term = .yes ∧
      ((e.description check_5f8c0b41b568_2.meaning = .yes ∧ e.usage check_5f8c0b41b568_2.term = .no) ∨
       (e.description check_5f8c0b41b568_2.meaning = .no ∧ e.usage check_5f8c0b41b568_2.term = .yes)) :=
  conflict_iff check_5f8c0b41b568_2 e
example : tests check_5f8c0b41b568_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第六十三条（节选）　本条例所称粮食，是指小麦、玉米、稻谷、大豆、杂粮及其成品粮。
本法规术语与完整定义的双向比对
-/
def check_0ff8642d12ef_63 : Rule :=
  ⟨"粮食", "小麦、玉米、稻谷、大豆、杂粮及其成品粮"⟩
theorem rule_0ff8642d12ef_63 (e : Review) :
    assess check_0ff8642d12ef_63 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0ff8642d12ef_63.term = .yes ∧
      ((e.description check_0ff8642d12ef_63.meaning = .yes ∧ e.usage check_0ff8642d12ef_63.term = .no) ∨
       (e.description check_0ff8642d12ef_63.meaning = .no ∧ e.usage check_0ff8642d12ef_63.term = .yes)) :=
  conflict_iff check_0ff8642d12ef_63 e
example : tests check_0ff8642d12ef_63 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
