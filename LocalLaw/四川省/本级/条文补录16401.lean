import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第三十九条（节选）　在职教师不得从事、组织或者推荐学生参加有偿家教、有偿培训和其它商业性活动;
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_605d6b3b40ef_39 : Rule :=
  ⟨"在职教师", "本分句依上下文确定的适用主体", "", "从事、组织或者推荐学生参加有偿家教、有偿培训和其它商业性活动", .ban⟩
theorem rule_605d6b3b40ef_39 (e : Evidence) :
    review check_605d6b3b40ef_39 e = outcome check_605d6b3b40ef_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_605d6b3b40ef_39.context = .yes ∧ e.party check_605d6b3b40ef_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_605d6b3b40ef_39.action = .yes ∧ qualification check_605d6b3b40ef_39 e = .yes :=
  review_iff check_605d6b3b40ef_39 e
example : tests check_605d6b3b40ef_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第四十条（节选）　在同时选举县级和乡级人民代表大会代表时，应当印制不同选票，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9dd5f7b353fc_40 : Rule :=
  ⟨"在同时选举县级和乡级人民代表大会代表时，", "本分句依上下文确定的适用主体", "", "印制不同选票", .duty⟩
theorem rule_9dd5f7b353fc_40 (e : Evidence) :
    review check_9dd5f7b353fc_40 e = outcome check_9dd5f7b353fc_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dd5f7b353fc_40.context = .yes ∧ e.party check_9dd5f7b353fc_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dd5f7b353fc_40.action = .yes ∧ qualification check_9dd5f7b353fc_40 e = .yes :=
  review_iff check_9dd5f7b353fc_40 e
example : tests check_9dd5f7b353fc_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第七十四条（节选）　省人民政府确定的部门应当加强对乡镇人民政府行使该项行政处罚权的综合保障、业务指导和监督考核。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_151546df6503_74 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府确定的部门", "", "加强对乡镇人民政府行使该项行政处罚权的综合保障、业务指导和监督考核", .duty⟩
theorem rule_151546df6503_74 (e : Evidence) :
    review check_151546df6503_74 e = outcome check_151546df6503_74.mode true ↔ e.sameEvent = true ∧
    e.applies check_151546df6503_74.context = .yes ∧ e.party check_151546df6503_74.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_151546df6503_74.action = .yes ∧ qualification check_151546df6503_74 e = .yes :=
  review_iff check_151546df6503_74 e
example : tests check_151546df6503_74 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第二十四条（节选）　任何单位和个人均应当遵守和执行国家有关女职工劳动保护、劳动保险、妇女保健等方面的规定，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b7a8eaecd83d_24 : Rule :=
  ⟨"任何单位和个人均", "本分句依上下文确定的适用主体", "", "遵守和执行国家有关女职工劳动保护、劳动保险、妇女保健等方面的规定", .duty⟩
theorem rule_b7a8eaecd83d_24 (e : Evidence) :
    review check_b7a8eaecd83d_24 e = outcome check_b7a8eaecd83d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7a8eaecd83d_24.context = .yes ∧ e.party check_b7a8eaecd83d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7a8eaecd83d_24.action = .yes ∧ qualification check_b7a8eaecd83d_24 e = .yes :=
  review_iff check_b7a8eaecd83d_24 e
example : tests check_b7a8eaecd83d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第三十二条（节选）　禁止任何单位和个人对怀孕妇女进行非医学需要的胎儿性别鉴定。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b7a8eaecd83d_32 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人对怀孕妇女进行非医学需要的胎儿性别鉴定", .ban⟩
theorem rule_b7a8eaecd83d_32 (e : Evidence) :
    review check_b7a8eaecd83d_32 e = outcome check_b7a8eaecd83d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7a8eaecd83d_32.context = .yes ∧ e.party check_b7a8eaecd83d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7a8eaecd83d_32.action = .yes ∧ qualification check_b7a8eaecd83d_32 e = .yes :=
  review_iff check_b7a8eaecd83d_32 e
example : tests check_b7a8eaecd83d_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第二十二条（节选）　检测不合格的，使用单位应当根据要求整改。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d23a15aa40df_22 : Rule :=
  ⟨"检测不合格的", "使用单位", "", "根据要求整改", .duty⟩
theorem rule_d23a15aa40df_22 (e : Evidence) :
    review check_d23a15aa40df_22 e = outcome check_d23a15aa40df_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_d23a15aa40df_22.context = .yes ∧ e.party check_d23a15aa40df_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d23a15aa40df_22.action = .yes ∧ qualification check_d23a15aa40df_22 e = .yes :=
  review_iff check_d23a15aa40df_22 e
