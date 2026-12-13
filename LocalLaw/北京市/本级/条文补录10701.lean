import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第四条（节选）　示范区应当以科学发展观为指导，服务国家自主创新战略，坚持首都城市功能定位，推进体制改革与机制创新，建设成为深化改革先行区、开放创新引领区、高端要素聚合区、创新创业集聚地、战略性新兴产业策源地和具有全球影响力的科技创新中心。
主语或事项与履行记录
-/
def check_735b9808b856_4 : Rule :=
  ⟨"示范区", .subject, "应当以科学发展观为指导，服务国家自主创新战略，坚持首都城市功能定位，推进体制改革与机制创新，建设成为深化改革先行区、开放创新引领区、高端要素聚合区、创新创业集聚地、战略性新兴产业策源地和具有全球影响力的科技创新中心"⟩
theorem rule_735b9808b856_4 (e : Evidence) :
    review check_735b9808b856_4 e = .supports ↔ e.scope check_735b9808b856_4.lead = .yes ∧
      e.subject check_735b9808b856_4.lead = .yes ∧ frameMatches check_735b9808b856_4 e = .yes ∧ e.excepted = .no ∧
      found check_735b9808b856_4 e true = true ∧ found check_735b9808b856_4 e false = false :=
  support_iff check_735b9808b856_4 e
set_option maxRecDepth 4096 in
example : tests check_735b9808b856_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第五条（节选）　示范区应当以提高自主创新能力为核心，营造创新创业和产业发展环境，创新组织模式，构建和完善以项目为载体、企业为主体、市场为导向、产学研用相结合的技术创新体系。
主语或事项与履行记录
-/
def check_735b9808b856_5 : Rule :=
  ⟨"示范区", .subject, "应当以提高自主创新能力为核心，营造创新创业和产业发展环境，创新组织模式，构建和完善以项目为载体、企业为主体、市场为导向、产学研用相结合的技术创新体系"⟩
theorem rule_735b9808b856_5 (e : Evidence) :
    review check_735b9808b856_5 e = .supports ↔ e.scope check_735b9808b856_5.lead = .yes ∧
      e.subject check_735b9808b856_5.lead = .yes ∧ frameMatches check_735b9808b856_5 e = .yes ∧ e.excepted = .no ∧
      found check_735b9808b856_5 e true = true ∧ found check_735b9808b856_5 e false = false :=
  support_iff check_735b9808b856_5 e
example : tests check_735b9808b856_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第四条（节选）　北京国际科技创新中心建设应当发挥人才第一资源作用，坚持人才引领发展的战略地位，建立符合科技创新规律和人才成长规律的人才发展体制机制，以国际化视野和标准培养、引进、使用、服务创新人才，营造尊重人才、爱护人才、公正平等、竞争择优的人才发展环境，建设高水平人才高地，让人才发挥最大效能。
主语或事项与履行记录
-/
def check_a06ed38236a5_4 : Rule :=
  ⟨"北京国际科技创新中心建设", .subject, "应当发挥人才第一资源作用，坚持人才引领发展的战略地位，建立符合科技创新规律和人才成长规律的人才发展体制机制，以国际化视野和标准培养、引进、使用、服务创新人才，营造尊重人才、爱护人才、公正平等、竞争择优的人才发展环境，建设高水平人才高地，让人才发挥最大效能"⟩
theorem rule_a06ed38236a5_4 (e : Evidence) :
    review check_a06ed38236a5_4 e = .supports ↔ e.scope check_a06ed38236a5_4.lead = .yes ∧
      e.subject check_a06ed38236a5_4.lead = .yes ∧ frameMatches check_a06ed38236a5_4 e = .yes ∧ e.excepted = .no ∧
      found check_a06ed38236a5_4 e true = true ∧ found check_a06ed38236a5_4 e false = false :=
  support_iff check_a06ed38236a5_4 e
set_option maxRecDepth 4096 in
example : tests check_a06ed38236a5_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第四十三条（节选）　城市副中心应当以数智赋能经济社会发展为重点，有机衔接市、区智慧城市建设规划，充分复用既有建设成果，推进设施联通、数据融通、平台互通、业务贯通，建设智慧城市，提升城市规划、建设、运行、治理智能化和精细化水平。
主语或事项与履行记录
-/
def check_a6bfe7439702_43 : Rule :=
  ⟨"城市副中心", .subject, "应当以数智赋能经济社会发展为重点，有机衔接市、区智慧城市建设规划，充分复用既有建设成果，推进设施联通、数据融通、平台互通、业务贯通，建设智慧城市，提升城市规划、建设、运行、治理智能化和精细化水平"⟩
theorem rule_a6bfe7439702_43 (e : Evidence) :
    review check_a6bfe7439702_43 e = .supports ↔ e.scope check_a6bfe7439702_43.lead = .yes ∧
      e.subject check_a6bfe7439702_43.lead = .yes ∧ frameMatches check_a6bfe7439702_43 e = .yes ∧ e.excepted = .no ∧
      found check_a6bfe7439702_43 e true = true ∧ found check_a6bfe7439702_43 e false = false :=
  support_iff check_a6bfe7439702_43 e
example : tests check_a6bfe7439702_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第四十五条（节选）　城市副中心应当以数字底座建设为基础，布局高速泛在的信息通讯网络，以万物互联的城市感知网络、智能高效的城市大脑、数据集成共享的基础支撑平台，构建新型智慧城市模型。
主语或事项与履行记录
-/
def check_a6bfe7439702_45 : Rule :=
  ⟨"城市副中心", .subject, "应当以数字底座建设为基础，布局高速泛在的信息通讯网络，以万物互联的城市感知网络、智能高效的城市大脑、数据集成共享的基础支撑平台，构建新型智慧城市模型"⟩
theorem rule_a6bfe7439702_45 (e : Evidence) :
    review check_a6bfe7439702_45 e = .supports ↔ e.scope check_a6bfe7439702_45.lead = .yes ∧
      e.subject check_a6bfe7439702_45.lead = .yes ∧ frameMatches check_a6bfe7439702_45 e = .yes ∧ e.excepted = .no ∧
      found check_a6bfe7439702_45 e true = true ∧ found check_a6bfe7439702_45 e false = false :=
  support_iff check_a6bfe7439702_45 e
example : tests check_a6bfe7439702_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第五十五条（节选）　城市副中心应当构建以居家养老为基础、以社区养老为依托、以机构养老为支撑、医养相结合的养老服务供给格局。
主语或事项与履行记录
-/
def check_a6bfe7439702_55 : Rule :=
  ⟨"城市副中心", .subject, "应当构建以居家养老为基础、以社区养老为依托、以机构养老为支撑、医养相结合的养老服务供给格局"⟩
