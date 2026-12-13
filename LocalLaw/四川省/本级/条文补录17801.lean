import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第二十条（节选）　代表参加本级人民代表大会表决，可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2b47bed82cb9_20 : Rule :=
  ⟨"代表参加本级人民代表大会表决，", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_2b47bed82cb9_20 (e : Evidence) :
    review check_2b47bed82cb9_20 e = outcome check_2b47bed82cb9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b47bed82cb9_20.context = .yes ∧ e.party check_2b47bed82cb9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b47bed82cb9_20.action = .yes ∧ qualification check_2b47bed82cb9_20 e = .yes :=
  review_iff check_2b47bed82cb9_20 e
example : tests check_2b47bed82cb9_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第十九条（节选）　本行政区域内各选区每一代表所代表的人口数应当大体相等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9dd5f7b353fc_19 : Rule :=
  ⟨"本行政区域内各选区每一代表所代表的人口数", "本分句依上下文确定的适用主体", "", "大体相等", .duty⟩
theorem rule_9dd5f7b353fc_19 (e : Evidence) :
    review check_9dd5f7b353fc_19 e = outcome check_9dd5f7b353fc_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dd5f7b353fc_19.context = .yes ∧ e.party check_9dd5f7b353fc_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dd5f7b353fc_19.action = .yes ∧ qualification check_9dd5f7b353fc_19 e = .yes :=
  review_iff check_9dd5f7b353fc_19 e
example : tests check_9dd5f7b353fc_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第二十三条（节选）　离退休人员在户口所在地进行登记，经原户口所在地同意，也可以在原单位或者现居住地进行登记；
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9dd5f7b353fc_23 : Rule :=
  ⟨"离退休人员在户口所在地进行登记，经原户口所在地同意，也", "本分句依上下文确定的适用主体", "", "在原单位或者现居住地进行登记", .choice⟩
theorem rule_9dd5f7b353fc_23 (e : Evidence) :
    review check_9dd5f7b353fc_23 e = outcome check_9dd5f7b353fc_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dd5f7b353fc_23.context = .yes ∧ e.party check_9dd5f7b353fc_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dd5f7b353fc_23.action = .yes ∧ qualification check_9dd5f7b353fc_23 e = .yes :=
  review_iff check_9dd5f7b353fc_23 e
example : tests check_9dd5f7b353fc_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第四十五条（节选）　选举人对于代表候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9dd5f7b353fc_45 : Rule :=
  ⟨"选举人对于代表候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_9dd5f7b353fc_45 (e : Evidence) :
    review check_9dd5f7b353fc_45 e = outcome check_9dd5f7b353fc_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dd5f7b353fc_45.context = .yes ∧ e.party check_9dd5f7b353fc_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dd5f7b353fc_45.action = .yes ∧ qualification check_9dd5f7b353fc_45 e = .yes :=
  review_iff check_9dd5f7b353fc_45 e
example : tests check_9dd5f7b353fc_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第十条（节选）　居民委员会进行工作，应当坚持实事求是、群众路线，充分发扬民主，认真听取不同意见，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_28a1b24ab163_10 : Rule :=
  ⟨"居民委员会进行工作，", "本分句依上下文确定的适用主体", "", "坚持实事求是、群众路线，充分发扬民主，认真听取不同意见", .duty⟩
theorem rule_28a1b24ab163_10 (e : Evidence) :
    review check_28a1b24ab163_10 e = outcome check_28a1b24ab163_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_28a1b24ab163_10.context = .yes ∧ e.party check_28a1b24ab163_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28a1b24ab163_10.action = .yes ∧ qualification check_28a1b24ab163_10 e = .yes :=
  review_iff check_28a1b24ab163_10 e
