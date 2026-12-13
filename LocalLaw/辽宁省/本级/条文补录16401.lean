import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第二十二条（节选）　省、市、县人民政府及其有关部门以及使用财政资金设立的项目公司从事民事活动，应当与其他企业平等行使权利、履行义务、承担责任，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_53e4e1419acc_22 : Rule :=
  ⟨"省、市、县人民政府及其有关部门以及使用财政资金设立的项目公司从事民事活动，", "本分句依上下文确定的适用主体", "", "与其他企业平等行使权利、履行义务、承担责任", .duty⟩
theorem rule_53e4e1419acc_22 (e : Evidence) :
    review check_53e4e1419acc_22 e = outcome check_53e4e1419acc_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_53e4e1419acc_22.context = .yes ∧ e.party check_53e4e1419acc_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53e4e1419acc_22.action = .yes ∧ qualification check_53e4e1419acc_22 e = .yes :=
  review_iff check_53e4e1419acc_22 e
example : tests check_53e4e1419acc_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第二十九条（节选）　公安机关及其工作人员依法实施备案公示、监督检查时，不得收取费用或者谋取其他利益，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e126017d3aba_29 : Rule :=
  ⟨"公安机关及其工作人员依法实施备案公示、监督检查时，", "本分句依上下文确定的适用主体", "", "收取费用或者谋取其他利益", .ban⟩
theorem rule_e126017d3aba_29 (e : Evidence) :
    review check_e126017d3aba_29 e = outcome check_e126017d3aba_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e126017d3aba_29.context = .yes ∧ e.party check_e126017d3aba_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e126017d3aba_29.action = .yes ∧ qualification check_e126017d3aba_29 e = .yes :=
  review_iff check_e126017d3aba_29 e
example : tests check_e126017d3aba_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第六条（节选）　在养犬重点管理区内，禁止居民养烈性犬、大型犬，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_484b83c44705_6 : Rule :=
  ⟨"在养犬重点管理区内，", "本分句依上下文确定的适用主体", "", "居民养烈性犬、大型犬", .ban⟩
theorem rule_484b83c44705_6 (e : Evidence) :
    review check_484b83c44705_6 e = outcome check_484b83c44705_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_484b83c44705_6.context = .yes ∧ e.party check_484b83c44705_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_484b83c44705_6.action = .yes ∧ qualification check_484b83c44705_6 e = .yes :=
  review_iff check_484b83c44705_6 e
example : tests check_484b83c44705_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第二十三条（节选）　禁止出具与自己执业类别不相符以及与执业范围无关的证明、文书和资料。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dd716b4fb974_23 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "出具与自己执业类别不相符以及与执业范围无关的证明、文书和资料", .ban⟩
theorem rule_dd716b4fb974_23 (e : Evidence) :
    review check_dd716b4fb974_23 e = outcome check_dd716b4fb974_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd716b4fb974_23.context = .yes ∧ e.party check_dd716b4fb974_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd716b4fb974_23.action = .yes ∧ qualification check_dd716b4fb974_23 e = .yes :=
  review_iff check_dd716b4fb974_23 e
example : tests check_dd716b4fb974_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第二十五条（节选）　农村散养户和城镇居民不得随意丢弃病死动物尸体，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5f807ff1a5ba_25 : Rule :=
  ⟨"本条适用范围与共同条件", "农村散养户和城镇居民", "", "随意丢弃病死动物尸体", .ban⟩
theorem rule_5f807ff1a5ba_25 (e : Evidence) :
    review check_5f807ff1a5ba_25 e = outcome check_5f807ff1a5ba_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f807ff1a5ba_25.context = .yes ∧ e.party check_5f807ff1a5ba_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f807ff1a5ba_25.action = .yes ∧ qualification check_5f807ff1a5ba_25 e = .yes :=
  review_iff check_5f807ff1a5ba_25 e