theorem rule_a6bfe7439702_55 (e : Evidence) :
    review check_a6bfe7439702_55 e = .supports ↔ e.scope check_a6bfe7439702_55.lead = .yes ∧
      e.subject check_a6bfe7439702_55.lead = .yes ∧ frameMatches check_a6bfe7439702_55 e = .yes ∧ e.excepted = .no ∧
      found check_a6bfe7439702_55 e true = true ∧ found check_a6bfe7439702_55 e false = false :=
  support_iff check_a6bfe7439702_55 e
example : tests check_a6bfe7439702_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第五十七条（节选）　城市副中心应当扩大公共文化服务有效供给，推动博物馆之城、书香城市、演艺与体育休闲聚集区建设，提高公共文化体育设施的便利性、实用性，鼓励利用剧院、博物馆、图书馆、文化馆、体育馆的公共空间提供多样化公共文化服务。
主语或事项与履行记录
-/
def check_a6bfe7439702_57 : Rule :=
  ⟨"城市副中心", .subject, "应当扩大公共文化服务有效供给，推动博物馆之城、书香城市、演艺与体育休闲聚集区建设，提高公共文化体育设施的便利性、实用性，鼓励利用剧院、博物馆、图书馆、文化馆、体育馆的公共空间提供多样化公共文化服务"⟩
theorem rule_a6bfe7439702_57 (e : Evidence) :
    review check_a6bfe7439702_57 e = .supports ↔ e.scope check_a6bfe7439702_57.lead = .yes ∧
      e.subject check_a6bfe7439702_57.lead = .yes ∧ frameMatches check_a6bfe7439702_57 e = .yes ∧ e.excepted = .no ∧
      found check_a6bfe7439702_57 e true = true ∧ found check_a6bfe7439702_57 e false = false :=
  support_iff check_a6bfe7439702_57 e
example : tests check_a6bfe7439702_57 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第二十四条（节选）　本市应当以提高自主创新能力为核心，创新组织模式，构建、完善以项目为载体、企业为主体、市场为导向、产学研用相结合的技术创新体系。
主语或事项与履行记录
-/
def check_a8bf81800eda_24 : Rule :=
  ⟨"本市", .subject, "应当以提高自主创新能力为核心，创新组织模式，构建、完善以项目为载体、企业为主体、市场为导向、产学研用相结合的技术创新体系"⟩
theorem rule_a8bf81800eda_24 (e : Evidence) :
    review check_a8bf81800eda_24 e = .supports ↔ e.scope check_a8bf81800eda_24.lead = .yes ∧
      e.subject check_a8bf81800eda_24.lead = .yes ∧ frameMatches check_a8bf81800eda_24 e = .yes ∧ e.excepted = .no ∧
      found check_a8bf81800eda_24 e true = true ∧ found check_a8bf81800eda_24 e false = false :=
  support_iff check_a8bf81800eda_24 e
example : tests check_a8bf81800eda_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第三十九条（节选）　市、涉农区人民政府应当践行绿水青山就是金山银山理念，严守生态保护红线，推行河长制、林长制、田长制，实施山水林田湖草沙一体化保护和系统治理，加强生态涵养区和平原生态保护，构建首都生态屏障。
主语或事项与履行记录
-/
def check_9233738b5baf_39 : Rule :=
  ⟨"市、涉农区人民政府", .subject, "应当践行绿水青山就是金山银山理念，严守生态保护红线，推行河长制、林长制、田长制，实施山水林田湖草沙一体化保护和系统治理，加强生态涵养区和平原生态保护，构建首都生态屏障"⟩
theorem rule_9233738b5baf_39 (e : Evidence) :
    review check_9233738b5baf_39 e = .supports ↔ e.scope check_9233738b5baf_39.lead = .yes ∧
      e.subject check_9233738b5baf_39.lead = .yes ∧ frameMatches check_9233738b5baf_39 e = .yes ∧ e.excepted = .no ∧
      found check_9233738b5baf_39 e true = true ∧ found check_9233738b5baf_39 e false = false :=
  support_iff check_9233738b5baf_39 e
example : tests check_9233738b5baf_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30
原文节选
第七条（节选）　视察应当采取多种形式，兼顾不同类型单位，便于代表全面、真实地了解情况。
主语或事项与履行记录
-/
def check_18a44c7ae0a5_7 : Rule :=
  ⟨"视察", .subject, "应当采取多种形式，兼顾不同类型单位，便于代表全面、真实地了解情况"⟩
theorem rule_18a44c7ae0a5_7 (e : Evidence) :
    review check_18a44c7ae0a5_7 e = .supports ↔ e.scope check_18a44c7ae0a5_7.lead = .yes ∧
      e.subject check_18a44c7ae0a5_7.lead = .yes ∧ frameMatches check_18a44c7ae0a5_7 e = .yes ∧ e.excepted = .no ∧
      found check_18a44c7ae0a5_7 e true = true ∧ found check_18a44c7ae0a5_7 e false = false :=
  support_iff check_18a44c7ae0a5_7 e
example : tests check_18a44c7ae0a5_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第十三条（节选）　任免案应当附拟任职人员的简况、任职理由，拟免职人员的免职理由，并同时报送提请人说明情况的材料。
主语或事项与履行记录
-/
def check_95b0e28bf0f0_13 : Rule :=
  ⟨"任免案", .subject, "应当附拟任职人员的简况、任职理由，拟免职人员的免职理由，并同时报送提请人说明情况的材料"⟩
theorem rule_95b0e28bf0f0_13 (e : Evidence) :
    review check_95b0e28bf0f0_13 e = .supports ↔ e.scope check_95b0e28bf0f0_13.lead = .yes ∧
      e.subject check_95b0e28bf0f0_13.lead = .yes ∧ frameMatches check_95b0e28bf0f0_13 e = .yes ∧ e.excepted = .no ∧
      found check_95b0e28bf0f0_13 e true = true ∧ found check_95b0e28bf0f0_13 e false = false :=
  support_iff check_95b0e28bf0f0_13 e
example : tests check_95b0e28bf0f0_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第十五条（节选）　提请人或者其委托的人员对审议中提出的问题，应当予以说明。
主语或事项与履行记录
-/
def check_95b0e28bf0f0_15 : Rule :=
  ⟨"提请人或者其委托的人员对审议中提出的问题，", .subject, "应当予以说明"⟩
