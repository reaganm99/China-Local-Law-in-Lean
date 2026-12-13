import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第十条（节选）　市市场监督管理部门查处假冒专利行为、市专利管理部门处理专利侵权纠纷时，应当依法调查取证，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a8bf81800eda_10 : Rule :=
  ⟨"市市场监督管理部门查处假冒专利行为、市专利管理部门处理专利侵权纠纷时，", "本分句依上下文确定的适用主体", "依法", "调查取证", .duty⟩
theorem rule_a8bf81800eda_10 (e : Evidence) :
    review check_a8bf81800eda_10 e = outcome check_a8bf81800eda_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8bf81800eda_10.context = .yes ∧ e.party check_a8bf81800eda_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8bf81800eda_10.action = .yes ∧ qualification check_a8bf81800eda_10 e = .yes :=
  review_iff check_a8bf81800eda_10 e
example : tests check_a8bf81800eda_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第二十七条（节选）　对因违反学校纪律或规章制度，造成事故的学生，学校应当依据学籍管理的规定给予相应的处分。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d83eea7a6cd1_27 : Rule :=
  ⟨"对因违反学校纪律或规章制度，造成事故的学生", "学校", "", "依据学籍管理的规定给予相应的处分", .duty⟩
theorem rule_d83eea7a6cd1_27 (e : Evidence) :
    review check_d83eea7a6cd1_27 e = outcome check_d83eea7a6cd1_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d83eea7a6cd1_27.context = .yes ∧ e.party check_d83eea7a6cd1_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d83eea7a6cd1_27.action = .yes ∧ qualification check_d83eea7a6cd1_27 e = .yes :=
  review_iff check_d83eea7a6cd1_27 e
example : tests check_d83eea7a6cd1_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第三十条（节选）　代表对于确定的候选人，可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e99c62bae113_30 : Rule :=
  ⟨"代表对于确定的候选人，", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_e99c62bae113_30 (e : Evidence) :
    review check_e99c62bae113_30 e = outcome check_e99c62bae113_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_e99c62bae113_30.context = .yes ∧ e.party check_e99c62bae113_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e99c62bae113_30.action = .yes ∧ qualification check_e99c62bae113_30 e = .yes :=
  review_iff check_e99c62bae113_30 e
example : tests check_e99c62bae113_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第二十三条（节选）　对违反本规定的养犬行为，任何单位和个人都有权批评、劝阻，或者向居民委员会、村民委员会反映，或者向有关行政部门举报，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c6ae6edc5ea8_23 : Rule :=
  ⟨"对违反本规定的养犬行为，任何单位和个人都", "本分句依上下文确定的适用主体", "", "批评、劝阻，或者向居民委员会、村民委员会反映，或者向有关行政部门举报", .right⟩
theorem rule_c6ae6edc5ea8_23 (e : Evidence) :
    review check_c6ae6edc5ea8_23 e = outcome check_c6ae6edc5ea8_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6ae6edc5ea8_23.context = .yes ∧ e.party check_c6ae6edc5ea8_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6ae6edc5ea8_23.action = .yes ∧ qualification check_c6ae6edc5ea8_23 e = .yes :=
  review_iff check_c6ae6edc5ea8_23 e
example : tests check_c6ae6edc5ea8_23 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第十五条（节选）　经选举委员会授权，也可以由选举委员会分会任命。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ca5e1d356da0_15 : Rule :=
  ⟨"经选举委员会授权，也", "本分句依上下文确定的适用主体", "", "由选举委员会分会任命", .choice⟩
theorem rule_ca5e1d356da0_15 (e : Evidence) :
    review check_ca5e1d356da0_15 e = outcome check_ca5e1d356da0_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca5e1d356da0_15.context = .yes ∧ e.party check_ca5e1d356da0_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca5e1d356da0_15.action = .yes ∧ qualification check_ca5e1d356da0_15 e = .yes :=
  review_iff check_ca5e1d356da0_15 e
