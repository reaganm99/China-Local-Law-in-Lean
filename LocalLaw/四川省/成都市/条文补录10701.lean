import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第二十条（节选）　兴隆湖区域开发用地上的建设项目，应当按照低高度、低强度的建筑形态进行规划控制。
主语或事项与履行记录
-/
def check_4c9598dcd48e_20 : Rule :=
  ⟨"兴隆湖区域开发用地上的建设项目，", .subject, "应当按照低高度、低强度的建筑形态进行规划控制"⟩
theorem rule_4c9598dcd48e_20 (e : Evidence) :
    review check_4c9598dcd48e_20 e = .supports ↔ e.scope check_4c9598dcd48e_20.lead = .yes ∧
      e.subject check_4c9598dcd48e_20.lead = .yes ∧ frameMatches check_4c9598dcd48e_20 e = .yes ∧ e.excepted = .no ∧
      found check_4c9598dcd48e_20 e true = true ∧ found check_4c9598dcd48e_20 e false = false :=
  support_iff check_4c9598dcd48e_20 e
example : tests check_4c9598dcd48e_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第十四条（节选）　市和区（市）县人民政府及其有关部门，应当推动和扶持与老年人日常生活相关的无障碍设施建设和改造。
主语或事项与履行记录
-/
def check_f429f881d0e9_14 : Rule :=
  ⟨"市和区（市）县人民政府及其有关部门，", .subject, "应当推动和扶持与老年人日常生活相关的无障碍设施建设和改造"⟩
theorem rule_f429f881d0e9_14 (e : Evidence) :
    review check_f429f881d0e9_14 e = .supports ↔ e.scope check_f429f881d0e9_14.lead = .yes ∧
      e.subject check_f429f881d0e9_14.lead = .yes ∧ frameMatches check_f429f881d0e9_14 e = .yes ∧ e.excepted = .no ∧
      found check_f429f881d0e9_14 e true = true ∧ found check_f429f881d0e9_14 e false = false :=
  support_iff check_f429f881d0e9_14 e
example : tests check_f429f881d0e9_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第十条（节选）　对在历史建筑和历史文化街区保护工作中作出突出贡献的单位和个人，市、区（市）县人民政府应当给予表扬。
主语或事项与履行记录
-/
def check_25e98c4a04dc_10 : Rule :=
  ⟨"对在历史建筑和历史文化街区保护工作中作出突出贡献的单位和个人，市、区（市）县人民政府", .subject, "应当给予表扬"⟩
theorem rule_25e98c4a04dc_10 (e : Evidence) :
    review check_25e98c4a04dc_10 e = .supports ↔ e.scope check_25e98c4a04dc_10.lead = .yes ∧
      e.subject check_25e98c4a04dc_10.lead = .yes ∧ frameMatches check_25e98c4a04dc_10 e = .yes ∧ e.excepted = .no ∧
      found check_25e98c4a04dc_10 e true = true ∧ found check_25e98c4a04dc_10 e false = false :=
  support_iff check_25e98c4a04dc_10 e
example : tests check_25e98c4a04dc_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第四十条（节选）　历史文化街区的保护，应当保持和延续其传统格局、街巷肌理、空间尺度、历史风貌，保护与之相联系的建（构）筑物等物质形态和环境要素，维护历史文化遗产的真实性和完整性，严格控制开发强度和建筑尺度，逐步降低人口密度，保持和恢复原有的历史文化风貌。
主语或事项与履行记录
-/
def check_25e98c4a04dc_40 : Rule :=
  ⟨"历史文化街区的保护，", .subject, "应当保持和延续其传统格局、街巷肌理、空间尺度、历史风貌，保护与之相联系的建（构）筑物等物质形态和环境要素，维护历史文化遗产的真实性和完整性，严格控制开发强度和建筑尺度，逐步降低人口密度，保持和恢复原有的历史文化风貌"⟩
