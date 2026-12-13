import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第八条（节选）　县级以上人民政府应当合理规划和配置中医医疗机构，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4702428dd60a_8 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "合理", "规划和配置中医医疗机构", .duty⟩
theorem rule_4702428dd60a_8 (e : Evidence) :
    review check_4702428dd60a_8 e = outcome check_4702428dd60a_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_4702428dd60a_8.context = .yes ∧ e.party check_4702428dd60a_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4702428dd60a_8.action = .yes ∧ qualification check_4702428dd60a_8 e = .yes :=
  review_iff check_4702428dd60a_8 e
example : tests check_4702428dd60a_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第十九条（节选）　在乌江流域河湖管理范围内开展水上旅游、水上运动等活动，应当符合河湖岸线保护与利用规划，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_560d0390d2af_19 : Rule :=
  ⟨"在乌江流域河湖管理范围内开展水上旅游、水上运动等活动，", "本分句依上下文确定的适用主体", "", "符合河湖岸线保护与利用规划", .duty⟩
theorem rule_560d0390d2af_19 (e : Evidence) :
    review check_560d0390d2af_19 e = outcome check_560d0390d2af_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_560d0390d2af_19.context = .yes ∧ e.party check_560d0390d2af_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_560d0390d2af_19.action = .yes ∧ qualification check_560d0390d2af_19 e = .yes :=
  review_iff check_560d0390d2af_19 e
example : tests check_560d0390d2af_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第三十七条（节选）　人民调解委员会在不违反法律、法规、国家政策规定的前提下，可以参考行业惯例、村规民约、居民公约等，引导当事人达成调解协议。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b073536c1d8f_37 : Rule :=
  ⟨"人民调解委员会在不违反法律、法规、国家政策规定的前提下，", "本分句依上下文确定的适用主体", "", "参考行业惯例、村规民约、居民公约等，引导当事人达成调解协议", .choice⟩
theorem rule_b073536c1d8f_37 (e : Evidence) :
    review check_b073536c1d8f_37 e = outcome check_b073536c1d8f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_b073536c1d8f_37.context = .yes ∧ e.party check_b073536c1d8f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b073536c1d8f_37.action = .yes ∧ qualification check_b073536c1d8f_37 e = .yes :=
  review_iff check_b073536c1d8f_37 e
example : tests check_b073536c1d8f_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第六条（节选）　信息基础设施依法受到保护，任何单位和个人不得阻碍依法进行的信息基础设施建设，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ab2b47c563df_6 : Rule :=
  ⟨"信息基础设施依法受到保护", "任何单位和个人", "", "阻碍依法进行的信息基础设施建设", .ban⟩
theorem rule_ab2b47c563df_6 (e : Evidence) :
    review check_ab2b47c563df_6 e = outcome check_ab2b47c563df_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab2b47c563df_6.context = .yes ∧ e.party check_ab2b47c563df_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab2b47c563df_6.action = .yes ∧ qualification check_ab2b47c563df_6 e = .yes :=
  review_iff check_ab2b47c563df_6 e
example : tests check_ab2b47c563df_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第十一条（节选）　开展前款规定的工作依法需要具备相应资格的，应当取得相应执业资格。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0eed7c43ff5b_11 : Rule :=
  ⟨"开展前款规定的工作依法需要具备相应资格的，", "本分句依上下文确定的适用主体", "", "取得相应执业资格", .duty⟩
theorem rule_0eed7c43ff5b_11 (e : Evidence) :
    review check_0eed7c43ff5b_11 e = outcome check_0eed7c43ff5b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0eed7c43ff5b_11.context = .yes ∧ e.party check_0eed7c43ff5b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0eed7c43ff5b_11.action = .yes ∧ qualification check_0eed7c43ff5b_11 e = .yes :=
  review_iff check_0eed7c43ff5b_11 e
example : tests check_0eed7c43ff5b_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第二十一条（节选）　前款规定的人员应聘文职辅警的，学历条件可以为高中以上。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0eed7c43ff5b_21 : Rule :=
  ⟨"前款规定的人员应聘文职辅警的，学历条件", "本分句依上下文确定的适用主体", "", "为高中以上", .choice⟩
theorem rule_0eed7c43ff5b_21 (e : Evidence) :
    review check_0eed7c43ff5b_21 e = outcome check_0eed7c43ff5b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0eed7c43ff5b_21.context = .yes ∧ e.party check_0eed7c43ff5b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0eed7c43ff5b_21.action = .yes ∧ qualification check_0eed7c43ff5b_21 e = .yes :=
  review_iff check_0eed7c43ff5b_21 e
