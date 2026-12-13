import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第五十三条（节选）　监察委员会、人民法院、人民检察院、公安机关应当严格把握法律政策界限，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b953d58365b5_53 : Rule :=
  ⟨"本条适用范围与共同条件", "监察委员会、人民法院、人民检察院、公安机关", "", "严格把握法律政策界限", .duty⟩
theorem rule_b953d58365b5_53 (e : Evidence) :
    review check_b953d58365b5_53 e = outcome check_b953d58365b5_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_b953d58365b5_53.context = .yes ∧ e.party check_b953d58365b5_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b953d58365b5_53.action = .yes ∧ qualification check_b953d58365b5_53 e = .yes :=
  review_iff check_b953d58365b5_53 e
example : tests check_b953d58365b5_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第十一条（节选）　传统村落的保护与利用，应当调动原住村（居）民参与的积极性，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ec49ceb88006_11 : Rule :=
  ⟨"传统村落的保护与利用，", "本分句依上下文确定的适用主体", "", "调动原住村（居）民参与的积极性", .duty⟩
theorem rule_ec49ceb88006_11 (e : Evidence) :
    review check_ec49ceb88006_11 e = outcome check_ec49ceb88006_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec49ceb88006_11.context = .yes ∧ e.party check_ec49ceb88006_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec49ceb88006_11.action = .yes ∧ qualification check_ec49ceb88006_11 e = .yes :=
  review_iff check_ec49ceb88006_11 e
example : tests check_ec49ceb88006_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49
原文节选
第五条（节选）　保护公民举报应当遵循为举报人保密、举报有功受奖和举报人合法权益不受侵犯的原则。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a748fcf009d4_5 : Rule :=
  ⟨"保护公民举报", "本分句依上下文确定的适用主体", "", "遵循为举报人保密、举报有功受奖和举报人合法权益不受侵犯的原则", .duty⟩
theorem rule_a748fcf009d4_5 (e : Evidence) :
    review check_a748fcf009d4_5 e = outcome check_a748fcf009d4_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_a748fcf009d4_5.context = .yes ∧ e.party check_a748fcf009d4_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a748fcf009d4_5.action = .yes ∧ qualification check_a748fcf009d4_5 e = .yes :=
  review_iff check_a748fcf009d4_5 e
example : tests check_a748fcf009d4_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第六十六条（节选）　罚款金额最高不得超过三万元。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_831da815302e_66 : Rule :=
  ⟨"罚款金额最高", "本分句依上下文确定的适用主体", "", "超过三万元", .ban⟩
theorem rule_831da815302e_66 (e : Evidence) :
    review check_831da815302e_66 e = outcome check_831da815302e_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_831da815302e_66.context = .yes ∧ e.party check_831da815302e_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_831da815302e_66.action = .yes ∧ qualification check_831da815302e_66 e = .yes :=
  review_iff check_831da815302e_66 e
example : tests check_831da815302e_66 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第二十六条（节选）　士兵退出现役后，可以免试进入中等职业学校学习；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e2edd1c806f3_26 : Rule :=
  ⟨"士兵退出现役后，", "本分句依上下文确定的适用主体", "", "免试进入中等职业学校学习", .choice⟩
theorem rule_e2edd1c806f3_26 (e : Evidence) :
    review check_e2edd1c806f3_26 e = outcome check_e2edd1c806f3_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2edd1c806f3_26.context = .yes ∧ e.party check_e2edd1c806f3_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2edd1c806f3_26.action = .yes ∧ qualification check_e2edd1c806f3_26 e = .yes :=
  review_iff check_e2edd1c806f3_26 e
example : tests check_e2edd1c806f3_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第十八条（节选）　禁止在江河、湖泊、水库使用无机肥、有机肥、生物复合肥进行水产养殖。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9daca2d18a89_18 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在江河、湖泊、水库使用无机肥、有机肥、生物复合肥进行水产养殖", .ban⟩
theorem rule_9daca2d18a89_18 (e : Evidence) :
    review check_9daca2d18a89_18 e = outcome check_9daca2d18a89_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9daca2d18a89_18.context = .yes ∧ e.party check_9daca2d18a89_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9daca2d18a89_18.action = .yes ∧ qualification check_9daca2d18a89_18 e = .yes :=
  review_iff check_9daca2d18a89_18 e
