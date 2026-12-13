import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第四条（节选）　自贸试验区可以根据国际国内产业发展趋势及京津冀协同发展战略要求，对产业发展重点领域进行调整。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_655c23a0381a_4 : Rule :=
  ⟨"自贸试验区", "本分句依上下文确定的适用主体", "", "根据国际国内产业发展趋势及京津冀协同发展战略要求，对产业发展重点领域进行调整", .choice⟩
theorem rule_655c23a0381a_4 (e : Evidence) :
    review check_655c23a0381a_4 e = outcome check_655c23a0381a_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_655c23a0381a_4.context = .yes ∧ e.party check_655c23a0381a_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_655c23a0381a_4.action = .yes ∧ qualification check_655c23a0381a_4 e = .yes :=
  review_iff check_655c23a0381a_4 e
example : tests check_655c23a0381a_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第四十六条（节选）　禁止旅游区之外的区域，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_53829ec33b70_46 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "旅游区之外的区域", .ban⟩
theorem rule_53829ec33b70_46 (e : Evidence) :
    review check_53829ec33b70_46 e = outcome check_53829ec33b70_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_53829ec33b70_46.context = .yes ∧ e.party check_53829ec33b70_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53829ec33b70_46.action = .yes ∧ qualification check_53829ec33b70_46 e = .yes :=
  review_iff check_53829ec33b70_46 e
example : tests check_53829ec33b70_46 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第六十一条（节选）　省人民代表大会代表发言应当围绕会议确定的议题进行，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e331197abdc3_61 : Rule :=
  ⟨"省人民代表大会代表发言", "本分句依上下文确定的适用主体", "", "围绕会议确定的议题进行", .duty⟩
theorem rule_e331197abdc3_61 (e : Evidence) :
    review check_e331197abdc3_61 e = outcome check_e331197abdc3_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_e331197abdc3_61.context = .yes ∧ e.party check_e331197abdc3_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e331197abdc3_61.action = .yes ∧ qualification check_e331197abdc3_61 e = .yes :=
  review_iff check_e331197abdc3_61 e
example : tests check_e331197abdc3_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第三十七条（节选）　农民工有权对用人单位安全生产工作中存在的问题提出批评、检举、控告；
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_452f45bcf5e9_37 : Rule :=
  ⟨"农民工", "本分句依上下文确定的适用主体", "", "对用人单位安全生产工作中存在的问题提出批评、检举、控告", .right⟩
theorem rule_452f45bcf5e9_37 (e : Evidence) :
    review check_452f45bcf5e9_37 e = outcome check_452f45bcf5e9_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_452f45bcf5e9_37.context = .yes ∧ e.party check_452f45bcf5e9_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_452f45bcf5e9_37.action = .yes ∧ qualification check_452f45bcf5e9_37 e = .yes :=
  review_iff check_452f45bcf5e9_37 e
example : tests check_452f45bcf5e9_37 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第十七条（节选）　机关、厂矿、学校等单位可以一个或几个单位划一个选区，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8cc259167bfe_17 : Rule :=
  ⟨"本条适用范围与共同条件", "机关、厂矿、学校等单位", "", "一个或几个单位划一个选区", .choice⟩
theorem rule_8cc259167bfe_17 (e : Evidence) :
    review check_8cc259167bfe_17 e = outcome check_8cc259167bfe_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc259167bfe_17.context = .yes ∧ e.party check_8cc259167bfe_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc259167bfe_17.action = .yes ∧ qualification check_8cc259167bfe_17 e = .yes :=
  review_iff check_8cc259167bfe_17 e
example : tests check_8cc259167bfe_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第三十八条（节选）　选举人对于代表候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8cc259167bfe_38 : Rule :=
  ⟨"选举人对于代表候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_8cc259167bfe_38 (e : Evidence) :
    review check_8cc259167bfe_38 e = outcome check_8cc259167bfe_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cc259167bfe_38.context = .yes ∧ e.party check_8cc259167bfe_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cc259167bfe_38.action = .yes ∧ qualification check_8cc259167bfe_38 e = .yes :=
  review_iff check_8cc259167bfe_38 e
example : tests check_8cc259167bfe_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第三十五条（节选）　禁止擅自占用、围垦、填埋或者排干湿地，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_205d0eab00a0_35 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "擅自", "占用、围垦、填埋或者排干湿地", .ban⟩
theorem rule_205d0eab00a0_35 (e : Evidence) :
    review check_205d0eab00a0_35 e = outcome check_205d0eab00a0_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_205d0eab00a0_35.context = .yes ∧ e.party check_205d0eab00a0_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_205d0eab00a0_35.action = .yes ∧ qualification check_205d0eab00a0_35 e = .yes :=
  review_iff check_205d0eab00a0_35 e
example : tests check_205d0eab00a0_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第五十六条（节选）　公民、法人和其他组织有权对破坏大运河物质文化遗产的行为进行劝阻，并向公安、文物等主管部门举报，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c9a2d7f9d701_56 : Rule :=
  ⟨"本条适用范围与共同条件", "公民、法人和其他组织", "", "对破坏大运河物质文化遗产的行为进行劝阻，并向公安、文物等主管部门举报", .right⟩