theorem rule_25e98c4a04dc_40 (e : Evidence) :
    review check_25e98c4a04dc_40 e = .supports ↔ e.scope check_25e98c4a04dc_40.lead = .yes ∧
      e.subject check_25e98c4a04dc_40.lead = .yes ∧ frameMatches check_25e98c4a04dc_40 e = .yes ∧ e.excepted = .no ∧
      found check_25e98c4a04dc_40 e true = true ∧ found check_25e98c4a04dc_40 e false = false :=
  support_iff check_25e98c4a04dc_40 e
set_option maxRecDepth 4096 in
example : tests check_25e98c4a04dc_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第二十二条（节选）　城镇公共绿地由其管理单位负责养护，区（市）县人民政府和园林绿化主管部门应当按照公开、公平、公正的原则，依法通过委托、承包、采购等方式确定专业养护企业，承担具体养护工作。
主语或事项与履行记录
-/
def check_09c8087cfe6e_22 : Rule :=
  ⟨"城镇公共绿地由其管理单位负责养护，区（市）县人民政府和园林绿化主管部门", .subject, "应当按照公开、公平、公正的原则，依法通过委托、承包、采购等方式确定专业养护企业，承担具体养护工作"⟩
theorem rule_09c8087cfe6e_22 (e : Evidence) :
    review check_09c8087cfe6e_22 e = .supports ↔ e.scope check_09c8087cfe6e_22.lead = .yes ∧
      e.subject check_09c8087cfe6e_22.lead = .yes ∧ frameMatches check_09c8087cfe6e_22 e = .yes ∧ e.excepted = .no ∧
      found check_09c8087cfe6e_22 e true = true ∧ found check_09c8087cfe6e_22 e false = false :=
  support_iff check_09c8087cfe6e_22 e
example : tests check_09c8087cfe6e_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第三十一条（节选）　对依法拆除或者迁移历史地名保护名录中地名所指称的实体，有关部门应当事先会同同级民政部门制定地名保护方案。
主语或事项与履行记录
-/
def check_9d4a7a2729ee_31 : Rule :=
  ⟨"对依法拆除或者迁移历史地名保护名录中地名所指称的实体，有关部门", .subject, "应当事先会同同级民政部门制定地名保护方案"⟩
theorem rule_9d4a7a2729ee_31 (e : Evidence) :
    review check_9d4a7a2729ee_31 e = .supports ↔ e.scope check_9d4a7a2729ee_31.lead = .yes ∧
      e.subject check_9d4a7a2729ee_31.lead = .yes ∧ frameMatches check_9d4a7a2729ee_31 e = .yes ∧ e.excepted = .no ∧
      found check_9d4a7a2729ee_31 e true = true ∧ found check_9d4a7a2729ee_31 e false = false :=
  support_iff check_9d4a7a2729ee_31 e
example : tests check_9d4a7a2729ee_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第十一条（节选）　区（市）县规划的制定和实施，应当基于资源环境承载力和设施支撑条件，合理确定城市、镇（乡）、村规模和空间布局，促进农村人口向城镇梯度转移，培育特色镇（乡）村组群，完善镇（乡）、村地区公共服务，保护山、田、河、湖、林等自然生态资源，建设自然生态、环境优美的农村地区。
主语或事项与履行记录
-/
def check_e8fa2328d344_11 : Rule :=
  ⟨"区（市）县规划的制定和实施，", .subject, "应当基于资源环境承载力和设施支撑条件，合理确定城市、镇（乡）、村规模和空间布局，促进农村人口向城镇梯度转移，培育特色镇（乡）村组群，完善镇（乡）、村地区公共服务，保护山、田、河、湖、林等自然生态资源，建设自然生态、环境优美的农村地区"⟩
theorem rule_e8fa2328d344_11 (e : Evidence) :
    review check_e8fa2328d344_11 e = .supports ↔ e.scope check_e8fa2328d344_11.lead = .yes ∧
      e.subject check_e8fa2328d344_11.lead = .yes ∧ frameMatches check_e8fa2328d344_11 e = .yes ∧ e.excepted = .no ∧
      found check_e8fa2328d344_11 e true = true ∧ found check_e8fa2328d344_11 e false = false :=
  support_iff check_e8fa2328d344_11 e