example : tests check_28a1b24ab163_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第十九条（节选）　不得沿途涂写、刻画、张贴标语或散发与许可目的不相符的宣传品；
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0e2e798f30d7_19 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "沿途涂写、刻画、张贴标语或散发与许可目的不相符的宣传品", .ban⟩
theorem rule_0e2e798f30d7_19 (e : Evidence) :
    review check_0e2e798f30d7_19 e = outcome check_0e2e798f30d7_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e2e798f30d7_19.context = .yes ∧ e.party check_0e2e798f30d7_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e2e798f30d7_19.action = .yes ∧ qualification check_0e2e798f30d7_19 e = .yes :=
  review_iff check_0e2e798f30d7_19 e
example : tests check_0e2e798f30d7_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第二十九条（节选）　参展方应当合法参展，遵守参展协议，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f1f6318e690d_29 : Rule :=
  ⟨"参展方", "本分句依上下文确定的适用主体", "", "合法参展，遵守参展协议", .duty⟩
theorem rule_f1f6318e690d_29 (e : Evidence) :
    review check_f1f6318e690d_29 e = outcome check_f1f6318e690d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1f6318e690d_29.context = .yes ∧ e.party check_f1f6318e690d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1f6318e690d_29.action = .yes ∧ qualification check_f1f6318e690d_29 e = .yes :=
  review_iff check_f1f6318e690d_29 e
example : tests check_f1f6318e690d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第二十条（节选）　基层供销合作社社员可以用货币出资，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cb02cc99a150_20 : Rule :=
  ⟨"基层供销合作社社员", "本分句依上下文确定的适用主体", "", "用货币出资", .choice⟩
theorem rule_cb02cc99a150_20 (e : Evidence) :
    review check_cb02cc99a150_20 e = outcome check_cb02cc99a150_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb02cc99a150_20.context = .yes ∧ e.party check_cb02cc99a150_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb02cc99a150_20.action = .yes ∧ qualification check_cb02cc99a150_20 e = .yes :=
  review_iff check_cb02cc99a150_20 e
example : tests check_cb02cc99a150_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第二十二条（节选）　农药经营者、农药使用者购买农药，有权索取购货票据。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_feb8921bf9fd_22 : Rule :=
  ⟨"农药经营者、农药使用者购买农药，", "本分句依上下文确定的适用主体", "", "索取购货票据", .right⟩
theorem rule_feb8921bf9fd_22 (e : Evidence) :
    review check_feb8921bf9fd_22 e = outcome check_feb8921bf9fd_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_feb8921bf9fd_22.context = .yes ∧ e.party check_feb8921bf9fd_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_feb8921bf9fd_22.action = .yes ∧ qualification check_feb8921bf9fd_22 e = .yes :=
  review_iff check_feb8921bf9fd_22 e
example : tests check_feb8921bf9fd_22 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第四十五条（节选）　医疗机构应当完善医疗信息安全制度，提升医疗数据安全水平，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c250768a7f1e_45 : Rule :=
  ⟨"本条适用范围与共同条件", "医疗机构", "", "完善医疗信息安全制度，提升医疗数据安全水平", .duty⟩
theorem rule_c250768a7f1e_45 (e : Evidence) :
    review check_c250768a7f1e_45 e = outcome check_c250768a7f1e_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_c250768a7f1e_45.context = .yes ∧ e.party check_c250768a7f1e_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c250768a7f1e_45.action = .yes ∧ qualification check_c250768a7f1e_45 e = .yes :=
  review_iff check_c250768a7f1e_45 e
example : tests check_c250768a7f1e_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第七条（节选）　捐赠人有权决定受赠人及捐赠财产的方式、数量、用途，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_98f9dab39c31_7 : Rule :=
  ⟨"捐赠人", "本分句依上下文确定的适用主体", "", "决定受赠人及捐赠财产的方式、数量、用途", .right⟩
theorem rule_98f9dab39c31_7 (e : Evidence) :
    review check_98f9dab39c31_7 e = outcome check_98f9dab39c31_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_98f9dab39c31_7.context = .yes ∧ e.party check_98f9dab39c31_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98f9dab39c31_7.action = .yes ∧ qualification check_98f9dab39c31_7 e = .yes :=
  review_iff check_98f9dab39c31_7 e
