import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第二十二条（节选）　修缮保护经费，专款专用，不得挪作他用。
禁止行为与对象同案核对
-/
def check_da67c7d32c61_22 : Rule :=
  ⟨"修缮保护经费，专款专用，", .ban, none, "挪作", "他用"⟩
theorem rule_da67c7d32c61_22 (e : Evidence) :
    review check_da67c7d32c61_22 e = .fulfilled ∨ review check_da67c7d32c61_22 e = .exercised ∨
      review check_da67c7d32c61_22 e = .prohibited ↔ occurred check_da67c7d32c61_22 e :=
  event_iff check_da67c7d32c61_22 e
example : tests check_da67c7d32c61_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第四条（节选）　继续教育应当贯彻国家的教育方针，
正向行为及其限定核对
-/
def check_83f1a18ed8b6_4 : Rule :=
  ⟨"继续教育", .duty, none, "贯彻", "国家的教育方针"⟩
theorem rule_83f1a18ed8b6_4 (e : Evidence) :
    review check_83f1a18ed8b6_4 e = .fulfilled ∨ review check_83f1a18ed8b6_4 e = .exercised ∨
      review check_83f1a18ed8b6_4 e = .prohibited ↔ occurred check_83f1a18ed8b6_4 e :=
  event_iff check_83f1a18ed8b6_4 e
example : tests check_83f1a18ed8b6_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第四十五条（节选）　从事代理、技术交易、资产评估、信息咨询、文献检索等专利中介服务机构，不得出具虚假报告或者资料，
禁止行为与对象同案核对
-/
def check_f7f5119d8a14_45 : Rule :=
  ⟨"从事代理、技术交易、资产评估、信息咨询、文献检索等专利中介服务机构，", .ban, none, "出具", "虚假报告或者资料"⟩
theorem rule_f7f5119d8a14_45 (e : Evidence) :
    review check_f7f5119d8a14_45 e = .fulfilled ∨ review check_f7f5119d8a14_45 e = .exercised ∨
      review check_f7f5119d8a14_45 e = .prohibited ↔ occurred check_f7f5119d8a14_45 e :=
  event_iff check_f7f5119d8a14_45 e
example : tests check_f7f5119d8a14_45 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第十四条（节选）　乡（镇）人民政府应当委托具有专业资质的规划设计单位编制乡村规划，
正向行为及其限定核对
-/
def check_8cf4d2f42fa4_14 : Rule :=
  ⟨"乡（镇）人民政府", .duty, none, "委托", "具有专业资质的规划设计单位编制乡村规划"⟩
theorem rule_8cf4d2f42fa4_14 (e : Evidence) :
    review check_8cf4d2f42fa4_14 e = .fulfilled ∨ review check_8cf4d2f42fa4_14 e = .exercised ∨
      review check_8cf4d2f42fa4_14 e = .prohibited ↔ occurred check_8cf4d2f42fa4_14 e :=
  event_iff check_8cf4d2f42fa4_14 e
example : tests check_8cf4d2f42fa4_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第十八条（节选）　县级人民政府、乡（镇）人民政府应当引导自然条件良好、人口较多、具有区位优势和发展潜力的村庄，
正向行为及其限定核对
-/
def check_8cf4d2f42fa4_18 : Rule :=
  ⟨"县级人民政府、乡（镇）人民政府", .duty, none, "引导", "自然条件良好、人口较多、具有区位优势和发展潜力的村庄"⟩
theorem rule_8cf4d2f42fa4_18 (e : Evidence) :
    review check_8cf4d2f42fa4_18 e = .fulfilled ∨ review check_8cf4d2f42fa4_18 e = .exercised ∨
      review check_8cf4d2f42fa4_18 e = .prohibited ↔ occurred check_8cf4d2f42fa4_18 e :=
  event_iff check_8cf4d2f42fa4_18 e
example : tests check_8cf4d2f42fa4_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第二十一条（节选）　完整体现历史风貌和建筑特色、有一定保护价值的村庄，应当保护原有建筑，
正向行为及其限定核对
-/
def check_8cf4d2f42fa4_21 : Rule :=
  ⟨"完整体现历史风貌和建筑特色、有一定保护价值的村庄，", .duty, none, "保护", "原有建筑"⟩
theorem rule_8cf4d2f42fa4_21 (e : Evidence) :
    review check_8cf4d2f42fa4_21 e = .fulfilled ∨ review check_8cf4d2f42fa4_21 e = .exercised ∨
      review check_8cf4d2f42fa4_21 e = .prohibited ↔ occurred check_8cf4d2f42fa4_21 e :=
  event_iff check_8cf4d2f42fa4_21 e
example : tests check_8cf4d2f42fa4_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第三十四条（节选）　经营性人力资源服务机构接受用人单位委托，提供人力资源服务外包的，不得改变用人单位与个人的劳动关系，
禁止行为与对象同案核对
-/
def check_0d5e7ec4a0ea_34 : Rule :=
  ⟨"经营性人力资源服务机构接受用人单位委托，提供人力资源服务外包的，", .ban, none, "改变", "用人单位与个人的劳动关系"⟩
theorem rule_0d5e7ec4a0ea_34 (e : Evidence) :
    review check_0d5e7ec4a0ea_34 e = .fulfilled ∨ review check_0d5e7ec4a0ea_34 e = .exercised ∨
      review check_0d5e7ec4a0ea_34 e = .prohibited ↔ occurred check_0d5e7ec4a0ea_34 e :=
  event_iff check_0d5e7ec4a0ea_34 e
example : tests check_0d5e7ec4a0ea_34 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第十条（节选）　具有市场支配地位的经营者不得使用价格手段，
禁止行为与对象同案核对
-/
def check_1a4f310e09fc_10 : Rule :=
  ⟨"具有市场支配地位的经营者", .ban, none, "使用", "价格手段"⟩
theorem rule_1a4f310e09fc_10 (e : Evidence) :
    review check_1a4f310e09fc_10 e = .fulfilled ∨ review check_1a4f310e09fc_10 e = .exercised ∨
      review check_1a4f310e09fc_10 e = .prohibited ↔ occurred check_1a4f310e09fc_10 e :=
  event_iff check_1a4f310e09fc_10 e
example : tests check_1a4f310e09fc_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第二十四条（节选）　制定、调整与城乡居民生活关系重大的公用事业、公益性服务和自然垄断经营等商品和服务的政府指导价、政府定价，应当实行定价听证。
正向行为及其限定核对
-/
def check_1a4f310e09fc_24 : Rule :=
  ⟨"制定、调整与城乡居民生活关系重大的公用事业、公益性服务和自然垄断经营等商品和服务的政府指导价、政府定价，", .duty, none, "实行", "定价听证"⟩
theorem rule_1a4f310e09fc_24 (e : Evidence) :
    review check_1a4f310e09fc_24 e = .fulfilled ∨ review check_1a4f310e09fc_24 e = .exercised ∨
      review check_1a4f310e09fc_24 e = .prohibited ↔ occurred check_1a4f310e09fc_24 e :=
  event_iff check_1a4f310e09fc_24 e
example : tests check_1a4f310e09fc_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第三十一条（节选）　公司高级管理人员不得作为职工董事、职工监事候选人。
禁止行为与对象同案核对
-/
def check_e69b71c6de7d_31 : Rule :=
  ⟨"公司高级管理人员", .ban, none, "作为", "职工董事、职工监事候选人"⟩
theorem rule_e69b71c6de7d_31 (e : Evidence) :
    review check_e69b71c6de7d_31 e = .fulfilled ∨ review check_e69b71c6de7d_31 e = .exercised ∨
      review check_e69b71c6de7d_31 e = .prohibited ↔ occurred check_e69b71c6de7d_31 e :=
  event_iff check_e69b71c6de7d_31 e
example : tests check_e69b71c6de7d_31 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第三十二条（节选）　科技创新券用于购买科技成果和成果评价、检验检测、研究开发设计、中间试验等服务，在全省范围内使用，各地不得设置限制条件。
禁止行为与对象同案核对
-/
def check_5ca6a00e416d_32 : Rule :=
  ⟨"科技创新券用于购买科技成果和成果评价、检验检测、研究开发设计、中间试验等服务，在全省范围内使用，各地", .ban, none, "设置", "限制条件"⟩