set_option maxRecDepth 4096 in
example : tests check_e8fa2328d344_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第五十八条（节选）　新建、改建、扩建道路、桥梁、隧道、地铁等市政工程，相关市政管线敷设应当同步规划、同步审批、同步实施、同步验收。
主语或事项与履行记录
-/
def check_e8fa2328d344_58 : Rule :=
  ⟨"新建、改建、扩建道路、桥梁、隧道、地铁等市政工程，相关市政管线敷设", .subject, "应当同步规划、同步审批、同步实施、同步验收"⟩
theorem rule_e8fa2328d344_58 (e : Evidence) :
    review check_e8fa2328d344_58 e = .supports ↔ e.scope check_e8fa2328d344_58.lead = .yes ∧
      e.subject check_e8fa2328d344_58.lead = .yes ∧ frameMatches check_e8fa2328d344_58 e = .yes ∧ e.excepted = .no ∧
      found check_e8fa2328d344_58 e true = true ∧ found check_e8fa2328d344_58 e false = false :=
  support_iff check_e8fa2328d344_58 e
example : tests check_e8fa2328d344_58 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第二十六条（节选）　市和区（市）县博物馆、纪念馆、展览馆、陈列馆、文管所、文化馆、图书馆以及其他国有企事业文物收藏单位应当根据文物等级，设置藏品档案，建立严格的管理制度，并分别报市、区（市）县文物主管部门备案。
主语或事项与履行记录
-/
def check_188a14e6b874_26 : Rule :=
  ⟨"市和区（市）县博物馆、纪念馆、展览馆、陈列馆、文管所、文化馆、图书馆以及其他国有企事业文物收藏单位", .subject, "应当根据文物等级，设置藏品档案，建立严格的管理制度，并分别报市、区（市）县文物主管部门备案"⟩
theorem rule_188a14e6b874_26 (e : Evidence) :
    review check_188a14e6b874_26 e = .supports ↔ e.scope check_188a14e6b874_26.lead = .yes ∧
      e.subject check_188a14e6b874_26.lead = .yes ∧ frameMatches check_188a14e6b874_26 e = .yes ∧ e.excepted = .no ∧
      found check_188a14e6b874_26 e true = true ∧ found check_188a14e6b874_26 e false = false :=
  support_iff check_188a14e6b874_26 e
example : tests check_188a14e6b874_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第十三条（节选）　在本市燃气管网覆盖范围内，新建住宅小区、保障性住房、农村集中居住区以及其他需要使用燃气的建设项目，应当配套建设燃气设施。
主语或事项与履行记录
-/
def check_4188d2d5268c_13 : Rule :=
  ⟨"在本市燃气管网覆盖范围内，新建住宅小区、保障性住房、农村集中居住区以及其他需要使用燃气的建设项目，", .subject, "应当配套建设燃气设施"⟩
theorem rule_4188d2d5268c_13 (e : Evidence) :
    review check_4188d2d5268c_13 e = .supports ↔ e.scope check_4188d2d5268c_13.lead = .yes ∧
      e.subject check_4188d2d5268c_13.lead = .yes ∧ frameMatches check_4188d2d5268c_13 e = .yes ∧ e.excepted = .no ∧
      found check_4188d2d5268c_13 e true = true ∧ found check_4188d2d5268c_13 e false = false :=
  support_iff check_4188d2d5268c_13 e
example : tests check_4188d2d5268c_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市爱国卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823c8cc65ed
原文节选
第八条（节选）　每年元旦、春节、五一、国庆等重大节假日期间，各地应当集中开展节前和节日期间环境卫生整治活动。
办理场合与履行记录
-/
def check_d5860e7b2867_8 : Rule :=
  ⟨"每年元旦、春节、五一、国庆等重大节假日期间，各地", .event, "应当集中开展节前和节日期间环境卫生整治活动"⟩
theorem rule_d5860e7b2867_8 (e : Evidence) :
    review check_d5860e7b2867_8 e = .supports ↔ e.scope check_d5860e7b2867_8.lead = .yes ∧
      e.subject check_d5860e7b2867_8.lead = .yes ∧ frameMatches check_d5860e7b2867_8 e = .yes ∧ e.excepted = .no ∧
      found check_d5860e7b2867_8 e true = true ∧ found check_d5860e7b2867_8 e false = false :=
  support_iff check_d5860e7b2867_8 e