example : tests check_98f9dab39c31_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第三十条（节选）　从事农业生产活动的单位和个人应当规范使用农药、兽药、肥料、饲料、饲料添加剂、农用薄膜等农业投入品，控制使用量和使用范围，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bc2c28dcaf05_30 : Rule :=
  ⟨"本条适用范围与共同条件", "从事农业生产活动的单位和个人", "", "规范使用农药、兽药、肥料、饲料、饲料添加剂、农用薄膜等农业投入品，控制使用量和使用范围", .duty⟩
theorem rule_bc2c28dcaf05_30 (e : Evidence) :
    review check_bc2c28dcaf05_30 e = outcome check_bc2c28dcaf05_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc2c28dcaf05_30.context = .yes ∧ e.party check_bc2c28dcaf05_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc2c28dcaf05_30.action = .yes ∧ qualification check_bc2c28dcaf05_30 e = .yes :=
  review_iff check_bc2c28dcaf05_30 e
example : tests check_bc2c28dcaf05_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第五条（节选）　根据居民意见，也可以由居民代表选举产生。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_460ad363fe79_5 : Rule :=
  ⟨"根据居民意见，也", "本分句依上下文确定的适用主体", "", "由居民代表选举产生", .choice⟩
theorem rule_460ad363fe79_5 (e : Evidence) :
    review check_460ad363fe79_5 e = outcome check_460ad363fe79_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_460ad363fe79_5.context = .yes ∧ e.party check_460ad363fe79_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_460ad363fe79_5.action = .yes ∧ qualification check_460ad363fe79_5 e = .yes :=
  review_iff check_460ad363fe79_5 e
example : tests check_460ad363fe79_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第十六条（节选）　执法部门对登记保存、查封、扣押的物品，应当妥善保管，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4e3d0b87b23a_16 : Rule :=
  ⟨"执法部门对登记保存、查封、扣押的物品，", "本分句依上下文确定的适用主体", "", "妥善保管", .duty⟩
theorem rule_4e3d0b87b23a_16 (e : Evidence) :
    review check_4e3d0b87b23a_16 e = outcome check_4e3d0b87b23a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e3d0b87b23a_16.context = .yes ∧ e.party check_4e3d0b87b23a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e3d0b87b23a_16.action = .yes ∧ qualification check_4e3d0b87b23a_16 e = .yes :=
  review_iff check_4e3d0b87b23a_16 e
example : tests check_4e3d0b87b23a_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第十九条（节选）　执法部门查处违法行为，应当全面、客观、公正地进行调查，收集有关证据，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4e3d0b87b23a_19 : Rule :=
  ⟨"执法部门查处违法行为，", "本分句依上下文确定的适用主体", "", "全面、客观、公正地进行调查，收集有关证据", .duty⟩
theorem rule_4e3d0b87b23a_19 (e : Evidence) :
    review check_4e3d0b87b23a_19 e = outcome check_4e3d0b87b23a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e3d0b87b23a_19.context = .yes ∧ e.party check_4e3d0b87b23a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e3d0b87b23a_19.action = .yes ∧ qualification check_4e3d0b87b23a_19 e = .yes :=
  review_iff check_4e3d0b87b23a_19 e
example : tests check_4e3d0b87b23a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第三十四条（节选）　地方各级人民政府应当采取有效措施，加强散煤的管理，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f8489137bad8_34 : Rule :=
  ⟨"本条适用范围与共同条件", "地方各级人民政府", "", "采取有效措施，加强散煤的管理", .duty⟩
theorem rule_f8489137bad8_34 (e : Evidence) :
    review check_f8489137bad8_34 e = outcome check_f8489137bad8_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8489137bad8_34.context = .yes ∧ e.party check_f8489137bad8_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8489137bad8_34.action = .yes ∧ qualification check_f8489137bad8_34 e = .yes :=
  review_iff check_f8489137bad8_34 e
