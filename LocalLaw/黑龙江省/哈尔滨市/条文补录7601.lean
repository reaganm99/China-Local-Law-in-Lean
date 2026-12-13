import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第九条（节选）　人工影响天气作业地点应当选择在气象灾害多发地带的上风方，
正向行为及其限定核对
-/
def check_b2d3751c88c0_9 : Rule :=
  ⟨"人工影响天气作业地点", .duty, none, "选择", "在气象灾害多发地带的上风方"⟩
theorem rule_b2d3751c88c0_9 (e : Evidence) :
    review check_b2d3751c88c0_9 e = .fulfilled ∨ review check_b2d3751c88c0_9 e = .exercised ∨
      review check_b2d3751c88c0_9 e = .prohibited ↔ occurred check_b2d3751c88c0_9 e :=
  event_iff check_b2d3751c88c0_9 e
example : tests check_b2d3751c88c0_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第七条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_bfd4409ecff7_7 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_bfd4409ecff7_7 (e : Evidence) :
    review check_bfd4409ecff7_7 e = .fulfilled ∨ review check_bfd4409ecff7_7 e = .exercised ∨
      review check_bfd4409ecff7_7 e = .prohibited ↔ occurred check_bfd4409ecff7_7 e :=
  event_iff check_bfd4409ecff7_7 e
example : tests check_bfd4409ecff7_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第八条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_bfd4409ecff7_8 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_bfd4409ecff7_8 (e : Evidence) :
    review check_bfd4409ecff7_8 e = .fulfilled ∨ review check_bfd4409ecff7_8 e = .exercised ∨
      review check_bfd4409ecff7_8 e = .prohibited ↔ occurred check_bfd4409ecff7_8 e :=
  event_iff check_bfd4409ecff7_8 e
example : tests check_bfd4409ecff7_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第十一条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_bfd4409ecff7_11 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_bfd4409ecff7_11 (e : Evidence) :
    review check_bfd4409ecff7_11 e = .fulfilled ∨ review check_bfd4409ecff7_11 e = .exercised ∨
      review check_bfd4409ecff7_11 e = .prohibited ↔ occurred check_bfd4409ecff7_11 e :=
  event_iff check_bfd4409ecff7_11 e
example : tests check_bfd4409ecff7_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第七十六条（节选）　地方性法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_bfd4409ecff7_76 : Rule :=
  ⟨"地方性法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_bfd4409ecff7_76 (e : Evidence) :
    review check_bfd4409ecff7_76 e = .fulfilled ∨ review check_bfd4409ecff7_76 e = .exercised ∨
      review check_bfd4409ecff7_76 e = .prohibited ↔ occurred check_bfd4409ecff7_76 e :=
  event_iff check_bfd4409ecff7_76 e
example : tests check_bfd4409ecff7_76 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文节选
第七条（节选）　旧址保护规划应当纳入市国民经济和社会发展规划、土地利用总体规划和城乡规划。
正向行为及其限定核对
-/
def check_5b477d01b66e_7 : Rule :=
  ⟨"旧址保护规划", .duty, none, "纳入", "市国民经济和社会发展规划、土地利用总体规划和城乡规划"⟩
theorem rule_5b477d01b66e_7 (e : Evidence) :
    review check_5b477d01b66e_7 e = .fulfilled ∨ review check_5b477d01b66e_7 e = .exercised ∨
      review check_5b477d01b66e_7 e = .prohibited ↔ occurred check_5b477d01b66e_7 e :=
  event_iff check_5b477d01b66e_7 e
example : tests check_5b477d01b66e_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第八条（节选）　政府建设的公共体育设施的维护管理费用应当列入同级财政预算，
正向行为及其限定核对
-/
def check_9caed8fef630_8 : Rule :=
  ⟨"政府建设的公共体育设施的维护管理费用", .duty, none, "列入", "同级财政预算"⟩
theorem rule_9caed8fef630_8 (e : Evidence) :
    review check_9caed8fef630_8 e = .fulfilled ∨ review check_9caed8fef630_8 e = .exercised ∨
      review check_9caed8fef630_8 e = .prohibited ↔ occurred check_9caed8fef630_8 e :=
  event_iff check_9caed8fef630_8 e