example : tests check_d23a15aa40df_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第五十九条（节选）　公安机关交通管理部门及其交通警察作出处罚决定，应当依法告知当事人有申请行政复议或者依法提起诉讼的权利。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_89eb25c392be_59 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察作出处罚决定，", "本分句依上下文确定的适用主体", "", "依法告知当事人有申请行政复议或者依法提起诉讼的权利", .duty⟩
theorem rule_89eb25c392be_59 (e : Evidence) :
    review check_89eb25c392be_59 e = outcome check_89eb25c392be_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_89eb25c392be_59.context = .yes ∧ e.party check_89eb25c392be_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89eb25c392be_59.action = .yes ∧ qualification check_89eb25c392be_59 e = .yes :=
  review_iff check_89eb25c392be_59 e
example : tests check_89eb25c392be_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第二十九条（节选）　禁止食用国家重点保护野生动物和国家保护的有重要生态、科学、社会价值的陆生野生动物以及其他陆生野生动物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_03e2e02345c9_29 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "食用国家重点保护野生动物和国家保护的有重要生态、科学、社会价值的陆生野生动物以及其他陆生野生动物", .ban⟩
theorem rule_03e2e02345c9_29 (e : Evidence) :
    review check_03e2e02345c9_29 e = outcome check_03e2e02345c9_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_03e2e02345c9_29.context = .yes ∧ e.party check_03e2e02345c9_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03e2e02345c9_29.action = .yes ∧ qualification check_03e2e02345c9_29 e = .yes :=
  review_iff check_03e2e02345c9_29 e
example : tests check_03e2e02345c9_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第二十八条（节选）　符合已批准的世界遗产保护管理规划，由世界遗产保护管理机构实施的巡护监测、科学研究、教育展示、林草防火、能力建设等保护管理设施建设项目，不再编制对世界遗产的影响评估报告，但是应当依照有关法律法规规定办理相关手续。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bd567fc22f64_28 : Rule :=
  ⟨"符合已批准的世界遗产保护管理规划，由世界遗产保护管理机构实施的巡护监测、科学研究、教育展示、林草防火、能力建设等保护管理设施建设项目，不再编制对世界遗产的影响评估报告，但是", "本分句依上下文确定的适用主体", "", "依照有关法律法规规定办理相关手续", .duty⟩
theorem rule_bd567fc22f64_28 (e : Evidence) :
    review check_bd567fc22f64_28 e = outcome check_bd567fc22f64_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd567fc22f64_28.context = .yes ∧ e.party check_bd567fc22f64_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd567fc22f64_28.action = .yes ∧ qualification check_bd567fc22f64_28 e = .yes :=
  review_iff check_bd567fc22f64_28 e
example : tests check_bd567fc22f64_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第十七条（节选）　行政执法人员依法进行产品质量监督检查时，应当有两人以上参加，并出示国家统一制发的行政执法证件、佩带执法徽章，使用统一的执法文书、罚没收据，按规定的程序执法。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cbb4cd943c9c_17 : Rule :=
  ⟨"行政执法人员依法进行产品质量监督检查时，", "本分句依上下文确定的适用主体", "", "有两人以上参加，并出示国家统一制发的行政执法证件、佩带执法徽章，使用统一的执法文书、罚没收据，按规定的程序执法", .duty⟩
theorem rule_cbb4cd943c9c_17 (e : Evidence) :
    review check_cbb4cd943c9c_17 e = outcome check_cbb4cd943c9c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbb4cd943c9c_17.context = .yes ∧ e.party check_cbb4cd943c9c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbb4cd943c9c_17.action = .yes ∧ qualification check_cbb4cd943c9c_17 e = .yes :=
  review_iff check_cbb4cd943c9c_17 e
example : tests check_cbb4cd943c9c_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第十七条（节选）　省人民代表大会常务委员会会议在审议任免案中，认为情况不清，任免理由不充分，需作进一步了解的，经主任会议提出，征得多数委员的同意，可以暂不提付表决，待了解清楚提出书面报告后再行审议。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_18882679a19f_17 : Rule :=
  ⟨"省人民代表大会常务委员会会议在审议任免案中，认为情况不清，任免理由不充分，需作进一步了解的，经主任会议提出，征得多数委员的同意，", "本分句依上下文确定的适用主体", "", "暂不提付表决，待了解清楚提出书面报告后再行审议", .choice⟩
theorem rule_18882679a19f_17 (e : Evidence) :
    review check_18882679a19f_17 e = outcome check_18882679a19f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_18882679a19f_17.context = .yes ∧ e.party check_18882679a19f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18882679a19f_17.action = .yes ∧ qualification check_18882679a19f_17 e = .yes :=
  review_iff check_18882679a19f_17 e
