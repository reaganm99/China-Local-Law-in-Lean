import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第六条（节选）　一切单位和个人都有对保护区内自然遗迹、自然环境和自然资源的保护义务，并有权对破坏、侵占保护区的单位和个人进行检举、控告。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_812a4f9f750c_6 : Rule :=
  ⟨"一切单位和个人都有对保护区内自然遗迹、自然环境和自然资源的保护义务，并", "本分句依上下文确定的适用主体", "", "对破坏、侵占保护区的单位和个人进行检举、控告", .right⟩
theorem rule_812a4f9f750c_6 (e : Evidence) :
    review check_812a4f9f750c_6 e = outcome check_812a4f9f750c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_812a4f9f750c_6.context = .yes ∧ e.party check_812a4f9f750c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_812a4f9f750c_6.action = .yes ∧ qualification check_812a4f9f750c_6 e = .yes :=
  review_iff check_812a4f9f750c_6 e
example : tests check_812a4f9f750c_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第十四条（节选）　代表对于确定的候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_337714c0de42_14 : Rule :=
  ⟨"代表对于确定的候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_337714c0de42_14 (e : Evidence) :
    review check_337714c0de42_14 e = outcome check_337714c0de42_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_337714c0de42_14.context = .yes ∧ e.party check_337714c0de42_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_337714c0de42_14.action = .yes ∧ qualification check_337714c0de42_14 e = .yes :=
  review_iff check_337714c0de42_14 e
example : tests check_337714c0de42_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省公民旁听省人大常委会会议办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabc4f6f6163
原文节选
第六条（节选）　必要时，也可以旁听分组会议或者其他会议。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e500dd9fbc16_6 : Rule :=
  ⟨"必要时，也", "本分句依上下文确定的适用主体", "", "旁听分组会议或者其他会议", .choice⟩
theorem rule_e500dd9fbc16_6 (e : Evidence) :
    review check_e500dd9fbc16_6 e = outcome check_e500dd9fbc16_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e500dd9fbc16_6.context = .yes ∧ e.party check_e500dd9fbc16_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e500dd9fbc16_6.action = .yes ∧ qualification check_e500dd9fbc16_6 e = .yes :=
  review_iff check_e500dd9fbc16_6 e
example : tests check_e500dd9fbc16_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第四十四条（节选）　确因自然环境、地理位置等原因不能按照本条前款规定建设的，应当按照交通运输主管部门、住房和城乡建设主管部门的要求，修建必要的隔离和跨越、穿越公路的设施。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7a7bb120f123_44 : Rule :=
  ⟨"确因自然环境、地理位置等原因不能按照本条前款规定建设的，", "本分句依上下文确定的适用主体", "", "按照交通运输主管部门、住房和城乡建设主管部门的要求，修建必要的隔离和跨越、穿越公路的设施", .duty⟩
theorem rule_7a7bb120f123_44 (e : Evidence) :
    review check_7a7bb120f123_44 e = outcome check_7a7bb120f123_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a7bb120f123_44.context = .yes ∧ e.party check_7a7bb120f123_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a7bb120f123_44.action = .yes ∧ qualification check_7a7bb120f123_44 e = .yes :=
  review_iff check_7a7bb120f123_44 e
example : tests check_7a7bb120f123_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第十一条（节选）　国有资产与集体资产以及集体资产之间应明晰产权，禁止互相平调，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4837add5bd72_11 : Rule :=
  ⟨"国有资产与集体资产以及集体资产之间应明晰产权，", "本分句依上下文确定的适用主体", "", "互相平调", .ban⟩
theorem rule_4837add5bd72_11 (e : Evidence) :
    review check_4837add5bd72_11 e = outcome check_4837add5bd72_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_4837add5bd72_11.context = .yes ∧ e.party check_4837add5bd72_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4837add5bd72_11.action = .yes ∧ qualification check_4837add5bd72_11 e = .yes :=
  review_iff check_4837add5bd72_11 e
example : tests check_4837add5bd72_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第十五条（节选）　各选区每一代表所代表的人口数应当大体相等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b609e7393bec_15 : Rule :=
  ⟨"各选区每一代表所代表的人口数", "本分句依上下文确定的适用主体", "", "大体相等", .duty⟩
theorem rule_b609e7393bec_15 (e : Evidence) :
    review check_b609e7393bec_15 e = outcome check_b609e7393bec_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b609e7393bec_15.context = .yes ∧ e.party check_b609e7393bec_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b609e7393bec_15.action = .yes ∧ qualification check_b609e7393bec_15 e = .yes :=
  review_iff check_b609e7393bec_15 e