theorem rule_5ca6a00e416d_32 (e : Evidence) :
    review check_5ca6a00e416d_32 e = .fulfilled ∨ review check_5ca6a00e416d_32 e = .exercised ∨
      review check_5ca6a00e416d_32 e = .prohibited ↔ occurred check_5ca6a00e416d_32 e :=
  event_iff check_5ca6a00e416d_32 e
example : tests check_5ca6a00e416d_32 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第十一条（节选）　企业申请保健用品注册，应当填写《陕西省保健用品注册申请表》，
正向行为及其限定核对
-/
def check_96f5d98f296a_11 : Rule :=
  ⟨"企业申请保健用品注册，", .duty, none, "填写", "《陕西省保健用品注册申请表》"⟩
theorem rule_96f5d98f296a_11 (e : Evidence) :
    review check_96f5d98f296a_11 e = .fulfilled ∨ review check_96f5d98f296a_11 e = .exercised ∨
      review check_96f5d98f296a_11 e = .prohibited ↔ occurred check_96f5d98f296a_11 e :=
  event_iff check_96f5d98f296a_11 e
example : tests check_96f5d98f296a_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第十条（节选）　〔内部责任〕有关机关和组织应当明确本单位信用信息工作的责任部门或者机构，
正向行为及其限定核对
-/
def check_dc5012fa6e24_10 : Rule :=
  ⟨"〔内部责任〕有关机关和组织", .duty, none, "明确", "本单位信用信息工作的责任部门或者机构"⟩
theorem rule_dc5012fa6e24_10 (e : Evidence) :
    review check_dc5012fa6e24_10 e = .fulfilled ∨ review check_dc5012fa6e24_10 e = .exercised ∨
      review check_dc5012fa6e24_10 e = .prohibited ↔ occurred check_dc5012fa6e24_10 e :=
  event_iff check_dc5012fa6e24_10 e
example : tests check_dc5012fa6e24_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第四十五条（节选）　公共文化服务工作应当纳入年度目标责任考核体系，
正向行为及其限定核对
-/
def check_4856bd18d1e6_45 : Rule :=
  ⟨"公共文化服务工作", .duty, none, "纳入", "年度目标责任考核体系"⟩
theorem rule_4856bd18d1e6_45 (e : Evidence) :
    review check_4856bd18d1e6_45 e = .fulfilled ∨ review check_4856bd18d1e6_45 e = .exercised ∨
      review check_4856bd18d1e6_45 e = .prohibited ↔ occurred check_4856bd18d1e6_45 e :=
  event_iff check_4856bd18d1e6_45 e
example : tests check_4856bd18d1e6_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第十一条（节选）　国家实行工业生产许可证管理的农业机械产品，生产企业必须取得生产许可证后方可生产。
正向行为及其限定核对
-/
def check_711a5c838513_11 : Rule :=
  ⟨"国家实行工业生产许可证管理的农业机械产品，生产企业", .duty, none, "取得", "生产许可证后方可生产"⟩
theorem rule_711a5c838513_11 (e : Evidence) :
    review check_711a5c838513_11 e = .fulfilled ∨ review check_711a5c838513_11 e = .exercised ∨
      review check_711a5c838513_11 e = .prohibited ↔ occurred check_711a5c838513_11 e :=
  event_iff check_711a5c838513_11 e
example : tests check_711a5c838513_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第十六条（节选）　华山风景名胜区及其外围保护地带内建设项目的布局、高度、体量、造型、色调等，应当体现地方特色，
正向行为及其限定核对
-/
def check_c4b4f35d218b_16 : Rule :=
  ⟨"华山风景名胜区及其外围保护地带内建设项目的布局、高度、体量、造型、色调等，", .duty, none, "体现", "地方特色"⟩
theorem rule_c4b4f35d218b_16 (e : Evidence) :
    review check_c4b4f35d218b_16 e = .fulfilled ∨ review check_c4b4f35d218b_16 e = .exercised ∨
      review check_c4b4f35d218b_16 e = .prohibited ↔ occurred check_c4b4f35d218b_16 e :=
  event_iff check_c4b4f35d218b_16 e
example : tests check_c4b4f35d218b_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f9feecae406b
原文节选
第十条（节选）　人大街道工委可以推动建立居民议事等工作机制，
可选行为及其限定核对
-/
def check_87fbb739f86f_10 : Rule :=
  ⟨"人大街道工委", .option, none, "推动", "建立居民议事等工作机制"⟩
theorem rule_87fbb739f86f_10 (e : Evidence) :
    review check_87fbb739f86f_10 e = .fulfilled ∨ review check_87fbb739f86f_10 e = .exercised ∨
      review check_87fbb739f86f_10 e = .prohibited ↔ occurred check_87fbb739f86f_10 e :=
  event_iff check_87fbb739f86f_10 e
example : tests check_87fbb739f86f_10 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第八条（节选）　哲学社会科学工作者开展学术研究，应当尊重哲学社会科学发展规律，
正向行为及其限定核对
-/
def check_e73d1826ba70_8 : Rule :=
  ⟨"哲学社会科学工作者开展学术研究，", .duty, none, "尊重", "哲学社会科学发展规律"⟩
theorem rule_e73d1826ba70_8 (e : Evidence) :
    review check_e73d1826ba70_8 e = .fulfilled ∨ review check_e73d1826ba70_8 e = .exercised ∨
      review check_e73d1826ba70_8 e = .prohibited ↔ occurred check_e73d1826ba70_8 e :=
  event_iff check_e73d1826ba70_8 e
example : tests check_e73d1826ba70_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第十一条（节选）　分类处置设施建设项目应当进行生态环境影响评价，
正向行为及其限定核对
-/
def check_6f3bf14badb0_11 : Rule :=
  ⟨"分类处置设施建设项目", .duty, none, "进行", "生态环境影响评价"⟩
theorem rule_6f3bf14badb0_11 (e : Evidence) :
    review check_6f3bf14badb0_11 e = .fulfilled ∨ review check_6f3bf14badb0_11 e = .exercised ∨
      review check_6f3bf14badb0_11 e = .prohibited ↔ occurred check_6f3bf14badb0_11 e :=
  event_iff check_6f3bf14badb0_11 e
example : tests check_6f3bf14badb0_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第十五条（节选）　产生工业固体废物的企业事业单位和其他生产经营者，应当使用符合法律法规规定的清洁生产要求的生产工艺和技术，
正向行为及其限定核对
-/
def check_6f3bf14badb0_15 : Rule :=
  ⟨"产生工业固体废物的企业事业单位和其他生产经营者，", .duty, none, "使用", "符合法律法规规定的清洁生产要求的生产工艺和技术"⟩
theorem rule_6f3bf14badb0_15 (e : Evidence) :
    review check_6f3bf14badb0_15 e = .fulfilled ∨ review check_6f3bf14badb0_15 e = .exercised ∨
      review check_6f3bf14badb0_15 e = .prohibited ↔ occurred check_6f3bf14badb0_15 e :=
  event_iff check_6f3bf14badb0_15 e
example : tests check_6f3bf14badb0_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第十二条（节选）　审计机关委托的社会中介机构应当具备审计事项所需资质或者其营业执照经营范围包含审计事项，
正向行为及其限定核对
-/
def check_17f1625481ff_12 : Rule :=
  ⟨"审计机关委托的社会中介机构", .duty, none, "具备", "审计事项所需资质或者其营业执照经营范围包含审计事项"⟩
theorem rule_17f1625481ff_12 (e : Evidence) :
    review check_17f1625481ff_12 e = .fulfilled ∨ review check_17f1625481ff_12 e = .exercised ∨
      review check_17f1625481ff_12 e = .prohibited ↔ occurred check_17f1625481ff_12 e :=
  event_iff check_17f1625481ff_12 e