example : tests check_9caed8fef630_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第十六条（节选）　广播、电视、报纸等新闻媒体，应当做好养犬管理法律、法规及养犬知识的宣传教育工作。
正向行为及其限定核对
-/
def check_fe3a14d16910_16 : Rule :=
  ⟨"广播、电视、报纸等新闻媒体，", .duty, none, "做好", "养犬管理法律、法规及养犬知识的宣传教育工作"⟩
theorem rule_fe3a14d16910_16 (e : Evidence) :
    review check_fe3a14d16910_16 e = .fulfilled ∨ review check_fe3a14d16910_16 e = .exercised ∨
      review check_fe3a14d16910_16 e = .prohibited ↔ occurred check_fe3a14d16910_16 e :=
  event_iff check_fe3a14d16910_16 e
example : tests check_fe3a14d16910_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文节选
第十九条（节选）　从事畜禽养殖活动，应当符合禁养区、限养区的有关规定，
正向行为及其限定核对
-/
def check_88a5f9195744_19 : Rule :=
  ⟨"从事畜禽养殖活动，", .duty, none, "符合", "禁养区、限养区的有关规定"⟩
theorem rule_88a5f9195744_19 (e : Evidence) :
    review check_88a5f9195744_19 e = .fulfilled ∨ review check_88a5f9195744_19 e = .exercised ∨
      review check_88a5f9195744_19 e = .prohibited ↔ occurred check_88a5f9195744_19 e :=
  event_iff check_88a5f9195744_19 e
example : tests check_88a5f9195744_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第五十二条（节选）　市、县（市）人民政府应当建设生活垃圾、建筑垃圾处理设施或者设置处理场所，
正向行为及其限定核对
-/
def check_3dc8d3147aba_52 : Rule :=
  ⟨"市、县（市）人民政府", .duty, none, "建设", "生活垃圾、建筑垃圾处理设施或者设置处理场所"⟩
theorem rule_3dc8d3147aba_52 (e : Evidence) :
    review check_3dc8d3147aba_52 e = .fulfilled ∨ review check_3dc8d3147aba_52 e = .exercised ∨
      review check_3dc8d3147aba_52 e = .prohibited ↔ occurred check_3dc8d3147aba_52 e :=
  event_iff check_3dc8d3147aba_52 e
example : tests check_3dc8d3147aba_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第五十三条（节选）　环境卫生设施的产权单位或者管理单位，应当加强设施的管理并定期保洁、维修、更新，
正向行为及其限定核对
-/
def check_3dc8d3147aba_53 : Rule :=
  ⟨"环境卫生设施的产权单位或者管理单位，", .duty, none, "加强", "设施的管理并定期保洁、维修、更新"⟩
theorem rule_3dc8d3147aba_53 (e : Evidence) :
    review check_3dc8d3147aba_53 e = .fulfilled ∨ review check_3dc8d3147aba_53 e = .exercised ∨
      review check_3dc8d3147aba_53 e = .prohibited ↔ occurred check_3dc8d3147aba_53 e :=
  event_iff check_3dc8d3147aba_53 e
example : tests check_3dc8d3147aba_53 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第六十条（节选）　镇和乡人民政府所在地建成区内主要街路两侧的建筑物、构筑物以及其他设施应当保持整洁、完好；
正向行为及其限定核对
-/
def check_3dc8d3147aba_60 : Rule :=
  ⟨"镇和乡人民政府所在地建成区内主要街路两侧的建筑物、构筑物以及其他设施", .duty, none, "保持", "整洁、完好"⟩
theorem rule_3dc8d3147aba_60 (e : Evidence) :
    review check_3dc8d3147aba_60 e = .fulfilled ∨ review check_3dc8d3147aba_60 e = .exercised ∨
      review check_3dc8d3147aba_60 e = .prohibited ↔ occurred check_3dc8d3147aba_60 e :=
  event_iff check_3dc8d3147aba_60 e
example : tests check_3dc8d3147aba_60 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第七十九条（节选）　本条例垃圾管理的有关规定，暂不具备条件的县（市），县（市）人民政府应当制定实施计划，
正向行为及其限定核对
-/
def check_3dc8d3147aba_79 : Rule :=
  ⟨"本条例垃圾管理的有关规定，暂不具备条件的县（市），县（市）人民政府", .duty, none, "制定", "实施计划"⟩