example : tests check_f8489137bad8_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第三十二条（节选）　单位对办理失业保险登记、申报、缴费和失业人员对所享受的失业保险待遇有异议的，可按规定向失业保险经办机构申请复查，或直接向同级劳动保障行政部门申请行政复议，也可以依法直接向人民法院提起行政诉讼。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_de1a15ab58c6_32 : Rule :=
  ⟨"单位对办理失业保险登记、申报、缴费和失业人员对所享受的失业保险待遇有异议的，可按规定向失业保险经办机构申请复查，或直接向同级劳动保障行政部门申请行政复议，也", "本分句依上下文确定的适用主体", "依法", "直接向人民法院提起行政诉讼", .choice⟩
theorem rule_de1a15ab58c6_32 (e : Evidence) :
    review check_de1a15ab58c6_32 e = outcome check_de1a15ab58c6_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_de1a15ab58c6_32.context = .yes ∧ e.party check_de1a15ab58c6_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de1a15ab58c6_32.action = .yes ∧ qualification check_de1a15ab58c6_32 e = .yes :=
  review_iff check_de1a15ab58c6_32 e
example : tests check_de1a15ab58c6_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第五条（节选）　任何组织和个人不得利用宗教危害国家安全、破坏社会秩序、损害公民身心健康，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_41b71eea06fb_5 : Rule :=
  ⟨"本条适用范围与共同条件", "任何组织和个人", "", "利用宗教危害国家安全、破坏社会秩序、损害公民身心健康", .ban⟩
theorem rule_41b71eea06fb_5 (e : Evidence) :
    review check_41b71eea06fb_5 e = outcome check_41b71eea06fb_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_41b71eea06fb_5.context = .yes ∧ e.party check_41b71eea06fb_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41b71eea06fb_5.action = .yes ∧ qualification check_41b71eea06fb_5 e = .yes :=
  review_iff check_41b71eea06fb_5 e
example : tests check_41b71eea06fb_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第四十三条（节选）　集体宗教活动由宗教活动场所、宗教团体或者宗教院校组织，由宗教教职人员或者符合本宗教规定的其他人员主持，按照教义教规、宗教仪轨进行，不得违反国家有关规定。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_41b71eea06fb_43 : Rule :=
  ⟨"集体宗教活动由宗教活动场所、宗教团体或者宗教院校组织，由宗教教职人员或者符合本宗教规定的其他人员主持，按照教义教规、宗教仪轨进行，", "本分句依上下文确定的适用主体", "", "违反国家有关规定", .ban⟩
theorem rule_41b71eea06fb_43 (e : Evidence) :
    review check_41b71eea06fb_43 e = outcome check_41b71eea06fb_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_41b71eea06fb_43.context = .yes ∧ e.party check_41b71eea06fb_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41b71eea06fb_43.action = .yes ∧ qualification check_41b71eea06fb_43 e = .yes :=
  review_iff check_41b71eea06fb_43 e
example : tests check_41b71eea06fb_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文节选
第十五条（节选）　禁止违反国家有关规定寄递、携带射钉器材。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2ec83db58aa3_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "违反国家有关规定寄递、携带射钉器材", .ban⟩
theorem rule_2ec83db58aa3_15 (e : Evidence) :
    review check_2ec83db58aa3_15 e = outcome check_2ec83db58aa3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ec83db58aa3_15.context = .yes ∧ e.party check_2ec83db58aa3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ec83db58aa3_15.action = .yes ∧ qualification check_2ec83db58aa3_15 e = .yes :=
  review_iff check_2ec83db58aa3_15 e
example : tests check_2ec83db58aa3_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第二十五条（节选）　未成年人的父母或者其他监护人应当为未成年人提供安全的家庭生活环境，及时排除引发触电、烫伤、跌落、烧伤、中毒等伤害的安全隐患。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fc14fff78fca_25 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "为未成年人提供安全的家庭生活环境，及时排除引发触电、烫伤、跌落、烧伤、中毒等伤害的安全隐患", .duty⟩
theorem rule_fc14fff78fca_25 (e : Evidence) :
    review check_fc14fff78fca_25 e = outcome check_fc14fff78fca_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc14fff78fca_25.context = .yes ∧ e.party check_fc14fff78fca_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc14fff78fca_25.action = .yes ∧ qualification check_fc14fff78fca_25 e = .yes :=
  review_iff check_fc14fff78fca_25 e