example : tests check_17f1625481ff_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第六十条（节选）　省地方性法规草案与本省其他的地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_83bf6fcfef56_60 : Rule :=
  ⟨"省地方性法规草案与本省其他的地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_83bf6fcfef56_60 (e : Evidence) :
    review check_83bf6fcfef56_60 e = .fulfilled ∨ review check_83bf6fcfef56_60 e = .exercised ∨
      review check_83bf6fcfef56_60 e = .prohibited ↔ occurred check_83bf6fcfef56_60 e :=
  event_iff check_83bf6fcfef56_60 e
example : tests check_83bf6fcfef56_60 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第十三条（节选）　地下管线规划编制应当具有前瞻性，
正向行为及其限定核对
-/
def check_9243aba48f93_13 : Rule :=
  ⟨"地下管线规划编制", .duty, none, "具有", "前瞻性"⟩
theorem rule_9243aba48f93_13 (e : Evidence) :
    review check_9243aba48f93_13 e = .fulfilled ∨ review check_9243aba48f93_13 e = .exercised ∨
      review check_9243aba48f93_13 e = .prohibited ↔ occurred check_9243aba48f93_13 e :=
  event_iff check_9243aba48f93_13 e
example : tests check_9243aba48f93_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第十七条（节选）　主要街道两侧和重点区域的建筑物、构筑物的外立面应当保持整洁、完好。
正向行为及其限定核对
-/
def check_2e08932e9c88_17 : Rule :=
  ⟨"主要街道两侧和重点区域的建筑物、构筑物的外立面", .duty, none, "保持", "整洁、完好"⟩
theorem rule_2e08932e9c88_17 (e : Evidence) :
    review check_2e08932e9c88_17 e = .fulfilled ∨ review check_2e08932e9c88_17 e = .exercised ∨
      review check_2e08932e9c88_17 e = .prohibited ↔ occurred check_2e08932e9c88_17 e :=
  event_iff check_2e08932e9c88_17 e
example : tests check_2e08932e9c88_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第四十条（节选）　市政公用设施的各类检查井、箱盖或者覆盖物以及其他附属设施，应当符合市政公用设施养护规范，
正向行为及其限定核对
-/
def check_791e915abcf8_40 : Rule :=
  ⟨"市政公用设施的各类检查井、箱盖或者覆盖物以及其他附属设施，", .duty, none, "符合", "市政公用设施养护规范"⟩
theorem rule_791e915abcf8_40 (e : Evidence) :
    review check_791e915abcf8_40 e = .fulfilled ∨ review check_791e915abcf8_40 e = .exercised ∨
      review check_791e915abcf8_40 e = .prohibited ↔ occurred check_791e915abcf8_40 e :=
  event_iff check_791e915abcf8_40 e
example : tests check_791e915abcf8_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第四十二条（节选）　市政公用设施养护、维修的专用车辆应当使用统一标志；
正向行为及其限定核对
-/
def check_791e915abcf8_42 : Rule :=
  ⟨"市政公用设施养护、维修的专用车辆", .duty, none, "使用", "统一标志"⟩
theorem rule_791e915abcf8_42 (e : Evidence) :
    review check_791e915abcf8_42 e = .fulfilled ∨ review check_791e915abcf8_42 e = .exercised ∨
      review check_791e915abcf8_42 e = .prohibited ↔ occurred check_791e915abcf8_42 e :=
  event_iff check_791e915abcf8_42 e
example : tests check_791e915abcf8_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第十七条（节选）　房地产开发企业预售商品房，应当符合《中华人民共和国城市房地产管理法》第四十五条规定的条件，
正向行为及其限定核对
-/
def check_08a127f5685d_17 : Rule :=
  ⟨"房地产开发企业预售商品房，", .duty, none, "符合", "《中华人民共和国城市房地产管理法》第四十五条规定的条件"⟩
theorem rule_08a127f5685d_17 (e : Evidence) :
    review check_08a127f5685d_17 e = .fulfilled ∨ review check_08a127f5685d_17 e = .exercised ∨
      review check_08a127f5685d_17 e = .prohibited ↔ occurred check_08a127f5685d_17 e :=
  event_iff check_08a127f5685d_17 e
example : tests check_08a127f5685d_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第三条（节选）　企业、职工及城镇个体劳动者必须依法参加企业职工基本养老保险，
正向行为及其限定核对
-/
def check_2445d4f8a228_3 : Rule :=
  ⟨"企业、职工及城镇个体劳动者", .duty, (some "依法"), "参加", "企业职工基本养老保险"⟩
theorem rule_2445d4f8a228_3 (e : Evidence) :
    review check_2445d4f8a228_3 e = .fulfilled ∨ review check_2445d4f8a228_3 e = .exercised ∨
      review check_2445d4f8a228_3 e = .prohibited ↔ occurred check_2445d4f8a228_3 e :=
  event_iff check_2445d4f8a228_3 e
example : tests check_2445d4f8a228_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第四十七条（节选）　农业机械、工程机械等非道路移动机械向大气排放污染物应当符合国家或者本省规定的排放标准。
正向行为及其限定核对
-/
def check_580eaeaf8397_47 : Rule :=
  ⟨"农业机械、工程机械等非道路移动机械向大气排放污染物", .duty, none, "符合", "国家或者本省规定的排放标准"⟩
theorem rule_580eaeaf8397_47 (e : Evidence) :
    review check_580eaeaf8397_47 e = .fulfilled ∨ review check_580eaeaf8397_47 e = .exercised ∨
      review check_580eaeaf8397_47 e = .prohibited ↔ occurred check_580eaeaf8397_47 e :=
  event_iff check_580eaeaf8397_47 e
example : tests check_580eaeaf8397_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第二十二条（节选）　县（市、区）人民政府对就业困难的见义勇为人员以及因见义勇为死亡或者致残人员配偶及其子女应当纳入就业援助，
正向行为及其限定核对
-/
def check_4ca281ff9f8d_22 : Rule :=
  ⟨"县（市、区）人民政府对就业困难的见义勇为人员以及因见义勇为死亡或者致残人员配偶及其子女", .duty, none, "纳入", "就业援助"⟩
theorem rule_4ca281ff9f8d_22 (e : Evidence) :
    review check_4ca281ff9f8d_22 e = .fulfilled ∨ review check_4ca281ff9f8d_22 e = .exercised ∨
      review check_4ca281ff9f8d_22 e = .prohibited ↔ occurred check_4ca281ff9f8d_22 e :=
  event_iff check_4ca281ff9f8d_22 e
example : tests check_4ca281ff9f8d_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第十五条（节选）　设立宗教活动场所应当具备国务院《宗教事务条例》第十四条规定的条件。
正向行为及其限定核对
-/
def check_c35710361adb_15 : Rule :=
  ⟨"设立宗教活动场所", .duty, none, "具备", "国务院《宗教事务条例》第十四条规定的条件"⟩
theorem rule_c35710361adb_15 (e : Evidence) :
    review check_c35710361adb_15 e = .fulfilled ∨ review check_c35710361adb_15 e = .exercised ∨
      review check_c35710361adb_15 e = .prohibited ↔ occurred check_c35710361adb_15 e :=
  event_iff check_c35710361adb_15 e
example : tests check_c35710361adb_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第三十九条（节选）　任何组织和个人在对外交往活动中，不得接受附加的宗教条件，
禁止行为与对象同案核对
-/
def check_c35710361adb_39 : Rule :=
  ⟨"任何组织和个人在对外交往活动中，", .ban, none, "接受", "附加的宗教条件"⟩
theorem rule_c35710361adb_39 (e : Evidence) :
    review check_c35710361adb_39 e = .fulfilled ∨ review check_c35710361adb_39 e = .exercised ∨
      review check_c35710361adb_39 e = .prohibited ↔ occurred check_c35710361adb_39 e :=
  event_iff check_c35710361adb_39 e
example : tests check_c35710361adb_39 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第四条（节选）　义务教育必须贯彻国家的教育方针，
正向行为及其限定核对
-/
def check_d267e6151080_4 : Rule :=
  ⟨"义务教育", .duty, none, "贯彻", "国家的教育方针"⟩