theorem rule_3dc8d3147aba_79 (e : Evidence) :
    review check_3dc8d3147aba_79 e = .fulfilled ∨ review check_3dc8d3147aba_79 e = .exercised ∨
      review check_3dc8d3147aba_79 e = .prohibited ↔ occurred check_3dc8d3147aba_79 e :=
  event_iff check_3dc8d3147aba_79 e
example : tests check_3dc8d3147aba_79 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第五十二条（节选）　对农村村民住宅建设进行开工前核验和竣工后核实，应当实行管理与服务相结合，
正向行为及其限定核对
-/
def check_74a9f6ad62ef_52 : Rule :=
  ⟨"对农村村民住宅建设进行开工前核验和竣工后核实，", .duty, none, "实行", "管理与服务相结合"⟩
theorem rule_74a9f6ad62ef_52 (e : Evidence) :
    review check_74a9f6ad62ef_52 e = .fulfilled ∨ review check_74a9f6ad62ef_52 e = .exercised ∨
      review check_74a9f6ad62ef_52 e = .prohibited ↔ occurred check_74a9f6ad62ef_52 e :=
  event_iff check_74a9f6ad62ef_52 e
example : tests check_74a9f6ad62ef_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第八条（节选）　任何单位和个人应当尊重环卫作业人员劳动成果，
正向行为及其限定核对
-/
def check_9f4c47e96ee3_8 : Rule :=
  ⟨"任何单位和个人", .duty, none, "尊重", "环卫作业人员劳动成果"⟩
theorem rule_9f4c47e96ee3_8 (e : Evidence) :
    review check_9f4c47e96ee3_8 e = .fulfilled ∨ review check_9f4c47e96ee3_8 e = .exercised ∨
      review check_9f4c47e96ee3_8 e = .prohibited ↔ occurred check_9f4c47e96ee3_8 e :=
  event_iff check_9f4c47e96ee3_8 e
example : tests check_9f4c47e96ee3_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第二十三条（节选）　城市绿地内铺装道路、广场和有行道树的人行道等，应当使用透水、透气、防滑材料。
正向行为及其限定核对
-/
def check_89070957948b_23 : Rule :=
  ⟨"城市绿地内铺装道路、广场和有行道树的人行道等，", .duty, none, "使用", "透水、透气、防滑材料"⟩
theorem rule_89070957948b_23 (e : Evidence) :
    review check_89070957948b_23 e = .fulfilled ∨ review check_89070957948b_23 e = .exercised ∨
      review check_89070957948b_23 e = .prohibited ↔ occurred check_89070957948b_23 e :=
  event_iff check_89070957948b_23 e
example : tests check_89070957948b_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第二十五条（节选）　城市道路养护维修作业应当采用低噪声、防扬尘的施工设备和施工方法。
正向行为及其限定核对
-/
def check_764f5b15458f_25 : Rule :=
  ⟨"城市道路养护维修作业", .duty, none, "采用", "低噪声、防扬尘的施工设备和施工方法"⟩
theorem rule_764f5b15458f_25 (e : Evidence) :
    review check_764f5b15458f_25 e = .fulfilled ∨ review check_764f5b15458f_25 e = .exercised ∨
      review check_764f5b15458f_25 e = .prohibited ↔ occurred check_764f5b15458f_25 e :=
  event_iff check_764f5b15458f_25 e
example : tests check_764f5b15458f_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第三条（节选）　国家机关、企业事业单位、社会团体、城乡基层群众性自治组织以及其他组织应当采取必要措施消除性别歧视，
正向行为及其限定核对
-/
def check_7cb2c352e524_3 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体、城乡基层群众性自治组织以及其他组织", .duty, none, "采取", "必要措施消除性别歧视"⟩
theorem rule_7cb2c352e524_3 (e : Evidence) :
    review check_7cb2c352e524_3 e = .fulfilled ∨ review check_7cb2c352e524_3 e = .exercised ∨
      review check_7cb2c352e524_3 e = .prohibited ↔ occurred check_7cb2c352e524_3 e :=
  event_iff check_7cb2c352e524_3 e
example : tests check_7cb2c352e524_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市寒冷季节室外劳动保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017c210072971559
原文节选
第九条（节选）　用人单位拒不改正的，工会组织应当提请政府有关部门依法处理，
正向行为及其限定核对
-/
def check_9922a33d71d1_9 : Rule :=
  ⟨"用人单位拒不改正的，工会组织", .duty, none, "提请", "政府有关部门依法处理"⟩