example : tests check_9daca2d18a89_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第十三条（节选）　以未成年人为对象的出版物不得含有诱发未成年人模仿违反社会公德的行为和违法犯罪的行为的内容，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_246ea1019564_13 : Rule :=
  ⟨"以未成年人为对象的出版物", "本分句依上下文确定的适用主体", "", "含有诱发未成年人模仿违反社会公德的行为和违法犯罪的行为的内容", .ban⟩
theorem rule_246ea1019564_13 (e : Evidence) :
    review check_246ea1019564_13 e = outcome check_246ea1019564_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_246ea1019564_13.context = .yes ∧ e.party check_246ea1019564_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_246ea1019564_13.action = .yes ∧ qualification check_246ea1019564_13 e = .yes :=
  review_iff check_246ea1019564_13 e
example : tests check_246ea1019564_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第十八条（节选）　未经确定的其他单位或者个人不得从事中小学地方教材的出版、制作、印刷或者复制、发行业务。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_246ea1019564_18 : Rule :=
  ⟨"本条适用范围与共同条件", "未经确定的其他单位或者个人", "", "从事中小学地方教材的出版、制作、印刷或者复制、发行业务", .ban⟩
theorem rule_246ea1019564_18 (e : Evidence) :
    review check_246ea1019564_18 e = outcome check_246ea1019564_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_246ea1019564_18.context = .yes ∧ e.party check_246ea1019564_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_246ea1019564_18.action = .yes ∧ qualification check_246ea1019564_18 e = .yes :=
  review_iff check_246ea1019564_18 e
example : tests check_246ea1019564_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第三十三条（节选）　重点督办的代表建议、批评和意见承办单位的主要负责人或者分管负责人应当亲自负责研究办理，加强组织协调，提高办理实效。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_69e05ddb7c53_33 : Rule :=
  ⟨"本条适用范围与共同条件", "重点督办的代表建议、批评和意见承办单位的主要负责人或者分管负责人", "", "亲自负责研究办理，加强组织协调，提高办理实效", .duty⟩
theorem rule_69e05ddb7c53_33 (e : Evidence) :
    review check_69e05ddb7c53_33 e = outcome check_69e05ddb7c53_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_69e05ddb7c53_33.context = .yes ∧ e.party check_69e05ddb7c53_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69e05ddb7c53_33.action = .yes ∧ qualification check_69e05ddb7c53_33 e = .yes :=
  review_iff check_69e05ddb7c53_33 e
example : tests check_69e05ddb7c53_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第十条（节选）　县级以上人民政府负有安全生产监督管理职责的部门依照行政处罚法，可以在其法定权限内书面委托符合法定条件的组织实施行政处罚。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3dc590c7f321_10 : Rule :=
  ⟨"县级以上人民政府负有安全生产监督管理职责的部门依照行政处罚法，", "本分句依上下文确定的适用主体", "", "在其法定权限内书面委托符合法定条件的组织实施行政处罚", .choice⟩
theorem rule_3dc590c7f321_10 (e : Evidence) :
    review check_3dc590c7f321_10 e = outcome check_3dc590c7f321_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dc590c7f321_10.context = .yes ∧ e.party check_3dc590c7f321_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dc590c7f321_10.action = .yes ∧ qualification check_3dc590c7f321_10 e = .yes :=
  review_iff check_3dc590c7f321_10 e
example : tests check_3dc590c7f321_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第九条（节选）　禁止任何单位和个人采取技术手段对胎儿进行性别鉴定。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_930992925cd6_9 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人采取技术手段对胎儿进行性别鉴定", .ban⟩
theorem rule_930992925cd6_9 (e : Evidence) :
    review check_930992925cd6_9 e = outcome check_930992925cd6_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_930992925cd6_9.context = .yes ∧ e.party check_930992925cd6_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_930992925cd6_9.action = .yes ∧ qualification check_930992925cd6_9 e = .yes :=
  review_iff check_930992925cd6_9 e
example : tests check_930992925cd6_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第二十九条（节选）　事故调查组在查明事故情况以后，如果对事故的分析和事故责任者的处理不能取得一致意见，矿山安全监管部门有权提出结论性意见；
单独分句中的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ff68e9000a86_29 : Rule :=
  ⟨"事故调查组在查明事故情况以后，如果对事故的分析和事故责任者的处理不能取得一致意见", "矿山安全监管部门", "", "提出结论性意见", .right⟩