theorem rule_d267e6151080_4 (e : Evidence) :
    review check_d267e6151080_4 e = .fulfilled ∨ review check_d267e6151080_4 e = .exercised ∨
      review check_d267e6151080_4 e = .prohibited ↔ occurred check_d267e6151080_4 e :=
  event_iff check_d267e6151080_4 e
example : tests check_d267e6151080_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第二十五条（节选）　校长应当符合国家规定的任职条件和资格，
正向行为及其限定核对
-/
def check_d267e6151080_25 : Rule :=
  ⟨"校长", .duty, none, "符合", "国家规定的任职条件和资格"⟩
theorem rule_d267e6151080_25 (e : Evidence) :
    review check_d267e6151080_25 e = .fulfilled ∨ review check_d267e6151080_25 e = .exercised ∨
      review check_d267e6151080_25 e = .prohibited ↔ occurred check_d267e6151080_25 e :=
  event_iff check_d267e6151080_25 e
example : tests check_d267e6151080_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第二十四条（节选）　各级人民政府应逐步增加对农业技术推广的投入，在财政预算内应当保证农业技术推广机构的事业费和用于农业技术推广的资金，
正向行为及其限定核对
-/
def check_62363bf19671_24 : Rule :=
  ⟨"各级人民政府应逐步增加对农业技术推广的投入，在财政预算内", .duty, none, "保证", "农业技术推广机构的事业费和用于农业技术推广的资金"⟩
theorem rule_62363bf19671_24 (e : Evidence) :
    review check_62363bf19671_24 e = .fulfilled ∨ review check_62363bf19671_24 e = .exercised ∨
      review check_62363bf19671_24 e = .prohibited ↔ occurred check_62363bf19671_24 e :=
  event_iff check_62363bf19671_24 e
example : tests check_62363bf19671_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第十五条（节选）　设立农民专业合作社，应当具备《中华人民共和国农民专业合作社法》第十二条规定的条件。
正向行为及其限定核对
-/
def check_b9076149f48b_15 : Rule :=
  ⟨"设立农民专业合作社，", .duty, none, "具备", "《中华人民共和国农民专业合作社法》第十二条规定的条件"⟩
theorem rule_b9076149f48b_15 (e : Evidence) :
    review check_b9076149f48b_15 e = .fulfilled ∨ review check_b9076149f48b_15 e = .exercised ∨
      review check_b9076149f48b_15 e = .prohibited ↔ occurred check_b9076149f48b_15 e :=
  event_iff check_b9076149f48b_15 e
example : tests check_b9076149f48b_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第三十一条（节选）　农民专业合作社应当实行社务公开。
正向行为及其限定核对
-/
def check_b9076149f48b_31 : Rule :=
  ⟨"农民专业合作社", .duty, none, "实行", "社务公开"⟩
theorem rule_b9076149f48b_31 (e : Evidence) :
    review check_b9076149f48b_31 e = .fulfilled ∨ review check_b9076149f48b_31 e = .exercised ∨
      review check_b9076149f48b_31 e = .prohibited ↔ occurred check_b9076149f48b_31 e :=
  event_iff check_b9076149f48b_31 e
example : tests check_b9076149f48b_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第七条（节选）　国家机关和具有管理公共事务职能的事业单位工作人员在办公、会议、接受媒体采访等面向公众的发言及公务活动中，应当使用普通话。
正向行为及其限定核对
-/
def check_c41f018e438d_7 : Rule :=
  ⟨"国家机关和具有管理公共事务职能的事业单位工作人员在办公、会议、接受媒体采访等面向公众的发言及公务活动中，", .duty, none, "使用", "普通话"⟩
theorem rule_c41f018e438d_7 (e : Evidence) :
    review check_c41f018e438d_7 e = .fulfilled ∨ review check_c41f018e438d_7 e = .exercised ∨
      review check_c41f018e438d_7 e = .prohibited ↔ occurred check_c41f018e438d_7 e :=
  event_iff check_c41f018e438d_7 e
example : tests check_c41f018e438d_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第八条（节选）　学校、幼儿园及其他教育机构的教育教学用书、试卷、教师板书以及校刊（报）等，应当使用规范汉字。
正向行为及其限定核对
-/
def check_c41f018e438d_8 : Rule :=
  ⟨"学校、幼儿园及其他教育机构的教育教学用书、试卷、教师板书以及校刊（报）等，", .duty, none, "使用", "规范汉字"⟩
theorem rule_c41f018e438d_8 (e : Evidence) :
    review check_c41f018e438d_8 e = .fulfilled ∨ review check_c41f018e438d_8 e = .exercised ∨
      review check_c41f018e438d_8 e = .prohibited ↔ occurred check_c41f018e438d_8 e :=
  event_iff check_c41f018e438d_8 e
example : tests check_c41f018e438d_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第九条（节选）　电影、电视的字幕及其他公示性的文字，应当使用规范汉字。
正向行为及其限定核对
-/
def check_c41f018e438d_9 : Rule :=
  ⟨"电影、电视的字幕及其他公示性的文字，", .duty, none, "使用", "规范汉字"⟩
theorem rule_c41f018e438d_9 (e : Evidence) :
    review check_c41f018e438d_9 e = .fulfilled ∨ review check_c41f018e438d_9 e = .exercised ∨
      review check_c41f018e438d_9 e = .prohibited ↔ occurred check_c41f018e438d_9 e :=
  event_iff check_c41f018e438d_9 e
example : tests check_c41f018e438d_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第十七条（节选）　广告用字不得使用繁体字和已经废止的异体字、简化字，
禁止行为与对象同案核对
-/
def check_c41f018e438d_17 : Rule :=
  ⟨"广告用字", .ban, none, "使用", "繁体字和已经废止的异体字、简化字"⟩
theorem rule_c41f018e438d_17 (e : Evidence) :
    review check_c41f018e438d_17 e = .fulfilled ∨ review check_c41f018e438d_17 e = .exercised ∨
      review check_c41f018e438d_17 e = .prohibited ↔ occurred check_c41f018e438d_17 e :=
  event_iff check_c41f018e438d_17 e
example : tests check_c41f018e438d_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第十六条（节选）　企业主要负责人的近亲属不得作为本企业基层工会委员会成员的人选。
禁止行为与对象同案核对
-/
def check_1e5dcf0eaa52_16 : Rule :=
  ⟨"企业主要负责人的近亲属", .ban, none, "作为", "本企业基层工会委员会成员的人选"⟩
theorem rule_1e5dcf0eaa52_16 (e : Evidence) :
    review check_1e5dcf0eaa52_16 e = .fulfilled ∨ review check_1e5dcf0eaa52_16 e = .exercised ∨
      review check_1e5dcf0eaa52_16 e = .prohibited ↔ occurred check_1e5dcf0eaa52_16 e :=
  event_iff check_1e5dcf0eaa52_16 e
example : tests check_1e5dcf0eaa52_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第二十四条（节选）　集体合同草案应当提交职工代表大会或者全体职工讨论通过。
正向行为及其限定核对
-/
def check_1e5dcf0eaa52_24 : Rule :=
  ⟨"集体合同草案", .duty, none, "提交", "职工代表大会或者全体职工讨论通过"⟩
theorem rule_1e5dcf0eaa52_24 (e : Evidence) :
    review check_1e5dcf0eaa52_24 e = .fulfilled ∨ review check_1e5dcf0eaa52_24 e = .exercised ∨
      review check_1e5dcf0eaa52_24 e = .prohibited ↔ occurred check_1e5dcf0eaa52_24 e :=
  event_iff check_1e5dcf0eaa52_24 e
example : tests check_1e5dcf0eaa52_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第三十六条（节选）　企业、事业单位、社会组织应当建立健全职工大会或者职工代表大会以及其他形式的民主管理制度。
正向行为及其限定核对
-/
def check_1e5dcf0eaa52_36 : Rule :=
  ⟨"企业、事业单位、社会组织", .duty, none, "建立健全", "职工大会或者职工代表大会以及其他形式的民主管理制度"⟩