theorem rule_9922a33d71d1_9 (e : Evidence) :
    review check_9922a33d71d1_9 e = .fulfilled ∨ review check_9922a33d71d1_9 e = .exercised ∨
      review check_9922a33d71d1_9 e = .prohibited ↔ occurred check_9922a33d71d1_9 e :=
  event_iff check_9922a33d71d1_9 e
example : tests check_9922a33d71d1_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第十三条（节选）　发包单位不得要求承包单位以带资承包作为投标条件，
禁止行为与对象同案核对
-/
def check_8b7cb6ae18ec_13 : Rule :=
  ⟨"发包单位", .ban, none, "要求", "承包单位以带资承包作为投标条件"⟩
theorem rule_8b7cb6ae18ec_13 (e : Evidence) :
    review check_8b7cb6ae18ec_13 e = .fulfilled ∨ review check_8b7cb6ae18ec_13 e = .exercised ∨
      review check_8b7cb6ae18ec_13 e = .prohibited ↔ occurred check_8b7cb6ae18ec_13 e :=
  event_iff check_8b7cb6ae18ec_13 e
example : tests check_8b7cb6ae18ec_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第二十条（节选）　对受到工程建设影响出现明显裂缝、变形、不均匀沉降等异常现象的房屋，施工单位应当委托房屋安全鉴定机构进行房屋安全鉴定。
正向行为及其限定核对
-/
def check_5c720787244a_20 : Rule :=
  ⟨"对受到工程建设影响出现明显裂缝、变形、不均匀沉降等异常现象的房屋，施工单位", .duty, none, "委托", "房屋安全鉴定机构进行房屋安全鉴定"⟩
theorem rule_5c720787244a_20 (e : Evidence) :
    review check_5c720787244a_20 e = .fulfilled ∨ review check_5c720787244a_20 e = .exercised ∨
      review check_5c720787244a_20 e = .prohibited ↔ occurred check_5c720787244a_20 e :=
  event_iff check_5c720787244a_20 e
example : tests check_5c720787244a_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第十五条（节选）　市民公约、村规民约、业主公约、学生守则、行业服务规范以及单位入职培训、岗位培训内容中应当纳入文明行为规范内容。
正向行为及其限定核对
-/
def check_0f638236db51_15 : Rule :=
  ⟨"市民公约、村规民约、业主公约、学生守则、行业服务规范以及单位入职培训、岗位培训内容中", .duty, none, "纳入", "文明行为规范内容"⟩
theorem rule_0f638236db51_15 (e : Evidence) :
    review check_0f638236db51_15 e = .fulfilled ∨ review check_0f638236db51_15 e = .exercised ∨
      review check_0f638236db51_15 e = .prohibited ↔ occurred check_0f638236db51_15 e :=
  event_iff check_0f638236db51_15 e
example : tests check_0f638236db51_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第十一条（节选）　停车场专项规划确定的停车场用地，未经法定程序调整，不得改变用途。
禁止行为与对象同案核对
-/
def check_5bb1250bb6e6_11 : Rule :=
  ⟨"停车场专项规划确定的停车场用地，未经法定程序调整，", .ban, none, "改变", "用途"⟩
theorem rule_5bb1250bb6e6_11 (e : Evidence) :
    review check_5bb1250bb6e6_11 e = .fulfilled ∨ review check_5bb1250bb6e6_11 e = .exercised ∨
      review check_5bb1250bb6e6_11 e = .prohibited ↔ occurred check_5bb1250bb6e6_11 e :=
  event_iff check_5bb1250bb6e6_11 e
example : tests check_5bb1250bb6e6_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第三十一条（节选）　专用停车场应当保持场内设施完好，
正向行为及其限定核对
-/
def check_5bb1250bb6e6_31 : Rule :=
  ⟨"专用停车场", .duty, none, "保持", "场内设施完好"⟩
theorem rule_5bb1250bb6e6_31 (e : Evidence) :
    review check_5bb1250bb6e6_31 e = .fulfilled ∨ review check_5bb1250bb6e6_31 e = .exercised ∨
      review check_5bb1250bb6e6_31 e = .prohibited ↔ occurred check_5bb1250bb6e6_31 e :=
  event_iff check_5bb1250bb6e6_31 e