theorem rule_ff68e9000a86_29 (e : Evidence) :
    review check_ff68e9000a86_29 e = outcome check_ff68e9000a86_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff68e9000a86_29.context = .yes ∧ e.party check_ff68e9000a86_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff68e9000a86_29.action = .yes ∧ qualification check_ff68e9000a86_29 e = .yes :=
  review_iff check_ff68e9000a86_29 e
example : tests check_ff68e9000a86_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第十七条（节选）　境外无偿援助或者捐赠的物资和设备，享受减免关税待遇的，必须用于救助工作，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_161d08e058a3_17 : Rule :=
  ⟨"境外无偿援助或者捐赠的物资和设备，享受减免关税待遇的，", "本分句依上下文确定的适用主体", "", "用于救助工作", .duty⟩
theorem rule_161d08e058a3_17 (e : Evidence) :
    review check_161d08e058a3_17 e = outcome check_161d08e058a3_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_161d08e058a3_17.context = .yes ∧ e.party check_161d08e058a3_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_161d08e058a3_17.action = .yes ∧ qualification check_161d08e058a3_17 e = .yes :=
  review_iff check_161d08e058a3_17 e
example : tests check_161d08e058a3_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第十九条（节选）　上道路行驶的机动车应当悬挂公安机关交通管理部门核发的机动车号牌，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_618dfc6ecd17_19 : Rule :=
  ⟨"上道路行驶的机动车", "本分句依上下文确定的适用主体", "", "悬挂公安机关交通管理部门核发的机动车号牌", .duty⟩
theorem rule_618dfc6ecd17_19 (e : Evidence) :
    review check_618dfc6ecd17_19 e = outcome check_618dfc6ecd17_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_618dfc6ecd17_19.context = .yes ∧ e.party check_618dfc6ecd17_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_618dfc6ecd17_19.action = .yes ∧ qualification check_618dfc6ecd17_19 e = .yes :=
  review_iff check_618dfc6ecd17_19 e
example : tests check_618dfc6ecd17_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第九十三条（节选）　超过规定时速百分之五十以上，每增加百分之十的，加处二百元罚款，但最高罚款数额不得超过一千元。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_618dfc6ecd17_93 : Rule :=
  ⟨"超过规定时速百分之五十以上，每增加百分之十的，加处二百元罚款，但最高罚款数额", "本分句依上下文确定的适用主体", "", "超过一千元", .ban⟩
theorem rule_618dfc6ecd17_93 (e : Evidence) :
    review check_618dfc6ecd17_93 e = outcome check_618dfc6ecd17_93.mode true ↔ e.sameEvent = true ∧
    e.applies check_618dfc6ecd17_93.context = .yes ∧ e.party check_618dfc6ecd17_93.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_618dfc6ecd17_93.action = .yes ∧ qualification check_618dfc6ecd17_93 e = .yes :=
  review_iff check_618dfc6ecd17_93 e
example : tests check_618dfc6ecd17_93 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第三十八条（节选）　市场监督管理部门应当加强对家畜产品进入批发、零售市场或者生产加工企业后的生产经营活动的监督检查，负责履行家畜产品进入批发、零售市场或者生产加工企业后的质量安全监管责任。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8049c53ef6ec_38 : Rule :=
  ⟨"本条适用范围与共同条件", "市场监督管理部门", "", "加强对家畜产品进入批发、零售市场或者生产加工企业后的生产经营活动的监督检查，负责履行家畜产品进入批发、零售市场或者生产加工企业后的质量安全监管责任", .duty⟩
theorem rule_8049c53ef6ec_38 (e : Evidence) :
    review check_8049c53ef6ec_38 e = outcome check_8049c53ef6ec_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_8049c53ef6ec_38.context = .yes ∧ e.party check_8049c53ef6ec_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8049c53ef6ec_38.action = .yes ∧ qualification check_8049c53ef6ec_38 e = .yes :=
  review_iff check_8049c53ef6ec_38 e
example : tests check_8049c53ef6ec_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第十九条（节选）　县级以上人民政府林业行政主管部门对民族乡、民族村依法应当缴纳的林业规费实行先征后返。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6cb481994a2c_19 : Rule :=
  ⟨"县级以上人民政府林业行政主管部门对民族乡、民族村依法", "本分句依上下文确定的适用主体", "", "缴纳的林业规费实行先征后返", .duty⟩