theorem rule_1e5dcf0eaa52_36 (e : Evidence) :
    review check_1e5dcf0eaa52_36 e = .fulfilled ∨ review check_1e5dcf0eaa52_36 e = .exercised ∨
      review check_1e5dcf0eaa52_36 e = .prohibited ↔ occurred check_1e5dcf0eaa52_36 e :=
  event_iff check_1e5dcf0eaa52_36 e
example : tests check_1e5dcf0eaa52_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第六条（节选）　在本省各级各类学校和其他教育机构中任教的教师，必须具备教师资格。
正向行为及其限定核对
-/
def check_e0bc554e1d1d_6 : Rule :=
  ⟨"在本省各级各类学校和其他教育机构中任教的教师，", .duty, none, "具备", "教师资格"⟩
theorem rule_e0bc554e1d1d_6 (e : Evidence) :
    review check_e0bc554e1d1d_6 e = .fulfilled ∨ review check_e0bc554e1d1d_6 e = .exercised ∨
      review check_e0bc554e1d1d_6 e = .prohibited ↔ occurred check_e0bc554e1d1d_6 e :=
  event_iff check_e0bc554e1d1d_6 e
example : tests check_e0bc554e1d1d_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第二十九条（节选）　用人单位应当保障残疾职工的合法权益，
正向行为及其限定核对
-/
def check_bed25dc007e5_29 : Rule :=
  ⟨"用人单位", .duty, none, "保障", "残疾职工的合法权益"⟩
theorem rule_bed25dc007e5_29 (e : Evidence) :
    review check_bed25dc007e5_29 e = .fulfilled ∨ review check_bed25dc007e5_29 e = .exercised ∨
      review check_bed25dc007e5_29 e = .prohibited ↔ occurred check_bed25dc007e5_29 e :=
  event_iff check_bed25dc007e5_29 e
example : tests check_bed25dc007e5_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第四十条（节选）　供水、供电、供热、供气、通信等公共服务单位，应当优化报装流程，
正向行为及其限定核对
-/
def check_5824505e4a11_40 : Rule :=
  ⟨"供水、供电、供热、供气、通信等公共服务单位，", .duty, none, "优化", "报装流程"⟩
theorem rule_5824505e4a11_40 (e : Evidence) :
    review check_5824505e4a11_40 e = .fulfilled ∨ review check_5824505e4a11_40 e = .exercised ∨
      review check_5824505e4a11_40 e = .prohibited ↔ occurred check_5824505e4a11_40 e :=
  event_iff check_5824505e4a11_40 e
example : tests check_5824505e4a11_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第三十五条（节选）　工业企业应当采用节水新工艺、新技术和新设备，
正向行为及其限定核对
-/
def check_c8ac1cd755d4_35 : Rule :=
  ⟨"工业企业", .duty, none, "采用", "节水新工艺、新技术和新设备"⟩
theorem rule_c8ac1cd755d4_35 (e : Evidence) :
    review check_c8ac1cd755d4_35 e = .fulfilled ∨ review check_c8ac1cd755d4_35 e = .exercised ∨
      review check_c8ac1cd755d4_35 e = .prohibited ↔ occurred check_c8ac1cd755d4_35 e :=
  event_iff check_c8ac1cd755d4_35 e
example : tests check_c8ac1cd755d4_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第三条（节选）　国家机关、社会团体、企业事业单位以及其他组织和公民，应当依法履行禁毒职责或者义务。
正向行为及其限定核对
-/
def check_22c99d627fbe_3 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位以及其他组织和公民，", .duty, (some "依法"), "履行", "禁毒职责或者义务"⟩
theorem rule_22c99d627fbe_3 (e : Evidence) :
    review check_22c99d627fbe_3 e = .fulfilled ∨ review check_22c99d627fbe_3 e = .exercised ∨
      review check_22c99d627fbe_3 e = .prohibited ↔ occurred check_22c99d627fbe_3 e :=
  event_iff check_22c99d627fbe_3 e
example : tests check_22c99d627fbe_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第三十六条（节选）　捐赠的实物应当具有使用价值，
正向行为及其限定核对
-/
def check_16098ed68b90_36 : Rule :=
  ⟨"捐赠的实物", .duty, none, "具有", "使用价值"⟩
theorem rule_16098ed68b90_36 (e : Evidence) :
    review check_16098ed68b90_36 e = .fulfilled ∨ review check_16098ed68b90_36 e = .exercised ∨
      review check_16098ed68b90_36 e = .prohibited ↔ occurred check_16098ed68b90_36 e :=
  event_iff check_16098ed68b90_36 e
example : tests check_16098ed68b90_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第四条（节选）　各级人民政府、业务主管部门、企业事业组织，应当加强对统计工作的领导和监督，
正向行为及其限定核对
-/
def check_6130e969ab9d_4 : Rule :=
  ⟨"各级人民政府、业务主管部门、企业事业组织，", .duty, none, "加强", "对统计工作的领导和监督"⟩
theorem rule_6130e969ab9d_4 (e : Evidence) :
    review check_6130e969ab9d_4 e = .fulfilled ∨ review check_6130e969ab9d_4 e = .exercised ∨
      review check_6130e969ab9d_4 e = .prohibited ↔ occurred check_6130e969ab9d_4 e :=
  event_iff check_6130e969ab9d_4 e
example : tests check_6130e969ab9d_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第三十八条（节选）　社区以及居民委员会、村民委员会的老年人管理服务工作人员，可以纳入政府公益性岗位给予补贴。
可选行为及其限定核对
-/
def check_d8db80da7842_38 : Rule :=
  ⟨"社区以及居民委员会、村民委员会的老年人管理服务工作人员，", .option, none, "纳入", "政府公益性岗位给予补贴"⟩
theorem rule_d8db80da7842_38 (e : Evidence) :
    review check_d8db80da7842_38 e = .fulfilled ∨ review check_d8db80da7842_38 e = .exercised ∨
      review check_d8db80da7842_38 e = .prohibited ↔ occurred check_d8db80da7842_38 e :=
  event_iff check_d8db80da7842_38 e
example : tests check_d8db80da7842_38 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第十七条（节选）　任何人不得擅自驾驶未经注册登记的机动车上道路行驶。
禁止行为明示修饰语核对
-/
def check_d4eb0b0ee6bd_17 : Rule :=
  ⟨"任何人", .ban, (some "擅自"), "驾驶", "未经注册登记的机动车上道路行驶"⟩
theorem rule_d4eb0b0ee6bd_17 (e : Evidence) :
    review check_d4eb0b0ee6bd_17 e = .fulfilled ∨ review check_d4eb0b0ee6bd_17 e = .exercised ∨
      review check_d4eb0b0ee6bd_17 e = .prohibited ↔ occurred check_d4eb0b0ee6bd_17 e :=
  event_iff check_d4eb0b0ee6bd_17 e
example : tests check_d4eb0b0ee6bd_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第二十五条（节选）　与防洪有关的水利工程采取承包、租赁、股份制或者股份合作制等方式经营的，经营者必须服从水行政主管部门的统一管理和防汛调度，
正向行为及其限定核对
-/
def check_0fe6b905fee2_25 : Rule :=
  ⟨"与防洪有关的水利工程采取承包、租赁、股份制或者股份合作制等方式经营的，经营者", .duty, none, "服从", "水行政主管部门的统一管理和防汛调度"⟩
theorem rule_0fe6b905fee2_25 (e : Evidence) :
    review check_0fe6b905fee2_25 e = .fulfilled ∨ review check_0fe6b905fee2_25 e = .exercised ∨
      review check_0fe6b905fee2_25 e = .prohibited ↔ occurred check_0fe6b905fee2_25 e :=
  event_iff check_0fe6b905fee2_25 e
example : tests check_0fe6b905fee2_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第二十四条（节选）　公共就业服务机构不得从事经营性活动。
禁止行为与对象同案核对
-/
def check_561be661a124_24 : Rule :=
  ⟨"公共就业服务机构", .ban, none, "从事", "经营性活动"⟩