example : tests check_0eed7c43ff5b_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第五十二条（节选）　交通运输主管部门、公路管理机构依法监督检查公路法律、法规执行情况，有权制止各种侵占、损坏公路、公路用地、公路附属设施及其他违法行为。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fe13ece2359a_52 : Rule :=
  ⟨"交通运输主管部门、公路管理机构依法监督检查公路法律、法规执行情况，", "本分句依上下文确定的适用主体", "", "制止各种侵占、损坏公路、公路用地、公路附属设施及其他违法行为", .right⟩
theorem rule_fe13ece2359a_52 (e : Evidence) :
    review check_fe13ece2359a_52 e = outcome check_fe13ece2359a_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe13ece2359a_52.context = .yes ∧ e.party check_fe13ece2359a_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe13ece2359a_52.action = .yes ∧ qualification check_fe13ece2359a_52 e = .yes :=
  review_iff check_fe13ece2359a_52 e
example : tests check_fe13ece2359a_52 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第三十二条（节选）　禁止藏匿、转移、盗挖已被依法隔离、封存、扣押、处理的动物和动物产品。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_77cfc6987009_32 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "藏匿、转移、盗挖已被依法隔离、封存、扣押、处理的动物和动物产品", .ban⟩
theorem rule_77cfc6987009_32 (e : Evidence) :
    review check_77cfc6987009_32 e = outcome check_77cfc6987009_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_77cfc6987009_32.context = .yes ∧ e.party check_77cfc6987009_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77cfc6987009_32.action = .yes ∧ qualification check_77cfc6987009_32 e = .yes :=
  review_iff check_77cfc6987009_32 e
example : tests check_77cfc6987009_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第二十条（节选）　公职人员应当模范遵守社会公德、家庭美德，树立良好家风，构建文明和谐家庭关系，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3bca8d2c5830_20 : Rule :=
  ⟨"本条适用范围与共同条件", "公职人员", "", "模范遵守社会公德、家庭美德，树立良好家风，构建文明和谐家庭关系", .duty⟩
theorem rule_3bca8d2c5830_20 (e : Evidence) :
    review check_3bca8d2c5830_20 e = outcome check_3bca8d2c5830_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bca8d2c5830_20.context = .yes ∧ e.party check_3bca8d2c5830_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bca8d2c5830_20.action = .yes ∧ qualification check_3bca8d2c5830_20 e = .yes :=
  review_iff check_3bca8d2c5830_20 e
example : tests check_3bca8d2c5830_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第十八条（节选）　本行政区域内各选区每一代表所代表的人口数应当大体相等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e5d95655f0a8_18 : Rule :=
  ⟨"本行政区域内各选区每一代表所代表的人口数", "本分句依上下文确定的适用主体", "", "大体相等", .duty⟩
theorem rule_e5d95655f0a8_18 (e : Evidence) :
    review check_e5d95655f0a8_18 e = outcome check_e5d95655f0a8_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5d95655f0a8_18.context = .yes ∧ e.party check_e5d95655f0a8_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5d95655f0a8_18.action = .yes ∧ qualification check_e5d95655f0a8_18 e = .yes :=
  review_iff check_e5d95655f0a8_18 e
example : tests check_e5d95655f0a8_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第二十条（节选）　驻在乡、民族乡、镇的不属于县级以下人民政府领导的企业事业组织的职工，可以只参加县级人民代表大会代表的选举，不参加所在乡级的人民代表大会代表的选举。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e5d95655f0a8_20 : Rule :=
  ⟨"驻在乡、民族乡、镇的不属于县级以下人民政府领导的企业事业组织的职工，", "本分句依上下文确定的适用主体", "", "只参加县级人民代表大会代表的选举，不参加所在乡级的人民代表大会代表的选举", .choice⟩
theorem rule_e5d95655f0a8_20 (e : Evidence) :
    review check_e5d95655f0a8_20 e = outcome check_e5d95655f0a8_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5d95655f0a8_20.context = .yes ∧ e.party check_e5d95655f0a8_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5d95655f0a8_20.action = .yes ∧ qualification check_e5d95655f0a8_20 e = .yes :=
  review_iff check_e5d95655f0a8_20 e