theorem rule_c9a2d7f9d701_56 (e : Evidence) :
    review check_c9a2d7f9d701_56 e = outcome check_c9a2d7f9d701_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9a2d7f9d701_56.context = .yes ∧ e.party check_c9a2d7f9d701_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9a2d7f9d701_56.action = .yes ∧ qualification check_c9a2d7f9d701_56 e = .yes :=
  review_iff check_c9a2d7f9d701_56 e
example : tests check_c9a2d7f9d701_56 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第十条（节选）　工程建设项目的勘察、设计因特殊情况可以在报送可行性研究报告前先行开展招标活动，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8362e02d1fea_10 : Rule :=
  ⟨"工程建设项目的勘察、设计因特殊情况", "本分句依上下文确定的适用主体", "", "在报送可行性研究报告前先行开展招标活动", .choice⟩
theorem rule_8362e02d1fea_10 (e : Evidence) :
    review check_8362e02d1fea_10 e = outcome check_8362e02d1fea_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_8362e02d1fea_10.context = .yes ∧ e.party check_8362e02d1fea_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8362e02d1fea_10.action = .yes ∧ qualification check_8362e02d1fea_10 e = .yes :=
  review_iff check_8362e02d1fea_10 e
example : tests check_8362e02d1fea_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第三十九条（节选）　中标人应当按照合同约定履行义务，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8362e02d1fea_39 : Rule :=
  ⟨"中标人", "本分句依上下文确定的适用主体", "", "按照合同约定履行义务", .duty⟩
theorem rule_8362e02d1fea_39 (e : Evidence) :
    review check_8362e02d1fea_39 e = outcome check_8362e02d1fea_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_8362e02d1fea_39.context = .yes ∧ e.party check_8362e02d1fea_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8362e02d1fea_39.action = .yes ∧ qualification check_8362e02d1fea_39 e = .yes :=
  review_iff check_8362e02d1fea_39 e
example : tests check_8362e02d1fea_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第四条（节选）　禁止以任何方式贬低损害残疾人人格，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cfdf99c13294_4 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "以任何方式贬低损害残疾人人格", .ban⟩
theorem rule_cfdf99c13294_4 (e : Evidence) :
    review check_cfdf99c13294_4 e = outcome check_cfdf99c13294_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfdf99c13294_4.context = .yes ∧ e.party check_cfdf99c13294_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfdf99c13294_4.action = .yes ∧ qualification check_cfdf99c13294_4 e = .yes :=
  review_iff check_cfdf99c13294_4 e
example : tests check_cfdf99c13294_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第四十条（节选）　任何组织或者个人在征兵过程中不得弄虚作假，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e6db9c955604_40 : Rule :=
  ⟨"任何组织或者个人在征兵过程中", "本分句依上下文确定的适用主体", "", "弄虚作假", .ban⟩
theorem rule_e6db9c955604_40 (e : Evidence) :
    review check_e6db9c955604_40 e = outcome check_e6db9c955604_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6db9c955604_40.context = .yes ∧ e.party check_e6db9c955604_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6db9c955604_40.action = .yes ∧ qualification check_e6db9c955604_40 e = .yes :=
  review_iff check_e6db9c955604_40 e
example : tests check_e6db9c955604_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第二十五条（节选）　选民对候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_861609c9625e_25 : Rule :=
  ⟨"选民对候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_861609c9625e_25 (e : Evidence) :
    review check_861609c9625e_25 e = outcome check_861609c9625e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_861609c9625e_25.context = .yes ∧ e.party check_861609c9625e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_861609c9625e_25.action = .yes ∧ qualification check_861609c9625e_25 e = .yes :=
  review_iff check_861609c9625e_25 e
example : tests check_861609c9625e_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第三十五条（节选）　医疗保健机构不得聘用未取得合格证书的人员从事前款所列专项技术服务。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_78aeaaba71f9_35 : Rule :=
  ⟨"本条适用范围与共同条件", "医疗保健机构", "", "聘用未取得合格证书的人员从事前款所列专项技术服务", .ban⟩
theorem rule_78aeaaba71f9_35 (e : Evidence) :
    review check_78aeaaba71f9_35 e = outcome check_78aeaaba71f9_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_78aeaaba71f9_35.context = .yes ∧ e.party check_78aeaaba71f9_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78aeaaba71f9_35.action = .yes ∧ qualification check_78aeaaba71f9_35 e = .yes :=
  review_iff check_78aeaaba71f9_35 e
example : tests check_78aeaaba71f9_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第十九条（节选）　出海船舶及其生产作业人员因紧急避险或者不可抗力的原因发生前款规定情形的，应当在原因消除后立即离开，并在二十四小时内向公安边防机关报告。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5fe9abf6c46b_19 : Rule :=
  ⟨"出海船舶及其生产作业人员因紧急避险或者不可抗力的原因发生前款规定情形的，", "本分句依上下文确定的适用主体", "", "在原因消除后立即离开，并在二十四小时内向公安边防机关报告", .duty⟩