example : tests check_b609e7393bec_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第十六条（节选）　驻在乡、民族乡、镇的不属于县级以下人民政府领导的企业事业组织的职工可以只参加县级人民代表大会代表的选举，不参加乡、民族乡、镇的人民代表大会代表的选举。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b609e7393bec_16 : Rule :=
  ⟨"驻在乡、民族乡、镇的不属于县级以下人民政府领导的企业事业组织的职工", "本分句依上下文确定的适用主体", "", "只参加县级人民代表大会代表的选举，不参加乡、民族乡、镇的人民代表大会代表的选举", .choice⟩
theorem rule_b609e7393bec_16 (e : Evidence) :
    review check_b609e7393bec_16 e = outcome check_b609e7393bec_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b609e7393bec_16.context = .yes ∧ e.party check_b609e7393bec_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b609e7393bec_16.action = .yes ∧ qualification check_b609e7393bec_16 e = .yes :=
  review_iff check_b609e7393bec_16 e
example : tests check_b609e7393bec_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第二十三条（节选）　凭户籍所在地的选民资格证明或者持身份证，也可以在现居住地或者工作单位进行登记；
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b609e7393bec_23 : Rule :=
  ⟨"凭户籍所在地的选民资格证明或者持身份证，也", "本分句依上下文确定的适用主体", "", "在现居住地或者工作单位进行登记", .choice⟩
theorem rule_b609e7393bec_23 (e : Evidence) :
    review check_b609e7393bec_23 e = outcome check_b609e7393bec_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b609e7393bec_23.context = .yes ∧ e.party check_b609e7393bec_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b609e7393bec_23.action = .yes ∧ qualification check_b609e7393bec_23 e = .yes :=
  review_iff check_b609e7393bec_23 e
example : tests check_b609e7393bec_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第二十六条（节选）　对已受污染的上层滞水、潜水和承压水，不得混层开采。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_38d11e89674b_26 : Rule :=
  ⟨"对已受污染的上层滞水、潜水和承压水，", "本分句依上下文确定的适用主体", "", "混层开采", .ban⟩
theorem rule_38d11e89674b_26 (e : Evidence) :
    review check_38d11e89674b_26 e = outcome check_38d11e89674b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_38d11e89674b_26.context = .yes ∧ e.party check_38d11e89674b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38d11e89674b_26.action = .yes ∧ qualification check_38d11e89674b_26 e = .yes :=
  review_iff check_38d11e89674b_26 e
example : tests check_38d11e89674b_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第九条（节选）　代表参加本级人民代表大会的各项选举，有权对大会主席团和代表依法联名提出的各项职务的人选提出意见。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1ff4c66268bc_9 : Rule :=
  ⟨"代表参加本级人民代表大会的各项选举，", "本分句依上下文确定的适用主体", "", "对大会主席团和代表依法联名提出的各项职务的人选提出意见", .right⟩
theorem rule_1ff4c66268bc_9 (e : Evidence) :
    review check_1ff4c66268bc_9 e = outcome check_1ff4c66268bc_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ff4c66268bc_9.context = .yes ∧ e.party check_1ff4c66268bc_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ff4c66268bc_9.action = .yes ∧ qualification check_1ff4c66268bc_9 e = .yes :=
  review_iff check_1ff4c66268bc_9 e
example : tests check_1ff4c66268bc_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第三十四条（节选）　驻在农村的机关、团体、部队、国有及国有控股企业、事业单位及其人员不参加村民委员会组织，但应当通过多种形式参与农村社区建设，并遵守有关村规民约。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0b03233960e6_34 : Rule :=
  ⟨"驻在农村的机关、团体、部队、国有及国有控股企业、事业单位及其人员不参加村民委员会组织，但", "本分句依上下文确定的适用主体", "", "通过多种形式参与农村社区建设，并遵守有关村规民约", .duty⟩
theorem rule_0b03233960e6_34 (e : Evidence) :
    review check_0b03233960e6_34 e = outcome check_0b03233960e6_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b03233960e6_34.context = .yes ∧ e.party check_0b03233960e6_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b03233960e6_34.action = .yes ∧ qualification check_0b03233960e6_34 e = .yes :=
  review_iff check_0b03233960e6_34 e
example : tests check_0b03233960e6_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第十七条（节选）　公安机关交通管理部门应当依法办理机动车和机动车驾驶人相关业务，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cf489207f45e_17 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关交通管理部门", "依法", "办理机动车和机动车驾驶人相关业务", .duty⟩
theorem rule_cf489207f45e_17 (e : Evidence) :
    review check_cf489207f45e_17 e = outcome check_cf489207f45e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf489207f45e_17.context = .yes ∧ e.party check_cf489207f45e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf489207f45e_17.action = .yes ∧ qualification check_cf489207f45e_17 e = .yes :=
  review_iff check_cf489207f45e_17 e