theorem rule_6cb481994a2c_19 (e : Evidence) :
    review check_6cb481994a2c_19 e = outcome check_6cb481994a2c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6cb481994a2c_19.context = .yes ∧ e.party check_6cb481994a2c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6cb481994a2c_19.action = .yes ∧ qualification check_6cb481994a2c_19 e = .yes :=
  review_iff check_6cb481994a2c_19 e
example : tests check_6cb481994a2c_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第二十一条（节选）　用人单位招用人员，除国家规定的不适合妇女的工种或者岗位外，不得以性别为由拒绝录用妇女，或者提高对妇女的录用标准；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_57e3d3b5b0ff_21 : Rule :=
  ⟨"用人单位招用人员，除国家规定的不适合妇女的工种或者岗位外，", "本分句依上下文确定的适用主体", "", "以性别为由拒绝录用妇女，或者提高对妇女的录用标准", .ban⟩
theorem rule_57e3d3b5b0ff_21 (e : Evidence) :
    review check_57e3d3b5b0ff_21 e = outcome check_57e3d3b5b0ff_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_57e3d3b5b0ff_21.context = .yes ∧ e.party check_57e3d3b5b0ff_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57e3d3b5b0ff_21.action = .yes ∧ qualification check_57e3d3b5b0ff_21 e = .yes :=
  review_iff check_57e3d3b5b0ff_21 e
example : tests check_57e3d3b5b0ff_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第五条（节选）　严禁借山林权属争议聚众闹事、行凶、械斗，或哄抢、破坏国家、集体和公民的财产，或进行其他违法活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a044e6e804ab_5 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "借山林权属争议聚众闹事、行凶、械斗，或哄抢、破坏国家、集体和公民的财产，或进行其他违法活动", .ban⟩
theorem rule_a044e6e804ab_5 (e : Evidence) :
    review check_a044e6e804ab_5 e = outcome check_a044e6e804ab_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_a044e6e804ab_5.context = .yes ∧ e.party check_a044e6e804ab_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a044e6e804ab_5.action = .yes ∧ qualification check_a044e6e804ab_5 e = .yes :=
  review_iff check_a044e6e804ab_5 e
example : tests check_a044e6e804ab_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第二十六条（节选）　县级以上人民政府及其财政主管部门应当真实、完整反映政府非税收入，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1034aad14dff_26 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府及其财政主管部门", "", "真实、完整反映政府非税收入", .duty⟩
theorem rule_1034aad14dff_26 (e : Evidence) :
    review check_1034aad14dff_26 e = outcome check_1034aad14dff_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_1034aad14dff_26.context = .yes ∧ e.party check_1034aad14dff_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1034aad14dff_26.action = .yes ∧ qualification check_1034aad14dff_26 e = .yes :=
  review_iff check_1034aad14dff_26 e
example : tests check_1034aad14dff_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第四十五条（节选）　未成年人的父母或者其他监护人应当提高网络素养，合理使用并指导未成年人使用网络，创造良好的网络使用家庭环境。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_83579ad42747_45 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "提高网络素养，合理使用并指导未成年人使用网络，创造良好的网络使用家庭环境", .duty⟩
theorem rule_83579ad42747_45 (e : Evidence) :
    review check_83579ad42747_45 e = outcome check_83579ad42747_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_83579ad42747_45.context = .yes ∧ e.party check_83579ad42747_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83579ad42747_45.action = .yes ∧ qualification check_83579ad42747_45 e = .yes :=
  review_iff check_83579ad42747_45 e
example : tests check_83579ad42747_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第十三条（节选）　禁止将松科植物及其制品调入防治松材线虫病的重点预防区。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bbfd0346473f_13 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "将松科植物及其制品调入防治松材线虫病的重点预防区", .ban⟩
theorem rule_bbfd0346473f_13 (e : Evidence) :
    review check_bbfd0346473f_13 e = outcome check_bbfd0346473f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbfd0346473f_13.context = .yes ∧ e.party check_bbfd0346473f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbfd0346473f_13.action = .yes ∧ qualification check_bbfd0346473f_13 e = .yes :=
  review_iff check_bbfd0346473f_13 e
example : tests check_bbfd0346473f_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第十九条（节选）　禁止生产不符合国家质量安全强制性标准的林产品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cf7acbb8e847_19 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "生产不符合国家质量安全强制性标准的林产品", .ban⟩
theorem rule_cf7acbb8e847_19 (e : Evidence) :
    review check_cf7acbb8e847_19 e = outcome check_cf7acbb8e847_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf7acbb8e847_19.context = .yes ∧ e.party check_cf7acbb8e847_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf7acbb8e847_19.action = .yes ∧ qualification check_cf7acbb8e847_19 e = .yes :=
  review_iff check_cf7acbb8e847_19 e