example : tests check_5f807ff1a5ba_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第十九条（节选）　非住宅供用热双方对供热运行期限、温度标准另有约定的，从其约定，但约定应当符合国家标准和规范。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0020b69fd860_19 : Rule :=
  ⟨"非住宅供用热双方对供热运行期限、温度标准另有约定的，从其约定，但约定", "本分句依上下文确定的适用主体", "", "符合国家标准和规范", .duty⟩
theorem rule_0020b69fd860_19 (e : Evidence) :
    review check_0020b69fd860_19 e = outcome check_0020b69fd860_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0020b69fd860_19.context = .yes ∧ e.party check_0020b69fd860_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0020b69fd860_19.action = .yes ∧ qualification check_0020b69fd860_19 e = .yes :=
  review_iff check_0020b69fd860_19 e
example : tests check_0020b69fd860_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第二十三条（节选）　禁止任何单位或者个人侵占、拆除、损毁以及擅自操作大伙房水库输水工程设施。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f03923fd2e64_23 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位或者个人侵占、拆除、损毁以及擅自操作大伙房水库输水工程设施", .ban⟩
theorem rule_f03923fd2e64_23 (e : Evidence) :
    review check_f03923fd2e64_23 e = outcome check_f03923fd2e64_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f03923fd2e64_23.context = .yes ∧ e.party check_f03923fd2e64_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f03923fd2e64_23.action = .yes ∧ qualification check_f03923fd2e64_23 e = .yes :=
  review_iff check_f03923fd2e64_23 e
example : tests check_f03923fd2e64_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省娱乐饮食服务场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
原文节选
第十一条（节选）　否则，营业场所的经营者有权拒绝接受检查。
单独分句中的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_444a3ba97230_11 : Rule :=
  ⟨"否则", "营业场所的经营者", "", "拒绝接受检查", .right⟩
theorem rule_444a3ba97230_11 (e : Evidence) :
    review check_444a3ba97230_11 e = outcome check_444a3ba97230_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_444a3ba97230_11.context = .yes ∧ e.party check_444a3ba97230_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_444a3ba97230_11.action = .yes ∧ qualification check_444a3ba97230_11 e = .yes :=
  review_iff check_444a3ba97230_11 e
example : tests check_444a3ba97230_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第三十七条（节选）　在学校安全事故中受伤害的学生的父母或者其他监护人以及其他当事人，不得辱骂、殴打教职工，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_343cf70ce6f5_37 : Rule :=
  ⟨"在学校安全事故中受伤害的学生的父母或者其他监护人以及其他当事人，", "本分句依上下文确定的适用主体", "", "辱骂、殴打教职工", .ban⟩
theorem rule_343cf70ce6f5_37 (e : Evidence) :
    review check_343cf70ce6f5_37 e = outcome check_343cf70ce6f5_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_343cf70ce6f5_37.context = .yes ∧ e.party check_343cf70ce6f5_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_343cf70ce6f5_37.action = .yes ∧ qualification check_343cf70ce6f5_37 e = .yes :=
  review_iff check_343cf70ce6f5_37 e
example : tests check_343cf70ce6f5_37 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第十三条（节选）　体育竞赛的组织者和运动员、教练员、裁判员应当遵守体育道德，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2b8f86fdb8d7_13 : Rule :=
  ⟨"体育竞赛的组织者和运动员、教练员、裁判员", "本分句依上下文确定的适用主体", "", "遵守体育道德", .duty⟩
theorem rule_2b8f86fdb8d7_13 (e : Evidence) :
    review check_2b8f86fdb8d7_13 e = outcome check_2b8f86fdb8d7_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b8f86fdb8d7_13.context = .yes ∧ e.party check_2b8f86fdb8d7_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b8f86fdb8d7_13.action = .yes ∧ qualification check_2b8f86fdb8d7_13 e = .yes :=
  review_iff check_2b8f86fdb8d7_13 e
