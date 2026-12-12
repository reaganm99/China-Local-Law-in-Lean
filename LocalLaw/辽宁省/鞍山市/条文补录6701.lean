import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第四十条（节选）　常务委员会会议审议地方性法规案，应当安排充足的时间，
同一记录办理事项核对
-/
def check_f9df89fcc933_40 : Rule :=
  ⟨"常务委员会会议审议地方性法规案，应当", false, .actArrange, "充足的时间"⟩
theorem rule_f9df89fcc933_40 (e : Evidence) :
    review check_f9df89fcc933_40 e = .matched ↔ backed check_f9df89fcc933_40 e :=
  matched_iff check_f9df89fcc933_40 e
example : tests check_f9df89fcc933_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第三十七条（节选）　市管理中心应当建立健全信息管理系统和基础数据库，
同一记录办理事项核对
-/
def check_ed219cc9e0fa_37 : Rule :=
  ⟨"市管理中心应当", false, .actBuildAndImprove, "信息管理系统和基础数据库"⟩
theorem rule_ed219cc9e0fa_37 (e : Evidence) :
    review check_ed219cc9e0fa_37 e = .matched ↔ backed check_ed219cc9e0fa_37 e :=
  matched_iff check_ed219cc9e0fa_37 e
example : tests check_ed219cc9e0fa_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第十七条（节选）　鞍山市城市规划区内的开发建设，应当遵循旧城改造与新区开发统筹兼顾，
同一记录办理事项核对
-/
def check_57c46b0142f8_17 : Rule :=
  ⟨"鞍山市城市规划区内的开发建设，应当", false, .actFollow, "旧城改造与新区开发统筹兼顾"⟩
theorem rule_57c46b0142f8_17 (e : Evidence) :
    review check_57c46b0142f8_17 e = .matched ↔ backed check_57c46b0142f8_17 e :=
  matched_iff check_57c46b0142f8_17 e
example : tests check_57c46b0142f8_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第三十三条（节选）　调整居民生活用管道燃气价格，应当组织听证。
同一记录办理事项核对
-/
def check_8474f0cee302_33 : Rule :=
  ⟨"调整居民生活用管道燃气价格，应当", false, .actOrganize, "听证"⟩
theorem rule_8474f0cee302_33 (e : Evidence) :
    review check_8474f0cee302_33 e = .matched ↔ backed check_8474f0cee302_33 e :=
  matched_iff check_8474f0cee302_33 e
example : tests check_8474f0cee302_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第五条（节选）　城镇绿化应当遵循以人为本、生态优先、因地制宜、科学规划、共建共享、建管并重的原则，
同一记录办理事项核对
-/
def check_b6151985deb4_5 : Rule :=
  ⟨"城镇绿化应当", false, .actFollow, "以人为本、生态优先、因地制宜、科学规划、共建共享、建管并重的原则"⟩
theorem rule_b6151985deb4_5 (e : Evidence) :
    review check_b6151985deb4_5 e = .matched ↔ backed check_b6151985deb4_5 e :=
  matched_iff check_b6151985deb4_5 e
example : tests check_b6151985deb4_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第五条（节选）　志愿服务活动应当遵循自愿、平等、无偿、诚信、合法的原则。
同一记录办理事项核对
-/
def check_984b0df7da74_5 : Rule :=
  ⟨"志愿服务活动应当", false, .actFollow, "自愿、平等、无偿、诚信、合法的原则"⟩
theorem rule_984b0df7da74_5 (e : Evidence) :
    review check_984b0df7da74_5 e = .matched ↔ backed check_984b0df7da74_5 e :=
  matched_iff check_984b0df7da74_5 e
example : tests check_984b0df7da74_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第三十三条（节选）　报刊、广播、电视、网络等新闻媒体应当开展志愿服务公益宣传，
同一记录办理事项核对
-/
def check_984b0df7da74_33 : Rule :=
  ⟨"报刊、广播、电视、网络等新闻媒体应当", false, .actCarryOut, "志愿服务公益宣传"⟩
theorem rule_984b0df7da74_33 (e : Evidence) :
    review check_984b0df7da74_33 e = .matched ↔ backed check_984b0df7da74_33 e :=
  matched_iff check_984b0df7da74_33 e
example : tests check_984b0df7da74_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第二十九条（节选）　广播、电视、报纸、电信、网络等媒体应当开展气象灾害预防与应急、自救互救知识的公益宣传。
同一记录办理事项核对
-/
def check_7edc535ebdf6_29 : Rule :=
  ⟨"广播、电视、报纸、电信、网络等媒体应当", false, .actCarryOut, "气象灾害预防与应急、自救互救知识的公益宣传"⟩
theorem rule_7edc535ebdf6_29 (e : Evidence) :
    review check_7edc535ebdf6_29 e = .matched ↔ backed check_7edc535ebdf6_29 e :=
  matched_iff check_7edc535ebdf6_29 e
example : tests check_7edc535ebdf6_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第五条（节选）　本市生活垃圾分类管理工作应当遵循政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，
同一记录办理事项核对
-/
def check_6b4fdfd03549_5 : Rule :=
  ⟨"本市生活垃圾分类管理工作应当", false, .actFollow, "政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则"⟩
theorem rule_6b4fdfd03549_5 (e : Evidence) :
    review check_6b4fdfd03549_5 e = .matched ↔ backed check_6b4fdfd03549_5 e :=
  matched_iff check_6b4fdfd03549_5 e
example : tests check_6b4fdfd03549_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《鞍山市矿山扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a765ff230c45
原文节选
第四条（节选）　在矿山从事矿石和岩石开采、物料加工和储运以及设有排岩场、尾矿库的企业事业单位和其他生产经营者（以下简称矿山企业）应当履行防治扬尘污染的法定义务，
同一记录办理事项核对
-/
def check_4ef32c379922_4 : Rule :=
  ⟨"在矿山从事矿石和岩石开采、物料加工和储运以及设有排岩场、尾矿库的企业事业单位和其他生产经营者（以下简称矿山企业）应当", false, .actFulfill, "防治扬尘污染的法定义务"⟩
theorem rule_4ef32c379922_4 (e : Evidence) :
    review check_4ef32c379922_4 e = .matched ↔ backed check_4ef32c379922_4 e :=
  matched_iff check_4ef32c379922_4 e
example : tests check_4ef32c379922_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