example : tests check_ca5e1d356da0_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第五十二条（节选）　选民对于代表候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ca5e1d356da0_52 : Rule :=
  ⟨"选民对于代表候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_ca5e1d356da0_52 (e : Evidence) :
    review check_ca5e1d356da0_52 e = outcome check_ca5e1d356da0_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca5e1d356da0_52.context = .yes ∧ e.party check_ca5e1d356da0_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca5e1d356da0_52.action = .yes ∧ qualification check_ca5e1d356da0_52 e = .yes :=
  review_iff check_ca5e1d356da0_52 e
example : tests check_ca5e1d356da0_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第十九条（节选）　对威胁他人人身、财产或者公共安全，扰乱医院安全秩序的醉酒、吸毒、精神障碍患者等就诊人员，公安机关或者医院可以依法对其实施保护性约束措施或者保护性医疗措施。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_407049c81aa3_19 : Rule :=
  ⟨"对威胁他人人身、财产或者公共安全，扰乱医院安全秩序的醉酒、吸毒、精神障碍患者等就诊人员，公安机关或者医院", "本分句依上下文确定的适用主体", "依法", "对其实施保护性约束措施或者保护性医疗措施", .choice⟩
theorem rule_407049c81aa3_19 (e : Evidence) :
    review check_407049c81aa3_19 e = outcome check_407049c81aa3_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_407049c81aa3_19.context = .yes ∧ e.party check_407049c81aa3_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_407049c81aa3_19.action = .yes ∧ qualification check_407049c81aa3_19 e = .yes :=
  review_iff check_407049c81aa3_19 e
example : tests check_407049c81aa3_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第八十八条（节选）　执法机关申请人民法院强制执行的，人民法院依法作出裁定，并可以依法发出限制消费令、纳入失信被执行人名单等。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6265f046b122_88 : Rule :=
  ⟨"执法机关申请人民法院强制执行的，人民法院依法作出裁定，并", "本分句依上下文确定的适用主体", "依法", "发出限制消费令、纳入失信被执行人名单等", .choice⟩
theorem rule_6265f046b122_88 (e : Evidence) :
    review check_6265f046b122_88 e = outcome check_6265f046b122_88.mode true ↔ e.sameEvent = true ∧
    e.applies check_6265f046b122_88.context = .yes ∧ e.party check_6265f046b122_88.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6265f046b122_88.action = .yes ∧ qualification check_6265f046b122_88 e = .yes :=
  review_iff check_6265f046b122_88 e
example : tests check_6265f046b122_88 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第四十七条（节选）　为了保障居民基本生活、补齐城市短板，实施市政基础设施改造、公共服务设施改造、公共安全设施改造、危旧楼房成套化改造的，增加的建筑规模计入各区建筑管控规模，可以由各区单独备案统计，进行全区统筹。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_491eeed24ef3_47 : Rule :=
  ⟨"为了保障居民基本生活、补齐城市短板，实施市政基础设施改造、公共服务设施改造、公共安全设施改造、危旧楼房成套化改造的，增加的建筑规模计入各区建筑管控规模，", "本分句依上下文确定的适用主体", "", "由各区单独备案统计，进行全区统筹", .choice⟩
theorem rule_491eeed24ef3_47 (e : Evidence) :
    review check_491eeed24ef3_47 e = outcome check_491eeed24ef3_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_491eeed24ef3_47.context = .yes ∧ e.party check_491eeed24ef3_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_491eeed24ef3_47.action = .yes ∧ qualification check_491eeed24ef3_47 e = .yes :=
  review_iff check_491eeed24ef3_47 e
example : tests check_491eeed24ef3_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第二十二条（节选）　代表参加本级人民代表大会表决，可以表示赞成，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c2c574d595ee_22 : Rule :=
  ⟨"代表参加本级人民代表大会表决，", "本分句依上下文确定的适用主体", "", "表示赞成", .choice⟩