theorem rule_561be661a124_24 (e : Evidence) :
    review check_561be661a124_24 e = .fulfilled ∨ review check_561be661a124_24 e = .exercised ∨
      review check_561be661a124_24 e = .prohibited ↔ occurred check_561be661a124_24 e :=
  event_iff check_561be661a124_24 e
example : tests check_561be661a124_24 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第二十五条（节选）　各级工会、共产主义青年团、妇女联合会和其他社会团体、组织的就业服务机构开展公益性就业服务活动，本级人民政府应当给予必要支持。
正向行为及其限定核对
-/
def check_561be661a124_25 : Rule :=
  ⟨"各级工会、共产主义青年团、妇女联合会和其他社会团体、组织的就业服务机构开展公益性就业服务活动，本级人民政府", .duty, none, "给予", "必要支持"⟩
theorem rule_561be661a124_25 (e : Evidence) :
    review check_561be661a124_25 e = .fulfilled ∨ review check_561be661a124_25 e = .exercised ∨
      review check_561be661a124_25 e = .prohibited ↔ occurred check_561be661a124_25 e :=
  event_iff check_561be661a124_25 e
example : tests check_561be661a124_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第三十条（节选）　志愿服务基金会可以依法组织募捐、接受捐赠。
可选行为及其限定核对
-/
def check_9a8640773da2_30 : Rule :=
  ⟨"志愿服务基金会", .option, (some "依法"), "组织", "募捐、接受捐赠"⟩
theorem rule_9a8640773da2_30 (e : Evidence) :
    review check_9a8640773da2_30 e = .fulfilled ∨ review check_9a8640773da2_30 e = .exercised ∨
      review check_9a8640773da2_30 e = .prohibited ↔ occurred check_9a8640773da2_30 e :=
  event_iff check_9a8640773da2_30 e
example : tests check_9a8640773da2_30 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第四十二条（节选）　从事旅游客运经营，应当取得相关运输经营许可证和车辆营运证。
正向行为及其限定核对
-/
def check_115f71d614de_42 : Rule :=
  ⟨"从事旅游客运经营，", .duty, none, "取得", "相关运输经营许可证和车辆营运证"⟩
theorem rule_115f71d614de_42 (e : Evidence) :
    review check_115f71d614de_42 e = .fulfilled ∨ review check_115f71d614de_42 e = .exercised ∨
      review check_115f71d614de_42 e = .prohibited ↔ occurred check_115f71d614de_42 e :=
  event_iff check_115f71d614de_42 e
example : tests check_115f71d614de_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第十九条（节选）　设置、使用无线电台（站）的单位和个人，应当严格执行国家法律、法规以及相关技术规范，
正向行为及其限定核对
-/
def check_7b73e7fdc556_19 : Rule :=
  ⟨"设置、使用无线电台（站）的单位和个人，", .duty, (some "严格"), "执行", "国家法律、法规以及相关技术规范"⟩
theorem rule_7b73e7fdc556_19 (e : Evidence) :
    review check_7b73e7fdc556_19 e = .fulfilled ∨ review check_7b73e7fdc556_19 e = .exercised ∨
      review check_7b73e7fdc556_19 e = .prohibited ↔ occurred check_7b73e7fdc556_19 e :=
  event_iff check_7b73e7fdc556_19 e
example : tests check_7b73e7fdc556_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第十八条（节选）　提名时选民应当填写村民委员会主任、副主任、委员候选人提名表，
正向行为及其限定核对
-/
def check_9aa1d2537adf_18 : Rule :=
  ⟨"提名时选民", .duty, none, "填写", "村民委员会主任、副主任、委员候选人提名表"⟩
theorem rule_9aa1d2537adf_18 (e : Evidence) :
    review check_9aa1d2537adf_18 e = .fulfilled ∨ review check_9aa1d2537adf_18 e = .exercised ∨
      review check_9aa1d2537adf_18 e = .prohibited ↔ occurred check_9aa1d2537adf_18 e :=
  event_iff check_9aa1d2537adf_18 e
example : tests check_9aa1d2537adf_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第三条（节选）　标准化工作应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_68fd06760ad0_3 : Rule :=
  ⟨"标准化工作", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_68fd06760ad0_3 (e : Evidence) :
    review check_68fd06760ad0_3 e = .fulfilled ∨ review check_68fd06760ad0_3 e = .exercised ∨
      review check_68fd06760ad0_3 e = .prohibited ↔ occurred check_68fd06760ad0_3 e :=
  event_iff check_68fd06760ad0_3 e
example : tests check_68fd06760ad0_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第二十四条（节选）　在本省举办具有重大影响的国际会议、全国性会议和本行政区域内的重大政治、经济、贸易、科学、文化、体育、外事、宗教等活动，主办单位应当通知本级档案行政管理部门或者综合档案馆，
正向行为及其限定核对
-/
def check_39788490fa08_24 : Rule :=
  ⟨"在本省举办具有重大影响的国际会议、全国性会议和本行政区域内的重大政治、经济、贸易、科学、文化、体育、外事、宗教等活动，主办单位", .duty, none, "通知", "本级档案行政管理部门或者综合档案馆"⟩
theorem rule_39788490fa08_24 (e : Evidence) :
    review check_39788490fa08_24 e = .fulfilled ∨ review check_39788490fa08_24 e = .exercised ∨
      review check_39788490fa08_24 e = .prohibited ↔ occurred check_39788490fa08_24 e :=
  event_iff check_39788490fa08_24 e
example : tests check_39788490fa08_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第十条（节选）　国家所有的林地和林地上的森林、林木可以依法确定给林业经营者使用。
可选行为及其限定核对
-/
def check_d5a3e04a9e1a_10 : Rule :=
  ⟨"国家所有的林地和林地上的森林、林木", .option, (some "依法"), "确定", "给林业经营者使用"⟩
theorem rule_d5a3e04a9e1a_10 (e : Evidence) :
    review check_d5a3e04a9e1a_10 e = .fulfilled ∨ review check_d5a3e04a9e1a_10 e = .exercised ∨
      review check_d5a3e04a9e1a_10 e = .prohibited ↔ occurred check_d5a3e04a9e1a_10 e :=
  event_iff check_d5a3e04a9e1a_10 e
example : tests check_d5a3e04a9e1a_10 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第二十一条（节选）　太阳能、风能建设项目应当依法进行环境影响评价，
正向行为及其限定核对
-/
def check_d97334135891_21 : Rule :=
  ⟨"太阳能、风能建设项目", .duty, (some "依法"), "进行", "环境影响评价"⟩
theorem rule_d97334135891_21 (e : Evidence) :
    review check_d97334135891_21 e = .fulfilled ∨ review check_d97334135891_21 e = .exercised ∨
      review check_d97334135891_21 e = .prohibited ↔ occurred check_d97334135891_21 e :=
  event_iff check_d97334135891_21 e
example : tests check_d97334135891_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第二十条（节选）　无法避让的，应当提高防治标准，
正向行为及其限定核对
-/
def check_882d21ad74e2_20 : Rule :=
  ⟨"无法避让的，", .duty, none, "提高", "防治标准"⟩
theorem rule_882d21ad74e2_20 (e : Evidence) :
    review check_882d21ad74e2_20 e = .fulfilled ∨ review check_882d21ad74e2_20 e = .exercised ∨
      review check_882d21ad74e2_20 e = .prohibited ↔ occurred check_882d21ad74e2_20 e :=
  event_iff check_882d21ad74e2_20 e
example : tests check_882d21ad74e2_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第二十一条（节选）　超限超载检测可以采取固定站点检测、流动检测、不停车检测等方式。
可选行为及其限定核对
-/
def check_11747e6df200_21 : Rule :=
  ⟨"超限超载检测", .option, none, "采取", "固定站点检测、流动检测、不停车检测等方式"⟩