example : tests check_18882679a19f_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文节选
第五条（节选）　禁止任何单位超出法律、法规和省人民政府规章规定范围，要求企业提供人力、物力和财力。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7cfa0f38d60f_5 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位超出法律、法规和省人民政府规章规定范围，要求企业提供人力、物力和财力", .ban⟩
theorem rule_7cfa0f38d60f_5 (e : Evidence) :
    review check_7cfa0f38d60f_5 e = outcome check_7cfa0f38d60f_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cfa0f38d60f_5.context = .yes ∧ e.party check_7cfa0f38d60f_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cfa0f38d60f_5.action = .yes ∧ qualification check_7cfa0f38d60f_5 e = .yes :=
  review_iff check_7cfa0f38d60f_5 e
example : tests check_7cfa0f38d60f_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第十六条（节选）　公民参加体育健身活动，应当按照体育健身规律，维护自身健康安全;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b9927828a38e_16 : Rule :=
  ⟨"公民参加体育健身活动，", "本分句依上下文确定的适用主体", "", "按照体育健身规律，维护自身健康安全", .duty⟩
theorem rule_b9927828a38e_16 (e : Evidence) :
    review check_b9927828a38e_16 e = outcome check_b9927828a38e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9927828a38e_16.context = .yes ∧ e.party check_b9927828a38e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9927828a38e_16.action = .yes ∧ qualification check_b9927828a38e_16 e = .yes :=
  review_iff check_b9927828a38e_16 e
example : tests check_b9927828a38e_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第四十一条（节选）　造成设施损坏的，应当赔偿损失;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b9927828a38e_41 : Rule :=
  ⟨"造成设施损坏的，", "本分句依上下文确定的适用主体", "", "赔偿损失", .duty⟩
theorem rule_b9927828a38e_41 (e : Evidence) :
    review check_b9927828a38e_41 e = outcome check_b9927828a38e_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9927828a38e_41.context = .yes ∧ e.party check_b9927828a38e_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9927828a38e_41.action = .yes ∧ qualification check_b9927828a38e_41 e = .yes :=
  review_iff check_b9927828a38e_41 e
example : tests check_b9927828a38e_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第十二条（节选）　允许土葬的地区安葬遗体的墓地占地面积不得超过3平方米。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c5f20a953df_12 : Rule :=
  ⟨"允许土葬的地区安葬遗体的墓地占地面积", "本分句依上下文确定的适用主体", "", "超过3平方米", .ban⟩
theorem rule_1c5f20a953df_12 (e : Evidence) :
    review check_1c5f20a953df_12 e = outcome check_1c5f20a953df_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c5f20a953df_12.context = .yes ∧ e.party check_1c5f20a953df_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c5f20a953df_12.action = .yes ∧ qualification check_1c5f20a953df_12 e = .yes :=
  review_iff check_1c5f20a953df_12 e
example : tests check_1c5f20a953df_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第三十二条（节选）　在农村公路建筑控制区内，除农村公路保护需要外，禁止修建建筑物和地面构筑物；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a98e25c936a4_32 : Rule :=
  ⟨"在农村公路建筑控制区内，除农村公路保护需要外，", "本分句依上下文确定的适用主体", "", "修建建筑物和地面构筑物", .ban⟩
theorem rule_a98e25c936a4_32 (e : Evidence) :
    review check_a98e25c936a4_32 e = outcome check_a98e25c936a4_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a98e25c936a4_32.context = .yes ∧ e.party check_a98e25c936a4_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a98e25c936a4_32.action = .yes ∧ qualification check_a98e25c936a4_32 e = .yes :=
  review_iff check_a98e25c936a4_32 e
example : tests check_a98e25c936a4_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第十一条（节选）　禁止未经批准新建或迁移农村机电提灌站。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b6471b7a2ca4_11 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "未经批准新建或迁移农村机电提灌站", .ban⟩
theorem rule_b6471b7a2ca4_11 (e : Evidence) :
    review check_b6471b7a2ca4_11 e = outcome check_b6471b7a2ca4_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6471b7a2ca4_11.context = .yes ∧ e.party check_b6471b7a2ca4_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6471b7a2ca4_11.action = .yes ∧ qualification check_b6471b7a2ca4_11 e = .yes :=
  review_iff check_b6471b7a2ca4_11 e
example : tests check_b6471b7a2ca4_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第三十三条（节选）　禁止任何单位和个人扰乱农村机电提灌站正常生产秩序、堵塞提灌设施的进出水管，或者擅自在提灌站专用输变电线路上搭线接电，影响输电线路和变压器安全运行。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b6471b7a2ca4_33 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人扰乱农村机电提灌站正常生产秩序、堵塞提灌设施的进出水管，或者擅自在提灌站专用输变电线路上搭线接电，影响输电线路和变压器安全运行", .ban⟩
theorem rule_b6471b7a2ca4_33 (e : Evidence) :
    review check_b6471b7a2ca4_33 e = outcome check_b6471b7a2ca4_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6471b7a2ca4_33.context = .yes ∧ e.party check_b6471b7a2ca4_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6471b7a2ca4_33.action = .yes ∧ qualification check_b6471b7a2ca4_33 e = .yes :=
  review_iff check_b6471b7a2ca4_33 e