example : tests check_cf7acbb8e847_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第二十条（节选）　禁止生产、销售、进口不符合强制性标准要求的产品，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_21da0d8f9015_20 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "生产、销售、进口不符合强制性标准要求的产品", .ban⟩
theorem rule_21da0d8f9015_20 (e : Evidence) :
    review check_21da0d8f9015_20 e = outcome check_21da0d8f9015_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_21da0d8f9015_20.context = .yes ∧ e.party check_21da0d8f9015_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21da0d8f9015_20.action = .yes ∧ qualification check_21da0d8f9015_20 e = .yes :=
  review_iff check_21da0d8f9015_20 e
example : tests check_21da0d8f9015_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第四十四条（节选）　禁止涂改、倒卖、出租、出借木材经营许可证件，或者以其他形式非法转让木材经营许可证件。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_793c1186639c_44 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "涂改、倒卖、出租、出借木材经营许可证件，或者以其他形式非法转让木材经营许可证件", .ban⟩
theorem rule_793c1186639c_44 (e : Evidence) :
    review check_793c1186639c_44 e = outcome check_793c1186639c_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_793c1186639c_44.context = .yes ∧ e.party check_793c1186639c_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_793c1186639c_44.action = .yes ∧ qualification check_793c1186639c_44 e = .yes :=
  review_iff check_793c1186639c_44 e
example : tests check_793c1186639c_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第十六条（节选）　开发、利用地下水，应当符合地下水开发、利用规划，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a0bbe7789089_16 : Rule :=
  ⟨"开发、利用地下水，", "本分句依上下文确定的适用主体", "", "符合地下水开发、利用规划", .duty⟩
theorem rule_a0bbe7789089_16 (e : Evidence) :
    review check_a0bbe7789089_16 e = outcome check_a0bbe7789089_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0bbe7789089_16.context = .yes ∧ e.party check_a0bbe7789089_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0bbe7789089_16.action = .yes ∧ qualification check_a0bbe7789089_16 e = .yes :=
  review_iff check_a0bbe7789089_16 e
example : tests check_a0bbe7789089_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第二十条（节选）　因工程建设等确需进行的，应当经有管辖权的县级以上人民政府交通运输主管部门批准。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_44737141bb83_20 : Rule :=
  ⟨"因工程建设等确需进行的，", "本分句依上下文确定的适用主体", "", "经有管辖权的县级以上人民政府交通运输主管部门批准", .duty⟩
theorem rule_44737141bb83_20 (e : Evidence) :
    review check_44737141bb83_20 e = outcome check_44737141bb83_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_44737141bb83_20.context = .yes ∧ e.party check_44737141bb83_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44737141bb83_20.action = .yes ∧ qualification check_44737141bb83_20 e = .yes :=
  review_iff check_44737141bb83_20 e
example : tests check_44737141bb83_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第三十九条（节选）　在公众聚集场所营业、使用期间，禁止进行电焊、气焊、油漆粉刷等具有火灾危险的施工、维修作业。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_af7a4912421b_39 : Rule :=
  ⟨"在公众聚集场所营业、使用期间，", "本分句依上下文确定的适用主体", "", "进行电焊、气焊、油漆粉刷等具有火灾危险的施工、维修作业", .ban⟩
theorem rule_af7a4912421b_39 (e : Evidence) :
    review check_af7a4912421b_39 e = outcome check_af7a4912421b_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_af7a4912421b_39.context = .yes ∧ e.party check_af7a4912421b_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af7a4912421b_39.action = .yes ∧ qualification check_af7a4912421b_39 e = .yes :=
  review_iff check_af7a4912421b_39 e
example : tests check_af7a4912421b_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第九十三条（节选）　有固定生产经营场所且具有一定规模的个体工商户，应当参照本条例有关单位的规定，履行消防安全职责，并承担相应的法律责任。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_af7a4912421b_93 : Rule :=
  ⟨"有固定生产经营场所且具有一定规模的个体工商户，", "本分句依上下文确定的适用主体", "", "参照本条例有关单位的规定，履行消防安全职责，并承担相应的法律责任", .duty⟩