theorem rule_5fe9abf6c46b_19 (e : Evidence) :
    review check_5fe9abf6c46b_19 e = outcome check_5fe9abf6c46b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fe9abf6c46b_19.context = .yes ∧ e.party check_5fe9abf6c46b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fe9abf6c46b_19.action = .yes ∧ qualification check_5fe9abf6c46b_19 e = .yes :=
  review_iff check_5fe9abf6c46b_19 e
example : tests check_5fe9abf6c46b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第二十九条（节选）　禁止生产、销售或者使用不合格的消防产品以及国家明令淘汰的消防产品，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7f6d626aee9b_29 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "生产、销售或者使用不合格的消防产品以及国家明令淘汰的消防产品", .ban⟩
theorem rule_7f6d626aee9b_29 (e : Evidence) :
    review check_7f6d626aee9b_29 e = outcome check_7f6d626aee9b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f6d626aee9b_29.context = .yes ∧ e.party check_7f6d626aee9b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f6d626aee9b_29.action = .yes ∧ qualification check_7f6d626aee9b_29 e = .yes :=
  review_iff check_7f6d626aee9b_29 e
example : tests check_7f6d626aee9b_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第十一条（节选）　地处偏僻、交通不便的农村地区，可以根据实际需要设置仅限于向本地市场供应畜禽产品的畜禽定点屠宰点。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_66b50374a6d6_11 : Rule :=
  ⟨"地处偏僻、交通不便的农村地区，", "本分句依上下文确定的适用主体", "", "根据实际需要设置仅限于向本地市场供应畜禽产品的畜禽定点屠宰点", .choice⟩
theorem rule_66b50374a6d6_11 (e : Evidence) :
    review check_66b50374a6d6_11 e = outcome check_66b50374a6d6_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_66b50374a6d6_11.context = .yes ∧ e.party check_66b50374a6d6_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66b50374a6d6_11.action = .yes ∧ qualification check_66b50374a6d6_11 e = .yes :=
  review_iff check_66b50374a6d6_11 e
example : tests check_66b50374a6d6_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第七十五条（节选）　科学技术人员应当弘扬科学精神，崇尚学术民主，遵守学术规范，恪守职业道德，坚守诚信底线，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cbd3cffa2f55_75 : Rule :=
  ⟨"本条适用范围与共同条件", "科学技术人员", "", "弘扬科学精神，崇尚学术民主，遵守学术规范，恪守职业道德，坚守诚信底线", .duty⟩
theorem rule_cbd3cffa2f55_75 (e : Evidence) :
    review check_cbd3cffa2f55_75 e = outcome check_cbd3cffa2f55_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbd3cffa2f55_75.context = .yes ∧ e.party check_cbd3cffa2f55_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbd3cffa2f55_75.action = .yes ∧ qualification check_cbd3cffa2f55_75 e = .yes :=
  review_iff check_cbd3cffa2f55_75 e
example : tests check_cbd3cffa2f55_75 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第六条（节选）　国家机关、企业事业单位和其他组织以及个体工商户、个人等统计调查对象，应当依法真实、准确、完整、及时地提供统计调查所需的资料，拒绝、抵制弄虚作假等违法行为，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_874a5b5acecb_6 : Rule :=
  ⟨"国家机关、企业事业单位和其他组织以及个体工商户、个人等统计调查对象，", "本分句依上下文确定的适用主体", "依法", "真实、准确、完整、及时地提供统计调查所需的资料，拒绝、抵制弄虚作假等违法行为", .duty⟩
theorem rule_874a5b5acecb_6 (e : Evidence) :
    review check_874a5b5acecb_6 e = outcome check_874a5b5acecb_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_874a5b5acecb_6.context = .yes ∧ e.party check_874a5b5acecb_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_874a5b5acecb_6.action = .yes ∧ qualification check_874a5b5acecb_6 e = .yes :=
  review_iff check_874a5b5acecb_6 e
example : tests check_874a5b5acecb_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第五十七条（节选）　公安机关、人民检察院、人民法院和司法行政部门发现有关单位预防未成年人犯罪工作存在问题的，可以向其提出书面意见建议，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b7359f663cf3_57 : Rule :=
  ⟨"公安机关、人民检察院、人民法院和司法行政部门发现有关单位预防未成年人犯罪工作存在问题的，", "本分句依上下文确定的适用主体", "", "向其提出书面意见建议", .choice⟩
theorem rule_b7359f663cf3_57 (e : Evidence) :
    review check_b7359f663cf3_57 e = outcome check_b7359f663cf3_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7359f663cf3_57.context = .yes ∧ e.party check_b7359f663cf3_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7359f663cf3_57.action = .yes ∧ qualification check_b7359f663cf3_57 e = .yes :=
  review_iff check_b7359f663cf3_57 e
example : tests check_b7359f663cf3_57 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