example : tests check_2b8f86fdb8d7_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第八条（节选）　禁止任何单位和个人非法干预农民专业合作社内部事务，干预农民专业合作社及其成员的生产经营活动，指定、委派、撤换农民专业合作社管理人员，非法向农民专业合作社及其成员集资、收费、罚款和摊派，以及强迫农民专业合作社及其成员接受有偿服务。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7ce4974ab7a9_8 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人非法干预农民专业合作社内部事务，干预农民专业合作社及其成员的生产经营活动，指定、委派、撤换农民专业合作社管理人员，非法向农民专业合作社及其成员集资、收费、罚款和摊派，以及强迫农民专业合作社及其成员接受有偿服务", .ban⟩
theorem rule_7ce4974ab7a9_8 (e : Evidence) :
    review check_7ce4974ab7a9_8 e = outcome check_7ce4974ab7a9_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ce4974ab7a9_8.context = .yes ∧ e.party check_7ce4974ab7a9_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ce4974ab7a9_8.action = .yes ∧ qualification check_7ce4974ab7a9_8 e = .yes :=
  review_iff check_7ce4974ab7a9_8 e
example : tests check_7ce4974ab7a9_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第十七条（节选）　不设区的市、市辖区人民政府的派出机关也可以根据情况从经济收入中给予适当补助。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_db8fea1af39f_17 : Rule :=
  ⟨"不设区的市、市辖区人民政府的派出机关也", "本分句依上下文确定的适用主体", "", "根据情况从经济收入中给予适当补助", .choice⟩
theorem rule_db8fea1af39f_17 (e : Evidence) :
    review check_db8fea1af39f_17 e = outcome check_db8fea1af39f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_db8fea1af39f_17.context = .yes ∧ e.party check_db8fea1af39f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db8fea1af39f_17.action = .yes ∧ qualification check_db8fea1af39f_17 e = .yes :=
  review_iff check_db8fea1af39f_17 e
example : tests check_db8fea1af39f_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第三十八条（节选）　罚款应当使用财政部门统一印制的罚没票据。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4f3523a4c652_38 : Rule :=
  ⟨"罚款", "本分句依上下文确定的适用主体", "", "使用财政部门统一印制的罚没票据", .duty⟩
theorem rule_4f3523a4c652_38 (e : Evidence) :
    review check_4f3523a4c652_38 e = outcome check_4f3523a4c652_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f3523a4c652_38.context = .yes ∧ e.party check_4f3523a4c652_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f3523a4c652_38.action = .yes ∧ qualification check_4f3523a4c652_38 e = .yes :=
  review_iff check_4f3523a4c652_38 e
example : tests check_4f3523a4c652_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第三十六条（节选）　不同所有制形式的研究开发机构相互之间或者与企业之间，可以联合、参股、兼并，实行民营或其他经营方式。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6624395082bc_36 : Rule :=
  ⟨"不同所有制形式的研究开发机构相互之间或者与企业之间，", "本分句依上下文确定的适用主体", "", "联合、参股、兼并，实行民营或其他经营方式", .choice⟩
theorem rule_6624395082bc_36 (e : Evidence) :
    review check_6624395082bc_36 e = outcome check_6624395082bc_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_6624395082bc_36.context = .yes ∧ e.party check_6624395082bc_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6624395082bc_36.action = .yes ∧ qualification check_6624395082bc_36 e = .yes :=
  review_iff check_6624395082bc_36 e
example : tests check_6624395082bc_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文节选
第十六条（节选）　原种场、良种场供应亲本或者后备亲本，应当向用户提供有关技术资料。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_24cfc3f36006_16 : Rule :=
  ⟨"原种场、良种场供应亲本或者后备亲本，", "本分句依上下文确定的适用主体", "", "向用户提供有关技术资料", .duty⟩
theorem rule_24cfc3f36006_16 (e : Evidence) :
    review check_24cfc3f36006_16 e = outcome check_24cfc3f36006_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_24cfc3f36006_16.context = .yes ∧ e.party check_24cfc3f36006_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_24cfc3f36006_16.action = .yes ∧ qualification check_24cfc3f36006_16 e = .yes :=
  review_iff check_24cfc3f36006_16 e