theorem rule_95b0e28bf0f0_15 (e : Evidence) :
    review check_95b0e28bf0f0_15 e = .supports ↔ e.scope check_95b0e28bf0f0_15.lead = .yes ∧
      e.subject check_95b0e28bf0f0_15.lead = .yes ∧ frameMatches check_95b0e28bf0f0_15 e = .yes ∧ e.excepted = .no ∧
      found check_95b0e28bf0f0_15 e true = true ∧ found check_95b0e28bf0f0_15 e false = false :=
  support_iff check_95b0e28bf0f0_15 e
example : tests check_95b0e28bf0f0_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第三条（节选）　市人大常委会讨论、决定重大事项，应当坚持党的领导、人民当家作主、依法治国有机统一，坚持民主集中制，围绕国家和本市工作大局，依法行使职权，维护人民群众的根本利益。
主语或事项与履行记录
-/
def check_e3ac9ceea7c0_3 : Rule :=
  ⟨"市人大常委会讨论、决定重大事项，", .subject, "应当坚持党的领导、人民当家作主、依法治国有机统一，坚持民主集中制，围绕国家和本市工作大局，依法行使职权，维护人民群众的根本利益"⟩
theorem rule_e3ac9ceea7c0_3 (e : Evidence) :
    review check_e3ac9ceea7c0_3 e = .supports ↔ e.scope check_e3ac9ceea7c0_3.lead = .yes ∧
      e.subject check_e3ac9ceea7c0_3.lead = .yes ∧ frameMatches check_e3ac9ceea7c0_3 e = .yes ∧ e.excepted = .no ∧
      found check_e3ac9ceea7c0_3 e true = true ∧ found check_e3ac9ceea7c0_3 e false = false :=
  support_iff check_e3ac9ceea7c0_3 e
example : tests check_e3ac9ceea7c0_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第四十二条（节选）　常务委员会组成人员在常务委员会会议上的发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_69b9fa6a7fff_42 : Rule :=
  ⟨"常务委员会组成人员在常务委员会会议上的发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_69b9fa6a7fff_42 (e : Evidence) :
    review check_69b9fa6a7fff_42 e = .supports ↔ e.scope check_69b9fa6a7fff_42.lead = .yes ∧
      e.subject check_69b9fa6a7fff_42.lead = .yes ∧ frameMatches check_69b9fa6a7fff_42 e = .yes ∧ e.excepted = .no ∧
      found check_69b9fa6a7fff_42 e true = true ∧ found check_69b9fa6a7fff_42 e false = false :=
  support_iff check_69b9fa6a7fff_42 e
example : tests check_69b9fa6a7fff_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第二十九条（节选）　经许可跨越、穿越公路修建桥梁、渡槽或者架设、埋设管线等设施，以及在公路用地范围内架设、埋设管线、电缆等设施的，所修建的桥梁、渡槽或者架设、埋设的设施应当与路面保持规定的安全距离。
前件与履行记录
-/
def check_45c91a7b44e6_29 : Rule :=
  ⟨"经许可跨越、穿越公路修建桥梁、渡槽或者架设、埋设管线等设施，以及在公路用地范围内架设、埋设管线、电缆等设施的，所修建的桥梁、渡槽或者架设、埋设的设施", .condition, "应当与路面保持规定的安全距离"⟩
theorem rule_45c91a7b44e6_29 (e : Evidence) :
    review check_45c91a7b44e6_29 e = .supports ↔ e.scope check_45c91a7b44e6_29.lead = .yes ∧
      e.subject check_45c91a7b44e6_29.lead = .yes ∧ frameMatches check_45c91a7b44e6_29 e = .yes ∧ e.excepted = .no ∧
      found check_45c91a7b44e6_29 e true = true ∧ found check_45c91a7b44e6_29 e false = false :=
  support_iff check_45c91a7b44e6_29 e
example : tests check_45c91a7b44e6_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第十八条（节选）　区养老服务指导中心是养老服务综合管理平台，应当在承担兜底保障性养老服务职能的基础上，拓展和强化区域养老服务资源整合、养老信息综合平台建设、养老服务示范引导、养老行业监管指导等综合功能。
主语或事项与履行记录
-/
def check_a5d1e412c3da_18 : Rule :=
  ⟨"区养老服务指导中心是养老服务综合管理平台，", .subject, "应当在承担兜底保障性养老服务职能的基础上，拓展和强化区域养老服务资源整合、养老信息综合平台建设、养老服务示范引导、养老行业监管指导等综合功能"⟩
theorem rule_a5d1e412c3da_18 (e : Evidence) :
    review check_a5d1e412c3da_18 e = .supports ↔ e.scope check_a5d1e412c3da_18.lead = .yes ∧
      e.subject check_a5d1e412c3da_18.lead = .yes ∧ frameMatches check_a5d1e412c3da_18 e = .yes ∧ e.excepted = .no ∧
      found check_a5d1e412c3da_18 e true = true ∧ found check_a5d1e412c3da_18 e false = false :=
  support_iff check_a5d1e412c3da_18 e
example : tests check_a5d1e412c3da_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第二十八条（节选）　合作股东转让股份应当变更股权证书和合作股东名册。
主语或事项与履行记录
-/
def check_60370634f57d_28 : Rule :=
  ⟨"合作股东转让股份", .subject, "应当变更股权证书和合作股东名册"⟩
theorem rule_60370634f57d_28 (e : Evidence) :
    review check_60370634f57d_28 e = .supports ↔ e.scope check_60370634f57d_28.lead = .yes ∧
      e.subject check_60370634f57d_28.lead = .yes ∧ frameMatches check_60370634f57d_28 e = .yes ∧ e.excepted = .no ∧
      found check_60370634f57d_28 e true = true ∧ found check_60370634f57d_28 e false = false :=
  support_iff check_60370634f57d_28 e
example : tests check_60370634f57d_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第四十八条（节选）　企业合并，应当由合并各方签订合并协议。
主语或事项与履行记录
-/
def check_60370634f57d_48 : Rule :=
  ⟨"企业合并，", .subject, "应当由合并各方签订合并协议"⟩
theorem rule_60370634f57d_48 (e : Evidence) :
    review check_60370634f57d_48 e = .supports ↔ e.scope check_60370634f57d_48.lead = .yes ∧
      e.subject check_60370634f57d_48.lead = .yes ∧ frameMatches check_60370634f57d_48 e = .yes ∧ e.excepted = .no ∧
      found check_60370634f57d_48 e true = true ∧ found check_60370634f57d_48 e false = false :=
  support_iff check_60370634f57d_48 e
example : tests check_60370634f57d_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第二十七条（节选）　乡联社、村合作社年终收益分配，应当结清全年的收入和支出，清理财务和债权、债务，兑现承包合同。
主语或事项与履行记录
-/
def check_e89f1cef2b5d_27 : Rule :=
  ⟨"乡联社、村合作社年终收益分配，", .subject, "应当结清全年的收入和支出，清理财务和债权、债务，兑现承包合同"⟩