theorem rule_c2c574d595ee_22 (e : Evidence) :
    review check_c2c574d595ee_22 e = outcome check_c2c574d595ee_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2c574d595ee_22.context = .yes ∧ e.party check_c2c574d595ee_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2c574d595ee_22.action = .yes ∧ qualification check_c2c574d595ee_22 e = .yes :=
  review_iff check_c2c574d595ee_22 e
example : tests check_c2c574d595ee_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第十三条（节选）　农民专业合作社成员可以用货币出资，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_964a54902e2e_13 : Rule :=
  ⟨"农民专业合作社成员", "本分句依上下文确定的适用主体", "", "用货币出资", .choice⟩
theorem rule_964a54902e2e_13 (e : Evidence) :
    review check_964a54902e2e_13 e = outcome check_964a54902e2e_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_964a54902e2e_13.context = .yes ∧ e.party check_964a54902e2e_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_964a54902e2e_13.action = .yes ∧ qualification check_964a54902e2e_13 e = .yes :=
  review_iff check_964a54902e2e_13 e
example : tests check_964a54902e2e_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第二十八条（节选）　工会对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查时，有权向有关单位或者知情人了解情况，查阅、复制与侵权事实有关的资料，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b6dee3f2f244_28 : Rule :=
  ⟨"工会对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查时，", "本分句依上下文确定的适用主体", "", "向有关单位或者知情人了解情况，查阅、复制与侵权事实有关的资料", .right⟩
theorem rule_b6dee3f2f244_28 (e : Evidence) :
    review check_b6dee3f2f244_28 e = outcome check_b6dee3f2f244_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6dee3f2f244_28.context = .yes ∧ e.party check_b6dee3f2f244_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6dee3f2f244_28.action = .yes ∧ qualification check_b6dee3f2f244_28 e = .yes :=
  review_iff check_b6dee3f2f244_28 e
example : tests check_b6dee3f2f244_28 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第十七条（节选）　交通安全设施、市政公共设施、公共绿地，立交桥、人行过街桥、铁路桥等桥梁，违法建筑物、构筑物及设施，危险建筑物、构筑物及设施，以及建筑物顶部，不得设置户外广告设施。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a7be32fafc73_17 : Rule :=
  ⟨"交通安全设施、市政公共设施、公共绿地，立交桥、人行过街桥、铁路桥等桥梁，违法建筑物、构筑物及设施，危险建筑物、构筑物及设施，以及建筑物顶部，", "本分句依上下文确定的适用主体", "", "设置户外广告设施", .ban⟩
theorem rule_a7be32fafc73_17 (e : Evidence) :
    review check_a7be32fafc73_17 e = outcome check_a7be32fafc73_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7be32fafc73_17.context = .yes ∧ e.party check_a7be32fafc73_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7be32fafc73_17.action = .yes ∧ qualification check_a7be32fafc73_17 e = .yes :=
  review_iff check_a7be32fafc73_17 e
example : tests check_a7be32fafc73_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第十八条（节选）　房屋建筑使用人应当安全合法使用房屋建筑，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0358d2cfdd3e_18 : Rule :=
  ⟨"房屋建筑使用人", "本分句依上下文确定的适用主体", "", "安全合法使用房屋建筑", .duty⟩
theorem rule_0358d2cfdd3e_18 (e : Evidence) :
    review check_0358d2cfdd3e_18 e = outcome check_0358d2cfdd3e_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0358d2cfdd3e_18.context = .yes ∧ e.party check_0358d2cfdd3e_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0358d2cfdd3e_18.action = .yes ∧ qualification check_0358d2cfdd3e_18 e = .yes :=
  review_iff check_0358d2cfdd3e_18 e
example : tests check_0358d2cfdd3e_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第三十七条（节选）　诉求人违反本条例规定，市民热线服务工作机构、承办单位或者其他有关单位应当对诉求人进行劝阻、批评、教育，并告知法律后果。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d0b8878945dc_37 : Rule :=
  ⟨"诉求人违反本条例规定", "市民热线服务工作机构、承办单位或者其他有关单位", "", "对诉求人进行劝阻、批评、教育，并告知法律后果", .duty⟩