example : tests check_d5860e7b2867_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第六十七条（节选）　物业费应当自物业服务人正式承接进驻的当月起计收。
主语或事项与履行记录
-/
def check_82d30cd49249_67 : Rule :=
  ⟨"物业费", .subject, "应当自物业服务人正式承接进驻的当月起计收"⟩
theorem rule_82d30cd49249_67 (e : Evidence) :
    review check_82d30cd49249_67 e = .supports ↔ e.scope check_82d30cd49249_67.lead = .yes ∧
      e.subject check_82d30cd49249_67.lead = .yes ∧ frameMatches check_82d30cd49249_67 e = .yes ∧ e.excepted = .no ∧
      found check_82d30cd49249_67 e true = true ∧ found check_82d30cd49249_67 e false = false :=
  support_iff check_82d30cd49249_67 e
example : tests check_82d30cd49249_67 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第四条（节选）　公园城市建设应当以习近平新时代中国特色社会主义思想为指导，贯彻落实习近平生态文明思想，坚持绿水青山就是金山银山理念，坚持以人民为中心的发展思想，坚持一尊重五统筹总要求，坚持突出公园城市特点，构建规划引领、政府引导、市场配置、多方参与的公园城市建设新格局。
主语或事项与履行记录
-/
def check_959632bbfd68_4 : Rule :=
  ⟨"公园城市建设", .subject, "应当以习近平新时代中国特色社会主义思想为指导，贯彻落实习近平生态文明思想，坚持绿水青山就是金山银山理念，坚持以人民为中心的发展思想，坚持一尊重五统筹总要求，坚持突出公园城市特点，构建规划引领、政府引导、市场配置、多方参与的公园城市建设新格局"⟩
theorem rule_959632bbfd68_4 (e : Evidence) :
    review check_959632bbfd68_4 e = .supports ↔ e.scope check_959632bbfd68_4.lead = .yes ∧
      e.subject check_959632bbfd68_4.lead = .yes ∧ frameMatches check_959632bbfd68_4 e = .yes ∧ e.excepted = .no ∧
      found check_959632bbfd68_4 e true = true ∧ found check_959632bbfd68_4 e false = false :=
  support_iff check_959632bbfd68_4 e
set_option maxRecDepth 4096 in
example : tests check_959632bbfd68_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第三十二条（节选）　公园城市建设应当坚持以人为核心，立足对美好生活的向往，打造高品质生活宜居地，营造劳有厚酬、闲有雅乐，学有优教、病有良医，幼有善育、老有颐养的幸福美好家园。
主语或事项与履行记录
-/
def check_959632bbfd68_32 : Rule :=
  ⟨"公园城市建设", .subject, "应当坚持以人为核心，立足对美好生活的向往，打造高品质生活宜居地，营造劳有厚酬、闲有雅乐，学有优教、病有良医，幼有善育、老有颐养的幸福美好家园"⟩
theorem rule_959632bbfd68_32 (e : Evidence) :
    review check_959632bbfd68_32 e = .supports ↔ e.scope check_959632bbfd68_32.lead = .yes ∧
      e.subject check_959632bbfd68_32.lead = .yes ∧ frameMatches check_959632bbfd68_32 e = .yes ∧ e.excepted = .no ∧
      found check_959632bbfd68_32 e true = true ∧ found check_959632bbfd68_32 e false = false :=
  support_iff check_959632bbfd68_32 e
example : tests check_959632bbfd68_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第四十条（节选）　本市应当结合创建世界文创名城、世界旅游名城、世界赛事名城和国际美食之都、国际音乐之都、国际会展之都，培育创意城市场景、全域旅游场景和国际交往场景，推动天府文化创造性转化、创新性发展，彰显成都人文魅力。
主语或事项与履行记录
-/
def check_959632bbfd68_40 : Rule :=
  ⟨"本市", .subject, "应当结合创建世界文创名城、世界旅游名城、世界赛事名城和国际美食之都、国际音乐之都、国际会展之都，培育创意城市场景、全域旅游场景和国际交往场景，推动天府文化创造性转化、创新性发展，彰显成都人文魅力"⟩