theorem rule_e89f1cef2b5d_27 (e : Evidence) :
    review check_e89f1cef2b5d_27 e = .supports ↔ e.scope check_e89f1cef2b5d_27.lead = .yes ∧
      e.subject check_e89f1cef2b5d_27.lead = .yes ∧ frameMatches check_e89f1cef2b5d_27 e = .yes ∧ e.excepted = .no ∧
      found check_e89f1cef2b5d_27 e true = true ∧ found check_e89f1cef2b5d_27 e false = false :=
  support_iff check_e89f1cef2b5d_27 e
example : tests check_e89f1cef2b5d_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第八条（节选）　制定地方性法规应当从实际出发，适应经济社会发展和全面深化改革的要求，遵循和把握客观规律，突出地方特色，增强立法的针对性、适用性和可操作性。
主语或事项与履行记录
-/
def check_8d2ac0144783_8 : Rule :=
  ⟨"制定地方性法规", .subject, "应当从实际出发，适应经济社会发展和全面深化改革的要求，遵循和把握客观规律，突出地方特色，增强立法的针对性、适用性和可操作性"⟩
theorem rule_8d2ac0144783_8 (e : Evidence) :
    review check_8d2ac0144783_8 e = .supports ↔ e.scope check_8d2ac0144783_8.lead = .yes ∧
      e.subject check_8d2ac0144783_8.lead = .yes ∧ frameMatches check_8d2ac0144783_8 e = .yes ∧ e.excepted = .no ∧
      found check_8d2ac0144783_8 e true = true ∧ found check_8d2ac0144783_8 e false = false :=
  support_iff check_8d2ac0144783_8 e
example : tests check_8d2ac0144783_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第九条（节选）　制定地方性法规应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
主语或事项与履行记录
-/
def check_8d2ac0144783_9 : Rule :=
  ⟨"制定地方性法规", .subject, "应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_8d2ac0144783_9 (e : Evidence) :
    review check_8d2ac0144783_9 e = .supports ↔ e.scope check_8d2ac0144783_9.lead = .yes ∧
      e.subject check_8d2ac0144783_9.lead = .yes ∧ frameMatches check_8d2ac0144783_9 e = .yes ∧ e.excepted = .no ∧
      found check_8d2ac0144783_9 e true = true ∧ found check_8d2ac0144783_9 e false = false :=
  support_iff check_8d2ac0144783_9 e
example : tests check_8d2ac0144783_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第二十五条（节选）　选区的划分，应当便于选民参加选举活动和选举的组织工作，便于选民了解代表，以及便于代表联系选民和接受选民的监督。
主语或事项与履行记录
-/
def check_ca5e1d356da0_25 : Rule :=
  ⟨"选区的划分，", .subject, "应当便于选民参加选举活动和选举的组织工作，便于选民了解代表，以及便于代表联系选民和接受选民的监督"⟩
theorem rule_ca5e1d356da0_25 (e : Evidence) :
    review check_ca5e1d356da0_25 e = .supports ↔ e.scope check_ca5e1d356da0_25.lead = .yes ∧
      e.subject check_ca5e1d356da0_25.lead = .yes ∧ frameMatches check_ca5e1d356da0_25 e = .yes ∧ e.excepted = .no ∧
      found check_ca5e1d356da0_25 e true = true ∧ found check_ca5e1d356da0_25 e false = false :=
  support_iff check_ca5e1d356da0_25 e
example : tests check_ca5e1d356da0_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文节选
第十四条（节选）　制定城乡建设详细规划，应当在古树群周围划出一定的建设控制地带，保护古树群的生长环境和风貌。
主语或事项与履行记录
-/
def check_f821c3e47422_14 : Rule :=
  ⟨"制定城乡建设详细规划，", .subject, "应当在古树群周围划出一定的建设控制地带，保护古树群的生长环境和风貌"⟩
theorem rule_f821c3e47422_14 (e : Evidence) :
    review check_f821c3e47422_14 e = .supports ↔ e.scope check_f821c3e47422_14.lead = .yes ∧
      e.subject check_f821c3e47422_14.lead = .yes ∧ frameMatches check_f821c3e47422_14 e = .yes ∧ e.excepted = .no ∧
      found check_f821c3e47422_14 e true = true ∧ found check_f821c3e47422_14 e false = false :=
  support_iff check_f821c3e47422_14 e
example : tests check_f821c3e47422_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第四条（节选）　常务委员会行使监督职权，应当围绕党和国家工作大局，以经济建设为中心，坚持改革开放，贯彻新发展理念，落实北京城市战略定位，推动首都高质量发展，服务全面建设社会主义现代化国家、以中国式现代化全面推进中华民族伟大复兴。
主语或事项与履行记录
-/
def check_40a96db71e92_4 : Rule :=
  ⟨"常务委员会行使监督职权，", .subject, "应当围绕党和国家工作大局，以经济建设为中心，坚持改革开放，贯彻新发展理念，落实北京城市战略定位，推动首都高质量发展，服务全面建设社会主义现代化国家、以中国式现代化全面推进中华民族伟大复兴"⟩
theorem rule_40a96db71e92_4 (e : Evidence) :
    review check_40a96db71e92_4 e = .supports ↔ e.scope check_40a96db71e92_4.lead = .yes ∧
      e.subject check_40a96db71e92_4.lead = .yes ∧ frameMatches check_40a96db71e92_4 e = .yes ∧ e.excepted = .no ∧
      found check_40a96db71e92_4 e true = true ∧ found check_40a96db71e92_4 e false = false :=
  support_iff check_40a96db71e92_4 e
example : tests check_40a96db71e92_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第七十三条（节选）　本级人民政府及其有关部门、监察委员会、人民法院、人民检察院的负责人应当到会，听取意见，回答询问。
主语或事项与履行记录
-/
def check_40a96db71e92_73 : Rule :=
  ⟨"本级人民政府及其有关部门、监察委员会、人民法院、人民检察院的负责人", .subject, "应当到会，听取意见，回答询问"⟩
theorem rule_40a96db71e92_73 (e : Evidence) :
    review check_40a96db71e92_73 e = .supports ↔ e.scope check_40a96db71e92_73.lead = .yes ∧
      e.subject check_40a96db71e92_73.lead = .yes ∧ frameMatches check_40a96db71e92_73 e = .yes ∧ e.excepted = .no ∧
      found check_40a96db71e92_73 e true = true ∧ found check_40a96db71e92_73 e false = false :=
  support_iff check_40a96db71e92_73 e
