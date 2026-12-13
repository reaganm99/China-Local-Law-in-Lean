import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第十二条（节选）　职工董事、职工监事的具体比例和人数，应当与工会协商后在公司章程中作出明确规定。
主语或事项与履行记录
-/
def check_7cbb41a6faf5_12 : Rule :=
  ⟨"职工董事、职工监事的具体比例和人数，", .subject, "应当与工会协商后在公司章程中作出明确规定"⟩
theorem rule_7cbb41a6faf5_12 (e : Evidence) :
    review check_7cbb41a6faf5_12 e = .supports ↔ e.scope check_7cbb41a6faf5_12.lead = .yes ∧
      e.subject check_7cbb41a6faf5_12.lead = .yes ∧ frameMatches check_7cbb41a6faf5_12 e = .yes ∧ e.excepted = .no ∧
      found check_7cbb41a6faf5_12 e true = true ∧ found check_7cbb41a6faf5_12 e false = false :=
  support_iff check_7cbb41a6faf5_12 e
example : tests check_7cbb41a6faf5_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第二十条（节选）　市、县（市、区）人民政府制定涉及职工权益和调整劳动关系的规范性文件、重大改革方案和政策措施，应当听取同级工会的意见。
主语或事项与履行记录
-/
def check_7cbb41a6faf5_20 : Rule :=
  ⟨"市、县（市、区）人民政府制定涉及职工权益和调整劳动关系的规范性文件、重大改革方案和政策措施，", .subject, "应当听取同级工会的意见"⟩
theorem rule_7cbb41a6faf5_20 (e : Evidence) :
    review check_7cbb41a6faf5_20 e = .supports ↔ e.scope check_7cbb41a6faf5_20.lead = .yes ∧
      e.subject check_7cbb41a6faf5_20.lead = .yes ∧ frameMatches check_7cbb41a6faf5_20 e = .yes ∧ e.excepted = .no ∧
      found check_7cbb41a6faf5_20 e true = true ∧ found check_7cbb41a6faf5_20 e false = false :=
  support_iff check_7cbb41a6faf5_20 e
example : tests check_7cbb41a6faf5_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第十五条（节选）　依法拆迁或者占用中小学校、幼儿园校舍、场地的，应当经教育行政主管部门同意，报同级人民政府批准，按照先建设后拆迁的原则，在保持校园完整性的前提下，就近补偿建设或者重新建设。
前件与履行记录
-/
def check_9ad8c88dbd6b_15 : Rule :=
  ⟨"依法拆迁或者占用中小学校、幼儿园校舍、场地的，", .condition, "应当经教育行政主管部门同意，报同级人民政府批准，按照先建设后拆迁的原则，在保持校园完整性的前提下，就近补偿建设或者重新建设"⟩
theorem rule_9ad8c88dbd6b_15 (e : Evidence) :
    review check_9ad8c88dbd6b_15 e = .supports ↔ e.scope check_9ad8c88dbd6b_15.lead = .yes ∧
      e.subject check_9ad8c88dbd6b_15.lead = .yes ∧ frameMatches check_9ad8c88dbd6b_15 e = .yes ∧ e.excepted = .no ∧
      found check_9ad8c88dbd6b_15 e true = true ∧ found check_9ad8c88dbd6b_15 e false = false :=
  support_iff check_9ad8c88dbd6b_15 e
example : tests check_9ad8c88dbd6b_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第八条（节选）　市交通运输主管部门、城市轨道交通经营单位和广播电视、报纸等宣传媒体，应当开展城市轨道交通安全、文明出行的宣传和教育，提高城市轨道交通参与者的安全意识。
主语或事项与履行记录
-/
def check_cbeff2c52096_8 : Rule :=
  ⟨"市交通运输主管部门、城市轨道交通经营单位和广播电视、报纸等宣传媒体，", .subject, "应当开展城市轨道交通安全、文明出行的宣传和教育，提高城市轨道交通参与者的安全意识"⟩
theorem rule_cbeff2c52096_8 (e : Evidence) :
    review check_cbeff2c52096_8 e = .supports ↔ e.scope check_cbeff2c52096_8.lead = .yes ∧
      e.subject check_cbeff2c52096_8.lead = .yes ∧ frameMatches check_cbeff2c52096_8 e = .yes ∧ e.excepted = .no ∧
      found check_cbeff2c52096_8 e true = true ∧ found check_cbeff2c52096_8 e false = false :=
  support_iff check_cbeff2c52096_8 e
example : tests check_cbeff2c52096_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第二十条（节选）　市政设施的养护、维修，应当有计划地实施。
主语或事项与履行记录
-/
def check_9ed1898c7425_20 : Rule :=
  ⟨"市政设施的养护、维修，", .subject, "应当有计划地实施"⟩
theorem rule_9ed1898c7425_20 (e : Evidence) :
    review check_9ed1898c7425_20 e = .supports ↔ e.scope check_9ed1898c7425_20.lead = .yes ∧
      e.subject check_9ed1898c7425_20.lead = .yes ∧ frameMatches check_9ed1898c7425_20 e = .yes ∧ e.excepted = .no ∧
      found check_9ed1898c7425_20 e true = true ∧ found check_9ed1898c7425_20 e false = false :=
  support_iff check_9ed1898c7425_20 e
example : tests check_9ed1898c7425_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第十条（节选）　新建、改建、扩建热生产企业、供热管网等供热工程项目，应当符合供热专项规划。
主语或事项与履行记录
-/
def check_1a591a385af0_10 : Rule :=
  ⟨"新建、改建、扩建热生产企业、供热管网等供热工程项目，", .subject, "应当符合供热专项规划"⟩
theorem rule_1a591a385af0_10 (e : Evidence) :
    review check_1a591a385af0_10 e = .supports ↔ e.scope check_1a591a385af0_10.lead = .yes ∧
      e.subject check_1a591a385af0_10.lead = .yes ∧ frameMatches check_1a591a385af0_10 e = .yes ∧ e.excepted = .no ∧
      found check_1a591a385af0_10 e true = true ∧ found check_1a591a385af0_10 e false = false :=
  support_iff check_1a591a385af0_10 e
example : tests check_1a591a385af0_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第十四条（节选）　供热专项规划区域内的新建住宅，应当安装供热系统调控装置、用热分户计量装置和室内温度调控装置。
主语或事项与履行记录
-/
def check_1a591a385af0_14 : Rule :=
  ⟨"供热专项规划区域内的新建住宅，", .subject, "应当安装供热系统调控装置、用热分户计量装置和室内温度调控装置"⟩
theorem rule_1a591a385af0_14 (e : Evidence) :
    review check_1a591a385af0_14 e = .supports ↔ e.scope check_1a591a385af0_14.lead = .yes ∧
      e.subject check_1a591a385af0_14.lead = .yes ∧ frameMatches check_1a591a385af0_14 e = .yes ∧ e.excepted = .no ∧
      found check_1a591a385af0_14 e true = true ∧ found check_1a591a385af0_14 e false = false :=
  support_iff check_1a591a385af0_14 e
example : tests check_1a591a385af0_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
