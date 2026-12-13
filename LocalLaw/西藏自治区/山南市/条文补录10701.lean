import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《山南市发挥村规民约和居民公约基层治理作用若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8ce74881fcf
原文节选
第六条（节选）　村规民约、居民公约应当有利于铸牢中华民族共同体意识，维护祖国统一、社会稳定，促进经济发展、保护生态环境、提升村（居）民文明素质。
主语或事项与履行记录
-/
def check_0841deab69d1_6 : Rule :=
  ⟨"村规民约、居民公约", .subject, "应当有利于铸牢中华民族共同体意识，维护祖国统一、社会稳定，促进经济发展、保护生态环境、提升村（居）民文明素质"⟩
theorem rule_0841deab69d1_6 (e : Evidence) :
    review check_0841deab69d1_6 e = .supports ↔ e.scope check_0841deab69d1_6.lead = .yes ∧
      e.subject check_0841deab69d1_6.lead = .yes ∧ frameMatches check_0841deab69d1_6 e = .yes ∧ e.excepted = .no ∧
      found check_0841deab69d1_6 e true = true ∧ found check_0841deab69d1_6 e false = false :=
  support_iff check_0841deab69d1_6 e
example : tests check_0841deab69d1_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文节选
第十条（节选）　市、县（区）人民政府、乡（镇）人民政府、街道办事处应当以铸牢中华民族共同体意识为主线，促进民族团结进步，推广、普及国家通用语言文字，构建互嵌式社会结构和社区环境。
主语或事项与履行记录
-/
def check_22bdd2e2cd33_10 : Rule :=
  ⟨"市、县（区）人民政府、乡（镇）人民政府、街道办事处", .subject, "应当以铸牢中华民族共同体意识为主线，促进民族团结进步，推广、普及国家通用语言文字，构建互嵌式社会结构和社区环境"⟩
theorem rule_22bdd2e2cd33_10 (e : Evidence) :
    review check_22bdd2e2cd33_10 e = .supports ↔ e.scope check_22bdd2e2cd33_10.lead = .yes ∧
      e.subject check_22bdd2e2cd33_10.lead = .yes ∧ frameMatches check_22bdd2e2cd33_10 e = .yes ∧ e.excepted = .no ∧
      found check_22bdd2e2cd33_10 e true = true ∧ found check_22bdd2e2cd33_10 e false = false :=
  support_iff check_22bdd2e2cd33_10 e
example : tests check_22bdd2e2cd33_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第十七条（节选）　县、乡级人民政府对公路养护需要的挖砂、采石、取土，应当给予支持和协助。
主语或事项与履行记录
-/
def check_ad216f7c397d_17 : Rule :=
  ⟨"县、乡级人民政府对公路养护需要的挖砂、采石、取土，", .subject, "应当给予支持和协助"⟩
theorem rule_ad216f7c397d_17 (e : Evidence) :
    review check_ad216f7c397d_17 e = .supports ↔ e.scope check_ad216f7c397d_17.lead = .yes ∧
      e.subject check_ad216f7c397d_17.lead = .yes ∧ frameMatches check_ad216f7c397d_17 e = .yes ∧ e.excepted = .no ∧
      found check_ad216f7c397d_17 e true = true ∧ found check_ad216f7c397d_17 e false = false :=
  support_iff check_ad216f7c397d_17 e
example : tests check_ad216f7c397d_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第十八条（节选）　出让砂石料矿产资源采矿权，应当通过招标、拍卖、挂牌的方式有偿取得。
主语或事项与履行记录
-/
def check_ad216f7c397d_18 : Rule :=
  ⟨"出让砂石料矿产资源采矿权，", .subject, "应当通过招标、拍卖、挂牌的方式有偿取得"⟩
theorem rule_ad216f7c397d_18 (e : Evidence) :
    review check_ad216f7c397d_18 e = .supports ↔ e.scope check_ad216f7c397d_18.lead = .yes ∧
      e.subject check_ad216f7c397d_18.lead = .yes ∧ frameMatches check_ad216f7c397d_18 e = .yes ∧ e.excepted = .no ∧
      found check_ad216f7c397d_18 e true = true ∧ found check_ad216f7c397d_18 e false = false :=
  support_iff check_ad216f7c397d_18 e
example : tests check_ad216f7c397d_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第十九条（节选）　常务委员会决定提请市人民代表大会审议的地方性法规案，应当在会议举行的一个月前将地方性法规草案印送代表。
主语或事项与履行记录
-/
def check_c9885e79679d_19 : Rule :=
  ⟨"常务委员会决定提请市人民代表大会审议的地方性法规案，", .subject, "应当在会议举行的一个月前将地方性法规草案印送代表"⟩
theorem rule_c9885e79679d_19 (e : Evidence) :
    review check_c9885e79679d_19 e = .supports ↔ e.scope check_c9885e79679d_19.lead = .yes ∧
      e.subject check_c9885e79679d_19.lead = .yes ∧ frameMatches check_c9885e79679d_19 e = .yes ∧ e.excepted = .no ∧
      found check_c9885e79679d_19 e true = true ∧ found check_c9885e79679d_19 e false = false :=
  support_iff check_c9885e79679d_19 e
example : tests check_c9885e79679d_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第三十七条（节选）　市、雅鲁藏布江流域县（区）人民政府应当支持、引导绿色低碳技术研发推广，鼓励企业釆用新材料、新工艺、新技术，支持传统产业转型升级，促进产业绿色改造，减少资源消耗和污染物排放，开展废弃物科学处理与资源循环利用。
主语或事项与履行记录
-/
def check_c45053ce1cc2_37 : Rule :=
  ⟨"市、雅鲁藏布江流域县（区）人民政府", .subject, "应当支持、引导绿色低碳技术研发推广，鼓励企业釆用新材料、新工艺、新技术，支持传统产业转型升级，促进产业绿色改造，减少资源消耗和污染物排放，开展废弃物科学处理与资源循环利用"⟩
theorem rule_c45053ce1cc2_37 (e : Evidence) :
    review check_c45053ce1cc2_37 e = .supports ↔ e.scope check_c45053ce1cc2_37.lead = .yes ∧
      e.subject check_c45053ce1cc2_37.lead = .yes ∧ frameMatches check_c45053ce1cc2_37 e = .yes ∧ e.excepted = .no ∧
      found check_c45053ce1cc2_37 e true = true ∧ found check_c45053ce1cc2_37 e false = false :=
  support_iff check_c45053ce1cc2_37 e
example : tests check_c45053ce1cc2_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
