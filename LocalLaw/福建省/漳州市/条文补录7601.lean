import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第四条（节选）　地方立法应当严格遵循立法法规定的各项基本原则，
正向行为及其限定核对
-/
def check_a97c2fdcdf8b_4 : Rule :=
  ⟨"地方立法", .duty, (some "严格"), "遵循", "立法法规定的各项基本原则"⟩
theorem rule_a97c2fdcdf8b_4 (e : Evidence) :
    review check_a97c2fdcdf8b_4 e = .fulfilled ∨ review check_a97c2fdcdf8b_4 e = .exercised ∨
      review check_a97c2fdcdf8b_4 e = .prohibited ↔ occurred check_a97c2fdcdf8b_4 e :=
  event_iff check_a97c2fdcdf8b_4 e
example : tests check_a97c2fdcdf8b_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第五十六条（节选）　法规草案与其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_a97c2fdcdf8b_56 : Rule :=
  ⟨"法规草案与其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_a97c2fdcdf8b_56 (e : Evidence) :
    review check_a97c2fdcdf8b_56 e = .fulfilled ∨ review check_a97c2fdcdf8b_56 e = .exercised ∨
      review check_a97c2fdcdf8b_56 e = .prohibited ↔ occurred check_a97c2fdcdf8b_56 e :=
  event_iff check_a97c2fdcdf8b_56 e
example : tests check_a97c2fdcdf8b_56 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文节选
第十七条（节选）　禁止占用耕地从事陆域海水兑淡养殖，
禁止行为与对象同案核对
-/
def check_14f6752e9731_17 : Rule :=
  ⟨"", .ban, none, "占用", "耕地从事陆域海水兑淡养殖"⟩
theorem rule_14f6752e9731_17 (e : Evidence) :
    review check_14f6752e9731_17 e = .fulfilled ∨ review check_14f6752e9731_17 e = .exercised ∨
      review check_14f6752e9731_17 e = .prohibited ↔ occurred check_14f6752e9731_17 e :=
  event_iff check_14f6752e9731_17 e
example : tests check_14f6752e9731_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第十七条（节选）　燃煤电厂、其他燃煤单位和钢铁、建材、有色金属、石油、化工等大气污染物排放企业，应当采用清洁生产工艺，
正向行为及其限定核对
-/
def check_63f46cd41419_17 : Rule :=
  ⟨"燃煤电厂、其他燃煤单位和钢铁、建材、有色金属、石油、化工等大气污染物排放企业，", .duty, none, "采用", "清洁生产工艺"⟩
theorem rule_63f46cd41419_17 (e : Evidence) :
    review check_63f46cd41419_17 e = .fulfilled ∨ review check_63f46cd41419_17 e = .exercised ∨
      review check_63f46cd41419_17 e = .prohibited ↔ occurred check_63f46cd41419_17 e :=
  event_iff check_63f46cd41419_17 e
example : tests check_63f46cd41419_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文节选
第十五条（节选）　市区内河清淤拓宽、污染源治理等综合整治工程以及在市区内河管理范围内开展桥梁、道路等工程项目建设，应当符合市区内河专项规划以及排水防涝、生态环境等相关规定、技术规范和标准，
正向行为及其限定核对
-/
def check_f69eb893d04a_15 : Rule :=
  ⟨"市区内河清淤拓宽、污染源治理等综合整治工程以及在市区内河管理范围内开展桥梁、道路等工程项目建设，", .duty, none, "符合", "市区内河专项规划以及排水防涝、生态环境等相关规定、技术规范和标准"⟩
theorem rule_f69eb893d04a_15 (e : Evidence) :
    review check_f69eb893d04a_15 e = .fulfilled ∨ review check_f69eb893d04a_15 e = .exercised ∨
      review check_f69eb893d04a_15 e = .prohibited ↔ occurred check_f69eb893d04a_15 e :=
  event_iff check_f69eb893d04a_15 e
example : tests check_f69eb893d04a_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文节选
第十二条（节选）　招牌设置应当符合招牌设置技术规范，
正向行为及其限定核对
-/
def check_5385b59c8073_12 : Rule :=
  ⟨"招牌设置", .duty, none, "符合", "招牌设置技术规范"⟩
theorem rule_5385b59c8073_12 (e : Evidence) :
    review check_5385b59c8073_12 e = .fulfilled ∨ review check_5385b59c8073_12 e = .exercised ∨
      review check_5385b59c8073_12 e = .prohibited ↔ occurred check_5385b59c8073_12 e :=
  event_iff check_5385b59c8073_12 e
example : tests check_5385b59c8073_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第十一条（节选）　国家机关、事业单位、社会团体、公共场所管理单位以及国有企业应当实行绿色办公，
正向行为及其限定核对
-/
def check_cbaa54626751_11 : Rule :=
  ⟨"国家机关、事业单位、社会团体、公共场所管理单位以及国有企业", .duty, none, "实行", "绿色办公"⟩
theorem rule_cbaa54626751_11 (e : Evidence) :
    review check_cbaa54626751_11 e = .fulfilled ∨ review check_cbaa54626751_11 e = .exercised ∨
      review check_cbaa54626751_11 e = .prohibited ↔ occurred check_cbaa54626751_11 e :=
  event_iff check_cbaa54626751_11 e
example : tests check_cbaa54626751_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