example : tests check_b6471b7a2ca4_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第十四条（节选）　房屋权属证书记载的事项，应当与房屋登记簿一致；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_22082081f069_14 : Rule :=
  ⟨"房屋权属证书记载的事项，", "本分句依上下文确定的适用主体", "", "与房屋登记簿一致", .duty⟩
theorem rule_22082081f069_14 (e : Evidence) :
    review check_22082081f069_14 e = outcome check_22082081f069_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_22082081f069_14.context = .yes ∧ e.party check_22082081f069_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22082081f069_14.action = .yes ∧ qualification check_22082081f069_14 e = .yes :=
  review_iff check_22082081f069_14 e
example : tests check_22082081f069_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第二十五条（节选）　未享受基本医疗保险待遇的失业人员，患病需要住院治疗的，应到劳动保障行政部门确定的定点医疗机构治疗，出院后经失业保险经办机构审核，按符合基本医疗保险规定的住院医疗费用的70%给予住院医疗补助金，但累计补助金额不得超过本人应领取失业保险金的总和。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_de1a15ab58c6_25 : Rule :=
  ⟨"未享受基本医疗保险待遇的失业人员，患病需要住院治疗的，应到劳动保障行政部门确定的定点医疗机构治疗，出院后经失业保险经办机构审核，按符合基本医疗保险规定的住院医疗费用的70%给予住院医疗补助金，但累计补助金额", "本分句依上下文确定的适用主体", "", "超过本人应领取失业保险金的总和", .ban⟩
theorem rule_de1a15ab58c6_25 (e : Evidence) :
    review check_de1a15ab58c6_25 e = outcome check_de1a15ab58c6_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_de1a15ab58c6_25.context = .yes ∧ e.party check_de1a15ab58c6_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de1a15ab58c6_25.action = .yes ∧ qualification check_de1a15ab58c6_25 e = .yes :=
  review_iff check_de1a15ab58c6_25 e
example : tests check_de1a15ab58c6_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第二十条（节选）　从业人员在300人以下的，应当配备专职或者兼职安全生产管理人员，或者委托具有国家规定的相关专业技术资格的人员或者职业安全经理人提供安全生产管理服务。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_57de30009e03_20 : Rule :=
  ⟨"从业人员在300人以下的，", "本分句依上下文确定的适用主体", "", "配备专职或者兼职安全生产管理人员，或者委托具有国家规定的相关专业技术资格的人员或者职业安全经理人提供安全生产管理服务", .duty⟩
theorem rule_57de30009e03_20 (e : Evidence) :
    review check_57de30009e03_20 e = outcome check_57de30009e03_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_57de30009e03_20.context = .yes ∧ e.party check_57de30009e03_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57de30009e03_20.action = .yes ∧ qualification check_57de30009e03_20 e = .yes :=
  review_iff check_57de30009e03_20 e
example : tests check_57de30009e03_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文节选
第十四条（节选）　射钉器材的使用单位应当建立健全学习培训、安全使用、台账管理等制度，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2ec83db58aa3_14 : Rule :=
  ⟨"本条适用范围与共同条件", "射钉器材的使用单位", "", "建立健全学习培训、安全使用、台账管理等制度", .duty⟩
theorem rule_2ec83db58aa3_14 (e : Evidence) :
    review check_2ec83db58aa3_14 e = outcome check_2ec83db58aa3_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ec83db58aa3_14.context = .yes ∧ e.party check_2ec83db58aa3_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ec83db58aa3_14.action = .yes ∧ qualification check_2ec83db58aa3_14 e = .yes :=
  review_iff check_2ec83db58aa3_14 e
example : tests check_2ec83db58aa3_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第十二条（节选）　严禁任何单位和个人冲击广播电台、电视台和有线广播电视台（站），损坏广播电台、电视台和有线广播电视台（站）的设施设备，危害其安全播出。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e334d9eded5e_12 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人冲击广播电台、电视台和有线广播电视台（站），损坏广播电台、电视台和有线广播电视台（站）的设施设备，危害其安全播出", .ban⟩
theorem rule_e334d9eded5e_12 (e : Evidence) :
    review check_e334d9eded5e_12 e = outcome check_e334d9eded5e_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e334d9eded5e_12.context = .yes ∧ e.party check_e334d9eded5e_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e334d9eded5e_12.action = .yes ∧ qualification check_e334d9eded5e_12 e = .yes :=
  review_iff check_e334d9eded5e_12 e
example : tests check_e334d9eded5e_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第十七条（节选）　经批准设立的广播电视发射台、转播台、卫星上行站、微波站，应按核准的频率、功率、天线高度等技术参数工作，不得出租、转让核准的频率、频段，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e334d9eded5e_17 : Rule :=
  ⟨"经批准设立的广播电视发射台、转播台、卫星上行站、微波站，应按核准的频率、功率、天线高度等技术参数工作，", "本分句依上下文确定的适用主体", "", "出租、转让核准的频率、频段", .ban⟩