example : tests check_fc14fff78fca_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第六十九条（节选）　任何组织或者个人发现网络产品、服务含有淫秽、色情、吸毒、传授犯罪方法、教唆违法犯罪等危害未成年人身心健康的信息，有权向网络产品和服务提供者或者网信、公安等部门投诉、举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fc14fff78fca_69 : Rule :=
  ⟨"任何组织或者个人发现网络产品、服务含有淫秽、色情、吸毒、传授犯罪方法、教唆违法犯罪等危害未成年人身心健康的信息，", "本分句依上下文确定的适用主体", "", "向网络产品和服务提供者或者网信、公安等部门投诉、举报", .right⟩
theorem rule_fc14fff78fca_69 (e : Evidence) :
    review check_fc14fff78fca_69 e = outcome check_fc14fff78fca_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc14fff78fca_69.context = .yes ∧ e.party check_fc14fff78fca_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc14fff78fca_69.action = .yes ∧ qualification check_fc14fff78fca_69 e = .yes :=
  review_iff check_fc14fff78fca_69 e
example : tests check_fc14fff78fca_69 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第四十七条（节选）　违反本条例规定进行村民委员会选举的，村民有权向乡、民族乡、镇人民代表大会和人民政府举报，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_68b2532774be_47 : Rule :=
  ⟨"违反本条例规定进行村民委员会选举的", "村民", "", "向乡、民族乡、镇人民代表大会和人民政府举报", .right⟩
theorem rule_68b2532774be_47 (e : Evidence) :
    review check_68b2532774be_47 e = outcome check_68b2532774be_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_68b2532774be_47.context = .yes ∧ e.party check_68b2532774be_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68b2532774be_47.action = .yes ∧ qualification check_68b2532774be_47 e = .yes :=
  review_iff check_68b2532774be_47 e
example : tests check_68b2532774be_47 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第二十六条（节选）　供水工程保护控制范围内，不得修建筑物、构筑物，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1bf635de57c3_26 : Rule :=
  ⟨"供水工程保护控制范围内，", "本分句依上下文确定的适用主体", "", "修建筑物、构筑物", .ban⟩
theorem rule_1bf635de57c3_26 (e : Evidence) :
    review check_1bf635de57c3_26 e = outcome check_1bf635de57c3_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bf635de57c3_26.context = .yes ∧ e.party check_1bf635de57c3_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bf635de57c3_26.action = .yes ∧ qualification check_1bf635de57c3_26 e = .yes :=
  review_iff check_1bf635de57c3_26 e
example : tests check_1bf635de57c3_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第四十七条（节选）　信用主体享有查询和复制自身社会信用信息的权利，有权知晓其信用报告载明的信息来源和变动理由以及与其相关的社会信用信息的归集、应用等情况。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cce8bf4aba01_47 : Rule :=
  ⟨"信用主体享有查询和复制自身社会信用信息的权利，", "本分句依上下文确定的适用主体", "", "知晓其信用报告载明的信息来源和变动理由以及与其相关的社会信用信息的归集、应用等情况", .right⟩
theorem rule_cce8bf4aba01_47 (e : Evidence) :
    review check_cce8bf4aba01_47 e = outcome check_cce8bf4aba01_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_cce8bf4aba01_47.context = .yes ∧ e.party check_cce8bf4aba01_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cce8bf4aba01_47.action = .yes ∧ qualification check_cce8bf4aba01_47 e = .yes :=
  review_iff check_cce8bf4aba01_47 e
example : tests check_cce8bf4aba01_47 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第三十条（节选）　森林、林木、林地使用权可以依法转让，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1da57659e7a6_30 : Rule :=
  ⟨"森林、林木、林地使用权", "本分句依上下文确定的适用主体", "", "依法转让", .choice⟩