example : tests check_e5d95655f0a8_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第四十条（节选）　选举人对于代表候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e5d95655f0a8_40 : Rule :=
  ⟨"选举人对于代表候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_e5d95655f0a8_40 (e : Evidence) :
    review check_e5d95655f0a8_40 e = outcome check_e5d95655f0a8_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5d95655f0a8_40.context = .yes ∧ e.party check_e5d95655f0a8_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5d95655f0a8_40.action = .yes ∧ qualification check_e5d95655f0a8_40 e = .yes :=
  review_iff check_e5d95655f0a8_40 e
example : tests check_e5d95655f0a8_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第三十七条（节选）　出租汽车不得异地载客，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_92abd2f60118_37 : Rule :=
  ⟨"出租汽车", "本分句依上下文确定的适用主体", "", "异地载客", .ban⟩
theorem rule_92abd2f60118_37 (e : Evidence) :
    review check_92abd2f60118_37 e = outcome check_92abd2f60118_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_92abd2f60118_37.context = .yes ∧ e.party check_92abd2f60118_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92abd2f60118_37.action = .yes ∧ qualification check_92abd2f60118_37 e = .yes :=
  review_iff check_92abd2f60118_37 e
example : tests check_92abd2f60118_37 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第六条（节选）　根据居民意见，也可以由居民代表选举产生。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4b702b7d787b_6 : Rule :=
  ⟨"根据居民意见，也", "本分句依上下文确定的适用主体", "", "由居民代表选举产生", .choice⟩
theorem rule_4b702b7d787b_6 (e : Evidence) :
    review check_4b702b7d787b_6 e = outcome check_4b702b7d787b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b702b7d787b_6.context = .yes ∧ e.party check_4b702b7d787b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b702b7d787b_6.action = .yes ∧ qualification check_4b702b7d787b_6 e = .yes :=
  review_iff check_4b702b7d787b_6 e
example : tests check_4b702b7d787b_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第六条（节选）　一切单位和个人都有保护基本农田的义务，并有权对侵占、破坏基本农田以及其他违反本条例的行为进行检举、控告。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a5f4787c5811_6 : Rule :=
  ⟨"一切单位和个人都有保护基本农田的义务，并", "本分句依上下文确定的适用主体", "", "对侵占、破坏基本农田以及其他违反本条例的行为进行检举、控告", .right⟩
theorem rule_a5f4787c5811_6 (e : Evidence) :
    review check_a5f4787c5811_6 e = outcome check_a5f4787c5811_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5f4787c5811_6.context = .yes ∧ e.party check_a5f4787c5811_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5f4787c5811_6.action = .yes ∧ qualification check_a5f4787c5811_6 e = .yes :=
  review_iff check_a5f4787c5811_6 e
example : tests check_a5f4787c5811_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第四十三条（节选）　开展大数据发展应用相关活动，应当遵守法律、法规，尊重社会公德和伦理，遵守商业道德和职业道德，诚实守信，履行数据安全保护义务，承担社会责任，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_825fbb2010b8_43 : Rule :=
  ⟨"开展大数据发展应用相关活动，", "本分句依上下文确定的适用主体", "", "遵守法律、法规，尊重社会公德和伦理，遵守商业道德和职业道德，诚实守信，履行数据安全保护义务，承担社会责任", .duty⟩
theorem rule_825fbb2010b8_43 (e : Evidence) :
    review check_825fbb2010b8_43 e = outcome check_825fbb2010b8_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_825fbb2010b8_43.context = .yes ∧ e.party check_825fbb2010b8_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_825fbb2010b8_43.action = .yes ∧ qualification check_825fbb2010b8_43 e = .yes :=
  review_iff check_825fbb2010b8_43 e
example : tests check_825fbb2010b8_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第十五条（节选）　前款规定活动涉及个人信息的，还应当遵守法律、法规关于个人信息保护的规定。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a29264758ec6_15 : Rule :=
  ⟨"前款规定活动涉及个人信息的，还", "本分句依上下文确定的适用主体", "", "遵守法律、法规关于个人信息保护的规定", .duty⟩
theorem rule_a29264758ec6_15 (e : Evidence) :
    review check_a29264758ec6_15 e = outcome check_a29264758ec6_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a29264758ec6_15.context = .yes ∧ e.party check_a29264758ec6_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a29264758ec6_15.action = .yes ∧ qualification check_a29264758ec6_15 e = .yes :=
  review_iff check_a29264758ec6_15 e
example : tests check_a29264758ec6_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第三十条（节选）　任何单位和个人对违反学前教育法律法规的行为，有权向县级以上人民政府教育行政部门和其他有关部门投诉举报，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6a8eee119388_30 : Rule :=
  ⟨"任何单位和个人对违反学前教育法律法规的行为，", "本分句依上下文确定的适用主体", "", "向县级以上人民政府教育行政部门和其他有关部门投诉举报", .right⟩