theorem rule_e334d9eded5e_17 (e : Evidence) :
    review check_e334d9eded5e_17 e = outcome check_e334d9eded5e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e334d9eded5e_17.context = .yes ∧ e.party check_e334d9eded5e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e334d9eded5e_17.action = .yes ∧ qualification check_e334d9eded5e_17 e = .yes :=
  review_iff check_e334d9eded5e_17 e
example : tests check_e334d9eded5e_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第二十六条（节选）　广播电视记者依法进行新闻采访、报道，受国家法律保护，任何单位和个人不得妨碍、干涉。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e334d9eded5e_26 : Rule :=
  ⟨"广播电视记者依法进行新闻采访、报道，受国家法律保护", "任何单位和个人", "", "妨碍、干涉", .ban⟩
theorem rule_e334d9eded5e_26 (e : Evidence) :
    review check_e334d9eded5e_26 e = outcome check_e334d9eded5e_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e334d9eded5e_26.context = .yes ∧ e.party check_e334d9eded5e_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e334d9eded5e_26.action = .yes ∧ qualification check_e334d9eded5e_26 e = .yes :=
  review_iff check_e334d9eded5e_26 e
example : tests check_e334d9eded5e_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第三十七条（节选）　不得无证、越级承包工程，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c7d575a98049_37 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "无证、越级承包工程", .ban⟩
theorem rule_c7d575a98049_37 (e : Evidence) :
    review check_c7d575a98049_37 e = outcome check_c7d575a98049_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7d575a98049_37.context = .yes ∧ e.party check_c7d575a98049_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7d575a98049_37.action = .yes ∧ qualification check_c7d575a98049_37 e = .yes :=
  review_iff check_c7d575a98049_37 e
example : tests check_c7d575a98049_37 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第五十五条（节选）　数据处理者委托他人代为处理数据的，应当与其订立数据安全保护合同，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_183c35c39f87_55 : Rule :=
  ⟨"数据处理者委托他人代为处理数据的，", "本分句依上下文确定的适用主体", "", "与其订立数据安全保护合同", .duty⟩
theorem rule_183c35c39f87_55 (e : Evidence) :
    review check_183c35c39f87_55 e = outcome check_183c35c39f87_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_183c35c39f87_55.context = .yes ∧ e.party check_183c35c39f87_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_183c35c39f87_55.action = .yes ∧ qualification check_183c35c39f87_55 e = .yes :=
  review_iff check_183c35c39f87_55 e
example : tests check_183c35c39f87_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第六十四条（节选）　旅游者应当提高旅游安全意识，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c49cfdfca5ba_64 : Rule :=
  ⟨"旅游者", "本分句依上下文确定的适用主体", "", "提高旅游安全意识", .duty⟩
theorem rule_c49cfdfca5ba_64 (e : Evidence) :
    review check_c49cfdfca5ba_64 e = outcome check_c49cfdfca5ba_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_c49cfdfca5ba_64.context = .yes ∧ e.party check_c49cfdfca5ba_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c49cfdfca5ba_64.action = .yes ∧ qualification check_c49cfdfca5ba_64 e = .yes :=
  review_iff check_c49cfdfca5ba_64 e
example : tests check_c49cfdfca5ba_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第二十一条（节选）　未成年人的父母或者其他监护人应当教育和指导未成年人养成良好的生活和学习习惯，学会自主管理时间，增强自理和自律能力。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fc14fff78fca_21 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "教育和指导未成年人养成良好的生活和学习习惯，学会自主管理时间，增强自理和自律能力", .duty⟩
theorem rule_fc14fff78fca_21 (e : Evidence) :
    review check_fc14fff78fca_21 e = outcome check_fc14fff78fca_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc14fff78fca_21.context = .yes ∧ e.party check_fc14fff78fca_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc14fff78fca_21.action = .yes ∧ qualification check_fc14fff78fca_21 e = .yes :=
  review_iff check_fc14fff78fca_21 e
example : tests check_fc14fff78fca_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第五十二条（节选）　生产、销售用于未成年人的食品、药品、玩具、用具和游戏游艺设备、游乐设施等，应当符合国家或者行业标准，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fc14fff78fca_52 : Rule :=
  ⟨"生产、销售用于未成年人的食品、药品、玩具、用具和游戏游艺设备、游乐设施等，", "本分句依上下文确定的适用主体", "", "符合国家或者行业标准", .duty⟩
theorem rule_fc14fff78fca_52 (e : Evidence) :
    review check_fc14fff78fca_52 e = outcome check_fc14fff78fca_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc14fff78fca_52.context = .yes ∧ e.party check_fc14fff78fca_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc14fff78fca_52.action = .yes ∧ qualification check_fc14fff78fca_52 e = .yes :=
  review_iff check_fc14fff78fca_52 e