example : tests check_40a96db71e92_73 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第三十四条（节选）　本市有条件的图书馆应当加强与国家图书馆和中央在京单位图书馆的联系，参加全国数字图书馆网络化建设，在文献信息资源的采购与交换、图书借阅、数据库建设等方面，主动开展协作和服务，逐步实现在本市行政区域内的各级、各类图书馆文献信息资源共享。
主语或事项与履行记录
-/
def check_f4d13b260f20_34 : Rule :=
  ⟨"本市有条件的图书馆", .subject, "应当加强与国家图书馆和中央在京单位图书馆的联系，参加全国数字图书馆网络化建设，在文献信息资源的采购与交换、图书借阅、数据库建设等方面，主动开展协作和服务，逐步实现在本市行政区域内的各级、各类图书馆文献信息资源共享"⟩
theorem rule_f4d13b260f20_34 (e : Evidence) :
    review check_f4d13b260f20_34 e = .supports ↔ e.scope check_f4d13b260f20_34.lead = .yes ∧
      e.subject check_f4d13b260f20_34.lead = .yes ∧ frameMatches check_f4d13b260f20_34 e = .yes ∧ e.excepted = .no ∧
      found check_f4d13b260f20_34 e true = true ∧ found check_f4d13b260f20_34 e false = false :=
  support_iff check_f4d13b260f20_34 e
example : tests check_f4d13b260f20_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第二十三条（节选）　特许经营者向公众提供产品或者服务的价格应当执行由价格主管部门制定的政府定价或者政府指导价。
主语或事项与履行记录
-/
def check_fa34ceb6e8d4_23 : Rule :=
  ⟨"特许经营者向公众提供产品或者服务的价格", .subject, "应当执行由价格主管部门制定的政府定价或者政府指导价"⟩
theorem rule_fa34ceb6e8d4_23 (e : Evidence) :
    review check_fa34ceb6e8d4_23 e = .supports ↔ e.scope check_fa34ceb6e8d4_23.lead = .yes ∧
      e.subject check_fa34ceb6e8d4_23.lead = .yes ∧ frameMatches check_fa34ceb6e8d4_23 e = .yes ∧ e.excepted = .no ∧
      found check_fa34ceb6e8d4_23 e true = true ∧ found check_fa34ceb6e8d4_23 e false = false :=
  support_iff check_fa34ceb6e8d4_23 e
example : tests check_fa34ceb6e8d4_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第五条（节选）　大气污染防治，应当以降低大气中的细颗粒物浓度为重点，实施多种污染物协同控制，坚持从源头到末端全过程控制污染物排放，严格排放标准，实行污染物排放总量和浓度控制，加快削减排放总量。
主语或事项与履行记录
-/
def check_070b03337fb1_5 : Rule :=
  ⟨"大气污染防治，", .subject, "应当以降低大气中的细颗粒物浓度为重点，实施多种污染物协同控制，坚持从源头到末端全过程控制污染物排放，严格排放标准，实行污染物排放总量和浓度控制，加快削减排放总量"⟩
theorem rule_070b03337fb1_5 (e : Evidence) :
    review check_070b03337fb1_5 e = .supports ↔ e.scope check_070b03337fb1_5.lead = .yes ∧
      e.subject check_070b03337fb1_5.lead = .yes ∧ frameMatches check_070b03337fb1_5 e = .yes ∧ e.excepted = .no ∧
      found check_070b03337fb1_5 e true = true ∧ found check_070b03337fb1_5 e false = false :=
  support_iff check_070b03337fb1_5 e
example : tests check_070b03337fb1_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市实施《中华人民共和国国家通用语言文字法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97
原文节选
第八条（节选）　本市各级广播电台、电视台应当以普通话作为播音、主持、采访基本用语。
主语或事项与履行记录
-/
def check_99d9be40e227_8 : Rule :=
  ⟨"本市各级广播电台、电视台", .subject, "应当以普通话作为播音、主持、采访基本用语"⟩
theorem rule_99d9be40e227_8 (e : Evidence) :
    review check_99d9be40e227_8 e = .supports ↔ e.scope check_99d9be40e227_8.lead = .yes ∧
      e.subject check_99d9be40e227_8.lead = .yes ∧ frameMatches check_99d9be40e227_8 e = .yes ∧ e.excepted = .no ∧
      found check_99d9be40e227_8 e true = true ∧ found check_99d9be40e227_8 e false = false :=
  support_iff check_99d9be40e227_8 e
example : tests check_99d9be40e227_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市实施《中华人民共和国国家通用语言文字法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97
原文节选
第十一条（节选）　公共服务行业的名称牌、指示牌、标志牌、招牌、公文、印章、票据、报表、说明书、电子屏幕、广告、宣传材料等，应当以规范汉字为基本服务用字。
主语或事项与履行记录
-/
def check_99d9be40e227_11 : Rule :=
  ⟨"公共服务行业的名称牌、指示牌、标志牌、招牌、公文、印章、票据、报表、说明书、电子屏幕、广告、宣传材料等，", .subject, "应当以规范汉字为基本服务用字"⟩
theorem rule_99d9be40e227_11 (e : Evidence) :
    review check_99d9be40e227_11 e = .supports ↔ e.scope check_99d9be40e227_11.lead = .yes ∧
      e.subject check_99d9be40e227_11.lead = .yes ∧ frameMatches check_99d9be40e227_11 e = .yes ∧ e.excepted = .no ∧
      found check_99d9be40e227_11 e true = true ∧ found check_99d9be40e227_11 e false = false :=
  support_iff check_99d9be40e227_11 e
example : tests check_99d9be40e227_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市实施《中华人民共和国国家通用语言文字法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97
原文节选
第十三条（节选）　企业名称、商品名称以及广告应当以国家通用语言文字为基本用语用字。
主语或事项与履行记录
-/
def check_99d9be40e227_13 : Rule :=
  ⟨"企业名称、商品名称以及广告", .subject, "应当以国家通用语言文字为基本用语用字"⟩
theorem rule_99d9be40e227_13 (e : Evidence) :
    review check_99d9be40e227_13 e = .supports ↔ e.scope check_99d9be40e227_13.lead = .yes ∧
      e.subject check_99d9be40e227_13.lead = .yes ∧ frameMatches check_99d9be40e227_13 e = .yes ∧ e.excepted = .no ∧
      found check_99d9be40e227_13 e true = true ∧ found check_99d9be40e227_13 e false = false :=
  support_iff check_99d9be40e227_13 e