theorem rule_6a8eee119388_30 (e : Evidence) :
    review check_6a8eee119388_30 e = outcome check_6a8eee119388_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a8eee119388_30.context = .yes ∧ e.party check_6a8eee119388_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a8eee119388_30.action = .yes ∧ qualification check_6a8eee119388_30 e = .yes :=
  review_iff check_6a8eee119388_30 e
example : tests check_6a8eee119388_30 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第二十四条（节选）　受伤害学生父母或者其他监护人可以参加学生人身伤害事故的调查处理，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_df810be7c986_24 : Rule :=
  ⟨"受伤害学生父母或者其他监护人", "本分句依上下文确定的适用主体", "", "参加学生人身伤害事故的调查处理", .choice⟩
theorem rule_df810be7c986_24 (e : Evidence) :
    review check_df810be7c986_24 e = outcome check_df810be7c986_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_df810be7c986_24.context = .yes ∧ e.party check_df810be7c986_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df810be7c986_24.action = .yes ∧ qualification check_df810be7c986_24 e = .yes :=
  review_iff check_df810be7c986_24 e
example : tests check_df810be7c986_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第二十六条（节选）　学生人身伤害事故发生后，可由双方当事人自行协商解决，也可以提交所在地学生人身伤害事故纠纷调解委员会调解，或者直接向人民法院提起诉讼。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_df810be7c986_26 : Rule :=
  ⟨"学生人身伤害事故发生后，可由双方当事人自行协商解决，也", "本分句依上下文确定的适用主体", "", "提交所在地学生人身伤害事故纠纷调解委员会调解，或者直接向人民法院提起诉讼", .choice⟩
theorem rule_df810be7c986_26 (e : Evidence) :
    review check_df810be7c986_26 e = outcome check_df810be7c986_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_df810be7c986_26.context = .yes ∧ e.party check_df810be7c986_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df810be7c986_26.action = .yes ∧ qualification check_df810be7c986_26 e = .yes :=
  review_iff check_df810be7c986_26 e
example : tests check_df810be7c986_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第二十条（节选）　生产经营单位委托其他有专业资质的单位进行前款规定的危险作业的，应当在作业前与受委托方签订安全生产管理协议，明确各自的安全生产管理责任。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_440172a91365_20 : Rule :=
  ⟨"生产经营单位委托其他有专业资质的单位进行前款规定的危险作业的，", "本分句依上下文确定的适用主体", "", "在作业前与受委托方签订安全生产管理协议，明确各自的安全生产管理责任", .duty⟩
theorem rule_440172a91365_20 (e : Evidence) :
    review check_440172a91365_20 e = outcome check_440172a91365_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_440172a91365_20.context = .yes ∧ e.party check_440172a91365_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_440172a91365_20.action = .yes ∧ qualification check_440172a91365_20 e = .yes :=
  review_iff check_440172a91365_20 e
example : tests check_440172a91365_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第八十条（节选）　县级以上人民政府负责妇女儿童工作的机构对违反本条例有关规定的单位应当督促其改正；
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_89d8fa268aac_80 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府负责妇女儿童工作的机构对违反本条例有关规定的单位", "", "督促其改正", .duty⟩
theorem rule_89d8fa268aac_80 (e : Evidence) :
    review check_89d8fa268aac_80 e = outcome check_89d8fa268aac_80.mode true ↔ e.sameEvent = true ∧
    e.applies check_89d8fa268aac_80.context = .yes ∧ e.party check_89d8fa268aac_80.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89d8fa268aac_80.action = .yes ∧ qualification check_89d8fa268aac_80 e = .yes :=
  review_iff check_89d8fa268aac_80 e
example : tests check_89d8fa268aac_80 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第十六条（节选）　个人依照本条例流转森林、林木、林地，当事人签订的流转合同应当报所在地集体经济组织或者村民委员会备案，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_99079c04de67_16 : Rule :=
  ⟨"个人依照本条例流转森林、林木、林地", "当事人签订的流转合同", "", "报所在地集体经济组织或者村民委员会备案", .duty⟩
theorem rule_99079c04de67_16 (e : Evidence) :
    review check_99079c04de67_16 e = outcome check_99079c04de67_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_99079c04de67_16.context = .yes ∧ e.party check_99079c04de67_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99079c04de67_16.action = .yes ∧ qualification check_99079c04de67_16 e = .yes :=
  review_iff check_99079c04de67_16 e