example : tests check_24cfc3f36006_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第十一条（节选）　在河道管理范围内，禁止建设妨碍行洪的建筑物、构筑物；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5f86fcfe0080_11 : Rule :=
  ⟨"在河道管理范围内，", "本分句依上下文确定的适用主体", "", "建设妨碍行洪的建筑物、构筑物", .ban⟩
theorem rule_5f86fcfe0080_11 (e : Evidence) :
    review check_5f86fcfe0080_11 e = outcome check_5f86fcfe0080_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f86fcfe0080_11.context = .yes ∧ e.party check_5f86fcfe0080_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f86fcfe0080_11.action = .yes ∧ qualification check_5f86fcfe0080_11 e = .yes :=
  review_iff check_5f86fcfe0080_11 e
example : tests check_5f86fcfe0080_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第三十九条（节选）　禁止损坏助航标志和导航设施。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4b4d8eff6f11_39 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "损坏助航标志和导航设施", .ban⟩
theorem rule_4b4d8eff6f11_39 (e : Evidence) :
    review check_4b4d8eff6f11_39 e = outcome check_4b4d8eff6f11_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b4d8eff6f11_39.context = .yes ∧ e.party check_4b4d8eff6f11_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b4d8eff6f11_39.action = .yes ∧ qualification check_4b4d8eff6f11_39 e = .yes :=
  review_iff check_4b4d8eff6f11_39 e
example : tests check_4b4d8eff6f11_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文节选
第二十二条（节选）　对暂时难以停产或者停止使用的，应当加强维护和保养，防止事故发生。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_80cae21d12f7_22 : Rule :=
  ⟨"对暂时难以停产或者停止使用的，", "本分句依上下文确定的适用主体", "", "加强维护和保养，防止事故发生", .duty⟩
theorem rule_80cae21d12f7_22 (e : Evidence) :
    review check_80cae21d12f7_22 e = outcome check_80cae21d12f7_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_80cae21d12f7_22.context = .yes ∧ e.party check_80cae21d12f7_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80cae21d12f7_22.action = .yes ∧ qualification check_80cae21d12f7_22 e = .yes :=
  review_iff check_80cae21d12f7_22 e
example : tests check_80cae21d12f7_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第四十条（节选）　进出港口和通过渡口、桥梁、隧道、检查站，应当优先放行。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d7c453eee350_40 : Rule :=
  ⟨"进出港口和通过渡口、桥梁、隧道、检查站，", "本分句依上下文确定的适用主体", "", "优先放行", .duty⟩
theorem rule_d7c453eee350_40 (e : Evidence) :
    review check_d7c453eee350_40 e = outcome check_d7c453eee350_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7c453eee350_40.context = .yes ∧ e.party check_d7c453eee350_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7c453eee350_40.action = .yes ∧ qualification check_d7c453eee350_40 e = .yes :=
  review_iff check_d7c453eee350_40 e
example : tests check_d7c453eee350_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第十三条（节选）　养殖场、养殖小区、养殖专业户出售畜禽时应当出示兽药、饲料和饲料添加剂等使用情况记录。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_95a90ad40c50_13 : Rule :=
  ⟨"养殖场、养殖小区、养殖专业户出售畜禽时", "本分句依上下文确定的适用主体", "", "出示兽药、饲料和饲料添加剂等使用情况记录", .duty⟩
theorem rule_95a90ad40c50_13 (e : Evidence) :
    review check_95a90ad40c50_13 e = outcome check_95a90ad40c50_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_95a90ad40c50_13.context = .yes ∧ e.party check_95a90ad40c50_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95a90ad40c50_13.action = .yes ∧ qualification check_95a90ad40c50_13 e = .yes :=
  review_iff check_95a90ad40c50_13 e
example : tests check_95a90ad40c50_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第十八条（节选）　对经检测认定为超限超载的货运车辆，应当出具检测单据，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1d06e046d1dc_18 : Rule :=
  ⟨"对经检测认定为超限超载的货运车辆，", "本分句依上下文确定的适用主体", "", "出具检测单据", .duty⟩