example : tests check_fc14fff78fca_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第四十八条（节选）　交通行政主管部门、航务管理机构的工作人员依法履行职责时必须出示证件；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5395ba9b949f_48 : Rule :=
  ⟨"交通行政主管部门、航务管理机构的工作人员依法履行职责时", "本分句依上下文确定的适用主体", "", "出示证件", .duty⟩
theorem rule_5395ba9b949f_48 (e : Evidence) :
    review check_5395ba9b949f_48 e = outcome check_5395ba9b949f_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_5395ba9b949f_48.context = .yes ∧ e.party check_5395ba9b949f_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5395ba9b949f_48.action = .yes ∧ qualification check_5395ba9b949f_48 e = .yes :=
  review_iff check_5395ba9b949f_48 e
example : tests check_5395ba9b949f_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第二十条（节选）　经营者以消费者购买商品或者接受服务为条件，向消费者赠与商品或者服务的，不免除经营者对赠与商品或者服务应当承担的责任。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4ba3cd5029e6_20 : Rule :=
  ⟨"经营者以消费者购买商品或者接受服务为条件，向消费者赠与商品或者服务的", "不免除经营者对赠与商品或者服务", "", "承担的责任", .duty⟩
theorem rule_4ba3cd5029e6_20 (e : Evidence) :
    review check_4ba3cd5029e6_20 e = outcome check_4ba3cd5029e6_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ba3cd5029e6_20.context = .yes ∧ e.party check_4ba3cd5029e6_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ba3cd5029e6_20.action = .yes ∧ qualification check_4ba3cd5029e6_20 e = .yes :=
  review_iff check_4ba3cd5029e6_20 e
example : tests check_4ba3cd5029e6_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第七条（节选）　相关单位应当严格履行保密义务，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_728a3ac85c09_7 : Rule :=
  ⟨"本条适用范围与共同条件", "相关单位", "", "严格履行保密义务", .duty⟩
theorem rule_728a3ac85c09_7 (e : Evidence) :
    review check_728a3ac85c09_7 e = outcome check_728a3ac85c09_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_728a3ac85c09_7.context = .yes ∧ e.party check_728a3ac85c09_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_728a3ac85c09_7.action = .yes ∧ qualification check_728a3ac85c09_7 e = .yes :=
  review_iff check_728a3ac85c09_7 e
example : tests check_728a3ac85c09_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第四十三条（节选）　严禁通过暗管、渗井、渗坑、灌注或者篡改、伪造监测数据，或者不正常运行防治污染设施等逃避监管的方式违法排放污染物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e344322d1fe5_43 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "通过暗管、渗井、渗坑、灌注或者篡改、伪造监测数据，或者不正常运行防治污染设施等逃避监管的方式违法排放污染物", .ban⟩
theorem rule_e344322d1fe5_43 (e : Evidence) :
    review check_e344322d1fe5_43 e = outcome check_e344322d1fe5_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_e344322d1fe5_43.context = .yes ∧ e.party check_e344322d1fe5_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e344322d1fe5_43.action = .yes ∧ qualification check_e344322d1fe5_43 e = .yes :=
  review_iff check_e344322d1fe5_43 e
example : tests check_e344322d1fe5_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第三十条（节选）　省人民政府电力管理部门确定的重要用电人和对供电有特殊要求的用电人，应当根据有关规定与供电人协商采取配备多路电源、自备电源和非电性质的应急安全措施。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3d0f2a230e2c_30 : Rule :=
  ⟨"省人民政府电力管理部门确定的重要用电人和对供电有特殊要求的用电人，", "本分句依上下文确定的适用主体", "", "根据有关规定与供电人协商采取配备多路电源、自备电源和非电性质的应急安全措施", .duty⟩
theorem rule_3d0f2a230e2c_30 (e : Evidence) :
    review check_3d0f2a230e2c_30 e = outcome check_3d0f2a230e2c_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d0f2a230e2c_30.context = .yes ∧ e.party check_3d0f2a230e2c_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d0f2a230e2c_30.action = .yes ∧ qualification check_3d0f2a230e2c_30 e = .yes :=
  review_iff check_3d0f2a230e2c_30 e
example : tests check_3d0f2a230e2c_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第四十条（节选）　人民法院应当推进知识产权民事、刑事、行政案件“三合一”审判机制和繁简分流改革，优化配置审判资源，构建案件审理专门化、管辖集中化和程序集约化的审判体系，提高知识产权案件审判质量和效率。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_679f42f8e08b_40 : Rule :=
  ⟨"本条适用范围与共同条件", "人民法院", "", "推进知识产权民事、刑事、行政案件“三合一”审判机制和繁简分流改革，优化配置审判资源，构建案件审理专门化、管辖集中化和程序集约化的审判体系，提高知识产权案件审判质量和效率", .duty⟩