example : tests check_99079c04de67_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第十四条（节选）　森林防火期内，县级以上人民政府应急管理部门、林业主管部门、自然保护区、风景名胜区、森林公园、地质公园、林场或者乡镇人民政府可以依法组织对进入森林防火区的车辆和人员进行森林防火检查，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ac5a545a3520_14 : Rule :=
  ⟨"森林防火期内", "县级以上人民政府应急管理部门、林业主管部门、自然保护区、风景名胜区、森林公园、地质公园、林场或者乡镇人民政府", "依法", "组织对进入森林防火区的车辆和人员进行森林防火检查", .choice⟩
theorem rule_ac5a545a3520_14 (e : Evidence) :
    review check_ac5a545a3520_14 e = outcome check_ac5a545a3520_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac5a545a3520_14.context = .yes ∧ e.party check_ac5a545a3520_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac5a545a3520_14.action = .yes ∧ qualification check_ac5a545a3520_14 e = .yes :=
  review_iff check_ac5a545a3520_14 e
example : tests check_ac5a545a3520_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第八条（节选）　水资源保护规划应当以国土空间规划为基础，与经济社会发展和资源开发利用相适应，明确规划水域水量、水质和水生态保护目标，核定水域纳污能力，制定污染物限制排放总量控制方案，提出水量保障、水质保护和水生态保护与修复措施等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1f2bc661ef49_8 : Rule :=
  ⟨"本条适用范围与共同条件", "水资源保护规划", "", "以国土空间规划为基础，与经济社会发展和资源开发利用相适应，明确规划水域水量、水质和水生态保护目标，核定水域纳污能力，制定污染物限制排放总量控制方案，提出水量保障、水质保护和水生态保护与修复措施等", .duty⟩
theorem rule_1f2bc661ef49_8 (e : Evidence) :
    review check_1f2bc661ef49_8 e = outcome check_1f2bc661ef49_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f2bc661ef49_8.context = .yes ∧ e.party check_1f2bc661ef49_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f2bc661ef49_8.action = .yes ∧ qualification check_1f2bc661ef49_8 e = .yes :=
  review_iff check_1f2bc661ef49_8 e
example : tests check_1f2bc661ef49_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第四十二条（节选）　金融服务经营者依法销售自有理财产品或者代销产品时应当以通俗易懂的语言，及时、真实、准确、全面地向金融消费者披露可能影响其决策的信息，充分提示风险，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e89378e5bdcf_42 : Rule :=
  ⟨"金融服务经营者依法销售自有理财产品或者代销产品时", "本分句依上下文确定的适用主体", "", "以通俗易懂的语言，及时、真实、准确、全面地向金融消费者披露可能影响其决策的信息，充分提示风险", .duty⟩
theorem rule_e89378e5bdcf_42 (e : Evidence) :
    review check_e89378e5bdcf_42 e = outcome check_e89378e5bdcf_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_e89378e5bdcf_42.context = .yes ∧ e.party check_e89378e5bdcf_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e89378e5bdcf_42.action = .yes ∧ qualification check_e89378e5bdcf_42 e = .yes :=
  review_iff check_e89378e5bdcf_42 e
example : tests check_e89378e5bdcf_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第二十六条（节选）　村民委员会、居民委员会和依法不需要建立专职消防队的单位，可以依托治安联防、保安巡防等群防群治队伍建立志愿消防队。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_662daf1c56b6_26 : Rule :=
  ⟨"村民委员会、居民委员会和依法不需要建立专职消防队的单位，", "本分句依上下文确定的适用主体", "", "依托治安联防、保安巡防等群防群治队伍建立志愿消防队", .choice⟩
theorem rule_662daf1c56b6_26 (e : Evidence) :
    review check_662daf1c56b6_26 e = outcome check_662daf1c56b6_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_662daf1c56b6_26.context = .yes ∧ e.party check_662daf1c56b6_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_662daf1c56b6_26.action = .yes ∧ qualification check_662daf1c56b6_26 e = .yes :=
  review_iff check_662daf1c56b6_26 e
example : tests check_662daf1c56b6_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第六十条（节选）　鼓励乡村、街道（社区）、住宅小区的自治公约规定生态文明建设自律内容，对违反规定者可以提出劝告、批评和警告。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7dcdcdea39ef_60 : Rule :=
  ⟨"鼓励乡村、街道（社区）、住宅小区的自治公约规定生态文明建设自律内容，对违反规定者", "本分句依上下文确定的适用主体", "", "提出劝告、批评和警告", .choice⟩