theorem rule_af7a4912421b_93 (e : Evidence) :
    review check_af7a4912421b_93 e = outcome check_af7a4912421b_93.mode true ↔ e.sameEvent = true ∧
    e.applies check_af7a4912421b_93.context = .yes ∧ e.party check_af7a4912421b_93.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af7a4912421b_93.action = .yes ∧ qualification check_af7a4912421b_93 e = .yes :=
  review_iff check_af7a4912421b_93 e
example : tests check_af7a4912421b_93 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文节选
第十九条（节选）　未聘请物业服务人的居民住宅小区，乡镇人民政府、街道办事处应当指导村（居）民委员会确定电动自行车停放、充电安全管理人员，落实消防安全管理责任。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f06651661462_19 : Rule :=
  ⟨"未聘请物业服务人的居民住宅小区", "乡镇人民政府、街道办事处", "", "指导村（居）民委员会确定电动自行车停放、充电安全管理人员，落实消防安全管理责任", .duty⟩
theorem rule_f06651661462_19 (e : Evidence) :
    review check_f06651661462_19 e = outcome check_f06651661462_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f06651661462_19.context = .yes ∧ e.party check_f06651661462_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f06651661462_19.action = .yes ∧ qualification check_f06651661462_19 e = .yes :=
  review_iff check_f06651661462_19 e
example : tests check_f06651661462_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第三十五条（节选）　对检测结果呈阳性的，应当责令其停止驾驶，并向相关部门和公安机关报告。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e7b1b9dea823_35 : Rule :=
  ⟨"对检测结果呈阳性的，", "本分句依上下文确定的适用主体", "", "责令其停止驾驶，并向相关部门和公安机关报告", .duty⟩
theorem rule_e7b1b9dea823_35 (e : Evidence) :
    review check_e7b1b9dea823_35 e = outcome check_e7b1b9dea823_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7b1b9dea823_35.context = .yes ∧ e.party check_e7b1b9dea823_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7b1b9dea823_35.action = .yes ∧ qualification check_e7b1b9dea823_35 e = .yes :=
  review_iff check_e7b1b9dea823_35 e
example : tests check_e7b1b9dea823_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第三十五条（节选）　小型非公有制企业集中的乡镇（街道）、村（社区）及开发区、科技园区、工业园区，在工会的指导下，可以通过建立联合职工代表大会或者区域（行业）职工代表大会制度的形式，审议通过区域（行业）集体合同、工资集体协议草案等涉及职工合法权益的事项。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e4717c4274ad_35 : Rule :=
  ⟨"小型非公有制企业集中的乡镇（街道）、村（社区）及开发区、科技园区、工业园区，在工会的指导下，", "本分句依上下文确定的适用主体", "", "通过建立联合职工代表大会或者区域（行业）职工代表大会制度的形式，审议通过区域（行业）集体合同、工资集体协议草案等涉及职工合法权益的事项", .choice⟩
theorem rule_e4717c4274ad_35 (e : Evidence) :
    review check_e4717c4274ad_35 e = outcome check_e4717c4274ad_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4717c4274ad_35.context = .yes ∧ e.party check_e4717c4274ad_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4717c4274ad_35.action = .yes ∧ qualification check_e4717c4274ad_35 e = .yes :=
  review_iff check_e4717c4274ad_35 e
example : tests check_e4717c4274ad_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省自然资源监督检查条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3abf12339d3
原文节选
第十七条（节选）　承接自然资源行政处罚权的乡镇人民政府、街道办事处，以及依法行使相对集中行政处罚权的综合行政执法部门等有关单位，应当加强与负有自然资源监督检查职责的部门协调配合，承担与自然资源行政处罚相应的巡查、制止等监督检查职责。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b5ac868be2cc_17 : Rule :=
  ⟨"承接自然资源行政处罚权的乡镇人民政府、街道办事处，以及依法行使相对集中行政处罚权的综合行政执法部门等有关单位，", "本分句依上下文确定的适用主体", "", "加强与负有自然资源监督检查职责的部门协调配合，承担与自然资源行政处罚相应的巡查、制止等监督检查职责", .duty⟩
theorem rule_b5ac868be2cc_17 (e : Evidence) :
    review check_b5ac868be2cc_17 e = outcome check_b5ac868be2cc_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5ac868be2cc_17.context = .yes ∧ e.party check_b5ac868be2cc_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5ac868be2cc_17.action = .yes ∧ qualification check_b5ac868be2cc_17 e = .yes :=
  review_iff check_b5ac868be2cc_17 e
example : tests check_b5ac868be2cc_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