example : tests check_99d9be40e227_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第十九条（节选）　市有关主管部门制订的本专业档案管理的业务标准和技术规范，应当经市档案行政管理部门审核批准后实施。
主语或事项与履行记录
-/
def check_0a6927abf77a_19 : Rule :=
  ⟨"市有关主管部门制订的本专业档案管理的业务标准和技术规范，", .subject, "应当经市档案行政管理部门审核批准后实施"⟩
theorem rule_0a6927abf77a_19 (e : Evidence) :
    review check_0a6927abf77a_19 e = .supports ↔ e.scope check_0a6927abf77a_19.lead = .yes ∧
      e.subject check_0a6927abf77a_19.lead = .yes ∧ frameMatches check_0a6927abf77a_19 e = .yes ∧ e.excepted = .no ∧
      found check_0a6927abf77a_19 e true = true ∧ found check_0a6927abf77a_19 e false = false :=
  support_iff check_0a6927abf77a_19 e
example : tests check_0a6927abf77a_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第十三条（节选）　本市应当合理开发、利用地表水和地下水，充分利用雨水和再生水，优先保障城乡居民生活用水，统筹兼顾生态环境、工业、农业用水。
主语或事项与履行记录
-/
def check_2799126a165f_13 : Rule :=
  ⟨"本市", .subject, "应当合理开发、利用地表水和地下水，充分利用雨水和再生水，优先保障城乡居民生活用水，统筹兼顾生态环境、工业、农业用水"⟩
theorem rule_2799126a165f_13 (e : Evidence) :
    review check_2799126a165f_13 e = .supports ↔ e.scope check_2799126a165f_13.lead = .yes ∧
      e.subject check_2799126a165f_13.lead = .yes ∧ frameMatches check_2799126a165f_13 e = .yes ∧ e.excepted = .no ∧
      found check_2799126a165f_13 e true = true ∧ found check_2799126a165f_13 e false = false :=
  support_iff check_2799126a165f_13 e
example : tests check_2799126a165f_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第四十一条（节选）　取水应当计量，按量收取水资源费。
主语或事项与履行记录
-/
def check_2799126a165f_41 : Rule :=
  ⟨"取水", .subject, "应当计量，按量收取水资源费"⟩
theorem rule_2799126a165f_41 (e : Evidence) :
    review check_2799126a165f_41 e = .supports ↔ e.scope check_2799126a165f_41.lead = .yes ∧
      e.subject check_2799126a165f_41.lead = .yes ∧ frameMatches check_2799126a165f_41 e = .yes ∧ e.excepted = .no ∧
      found check_2799126a165f_41 e true = true ∧ found check_2799126a165f_41 e false = false :=
  support_iff check_2799126a165f_41 e
example : tests check_2799126a165f_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7
原文节选
第二条（节选）　全社会都应当关心和支持红十字事业。
主语或事项与履行记录
-/
def check_660db7bdec4b_2 : Rule :=
  ⟨"全社会都", .subject, "应当关心和支持红十字事业"⟩
theorem rule_660db7bdec4b_2 (e : Evidence) :
    review check_660db7bdec4b_2 e = .supports ↔ e.scope check_660db7bdec4b_2.lead = .yes ∧
      e.subject check_660db7bdec4b_2.lead = .yes ∧ frameMatches check_660db7bdec4b_2 e = .yes ∧ e.excepted = .no ∧
      found check_660db7bdec4b_2 e true = true ∧ found check_660db7bdec4b_2 e false = false :=
  support_iff check_660db7bdec4b_2 e
example : tests check_660db7bdec4b_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第二十四条（节选）　场地与道路驾驶培训、考试，应当在符合规定条件的机动车考试场进行。
主语或事项与履行记录
-/
def check_b63be49b9f98_24 : Rule :=
  ⟨"场地与道路驾驶培训、考试，", .subject, "应当在符合规定条件的机动车考试场进行"⟩
theorem rule_b63be49b9f98_24 (e : Evidence) :
    review check_b63be49b9f98_24 e = .supports ↔ e.scope check_b63be49b9f98_24.lead = .yes ∧
      e.subject check_b63be49b9f98_24.lead = .yes ∧ frameMatches check_b63be49b9f98_24 e = .yes ∧ e.excepted = .no ∧
      found check_b63be49b9f98_24 e true = true ∧ found check_b63be49b9f98_24 e false = false :=
  support_iff check_b63be49b9f98_24 e
example : tests check_b63be49b9f98_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第十二条（节选）　防洪应当保护、扩大林草植被，加强水土保持，充分利用砂石坑回补地下水。
主语或事项与履行记录
-/
def check_48a8b1488034_12 : Rule :=
  ⟨"防洪", .subject, "应当保护、扩大林草植被，加强水土保持，充分利用砂石坑回补地下水"⟩
theorem rule_48a8b1488034_12 (e : Evidence) :
    review check_48a8b1488034_12 e = .supports ↔ e.scope check_48a8b1488034_12.lead = .yes ∧
      e.subject check_48a8b1488034_12.lead = .yes ∧ frameMatches check_48a8b1488034_12 e = .yes ∧ e.excepted = .no ∧
      found check_48a8b1488034_12 e true = true ∧ found check_48a8b1488034_12 e false = false :=
  support_iff check_48a8b1488034_12 e
example : tests check_48a8b1488034_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第二十二条（节选）　病险水库应当限制蓄水或者停止蓄水。
主语或事项与履行记录
-/
def check_48a8b1488034_22 : Rule :=
  ⟨"病险水库", .subject, "应当限制蓄水或者停止蓄水"⟩
theorem rule_48a8b1488034_22 (e : Evidence) :
    review check_48a8b1488034_22 e = .supports ↔ e.scope check_48a8b1488034_22.lead = .yes ∧
      e.subject check_48a8b1488034_22.lead = .yes ∧ frameMatches check_48a8b1488034_22 e = .yes ∧ e.excepted = .no ∧
      found check_48a8b1488034_22 e true = true ∧ found check_48a8b1488034_22 e false = false :=
  support_iff check_48a8b1488034_22 e
example : tests check_48a8b1488034_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第三十一条（节选）　以有清真饮食习惯的少数民族公民为主要服务对象的国有饮食、副食、食品经营网点，应当坚持其服务方向。
主语或事项与履行记录
-/
def check_3a418b23f3a3_31 : Rule :=
  ⟨"以有清真饮食习惯的少数民族公民为主要服务对象的国有饮食、副食、食品经营网点，", .subject, "应当坚持其服务方向"⟩
theorem rule_3a418b23f3a3_31 (e : Evidence) :
    review check_3a418b23f3a3_31 e = .supports ↔ e.scope check_3a418b23f3a3_31.lead = .yes ∧
      e.subject check_3a418b23f3a3_31.lead = .yes ∧ frameMatches check_3a418b23f3a3_31 e = .yes ∧ e.excepted = .no ∧
      found check_3a418b23f3a3_31 e true = true ∧ found check_3a418b23f3a3_31 e false = false :=
  support_iff check_3a418b23f3a3_31 e