theorem rule_959632bbfd68_40 (e : Evidence) :
    review check_959632bbfd68_40 e = .supports ↔ e.scope check_959632bbfd68_40.lead = .yes ∧
      e.subject check_959632bbfd68_40.lead = .yes ∧ frameMatches check_959632bbfd68_40 e = .yes ∧ e.excepted = .no ∧
      found check_959632bbfd68_40 e true = true ∧ found check_959632bbfd68_40 e false = false :=
  support_iff check_959632bbfd68_40 e
example : tests check_959632bbfd68_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第五十三条（节选）　本市应当构建生态资源市场化运营机制，创新生态系统价值核算体系，建立城市生态资产统计评估交易系统，发展绿色金融，运用绿色信贷、绿色债券等金融手段激活生态资源的经济价值，形成完整的生态经济价值链。
主语或事项与履行记录
-/
def check_959632bbfd68_53 : Rule :=
  ⟨"本市", .subject, "应当构建生态资源市场化运营机制，创新生态系统价值核算体系，建立城市生态资产统计评估交易系统，发展绿色金融，运用绿色信贷、绿色债券等金融手段激活生态资源的经济价值，形成完整的生态经济价值链"⟩
theorem rule_959632bbfd68_53 (e : Evidence) :
    review check_959632bbfd68_53 e = .supports ↔ e.scope check_959632bbfd68_53.lead = .yes ∧
      e.subject check_959632bbfd68_53.lead = .yes ∧ frameMatches check_959632bbfd68_53 e = .yes ∧ e.excepted = .no ∧
      found check_959632bbfd68_53 e true = true ∧ found check_959632bbfd68_53 e false = false :=
  support_iff check_959632bbfd68_53 e
example : tests check_959632bbfd68_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第二十三条（节选）　计量监督执法人员对被检查者使用的计量器具或者对定量包装商品的计量准确性进行监督检查时，被检查者应当给予配合，并无偿提供被查计量器具或者规定数量的定量包装商品。
办理场合与履行记录
-/
def check_0cf9e7f12707_23 : Rule :=
  ⟨"计量监督执法人员对被检查者使用的计量器具或者对定量包装商品的计量准确性进行监督检查时，被检查者", .event, "应当给予配合，并无偿提供被查计量器具或者规定数量的定量包装商品"⟩
theorem rule_0cf9e7f12707_23 (e : Evidence) :
    review check_0cf9e7f12707_23 e = .supports ↔ e.scope check_0cf9e7f12707_23.lead = .yes ∧
      e.subject check_0cf9e7f12707_23.lead = .yes ∧ frameMatches check_0cf9e7f12707_23 e = .yes ∧ e.excepted = .no ∧
      found check_0cf9e7f12707_23 e true = true ∧ found check_0cf9e7f12707_23 e false = false :=
  support_iff check_0cf9e7f12707_23 e
example : tests check_0cf9e7f12707_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第二十八条（节选）　新建住宅小区，应当规划和配套建设非机动车集中停放场所和集中充电设施。
主语或事项与履行记录
-/
def check_096caa27ca8f_28 : Rule :=
  ⟨"新建住宅小区，", .subject, "应当规划和配套建设非机动车集中停放场所和集中充电设施"⟩
theorem rule_096caa27ca8f_28 (e : Evidence) :
    review check_096caa27ca8f_28 e = .supports ↔ e.scope check_096caa27ca8f_28.lead = .yes ∧
      e.subject check_096caa27ca8f_28.lead = .yes ∧ frameMatches check_096caa27ca8f_28 e = .yes ∧ e.excepted = .no ∧
      found check_096caa27ca8f_28 e true = true ∧ found check_096caa27ca8f_28 e false = false :=
  support_iff check_096caa27ca8f_28 e
example : tests check_096caa27ca8f_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