example : tests check_cf489207f45e_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第十九条（节选）　禁止非管理人员操作河道上的涵闸闸门、排涝泵站等防洪除涝设施，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_01dab53e3469_19 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "非管理人员操作河道上的涵闸闸门、排涝泵站等防洪除涝设施", .ban⟩
theorem rule_01dab53e3469_19 (e : Evidence) :
    review check_01dab53e3469_19 e = outcome check_01dab53e3469_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_01dab53e3469_19.context = .yes ∧ e.party check_01dab53e3469_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01dab53e3469_19.action = .yes ∧ qualification check_01dab53e3469_19 e = .yes :=
  review_iff check_01dab53e3469_19 e
example : tests check_01dab53e3469_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第二十四条（节选）　禁止使用鱼叉、鱼罩、土簗子、冰板张网、密缝箔、地笼、快钩、搬罾网等渔具捕鱼。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cd30c5ab4628_24 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "使用鱼叉、鱼罩、土簗子、冰板张网、密缝箔、地笼、快钩、搬罾网等渔具捕鱼", .ban⟩
theorem rule_cd30c5ab4628_24 (e : Evidence) :
    review check_cd30c5ab4628_24 e = outcome check_cd30c5ab4628_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd30c5ab4628_24.context = .yes ∧ e.party check_cd30c5ab4628_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd30c5ab4628_24.action = .yes ∧ qualification check_cd30c5ab4628_24 e = .yes :=
  review_iff check_cd30c5ab4628_24 e
example : tests check_cd30c5ab4628_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第二十九条（节选）　使用管道燃气的用户应当到燃气经营企业办理用气手续，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9211ee88d043_29 : Rule :=
  ⟨"使用管道燃气的用户", "本分句依上下文确定的适用主体", "", "到燃气经营企业办理用气手续", .duty⟩
theorem rule_9211ee88d043_29 (e : Evidence) :
    review check_9211ee88d043_29 e = outcome check_9211ee88d043_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_9211ee88d043_29.context = .yes ∧ e.party check_9211ee88d043_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9211ee88d043_29.action = .yes ∧ qualification check_9211ee88d043_29 e = .yes :=
  review_iff check_9211ee88d043_29 e
example : tests check_9211ee88d043_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第十七条（节选）　在边远、交通不便的农村地区，可以设立小型畜禽屠宰场点。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4345d502c9a6_17 : Rule :=
  ⟨"在边远、交通不便的农村地区，", "本分句依上下文确定的适用主体", "", "设立小型畜禽屠宰场点", .choice⟩
theorem rule_4345d502c9a6_17 (e : Evidence) :
    review check_4345d502c9a6_17 e = outcome check_4345d502c9a6_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4345d502c9a6_17.context = .yes ∧ e.party check_4345d502c9a6_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4345d502c9a6_17.action = .yes ∧ qualification check_4345d502c9a6_17 e = .yes :=
  review_iff check_4345d502c9a6_17 e
example : tests check_4345d502c9a6_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第四十二条（节选）　对有不良信用记录的，增加监督检查频次，并可以按照国家规定实施联合惩戒。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2ec210b2fe84_42 : Rule :=
  ⟨"对有不良信用记录的，增加监督检查频次，并", "本分句依上下文确定的适用主体", "", "按照国家规定实施联合惩戒", .choice⟩
theorem rule_2ec210b2fe84_42 (e : Evidence) :
    review check_2ec210b2fe84_42 e = outcome check_2ec210b2fe84_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ec210b2fe84_42.context = .yes ∧ e.party check_2ec210b2fe84_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ec210b2fe84_42.action = .yes ∧ qualification check_2ec210b2fe84_42 e = .yes :=
  review_iff check_2ec210b2fe84_42 e
example : tests check_2ec210b2fe84_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第二十一条（节选）　货运经营者应当依法经营，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_116a26f32e0c_21 : Rule :=
  ⟨"本条适用范围与共同条件", "货运经营者", "", "依法经营", .duty⟩
theorem rule_116a26f32e0c_21 (e : Evidence) :
    review check_116a26f32e0c_21 e = outcome check_116a26f32e0c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_116a26f32e0c_21.context = .yes ∧ e.party check_116a26f32e0c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_116a26f32e0c_21.action = .yes ∧ qualification check_116a26f32e0c_21 e = .yes :=
  review_iff check_116a26f32e0c_21 e
example : tests check_116a26f32e0c_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