example : tests check_3a418b23f3a3_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第十三条（节选）　公民应当积极践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德。
主语或事项与履行记录
-/
def check_f169fc7964b5_13 : Rule :=
  ⟨"公民", .subject, "应当积极践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德"⟩
theorem rule_f169fc7964b5_13 (e : Evidence) :
    review check_f169fc7964b5_13 e = .supports ↔ e.scope check_f169fc7964b5_13.lead = .yes ∧
      e.subject check_f169fc7964b5_13.lead = .yes ∧ frameMatches check_f169fc7964b5_13 e = .yes ∧ e.excepted = .no ∧
      found check_f169fc7964b5_13 e true = true ∧ found check_f169fc7964b5_13 e false = false :=
  support_iff check_f169fc7964b5_13 e
set_option maxRecDepth 4096 in
example : tests check_f169fc7964b5_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第五十二条（节选）　旅行社应当与旅游者签订一日游包价旅游合同。
主语或事项与履行记录
-/
def check_4c578a87a59e_52 : Rule :=
  ⟨"旅行社", .subject, "应当与旅游者签订一日游包价旅游合同"⟩
theorem rule_4c578a87a59e_52 (e : Evidence) :
    review check_4c578a87a59e_52 e = .supports ↔ e.scope check_4c578a87a59e_52.lead = .yes ∧
      e.subject check_4c578a87a59e_52.lead = .yes ∧ frameMatches check_4c578a87a59e_52 e = .yes ∧ e.excepted = .no ∧
      found check_4c578a87a59e_52 e true = true ∧ found check_4c578a87a59e_52 e false = false :=
  support_iff check_4c578a87a59e_52 e
example : tests check_4c578a87a59e_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第三十三条（节选）　水政监督检查人员开展水土保持监督执法，应当统一着装、佩戴统一标志，出示行政执法证件。
主语或事项与履行记录
-/
def check_59c897e1fced_33 : Rule :=
  ⟨"水政监督检查人员开展水土保持监督执法，", .subject, "应当统一着装、佩戴统一标志，出示行政执法证件"⟩
theorem rule_59c897e1fced_33 (e : Evidence) :
    review check_59c897e1fced_33 e = .supports ↔ e.scope check_59c897e1fced_33.lead = .yes ∧
      e.subject check_59c897e1fced_33.lead = .yes ∧ frameMatches check_59c897e1fced_33 e = .yes ∧ e.excepted = .no ∧
      found check_59c897e1fced_33 e true = true ∧ found check_59c897e1fced_33 e false = false :=
  support_iff check_59c897e1fced_33 e
example : tests check_59c897e1fced_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第三十三条（节选）　建设工业园区，应当配套建设废水集中处理设施。
主语或事项与履行记录
-/
def check_c07088b7d566_33 : Rule :=
  ⟨"建设工业园区，", .subject, "应当配套建设废水集中处理设施"⟩
theorem rule_c07088b7d566_33 (e : Evidence) :
    review check_c07088b7d566_33 e = .supports ↔ e.scope check_c07088b7d566_33.lead = .yes ∧
      e.subject check_c07088b7d566_33.lead = .yes ∧ frameMatches check_c07088b7d566_33 e = .yes ∧ e.excepted = .no ∧
      found check_c07088b7d566_33 e true = true ∧ found check_c07088b7d566_33 e false = false :=
  support_iff check_c07088b7d566_33 e
example : tests check_c07088b7d566_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第三十六条（节选）　城镇污水应当集中处理。
主语或事项与履行记录
-/
def check_c07088b7d566_36 : Rule :=
  ⟨"城镇污水", .subject, "应当集中处理"⟩
theorem rule_c07088b7d566_36 (e : Evidence) :
    review check_c07088b7d566_36 e = .supports ↔ e.scope check_c07088b7d566_36.lead = .yes ∧
      e.subject check_c07088b7d566_36.lead = .yes ∧ frameMatches check_c07088b7d566_36 e = .yes ∧ e.excepted = .no ∧
      found check_c07088b7d566_36 e true = true ∧ found check_c07088b7d566_36 e false = false :=
  support_iff check_c07088b7d566_36 e
example : tests check_c07088b7d566_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第二十四条（节选）　本市建设领域的工程测量，与房屋产权、产籍相关的房屋面积的测量，水利、能源、交通、通信、资源开发和其他领域的工程测量，应当按照国家和本市有关测量技术规范进行。
主语或事项与履行记录
-/
def check_c48ba73bd3a9_24 : Rule :=
  ⟨"本市建设领域的工程测量，与房屋产权、产籍相关的房屋面积的测量，水利、能源、交通、通信、资源开发和其他领域的工程测量，", .subject, "应当按照国家和本市有关测量技术规范进行"⟩
theorem rule_c48ba73bd3a9_24 (e : Evidence) :
    review check_c48ba73bd3a9_24 e = .supports ↔ e.scope check_c48ba73bd3a9_24.lead = .yes ∧
      e.subject check_c48ba73bd3a9_24.lead = .yes ∧ frameMatches check_c48ba73bd3a9_24 e = .yes ∧ e.excepted = .no ∧
      found check_c48ba73bd3a9_24 e true = true ∧ found check_c48ba73bd3a9_24 e false = false :=
  support_iff check_c48ba73bd3a9_24 e
example : tests check_c48ba73bd3a9_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第二十一条（节选）　在城市地区新建建筑，应当建设一级、二级耐火等级建筑，控制建设三级耐火等级建筑，严格限制建设四级耐火等级建筑。
主语或事项与履行记录
-/
def check_e9ae54ac125c_21 : Rule :=
  ⟨"在城市地区新建建筑，", .subject, "应当建设一级、二级耐火等级建筑，控制建设三级耐火等级建筑，严格限制建设四级耐火等级建筑"⟩
theorem rule_e9ae54ac125c_21 (e : Evidence) :
    review check_e9ae54ac125c_21 e = .supports ↔ e.scope check_e9ae54ac125c_21.lead = .yes ∧
      e.subject check_e9ae54ac125c_21.lead = .yes ∧ frameMatches check_e9ae54ac125c_21 e = .yes ∧ e.excepted = .no ∧
      found check_e9ae54ac125c_21 e true = true ∧ found check_e9ae54ac125c_21 e false = false :=
  support_iff check_e9ae54ac125c_21 e