theorem rule_1d06e046d1dc_18 (e : Evidence) :
    review check_1d06e046d1dc_18 e = outcome check_1d06e046d1dc_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d06e046d1dc_18.context = .yes ∧ e.party check_1d06e046d1dc_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d06e046d1dc_18.action = .yes ∧ qualification check_1d06e046d1dc_18 e = .yes :=
  review_iff check_1d06e046d1dc_18 e
example : tests check_1d06e046d1dc_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省道路交通安全违法行为罚款执行标准规定》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055
原文节选
第三条（节选）　公安机关交通管理部门实施罚款处罚，应当坚持教育与处罚相结合的原则，依据法定职权和程序，公正、严格、文明、高效执法。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f9cae2df8ec3_3 : Rule :=
  ⟨"公安机关交通管理部门实施罚款处罚，", "本分句依上下文确定的适用主体", "", "坚持教育与处罚相结合的原则，依据法定职权和程序，公正、严格、文明、高效执法", .duty⟩
theorem rule_f9cae2df8ec3_3 (e : Evidence) :
    review check_f9cae2df8ec3_3 e = outcome check_f9cae2df8ec3_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9cae2df8ec3_3.context = .yes ∧ e.party check_f9cae2df8ec3_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9cae2df8ec3_3.action = .yes ∧ qualification check_f9cae2df8ec3_3 e = .yes :=
  review_iff check_f9cae2df8ec3_3 e
example : tests check_f9cae2df8ec3_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第十八条（节选）　公安部门要积极配合风景名胜区的治安管理工作，及时制止、处理破坏风景名胜和危及游人安全的行为，严禁一切伤风败俗、封建迷信及有损社会主义精神文明建设的活动，确保景区的良好秩序。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0fb4fa168b77_18 : Rule :=
  ⟨"公安部门要积极配合风景名胜区的治安管理工作，及时制止、处理破坏风景名胜和危及游人安全的行为，", "本分句依上下文确定的适用主体", "", "一切伤风败俗、封建迷信及有损社会主义精神文明建设的活动，确保景区的良好秩序", .ban⟩
theorem rule_0fb4fa168b77_18 (e : Evidence) :
    review check_0fb4fa168b77_18 e = outcome check_0fb4fa168b77_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0fb4fa168b77_18.context = .yes ∧ e.party check_0fb4fa168b77_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0fb4fa168b77_18.action = .yes ∧ qualification check_0fb4fa168b77_18 e = .yes :=
  review_iff check_0fb4fa168b77_18 e
example : tests check_0fb4fa168b77_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第八十一条（节选）　被吊销食品小作坊生产许可证、小餐饮经营许可证、小食杂店经营许可证的食品生产经营者及其法定代表人、直接负责的主管人员和其他直接责任人员，自处罚决定作出之日起五年内，不得申请食品生产经营许可、食品小作坊生产许可、小餐饮经营许可、小食杂店经营许可，或者从事食品生产经营管理工作、担任食品生产经营企业食品安全管理人员。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7eb974fe22eb_81 : Rule :=
  ⟨"被吊销食品小作坊生产许可证、小餐饮经营许可证、小食杂店经营许可证的食品生产经营者及其法定代表人、直接负责的主管人员和其他直接责任人员，自处罚决定作出之日起五年内，", "本分句依上下文确定的适用主体", "", "申请食品生产经营许可、食品小作坊生产许可、小餐饮经营许可、小食杂店经营许可，或者从事食品生产经营管理工作、担任食品生产经营企业食品安全管理人员", .ban⟩
theorem rule_7eb974fe22eb_81 (e : Evidence) :
    review check_7eb974fe22eb_81 e = outcome check_7eb974fe22eb_81.mode true ↔ e.sameEvent = true ∧
    e.applies check_7eb974fe22eb_81.context = .yes ∧ e.party check_7eb974fe22eb_81.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7eb974fe22eb_81.action = .yes ∧ qualification check_7eb974fe22eb_81 e = .yes :=
  review_iff check_7eb974fe22eb_81 e
example : tests check_7eb974fe22eb_81 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
