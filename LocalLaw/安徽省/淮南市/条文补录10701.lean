import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第三十三条（节选）　物业管理区域内规划用于停放机动车的车位（库），应当首先满足业主的需要。
主语或事项与履行记录
-/
def check_07db8bafcc31_33 : Rule :=
  ⟨"物业管理区域内规划用于停放机动车的车位（库），", .subject, "应当首先满足业主的需要"⟩
theorem rule_07db8bafcc31_33 (e : Evidence) :
    review check_07db8bafcc31_33 e = .supports ↔ e.scope check_07db8bafcc31_33.lead = .yes ∧
      e.subject check_07db8bafcc31_33.lead = .yes ∧ frameMatches check_07db8bafcc31_33 e = .yes ∧ e.excepted = .no ∧
      found check_07db8bafcc31_33 e true = true ∧ found check_07db8bafcc31_33 e false = false :=
  support_iff check_07db8bafcc31_33 e
example : tests check_07db8bafcc31_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第四十六条（节选）　公共厕所的粪便应当排入贮粪池或者经处理达到排放标准后排入城市污水系统。
主语或事项与履行记录
-/
def check_8c9f6a70c9f2_46 : Rule :=
  ⟨"公共厕所的粪便", .subject, "应当排入贮粪池或者经处理达到排放标准后排入城市污水系统"⟩
theorem rule_8c9f6a70c9f2_46 (e : Evidence) :
    review check_8c9f6a70c9f2_46 e = .supports ↔ e.scope check_8c9f6a70c9f2_46.lead = .yes ∧
      e.subject check_8c9f6a70c9f2_46.lead = .yes ∧ frameMatches check_8c9f6a70c9f2_46 e = .yes ∧ e.excepted = .no ∧
      found check_8c9f6a70c9f2_46 e true = true ∧ found check_8c9f6a70c9f2_46 e false = false :=
  support_iff check_8c9f6a70c9f2_46 e
example : tests check_8c9f6a70c9f2_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文节选
第七条（节选）　工程资料的形成、收集、整理应当与工程进度同步，保证工程档案的真实、准确、完整。
主语或事项与履行记录
-/
def check_55060b2510ec_7 : Rule :=
  ⟨"工程资料的形成、收集、整理", .subject, "应当与工程进度同步，保证工程档案的真实、准确、完整"⟩
theorem rule_55060b2510ec_7 (e : Evidence) :
    review check_55060b2510ec_7 e = .supports ↔ e.scope check_55060b2510ec_7.lead = .yes ∧
      e.subject check_55060b2510ec_7.lead = .yes ∧ frameMatches check_55060b2510ec_7 e = .yes ∧ e.excepted = .no ∧
      found check_55060b2510ec_7 e true = true ∧ found check_55060b2510ec_7 e false = false :=
  support_iff check_55060b2510ec_7 e
example : tests check_55060b2510ec_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文节选
第三十一条（节选）　馆藏重要的珍贵的档案提供利用，应当用复制件代替原件。
主语或事项与履行记录
-/
def check_55060b2510ec_31 : Rule :=
  ⟨"馆藏重要的珍贵的档案提供利用，", .subject, "应当用复制件代替原件"⟩
theorem rule_55060b2510ec_31 (e : Evidence) :
    review check_55060b2510ec_31 e = .supports ↔ e.scope check_55060b2510ec_31.lead = .yes ∧
      e.subject check_55060b2510ec_31.lead = .yes ∧ frameMatches check_55060b2510ec_31 e = .yes ∧ e.excepted = .no ∧
      found check_55060b2510ec_31 e true = true ∧ found check_55060b2510ec_31 e false = false :=
  support_iff check_55060b2510ec_31 e
example : tests check_55060b2510ec_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第十二条（节选）　市政设施（含住宅小区市政设施）规划、设计方案的评审，应当有市政设施管理机构参加。
主语或事项与履行记录
-/
def check_060a05c4725d_12 : Rule :=
  ⟨"市政设施（含住宅小区市政设施）规划、设计方案的评审，", .subject, "应当有市政设施管理机构参加"⟩
theorem rule_060a05c4725d_12 (e : Evidence) :
    review check_060a05c4725d_12 e = .supports ↔ e.scope check_060a05c4725d_12.lead = .yes ∧
      e.subject check_060a05c4725d_12.lead = .yes ∧ frameMatches check_060a05c4725d_12 e = .yes ∧ e.excepted = .no ∧
      found check_060a05c4725d_12 e true = true ∧ found check_060a05c4725d_12 e false = false :=
  support_iff check_060a05c4725d_12 e
example : tests check_060a05c4725d_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第十六条（节选）　报纸、广播、电视、网络等公共媒体应当积极传播文明行为先进事例，刊播公益广告，曝光不文明行为，营造全社会鼓励和促进文明行为的氛围。
主语或事项与履行记录
-/
def check_8331c10064b1_16 : Rule :=
  ⟨"报纸、广播、电视、网络等公共媒体", .subject, "应当积极传播文明行为先进事例，刊播公益广告，曝光不文明行为，营造全社会鼓励和促进文明行为的氛围"⟩
theorem rule_8331c10064b1_16 (e : Evidence) :
    review check_8331c10064b1_16 e = .supports ↔ e.scope check_8331c10064b1_16.lead = .yes ∧
      e.subject check_8331c10064b1_16.lead = .yes ∧ frameMatches check_8331c10064b1_16 e = .yes ∧ e.excepted = .no ∧
      found check_8331c10064b1_16 e true = true ∧ found check_8331c10064b1_16 e false = false :=
  support_iff check_8331c10064b1_16 e
example : tests check_8331c10064b1_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第二十四条（节选）　公共场所和公共服务单位电子显示屏、公交移动视频、户外广告等各类媒介应当展播法治内容，展示区域、行业法治文化成果。
主语或事项与履行记录
-/
def check_ab71613475ed_24 : Rule :=
  ⟨"公共场所和公共服务单位电子显示屏、公交移动视频、户外广告等各类媒介", .subject, "应当展播法治内容，展示区域、行业法治文化成果"⟩
theorem rule_ab71613475ed_24 (e : Evidence) :
    review check_ab71613475ed_24 e = .supports ↔ e.scope check_ab71613475ed_24.lead = .yes ∧
      e.subject check_ab71613475ed_24.lead = .yes ∧ frameMatches check_ab71613475ed_24 e = .yes ∧ e.excepted = .no ∧
      found check_ab71613475ed_24 e true = true ∧ found check_ab71613475ed_24 e false = false :=
  support_iff check_ab71613475ed_24 e
example : tests check_ab71613475ed_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
