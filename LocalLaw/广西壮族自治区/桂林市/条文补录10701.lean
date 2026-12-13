import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《桂林市会仙喀斯特国家湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a5b59533c3a
原文节选
第八条（节选）　在会仙湿地公园内从事水上游览经营活动的载客工具，应当按照规定的游览路线、时间和停靠点游览、停靠。
主语或事项与履行记录
-/
def check_1cfadcd1bf7d_8 : Rule :=
  ⟨"在会仙湿地公园内从事水上游览经营活动的载客工具，", .subject, "应当按照规定的游览路线、时间和停靠点游览、停靠"⟩
theorem rule_1cfadcd1bf7d_8 (e : Evidence) :
    review check_1cfadcd1bf7d_8 e = .supports ↔ e.scope check_1cfadcd1bf7d_8.lead = .yes ∧
      e.subject check_1cfadcd1bf7d_8.lead = .yes ∧ frameMatches check_1cfadcd1bf7d_8 e = .yes ∧ e.excepted = .no ∧
      found check_1cfadcd1bf7d_8 e true = true ∧ found check_1cfadcd1bf7d_8 e false = false :=
  support_iff check_1cfadcd1bf7d_8 e
example : tests check_1cfadcd1bf7d_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第六十条（节选）　拟提请市人民代表大会及其常务委员会会议审议通过的地方性法规案，应当在表决前将地方性法规案的有关书面材料报送自治区人民代表大会相关专门委员会、自治区人民代表大会常务委员会相关工作机构征求意见。
主语或事项与履行记录
-/
def check_fdd75db03942_60 : Rule :=
  ⟨"拟提请市人民代表大会及其常务委员会会议审议通过的地方性法规案，", .subject, "应当在表决前将地方性法规案的有关书面材料报送自治区人民代表大会相关专门委员会、自治区人民代表大会常务委员会相关工作机构征求意见"⟩
theorem rule_fdd75db03942_60 (e : Evidence) :
    review check_fdd75db03942_60 e = .supports ↔ e.scope check_fdd75db03942_60.lead = .yes ∧
      e.subject check_fdd75db03942_60.lead = .yes ∧ frameMatches check_fdd75db03942_60 e = .yes ∧ e.excepted = .no ∧
      found check_fdd75db03942_60 e true = true ∧ found check_fdd75db03942_60 e false = false :=
  support_iff check_fdd75db03942_60 e
example : tests check_fdd75db03942_60 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文节选
第六条（节选）　城乡规划应当控制市区旧区住宅类新建扩建项目，鼓励成片、成街区实施整体化旧城改造，逐步提升和完善旧区城市功能，增加绿地和公共空间，完善市政设施和公共服务设施，改善居住条件。
主语或事项与履行记录
-/
def check_086cb1fe16be_6 : Rule :=
  ⟨"城乡规划", .subject, "应当控制市区旧区住宅类新建扩建项目，鼓励成片、成街区实施整体化旧城改造，逐步提升和完善旧区城市功能，增加绿地和公共空间，完善市政设施和公共服务设施，改善居住条件"⟩
theorem rule_086cb1fe16be_6 (e : Evidence) :
    review check_086cb1fe16be_6 e = .supports ↔ e.scope check_086cb1fe16be_6.lead = .yes ∧
      e.subject check_086cb1fe16be_6.lead = .yes ∧ frameMatches check_086cb1fe16be_6 e = .yes ∧ e.excepted = .no ∧
      found check_086cb1fe16be_6 e true = true ∧ found check_086cb1fe16be_6 e false = false :=
  support_iff check_086cb1fe16be_6 e
example : tests check_086cb1fe16be_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文节选
第十五条（节选）　建设工程应当进行竣工测绘。
主语或事项与履行记录
-/
def check_086cb1fe16be_15 : Rule :=
  ⟨"建设工程", .subject, "应当进行竣工测绘"⟩
theorem rule_086cb1fe16be_15 (e : Evidence) :
    review check_086cb1fe16be_15 e = .supports ↔ e.scope check_086cb1fe16be_15.lead = .yes ∧
      e.subject check_086cb1fe16be_15.lead = .yes ∧ frameMatches check_086cb1fe16be_15 e = .yes ∧ e.excepted = .no ∧
      found check_086cb1fe16be_15 e true = true ∧ found check_086cb1fe16be_15 e false = false :=
  support_iff check_086cb1fe16be_15 e
example : tests check_086cb1fe16be_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《桂林市漓江风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
原文节选
第二十三条（节选）　漓江风景名胜区内的游览排筏，应当按照规定的游览路线、时间和停靠点游览、停靠。
主语或事项与履行记录
-/
def check_fdd725fcc9f1_23 : Rule :=
  ⟨"漓江风景名胜区内的游览排筏，", .subject, "应当按照规定的游览路线、时间和停靠点游览、停靠"⟩
theorem rule_fdd725fcc9f1_23 (e : Evidence) :
    review check_fdd725fcc9f1_23 e = .supports ↔ e.scope check_fdd725fcc9f1_23.lead = .yes ∧
      e.subject check_fdd725fcc9f1_23.lead = .yes ∧ frameMatches check_fdd725fcc9f1_23 e = .yes ∧ e.excepted = .no ∧
      found check_fdd725fcc9f1_23 e true = true ∧ found check_fdd725fcc9f1_23 e false = false :=
  support_iff check_fdd725fcc9f1_23 e
example : tests check_fdd725fcc9f1_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