theorem rule_11747e6df200_21 (e : Evidence) :
    review check_11747e6df200_21 e = .fulfilled ∨ review check_11747e6df200_21 e = .exercised ∨
      review check_11747e6df200_21 e = .prohibited ↔ occurred check_11747e6df200_21 e :=
  event_iff check_11747e6df200_21 e
example : tests check_11747e6df200_21 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第七条（节选）　从事测绘活动，应当使用国家规定的测绘基准和测绘系统，
正向行为及其限定核对
-/
def check_e5abfe534a05_7 : Rule :=
  ⟨"从事测绘活动，", .duty, none, "使用", "国家规定的测绘基准和测绘系统"⟩
theorem rule_e5abfe534a05_7 (e : Evidence) :
    review check_e5abfe534a05_7 e = .fulfilled ∨ review check_e5abfe534a05_7 e = .exercised ∨
      review check_e5abfe534a05_7 e = .prohibited ↔ occurred check_e5abfe534a05_7 e :=
  event_iff check_e5abfe534a05_7 e
example : tests check_e5abfe534a05_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第二十五条（节选）　测绘单位不得超越资质等级许可的范围从事测绘活动，
禁止行为与对象同案核对
-/
def check_e5abfe534a05_25 : Rule :=
  ⟨"测绘单位", .ban, none, "超越", "资质等级许可的范围从事测绘活动"⟩
theorem rule_e5abfe534a05_25 (e : Evidence) :
    review check_e5abfe534a05_25 e = .fulfilled ∨ review check_e5abfe534a05_25 e = .exercised ∨
      review check_e5abfe534a05_25 e = .prohibited ↔ occurred check_e5abfe534a05_25 e :=
  event_iff check_e5abfe534a05_25 e
example : tests check_e5abfe534a05_25 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第三十二条（节选）　经营者不得强迫消费者购买商品或者接受服务，
禁止行为与对象同案核对
-/
def check_79513a30ca8f_32 : Rule :=
  ⟨"经营者", .ban, none, "强迫", "消费者购买商品或者接受服务"⟩
theorem rule_79513a30ca8f_32 (e : Evidence) :
    review check_79513a30ca8f_32 e = .fulfilled ∨ review check_79513a30ca8f_32 e = .exercised ∨
      review check_79513a30ca8f_32 e = .prohibited ↔ occurred check_79513a30ca8f_32 e :=
  event_iff check_79513a30ca8f_32 e
example : tests check_79513a30ca8f_32 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文节选
第六条（节选）　价格认定机构进行涉案财物价格认定不得收取任何费用，
禁止行为与对象同案核对
-/
def check_9667a1721f6c_6 : Rule :=
  ⟨"价格认定机构进行涉案财物价格认定", .ban, none, "收取", "任何费用"⟩
theorem rule_9667a1721f6c_6 (e : Evidence) :
    review check_9667a1721f6c_6 e = .fulfilled ∨ review check_9667a1721f6c_6 e = .exercised ∨
      review check_9667a1721f6c_6 e = .prohibited ↔ occurred check_9667a1721f6c_6 e :=
  event_iff check_9667a1721f6c_6 e
example : tests check_9667a1721f6c_6 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文节选
第四条（节选）　全社会都应当尊重回族等少数民族的清真饮食习俗。
正向行为及其限定核对
-/
def check_20aa1fb37fbd_4 : Rule :=
  ⟨"全社会都", .duty, none, "尊重", "回族等少数民族的清真饮食习俗"⟩
theorem rule_20aa1fb37fbd_4 (e : Evidence) :
    review check_20aa1fb37fbd_4 e = .fulfilled ∨ review check_20aa1fb37fbd_4 e = .exercised ∨
      review check_20aa1fb37fbd_4 e = .prohibited ↔ occurred check_20aa1fb37fbd_4 e :=
  event_iff check_20aa1fb37fbd_4 e
example : tests check_20aa1fb37fbd_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文节选
第十四条（节选）　集贸市场、商场、超市、宾馆饭店等场所经营清真食品的，应当设置清真食品专用区域或者专用柜台、摊位，
正向行为及其限定核对
-/
def check_20aa1fb37fbd_14 : Rule :=
  ⟨"集贸市场、商场、超市、宾馆饭店等场所经营清真食品的，", .duty, none, "设置", "清真食品专用区域或者专用柜台、摊位"⟩
theorem rule_20aa1fb37fbd_14 (e : Evidence) :
    review check_20aa1fb37fbd_14 e = .fulfilled ∨ review check_20aa1fb37fbd_14 e = .exercised ∨
      review check_20aa1fb37fbd_14 e = .prohibited ↔ occurred check_20aa1fb37fbd_14 e :=
  event_iff check_20aa1fb37fbd_14 e
example : tests check_20aa1fb37fbd_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第六十条（节选）　渭河流域设区的市、县（市、区）人民政府应当合理规划工业和城乡建设布局，
正向行为及其限定核对
-/
def check_872bf1468634_60 : Rule :=
  ⟨"渭河流域设区的市、县（市、区）人民政府", .duty, (some "合理"), "规划", "工业和城乡建设布局"⟩
theorem rule_872bf1468634_60 (e : Evidence) :
    review check_872bf1468634_60 e = .fulfilled ∨ review check_872bf1468634_60 e = .exercised ∨
      review check_872bf1468634_60 e = .prohibited ↔ occurred check_872bf1468634_60 e :=
  event_iff check_872bf1468634_60 e
example : tests check_872bf1468634_60 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第六十五条（节选）　在渭河干流及其支流河道新建、改建、扩建排污口，应当符合渭河水功能区划、防洪规划、水资源保护规划、水域岸线保护利用规划和生态环境影响评价要求，
正向行为及其限定核对
-/
def check_872bf1468634_65 : Rule :=
  ⟨"在渭河干流及其支流河道新建、改建、扩建排污口，", .duty, none, "符合", "渭河水功能区划、防洪规划、水资源保护规划、水域岸线保护利用规划和生态环境影响评价要求"⟩
theorem rule_872bf1468634_65 (e : Evidence) :
    review check_872bf1468634_65 e = .fulfilled ∨ review check_872bf1468634_65 e = .exercised ∨
      review check_872bf1468634_65 e = .prohibited ↔ occurred check_872bf1468634_65 e :=
  event_iff check_872bf1468634_65 e
example : tests check_872bf1468634_65 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第三十九条（节选）　在湿地范围内建设河岸（湖岸）生态景观及符合相关规划的配套性公共服务设施，应当保持河流（湖泊）及沿岸的自然风貌，
正向行为及其限定核对
-/
def check_ec8e9484c4d5_39 : Rule :=
  ⟨"在湿地范围内建设河岸（湖岸）生态景观及符合相关规划的配套性公共服务设施，", .duty, none, "保持", "河流（湖泊）及沿岸的自然风貌"⟩
theorem rule_ec8e9484c4d5_39 (e : Evidence) :
    review check_ec8e9484c4d5_39 e = .fulfilled ∨ review check_ec8e9484c4d5_39 e = .exercised ∨
      review check_ec8e9484c4d5_39 e = .prohibited ↔ occurred check_ec8e9484c4d5_39 e :=
  event_iff check_ec8e9484c4d5_39 e
example : tests check_ec8e9484c4d5_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第四十七条（节选）　湿地保护修复情况应当纳入林长制考核体系，
正向行为及其限定核对
-/
def check_ec8e9484c4d5_47 : Rule :=
  ⟨"湿地保护修复情况", .duty, none, "纳入", "林长制考核体系"⟩
theorem rule_ec8e9484c4d5_47 (e : Evidence) :
    review check_ec8e9484c4d5_47 e = .fulfilled ∨ review check_ec8e9484c4d5_47 e = .exercised ∨
      review check_ec8e9484c4d5_47 e = .prohibited ↔ occurred check_ec8e9484c4d5_47 e :=
  event_iff check_ec8e9484c4d5_47 e
example : tests check_ec8e9484c4d5_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第三十二条（节选）　燃气经营企业对运行满十年的燃气输配管网应当进行安全评估。
正向行为及其限定核对
-/
def check_5a07a741cbbe_32 : Rule :=
  ⟨"燃气经营企业对运行满十年的燃气输配管网", .duty, none, "进行", "安全评估"⟩