theorem rule_d0b8878945dc_37 (e : Evidence) :
    review check_d0b8878945dc_37 e = outcome check_d0b8878945dc_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0b8878945dc_37.context = .yes ∧ e.party check_d0b8878945dc_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0b8878945dc_37.action = .yes ∧ qualification check_d0b8878945dc_37 e = .yes :=
  review_iff check_d0b8878945dc_37 e
example : tests check_d0b8878945dc_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第八条（节选）　指导、监督业主大会、业主委员会、物业管理委员会依法履行职责，有权撤销其作出的违反法律法规和规章的决定；
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f6387d871123_8 : Rule :=
  ⟨"指导、监督业主大会、业主委员会、物业管理委员会依法履行职责，", "本分句依上下文确定的适用主体", "", "撤销其作出的违反法律法规和规章的决定", .right⟩
theorem rule_f6387d871123_8 (e : Evidence) :
    review check_f6387d871123_8 e = outcome check_f6387d871123_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6387d871123_8.context = .yes ∧ e.party check_f6387d871123_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6387d871123_8.action = .yes ∧ qualification check_f6387d871123_8 e = .yes :=
  review_iff check_f6387d871123_8 e
example : tests check_f6387d871123_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第十一条（节选）　业主大会和业主委员会，对任意弃置垃圾、排放污染物或者噪声、违反规定饲养动物、违法搭建、侵占通道、拒付物业费等损害他人合法权益的行为，有权依照法律法规以及管理规约，要求行为人停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f6387d871123_11 : Rule :=
  ⟨"业主大会和业主委员会，对任意弃置垃圾、排放污染物或者噪声、违反规定饲养动物、违法搭建、侵占通道、拒付物业费等损害他人合法权益的行为，", "本分句依上下文确定的适用主体", "", "依照法律法规以及管理规约，要求行为人停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失", .right⟩
theorem rule_f6387d871123_11 (e : Evidence) :
    review check_f6387d871123_11 e = outcome check_f6387d871123_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6387d871123_11.context = .yes ∧ e.party check_f6387d871123_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6387d871123_11.action = .yes ∧ qualification check_f6387d871123_11 e = .yes :=
  review_iff check_f6387d871123_11 e
example : tests check_f6387d871123_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第三十九条（节选）　有关区人民政府应当依法加强农村集体土地的规划管控和用途管制，严格保护永久基本农田，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3c0366df0d92_39 : Rule :=
  ⟨"本条适用范围与共同条件", "有关区人民政府", "依法", "加强农村集体土地的规划管控和用途管制，严格保护永久基本农田", .duty⟩
theorem rule_3c0366df0d92_39 (e : Evidence) :
    review check_3c0366df0d92_39 e = outcome check_3c0366df0d92_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c0366df0d92_39.context = .yes ∧ e.party check_3c0366df0d92_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c0366df0d92_39.action = .yes ∧ qualification check_3c0366df0d92_39 e = .yes :=
  review_iff check_3c0366df0d92_39 e
example : tests check_3c0366df0d92_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第二十五条（节选）　文化旅游、商务等部门应当加强对前款所列场所的日常监督管理，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ea0d759128f0_25 : Rule :=
  ⟨"本条适用范围与共同条件", "文化旅游、商务等部门", "", "加强对前款所列场所的日常监督管理", .duty⟩
theorem rule_ea0d759128f0_25 (e : Evidence) :
    review check_ea0d759128f0_25 e = outcome check_ea0d759128f0_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea0d759128f0_25.context = .yes ∧ e.party check_ea0d759128f0_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea0d759128f0_25.action = .yes ∧ qualification check_ea0d759128f0_25 e = .yes :=
  review_iff check_ea0d759128f0_25 e
example : tests check_ea0d759128f0_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