theorem rule_679f42f8e08b_40 (e : Evidence) :
    review check_679f42f8e08b_40 e = outcome check_679f42f8e08b_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_679f42f8e08b_40.context = .yes ∧ e.party check_679f42f8e08b_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_679f42f8e08b_40.action = .yes ∧ qualification check_679f42f8e08b_40 e = .yes :=
  review_iff check_679f42f8e08b_40 e
example : tests check_679f42f8e08b_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第三十七条（节选）　公安机关对依法可以调解的治安案件，
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_626c251a338b_37 : Rule :=
  ⟨"公安机关对依法", "本分句依上下文确定的适用主体", "", "调解的治安案件", .choice⟩
theorem rule_626c251a338b_37 (e : Evidence) :
    review check_626c251a338b_37 e = outcome check_626c251a338b_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_626c251a338b_37.context = .yes ∧ e.party check_626c251a338b_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_626c251a338b_37.action = .yes ∧ qualification check_626c251a338b_37 e = .yes :=
  review_iff check_626c251a338b_37 e
example : tests check_626c251a338b_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第三十一条（节选）　对不能直接用于人道救助的古董、字画等捐赠物资，红十字会可以依法予以拍卖、变卖。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1228c84fcc44_31 : Rule :=
  ⟨"对不能直接用于人道救助的古董、字画等捐赠物资，红十字会", "本分句依上下文确定的适用主体", "", "依法予以拍卖、变卖", .choice⟩
theorem rule_1228c84fcc44_31 (e : Evidence) :
    review check_1228c84fcc44_31 e = outcome check_1228c84fcc44_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_1228c84fcc44_31.context = .yes ∧ e.party check_1228c84fcc44_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1228c84fcc44_31.action = .yes ∧ qualification check_1228c84fcc44_31 e = .yes :=
  review_iff check_1228c84fcc44_31 e
example : tests check_1228c84fcc44_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第四十条（节选）　该国家工作人员的任免机关或者监察机关应当依法及时作出决定，并将结果书面通报县级以上地方人民政府统计机构。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_931a7814ace7_40 : Rule :=
  ⟨"本条适用范围与共同条件", "该国家工作人员的任免机关或者监察机关", "", "依法及时作出决定，并将结果书面通报县级以上地方人民政府统计机构", .duty⟩
theorem rule_931a7814ace7_40 (e : Evidence) :
    review check_931a7814ace7_40 e = outcome check_931a7814ace7_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_931a7814ace7_40.context = .yes ∧ e.party check_931a7814ace7_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_931a7814ace7_40.action = .yes ∧ qualification check_931a7814ace7_40 e = .yes :=
  review_iff check_931a7814ace7_40 e
example : tests check_931a7814ace7_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第三十一条（节选）　古树名木由县级以上人民政府建档挂牌，落实管护责任，严禁损伤砍伐和移栽；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1da57659e7a6_31 : Rule :=
  ⟨"古树名木由县级以上人民政府建档挂牌，落实管护责任，", "本分句依上下文确定的适用主体", "", "损伤砍伐和移栽", .ban⟩
theorem rule_1da57659e7a6_31 (e : Evidence) :
    review check_1da57659e7a6_31 e = outcome check_1da57659e7a6_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_1da57659e7a6_31.context = .yes ∧ e.party check_1da57659e7a6_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1da57659e7a6_31.action = .yes ∧ qualification check_1da57659e7a6_31 e = .yes :=
  review_iff check_1da57659e7a6_31 e
example : tests check_1da57659e7a6_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第二十八条（节选）　营运车辆综合性能检测机构应当按照国家和行业标准以及相关规定进行客货运输车辆综合性能检测，并对检测结果承担法律责任。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_64d4165d6897_28 : Rule :=
  ⟨"本条适用范围与共同条件", "营运车辆综合性能检测机构", "", "按照国家和行业标准以及相关规定进行客货运输车辆综合性能检测，并对检测结果承担法律责任", .duty⟩
theorem rule_64d4165d6897_28 (e : Evidence) :
    review check_64d4165d6897_28 e = outcome check_64d4165d6897_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d4165d6897_28.context = .yes ∧ e.party check_64d4165d6897_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d4165d6897_28.action = .yes ∧ qualification check_64d4165d6897_28 e = .yes :=
  review_iff check_64d4165d6897_28 e
example : tests check_64d4165d6897_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第二十二条（节选）　禁止向铁路线路安全保护区排水，危害铁路安全。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_48c372b2187b_22 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "向铁路线路安全保护区排水，危害铁路安全", .ban⟩
theorem rule_48c372b2187b_22 (e : Evidence) :
    review check_48c372b2187b_22 e = outcome check_48c372b2187b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_48c372b2187b_22.context = .yes ∧ e.party check_48c372b2187b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48c372b2187b_22.action = .yes ∧ qualification check_48c372b2187b_22 e = .yes :=
  review_iff check_48c372b2187b_22 e