theorem rule_1da57659e7a6_30 (e : Evidence) :
    review check_1da57659e7a6_30 e = outcome check_1da57659e7a6_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_1da57659e7a6_30.context = .yes ∧ e.party check_1da57659e7a6_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1da57659e7a6_30.action = .yes ∧ qualification check_1da57659e7a6_30 e = .yes :=
  review_iff check_1da57659e7a6_30 e
example : tests check_1da57659e7a6_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第十六条（节选）　旅客应当遵守秩序，文明乘车，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_64d4165d6897_16 : Rule :=
  ⟨"旅客", "本分句依上下文确定的适用主体", "", "遵守秩序，文明乘车", .duty⟩
theorem rule_64d4165d6897_16 (e : Evidence) :
    review check_64d4165d6897_16 e = outcome check_64d4165d6897_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d4165d6897_16.context = .yes ∧ e.party check_64d4165d6897_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d4165d6897_16.action = .yes ∧ qualification check_64d4165d6897_16 e = .yes :=
  review_iff check_64d4165d6897_16 e
example : tests check_64d4165d6897_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第二十七条（节选）　任何单位、个人不得占用、堵塞、封闭疏散通道、安全出口和消防车通道，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0ee331bcb530_27 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位、个人", "", "占用、堵塞、封闭疏散通道、安全出口和消防车通道", .ban⟩
theorem rule_0ee331bcb530_27 (e : Evidence) :
    review check_0ee331bcb530_27 e = outcome check_0ee331bcb530_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ee331bcb530_27.context = .yes ∧ e.party check_0ee331bcb530_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ee331bcb530_27.action = .yes ∧ qualification check_0ee331bcb530_27 e = .yes :=
  review_iff check_0ee331bcb530_27 e
example : tests check_0ee331bcb530_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第十三条（节选）　集体合同的要约可以由企业工会主席或者职工推举的职工代表向企业提出，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_88b13df21348_13 : Rule :=
  ⟨"集体合同的要约", "本分句依上下文确定的适用主体", "", "由企业工会主席或者职工推举的职工代表向企业提出", .choice⟩
theorem rule_88b13df21348_13 (e : Evidence) :
    review check_88b13df21348_13 e = outcome check_88b13df21348_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_88b13df21348_13.context = .yes ∧ e.party check_88b13df21348_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88b13df21348_13.action = .yes ∧ qualification check_88b13df21348_13 e = .yes :=
  review_iff check_88b13df21348_13 e
example : tests check_88b13df21348_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第十四条（节选）　狂犬、疑似患狂犬病的犬只以及患狂犬病的其它动物被捕杀或自然死亡，其尸体必须全部火化，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_875c5f4972a4_14 : Rule :=
  ⟨"狂犬、疑似患狂犬病的犬只以及患狂犬病的其它动物被捕杀或自然死亡，其尸体", "本分句依上下文确定的适用主体", "", "全部火化", .duty⟩
theorem rule_875c5f4972a4_14 (e : Evidence) :
    review check_875c5f4972a4_14 e = outcome check_875c5f4972a4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_875c5f4972a4_14.context = .yes ∧ e.party check_875c5f4972a4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_875c5f4972a4_14.action = .yes ∧ qualification check_875c5f4972a4_14 e = .yes :=
  review_iff check_875c5f4972a4_14 e
example : tests check_875c5f4972a4_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第二十二条（节选）　禁止丢弃农药、农药包装物或者清洗施药器械；
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9a7ad601dfb4_22 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "丢弃农药、农药包装物或者清洗施药器械", .ban⟩
theorem rule_9a7ad601dfb4_22 (e : Evidence) :
    review check_9a7ad601dfb4_22 e = outcome check_9a7ad601dfb4_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a7ad601dfb4_22.context = .yes ∧ e.party check_9a7ad601dfb4_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a7ad601dfb4_22.action = .yes ∧ qualification check_9a7ad601dfb4_22 e = .yes :=
  review_iff check_9a7ad601dfb4_22 e
example : tests check_9a7ad601dfb4_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