example : tests check_e9ae54ac125c_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第二十六条（节选）　水务部门在保障生活用水的前提下，应当合理调配水资源，充分利用雨洪水和再生水，维持湿地自然保护区、湿地公园和湿地自然保护小区的基本生态用水，维护湿地生态系统。
主语或事项与履行记录
-/
def check_89753a224609_26 : Rule :=
  ⟨"水务部门在保障生活用水的前提下，", .subject, "应当合理调配水资源，充分利用雨洪水和再生水，维持湿地自然保护区、湿地公园和湿地自然保护小区的基本生态用水，维护湿地生态系统"⟩
theorem rule_89753a224609_26 (e : Evidence) :
    review check_89753a224609_26 e = .supports ↔ e.scope check_89753a224609_26.lead = .yes ∧
      e.subject check_89753a224609_26.lead = .yes ∧ frameMatches check_89753a224609_26 e = .yes ∧ e.excepted = .no ∧
      found check_89753a224609_26 e true = true ∧ found check_89753a224609_26 e false = false :=
  support_iff check_89753a224609_26 e
example : tests check_89753a224609_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第三十一条（节选）　市人民政府有关部门、有关区人民政府应当挖掘生态涵养区文化资源价值，推动建设长城文化带、西山永定河文化带，保护文物古迹和历史文化名镇、名村、传统村落及工业遗存，建设红色革命教育基地，打造精品旅游线路，促进文化、旅游、生态等产业融合发展。
主语或事项与履行记录
-/
def check_3c0366df0d92_31 : Rule :=
  ⟨"市人民政府有关部门、有关区人民政府", .subject, "应当挖掘生态涵养区文化资源价值，推动建设长城文化带、西山永定河文化带，保护文物古迹和历史文化名镇、名村、传统村落及工业遗存，建设红色革命教育基地，打造精品旅游线路，促进文化、旅游、生态等产业融合发展"⟩
theorem rule_3c0366df0d92_31 (e : Evidence) :
    review check_3c0366df0d92_31 e = .supports ↔ e.scope check_3c0366df0d92_31.lead = .yes ∧
      e.subject check_3c0366df0d92_31.lead = .yes ∧ frameMatches check_3c0366df0d92_31 e = .yes ∧ e.excepted = .no ∧
      found check_3c0366df0d92_31 e true = true ∧ found check_3c0366df0d92_31 e false = false :=
  support_iff check_3c0366df0d92_31 e
example : tests check_3c0366df0d92_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第十条（节选）　种质资源保护与利用应当坚持基础性、公益性定位，遵循保护优先、高效利用，政府支持、多元参与的原则，建立健全鉴定评价体系。
主语或事项与履行记录
-/
def check_ea7d5f1b9db0_10 : Rule :=
  ⟨"种质资源保护与利用", .subject, "应当坚持基础性、公益性定位，遵循保护优先、高效利用，政府支持、多元参与的原则，建立健全鉴定评价体系"⟩
theorem rule_ea7d5f1b9db0_10 (e : Evidence) :
    review check_ea7d5f1b9db0_10 e = .supports ↔ e.scope check_ea7d5f1b9db0_10.lead = .yes ∧
      e.subject check_ea7d5f1b9db0_10.lead = .yes ∧ frameMatches check_ea7d5f1b9db0_10 e = .yes ∧ e.excepted = .no ∧
      found check_ea7d5f1b9db0_10 e true = true ∧ found check_ea7d5f1b9db0_10 e false = false :=
  support_iff check_ea7d5f1b9db0_10 e
example : tests check_ea7d5f1b9db0_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第六条（节选）　国家机关、企业事业单位和其他组织以及个体工商户和个人等统计调查对象，应当依照法律法规和统计调查制度的规定，真实、准确、完整、及时地提供统计调查所需资料。
主语或事项与履行记录
-/
def check_a87a2afb3323_6 : Rule :=
  ⟨"国家机关、企业事业单位和其他组织以及个体工商户和个人等统计调查对象，", .subject, "应当依照法律法规和统计调查制度的规定，真实、准确、完整、及时地提供统计调查所需资料"⟩
theorem rule_a87a2afb3323_6 (e : Evidence) :
    review check_a87a2afb3323_6 e = .supports ↔ e.scope check_a87a2afb3323_6.lead = .yes ∧
      e.subject check_a87a2afb3323_6.lead = .yes ∧ frameMatches check_a87a2afb3323_6 e = .yes ∧ e.excepted = .no ∧
      found check_a87a2afb3323_6 e true = true ∧ found check_a87a2afb3323_6 e false = false :=
  support_iff check_a87a2afb3323_6 e
example : tests check_a87a2afb3323_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第十八条（节选）　街道办事处应当了解和反映辖区基本民生保障需求，组织落实相关保障政策，配合区人民政府有关工作部门做好社会救助工作，推进居家养老服务，完善辖区助残服务体系，为低收入家庭和老年人、残疾人等特殊困难群体提供救助等保障工作。
主语或事项与履行记录
-/
def check_bb64a57ec8c1_18 : Rule :=
  ⟨"街道办事处", .subject, "应当了解和反映辖区基本民生保障需求，组织落实相关保障政策，配合区人民政府有关工作部门做好社会救助工作，推进居家养老服务，完善辖区助残服务体系，为低收入家庭和老年人、残疾人等特殊困难群体提供救助等保障工作"⟩
theorem rule_bb64a57ec8c1_18 (e : Evidence) :
    review check_bb64a57ec8c1_18 e = .supports ↔ e.scope check_bb64a57ec8c1_18.lead = .yes ∧
      e.subject check_bb64a57ec8c1_18.lead = .yes ∧ frameMatches check_bb64a57ec8c1_18 e = .yes ∧ e.excepted = .no ∧
      found check_bb64a57ec8c1_18 e true = true ∧ found check_bb64a57ec8c1_18 e false = false :=
  support_iff check_bb64a57ec8c1_18 e
example : tests check_bb64a57ec8c1_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第四条（节选）　全社会应当关心和支持见义勇为人员。
主语或事项与履行记录
-/
def check_3a47361a5cba_4 : Rule :=
  ⟨"全社会", .subject, "应当关心和支持见义勇为人员"⟩
theorem rule_3a47361a5cba_4 (e : Evidence) :
    review check_3a47361a5cba_4 e = .supports ↔ e.scope check_3a47361a5cba_4.lead = .yes ∧
      e.subject check_3a47361a5cba_4.lead = .yes ∧ frameMatches check_3a47361a5cba_4 e = .yes ∧ e.excepted = .no ∧
      found check_3a47361a5cba_4 e true = true ∧ found check_3a47361a5cba_4 e false = false :=
  support_iff check_3a47361a5cba_4 e
example : tests check_3a47361a5cba_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