example : tests check_48c372b2187b_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第三十七条（节选）　县级以上地方人民政府疾病预防控制机构接到请求的，应当给予协助与配合。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_48c372b2187b_37 : Rule :=
  ⟨"县级以上地方人民政府疾病预防控制机构接到请求的，", "本分句依上下文确定的适用主体", "", "给予协助与配合", .duty⟩
theorem rule_48c372b2187b_37 (e : Evidence) :
    review check_48c372b2187b_37 e = outcome check_48c372b2187b_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_48c372b2187b_37.context = .yes ∧ e.party check_48c372b2187b_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48c372b2187b_37.action = .yes ∧ qualification check_48c372b2187b_37 e = .yes :=
  review_iff check_48c372b2187b_37 e
example : tests check_48c372b2187b_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第二十八条（节选）　阆中古城核心保护区内禁止机动车通行。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0ee331bcb530_28 : Rule :=
  ⟨"阆中古城核心保护区内", "本分句依上下文确定的适用主体", "", "机动车通行", .ban⟩
theorem rule_0ee331bcb530_28 (e : Evidence) :
    review check_0ee331bcb530_28 e = outcome check_0ee331bcb530_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ee331bcb530_28.context = .yes ∧ e.party check_0ee331bcb530_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ee331bcb530_28.action = .yes ∧ qualification check_0ee331bcb530_28 e = .yes :=
  review_iff check_0ee331bcb530_28 e
example : tests check_0ee331bcb530_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第三十二条（节选）　签订集体合同的一方可以就集体合同的变更或者解除以书面形式提出协商要求，并提供相关证据材料说明理由。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_88b13df21348_32 : Rule :=
  ⟨"签订集体合同的一方", "本分句依上下文确定的适用主体", "", "就集体合同的变更或者解除以书面形式提出协商要求，并提供相关证据材料说明理由", .choice⟩
theorem rule_88b13df21348_32 (e : Evidence) :
    review check_88b13df21348_32 e = outcome check_88b13df21348_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_88b13df21348_32.context = .yes ∧ e.party check_88b13df21348_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88b13df21348_32.action = .yes ∧ qualification check_88b13df21348_32 e = .yes :=
  review_iff check_88b13df21348_32 e
example : tests check_88b13df21348_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第四条（节选）　非物质文化遗产的保护、保存，应当贯彻保护为主、抢救第一、合理利用、传承发展的方针，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_250e377c926c_4 : Rule :=
  ⟨"非物质文化遗产的保护、保存，", "本分句依上下文确定的适用主体", "", "贯彻保护为主、抢救第一、合理利用、传承发展的方针", .duty⟩
theorem rule_250e377c926c_4 (e : Evidence) :
    review check_250e377c926c_4 e = outcome check_250e377c926c_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_250e377c926c_4.context = .yes ∧ e.party check_250e377c926c_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_250e377c926c_4.action = .yes ∧ qualification check_250e377c926c_4 e = .yes :=
  review_iff check_250e377c926c_4 e
example : tests check_250e377c926c_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第七条（节选）　禁止其他单位和个人生产、经销。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_875c5f4972a4_7 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "其他单位和个人生产、经销", .ban⟩
theorem rule_875c5f4972a4_7 (e : Evidence) :
    review check_875c5f4972a4_7 e = outcome check_875c5f4972a4_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_875c5f4972a4_7.context = .yes ∧ e.party check_875c5f4972a4_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_875c5f4972a4_7.action = .yes ∧ qualification check_875c5f4972a4_7 e = .yes :=
  review_iff check_875c5f4972a4_7 e
example : tests check_875c5f4972a4_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第二十三条（节选）　地下水饮用水水源一级保护区内，除遵守本条例第二十一条和第二十二条规定外，禁止新建、改建、扩建与供水设施和保护水源无关的建设项目；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9a7ad601dfb4_23 : Rule :=
  ⟨"地下水饮用水水源一级保护区内，除遵守本条例第二十一条和第二十二条规定外，", "本分句依上下文确定的适用主体", "", "新建、改建、扩建与供水设施和保护水源无关的建设项目", .ban⟩
theorem rule_9a7ad601dfb4_23 (e : Evidence) :
    review check_9a7ad601dfb4_23 e = outcome check_9a7ad601dfb4_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a7ad601dfb4_23.context = .yes ∧ e.party check_9a7ad601dfb4_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a7ad601dfb4_23.action = .yes ∧ qualification check_9a7ad601dfb4_23 e = .yes :=
  review_iff check_9a7ad601dfb4_23 e
example : tests check_9a7ad601dfb4_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