example : tests check_5bb1250bb6e6_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第五条（节选）　机关、团体、企业、事业单位和居民委员会、村民委员会，应当做好殡葬改革的宣传教育工作。
正向行为及其限定核对
-/
def check_1b7ca53c8619_5 : Rule :=
  ⟨"机关、团体、企业、事业单位和居民委员会、村民委员会，", .duty, none, "做好", "殡葬改革的宣传教育工作"⟩
theorem rule_1b7ca53c8619_5 (e : Evidence) :
    review check_1b7ca53c8619_5 e = .fulfilled ∨ review check_1b7ca53c8619_5 e = .exercised ∨
      review check_1b7ca53c8619_5 e = .prohibited ↔ occurred check_1b7ca53c8619_5 e :=
  event_iff check_1b7ca53c8619_5 e
example : tests check_1b7ca53c8619_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第四十二条（节选）　广播、电视、报刊、网络等媒体应当宣传民营企业发展和创业创新典型事例以及民营企业经营者、管理者先进事迹，
正向行为及其限定核对
-/
def check_afde33c0db01_42 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", .duty, none, "宣传", "民营企业发展和创业创新典型事例以及民营企业经营者、管理者先进事迹"⟩
theorem rule_afde33c0db01_42 (e : Evidence) :
    review check_afde33c0db01_42 e = .fulfilled ∨ review check_afde33c0db01_42 e = .exercised ∨
      review check_afde33c0db01_42 e = .prohibited ↔ occurred check_afde33c0db01_42 e :=
  event_iff check_afde33c0db01_42 e
example : tests check_afde33c0db01_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第十五条（节选）　护堤地由水行政主管部门按照管理权限管理和使用，用于营造防浪林、防汛用材林及建设河道堤防管理设施，不得改变用途。
禁止行为与对象同案核对
-/
def check_1011717703fe_15 : Rule :=
  ⟨"护堤地由水行政主管部门按照管理权限管理和使用，用于营造防浪林、防汛用材林及建设河道堤防管理设施，", .ban, none, "改变", "用途"⟩
theorem rule_1011717703fe_15 (e : Evidence) :
    review check_1011717703fe_15 e = .fulfilled ∨ review check_1011717703fe_15 e = .exercised ∨
      review check_1011717703fe_15 e = .prohibited ↔ occurred check_1011717703fe_15 e :=
  event_iff check_1011717703fe_15 e
example : tests check_1011717703fe_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第十条（节选）　举行听证会应当确定听证会组织机构。
正向行为及其限定核对
-/
def check_38db80434386_10 : Rule :=
  ⟨"举行听证会", .duty, none, "确定", "听证会组织机构"⟩
theorem rule_38db80434386_10 (e : Evidence) :
    review check_38db80434386_10 e = .fulfilled ∨ review check_38db80434386_10 e = .exercised ∨
      review check_38db80434386_10 e = .prohibited ↔ occurred check_38db80434386_10 e :=
  event_iff check_38db80434386_10 e
example : tests check_38db80434386_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第十一条（节选）　举行听证会应当确定一名听证主持人。
正向行为及其限定核对
-/
def check_38db80434386_11 : Rule :=
  ⟨"举行听证会", .duty, none, "确定", "一名听证主持人"⟩
theorem rule_38db80434386_11 (e : Evidence) :
    review check_38db80434386_11 e = .fulfilled ∨ review check_38db80434386_11 e = .exercised ∨
      review check_38db80434386_11 e = .prohibited ↔ occurred check_38db80434386_11 e :=
  event_iff check_38db80434386_11 e
example : tests check_38db80434386_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《哈尔滨市高水平开放促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e6930f33e60
原文节选
第十七条（节选）　市、区县（市）人民代表大会常务委员会应当确定每年的开放促进工作监督专题，
正向行为及其限定核对
-/
def check_d11c90ac11e8_17 : Rule :=
  ⟨"市、区县（市）人民代表大会常务委员会", .duty, none, "确定", "每年的开放促进工作监督专题"⟩
theorem rule_d11c90ac11e8_17 (e : Evidence) :
    review check_d11c90ac11e8_17 e = .fulfilled ∨ review check_d11c90ac11e8_17 e = .exercised ∨
      review check_d11c90ac11e8_17 e = .prohibited ↔ occurred check_d11c90ac11e8_17 e :=
  event_iff check_d11c90ac11e8_17 e
example : tests check_d11c90ac11e8_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