theorem rule_5a07a741cbbe_32 (e : Evidence) :
    review check_5a07a741cbbe_32 e = .fulfilled ∨ review check_5a07a741cbbe_32 e = .exercised ∨
      review check_5a07a741cbbe_32 e = .prohibited ↔ occurred check_5a07a741cbbe_32 e :=
  event_iff check_5a07a741cbbe_32 e
example : tests check_5a07a741cbbe_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第三十五条（节选）　单位燃气用户应当安装使用燃气泄漏报警器和安全自动切断装置。
正向行为及其限定核对
-/
def check_5a07a741cbbe_35 : Rule :=
  ⟨"单位燃气用户", .duty, none, "安装", "使用燃气泄漏报警器和安全自动切断装置"⟩
theorem rule_5a07a741cbbe_35 (e : Evidence) :
    review check_5a07a741cbbe_35 e = .fulfilled ∨ review check_5a07a741cbbe_35 e = .exercised ∨
      review check_5a07a741cbbe_35 e = .prohibited ↔ occurred check_5a07a741cbbe_35 e :=
  event_iff check_5a07a741cbbe_35 e
example : tests check_5a07a741cbbe_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第二十四条（节选）　报社、广播电台、电视台和计算机互联网站应当利用大众传播媒体开辟科普专版、专栏、专题节目；
正向行为及其限定核对
-/
def check_e3264b2340ff_24 : Rule :=
  ⟨"报社、广播电台、电视台和计算机互联网站", .duty, none, "利用", "大众传播媒体开辟科普专版、专栏、专题节目"⟩
theorem rule_e3264b2340ff_24 (e : Evidence) :
    review check_e3264b2340ff_24 e = .fulfilled ∨ review check_e3264b2340ff_24 e = .exercised ∨
      review check_e3264b2340ff_24 e = .prohibited ↔ occurred check_e3264b2340ff_24 e :=
  event_iff check_e3264b2340ff_24 e
example : tests check_e3264b2340ff_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第三条（节选）　科学技术进步工作应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_44af9bd304ee_3 : Rule :=
  ⟨"科学技术进步工作", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_44af9bd304ee_3 (e : Evidence) :
    review check_44af9bd304ee_3 e = .fulfilled ∨ review check_44af9bd304ee_3 e = .exercised ∨
      review check_44af9bd304ee_3 e = .prohibited ↔ occurred check_44af9bd304ee_3 e :=
  event_iff check_44af9bd304ee_3 e
example : tests check_44af9bd304ee_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第八条（节选）　秦始皇陵的保护、管理经费和维护、建设资金，应当纳入省、西安市、临潼区人民政府财政预算。
正向行为及其限定核对
-/
def check_b8971c3d0208_8 : Rule :=
  ⟨"秦始皇陵的保护、管理经费和维护、建设资金，", .duty, none, "纳入", "省、西安市、临潼区人民政府财政预算"⟩
theorem rule_b8971c3d0208_8 (e : Evidence) :
    review check_b8971c3d0208_8 e = .fulfilled ∨ review check_b8971c3d0208_8 e = .exercised ∨
      review check_b8971c3d0208_8 e = .prohibited ↔ occurred check_b8971c3d0208_8 e :=
  event_iff check_b8971c3d0208_8 e
example : tests check_b8971c3d0208_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第十一条（节选）　省、西安市、临潼区人民政府及其有关部门对在秦始皇陵保护工作中做出突出贡献的组织和个人，应当给予表彰奖励。
正向行为及其限定核对
-/
def check_b8971c3d0208_11 : Rule :=
  ⟨"省、西安市、临潼区人民政府及其有关部门对在秦始皇陵保护工作中做出突出贡献的组织和个人，", .duty, none, "给予", "表彰奖励"⟩
theorem rule_b8971c3d0208_11 (e : Evidence) :
    review check_b8971c3d0208_11 e = .fulfilled ∨ review check_b8971c3d0208_11 e = .exercised ∨
      review check_b8971c3d0208_11 e = .prohibited ↔ occurred check_b8971c3d0208_11 e :=
  event_iff check_b8971c3d0208_11 e
example : tests check_b8971c3d0208_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第二十二条（节选）　以水为主要原料生产纯净水、矿泉水、饮料等产品的企业，应当依法采用先进的节水生产工艺、技术和设备，
正向行为及其限定核对
-/
def check_d0ebfe740a93_22 : Rule :=
  ⟨"以水为主要原料生产纯净水、矿泉水、饮料等产品的企业，", .duty, (some "依法"), "采用", "先进的节水生产工艺、技术和设备"⟩
theorem rule_d0ebfe740a93_22 (e : Evidence) :
    review check_d0ebfe740a93_22 e = .fulfilled ∨ review check_d0ebfe740a93_22 e = .exercised ∨
      review check_d0ebfe740a93_22 e = .prohibited ↔ occurred check_d0ebfe740a93_22 e :=
  event_iff check_d0ebfe740a93_22 e
example : tests check_d0ebfe740a93_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第二十二条（节选）　用户交寄邮件应当符合国家邮政管理部门规定的准寄内容、封装规格、书写格式，
正向行为及其限定核对
-/
def check_1dd78c77459d_22 : Rule :=
  ⟨"用户交寄邮件", .duty, none, "符合", "国家邮政管理部门规定的准寄内容、封装规格、书写格式"⟩
theorem rule_1dd78c77459d_22 (e : Evidence) :
    review check_1dd78c77459d_22 e = .fulfilled ∨ review check_1dd78c77459d_22 e = .exercised ∨
      review check_1dd78c77459d_22 e = .prohibited ↔ occurred check_1dd78c77459d_22 e :=
  event_iff check_1dd78c77459d_22 e
example : tests check_1dd78c77459d_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第三十八条（节选）　快递运单应当符合服务格式合同要求。
正向行为及其限定核对
-/
def check_1dd78c77459d_38 : Rule :=
  ⟨"快递运单", .duty, none, "符合", "服务格式合同要求"⟩
theorem rule_1dd78c77459d_38 (e : Evidence) :
    review check_1dd78c77459d_38 e = .fulfilled ∨ review check_1dd78c77459d_38 e = .exercised ∨
      review check_1dd78c77459d_38 e = .prohibited ↔ occurred check_1dd78c77459d_38 e :=
  event_iff check_1dd78c77459d_38 e
example : tests check_1dd78c77459d_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第二十八条（节选）　原许可部门收到申请后应当进行现场核查，
正向行为及其限定核对
-/
def check_24bcf4fbd2f5_28 : Rule :=
  ⟨"原许可部门收到申请后", .duty, none, "进行", "现场核查"⟩
theorem rule_24bcf4fbd2f5_28 (e : Evidence) :
    review check_24bcf4fbd2f5_28 e = .fulfilled ∨ review check_24bcf4fbd2f5_28 e = .exercised ∨
      review check_24bcf4fbd2f5_28 e = .prohibited ↔ occurred check_24bcf4fbd2f5_28 e :=
  event_iff check_24bcf4fbd2f5_28 e
example : tests check_24bcf4fbd2f5_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第三十四条（节选）　实施高新技术产业化项目和高新技术企业引进高新技术产业人才，企业支出的住房补贴、安家费可以列入生产经营成本。
可选行为及其限定核对
-/
def check_28b65dc24aef_34 : Rule :=
  ⟨"实施高新技术产业化项目和高新技术企业引进高新技术产业人才，企业支出的住房补贴、安家费", .option, none, "列入", "生产经营成本"⟩
theorem rule_28b65dc24aef_34 (e : Evidence) :
    review check_28b65dc24aef_34 e = .fulfilled ∨ review check_28b65dc24aef_34 e = .exercised ∨
      review check_28b65dc24aef_34 e = .prohibited ↔ occurred check_28b65dc24aef_34 e :=
  event_iff check_28b65dc24aef_34 e
example : tests check_28b65dc24aef_34 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