theorem rule_7dcdcdea39ef_60 (e : Evidence) :
    review check_7dcdcdea39ef_60 e = outcome check_7dcdcdea39ef_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_7dcdcdea39ef_60.context = .yes ∧ e.party check_7dcdcdea39ef_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7dcdcdea39ef_60.action = .yes ∧ qualification check_7dcdcdea39ef_60 e = .yes :=
  review_iff check_7dcdcdea39ef_60 e
example : tests check_7dcdcdea39ef_60 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文节选
第十二条（节选）　包装材料应当符合国家食品卫生标准的要求。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_801b24a25628_12 : Rule :=
  ⟨"本条适用范围与共同条件", "包装材料", "", "符合国家食品卫生标准的要求", .duty⟩
theorem rule_801b24a25628_12 (e : Evidence) :
    review check_801b24a25628_12 e = outcome check_801b24a25628_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_801b24a25628_12.context = .yes ∧ e.party check_801b24a25628_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_801b24a25628_12.action = .yes ∧ qualification check_801b24a25628_12 e = .yes :=
  review_iff check_801b24a25628_12 e
example : tests check_801b24a25628_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第五十二条（节选）　任何单位和个人对违反矿产资源法律、法规的行为，有权向县级以上人民政府自然资源主管部门和其他有关部门举报，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7d8b127ab40a_52 : Rule :=
  ⟨"任何单位和个人对违反矿产资源法律、法规的行为，", "本分句依上下文确定的适用主体", "", "向县级以上人民政府自然资源主管部门和其他有关部门举报", .right⟩
theorem rule_7d8b127ab40a_52 (e : Evidence) :
    review check_7d8b127ab40a_52 e = outcome check_7d8b127ab40a_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d8b127ab40a_52.context = .yes ∧ e.party check_7d8b127ab40a_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d8b127ab40a_52.action = .yes ∧ qualification check_7d8b127ab40a_52 e = .yes :=
  review_iff check_7d8b127ab40a_52 e
example : tests check_7d8b127ab40a_52 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第十条（节选）　县级以上红十字会可以按照国家有关规定和本行政区域卫生发展规划，开办与其宗旨相符的红十字会医院、急救中心（站），从事人道主义医疗救护工作。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3f23b75b7416_10 : Rule :=
  ⟨"县级以上红十字会", "本分句依上下文确定的适用主体", "", "按照国家有关规定和本行政区域卫生发展规划，开办与其宗旨相符的红十字会医院、急救中心（站），从事人道主义医疗救护工作", .choice⟩
theorem rule_3f23b75b7416_10 (e : Evidence) :
    review check_3f23b75b7416_10 e = outcome check_3f23b75b7416_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f23b75b7416_10.context = .yes ∧ e.party check_3f23b75b7416_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f23b75b7416_10.action = .yes ∧ qualification check_3f23b75b7416_10 e = .yes :=
  review_iff check_3f23b75b7416_10 e
example : tests check_3f23b75b7416_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第三条（节选）　各级人民政府制定的两湖流域内的经济社会发展规划，应当服从前款规定。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cc8208665eda_3 : Rule :=
  ⟨"各级人民政府制定的两湖流域内的经济社会发展规划，", "本分句依上下文确定的适用主体", "", "服从前款规定", .duty⟩
theorem rule_cc8208665eda_3 (e : Evidence) :
    review check_cc8208665eda_3 e = outcome check_cc8208665eda_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc8208665eda_3.context = .yes ∧ e.party check_cc8208665eda_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc8208665eda_3.action = .yes ∧ qualification check_cc8208665eda_3 e = .yes :=
  review_iff check_cc8208665eda_3 e
example : tests check_cc8208665eda_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第八条（节选）　按照国家规定或者前款规定安装的汽车行驶记录仪，必须保持完好、有效。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_38af5d638033_8 : Rule :=
  ⟨"按照国家规定或者前款规定安装的汽车行驶记录仪，", "本分句依上下文确定的适用主体", "", "保持完好、有效", .duty⟩
theorem rule_38af5d638033_8 (e : Evidence) :
    review check_38af5d638033_8 e = outcome check_38af5d638033_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_38af5d638033_8.context = .yes ∧ e.party check_38af5d638033_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38af5d638033_8.action = .yes ∧ qualification check_38af5d638033_8 e = .yes :=
  review_iff check_38af5d638033_8 e
example : tests check_38af5d638033_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
