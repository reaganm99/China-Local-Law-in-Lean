import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第三十八条（节选）　严禁利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5640cfd8d364_38 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定", .ban⟩
theorem rule_5640cfd8d364_38 (e : Evidence) :
    review check_5640cfd8d364_38 e = outcome check_5640cfd8d364_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_5640cfd8d364_38.context = .yes ∧ e.party check_5640cfd8d364_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5640cfd8d364_38.action = .yes ∧ qualification check_5640cfd8d364_38 e = .yes :=
  review_iff check_5640cfd8d364_38 e
example : tests check_5640cfd8d364_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第五十九条（节选）　信访工作机构对滞留的无民事行为能力人、限制民事行为能力人、生活不能自理的人，应当通知其监护人或者有关单位将其带回。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dc11849470fc_59 : Rule :=
  ⟨"信访工作机构对滞留的无民事行为能力人、限制民事行为能力人、生活不能自理的人，", "本分句依上下文确定的适用主体", "", "通知其监护人或者有关单位将其带回", .duty⟩
theorem rule_dc11849470fc_59 (e : Evidence) :
    review check_dc11849470fc_59 e = outcome check_dc11849470fc_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc11849470fc_59.context = .yes ∧ e.party check_dc11849470fc_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc11849470fc_59.action = .yes ∧ qualification check_dc11849470fc_59 e = .yes :=
  review_iff check_dc11849470fc_59 e
example : tests check_dc11849470fc_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第二十条（节选）　必要时，可以安排相关医务人员回避诊疗，
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_407049c81aa3_20 : Rule :=
  ⟨"必要时，", "本分句依上下文确定的适用主体", "", "安排相关医务人员回避诊疗", .choice⟩
theorem rule_407049c81aa3_20 (e : Evidence) :
    review check_407049c81aa3_20 e = outcome check_407049c81aa3_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_407049c81aa3_20.context = .yes ∧ e.party check_407049c81aa3_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_407049c81aa3_20.action = .yes ∧ qualification check_407049c81aa3_20 e = .yes :=
  review_iff check_407049c81aa3_20 e
example : tests check_407049c81aa3_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第四十七条（节选）　该项目的审批部门不得批准其建设。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_070b03337fb1_47 : Rule :=
  ⟨"本条适用范围与共同条件", "该项目的审批部门", "", "批准其建设", .ban⟩
theorem rule_070b03337fb1_47 (e : Evidence) :
    review check_070b03337fb1_47 e = outcome check_070b03337fb1_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_070b03337fb1_47.context = .yes ∧ e.party check_070b03337fb1_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_070b03337fb1_47.action = .yes ∧ qualification check_070b03337fb1_47 e = .yes :=
  review_iff check_070b03337fb1_47 e
example : tests check_070b03337fb1_47 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第四十条（节选）　宗教团体、宗教院校、宗教活动场所合法使用的土地，合法所有或者使用的房屋、构筑物、设施，以及其他合法财产、收益，受法律保护，任何组织或者个人不得侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_30bb351ee42a_40 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所合法使用的土地，合法所有或者使用的房屋、构筑物、设施，以及其他合法财产、收益，受法律保护", "任何组织或者个人", "", "侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分", .ban⟩
theorem rule_30bb351ee42a_40 (e : Evidence) :
    review check_30bb351ee42a_40 e = outcome check_30bb351ee42a_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_30bb351ee42a_40.context = .yes ∧ e.party check_30bb351ee42a_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30bb351ee42a_40.action = .yes ∧ qualification check_30bb351ee42a_40 e = .yes :=
  review_iff check_30bb351ee42a_40 e
example : tests check_30bb351ee42a_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第三十一条（节选）　禁止进行非医学需要的胎儿性别鉴定；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_608c67bfe4b5_31 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "进行非医学需要的胎儿性别鉴定", .ban⟩
theorem rule_608c67bfe4b5_31 (e : Evidence) :
    review check_608c67bfe4b5_31 e = outcome check_608c67bfe4b5_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_608c67bfe4b5_31.context = .yes ∧ e.party check_608c67bfe4b5_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_608c67bfe4b5_31.action = .yes ∧ qualification check_608c67bfe4b5_31 e = .yes :=
  review_iff check_608c67bfe4b5_31 e
example : tests check_608c67bfe4b5_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第九条（节选）　归侨、侨眷有使用侨汇的自由，任何单位和个人不得侵占、克扣、延迟支付、强行借贷或者非法冻结、没收。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5a30ec14cc75_9 : Rule :=
  ⟨"归侨、侨眷有使用侨汇的自由", "任何单位和个人", "", "侵占、克扣、延迟支付、强行借贷或者非法冻结、没收", .ban⟩
theorem rule_5a30ec14cc75_9 (e : Evidence) :
    review check_5a30ec14cc75_9 e = outcome check_5a30ec14cc75_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a30ec14cc75_9.context = .yes ∧ e.party check_5a30ec14cc75_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a30ec14cc75_9.action = .yes ∧ qualification check_5a30ec14cc75_9 e = .yes :=
  review_iff check_5a30ec14cc75_9 e
example : tests check_5a30ec14cc75_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第十七条（节选）　使用松木材料前，应当将货物到场时间、地点及时报告区园林绿化部门；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_663cc1b16af1_17 : Rule :=
  ⟨"使用松木材料前，", "本分句依上下文确定的适用主体", "", "将货物到场时间、地点及时报告区园林绿化部门", .duty⟩
theorem rule_663cc1b16af1_17 (e : Evidence) :
    review check_663cc1b16af1_17 e = outcome check_663cc1b16af1_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_663cc1b16af1_17.context = .yes ∧ e.party check_663cc1b16af1_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_663cc1b16af1_17.action = .yes ∧ qualification check_663cc1b16af1_17 e = .yes :=
  review_iff check_663cc1b16af1_17 e
example : tests check_663cc1b16af1_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第三十一条（节选）　建筑所有权人或者使用权人应当保证建筑用能系统正常运行，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5f0023bddd78_31 : Rule :=
  ⟨"本条适用范围与共同条件", "建筑所有权人或者使用权人", "", "保证建筑用能系统正常运行", .duty⟩
theorem rule_5f0023bddd78_31 (e : Evidence) :
    review check_5f0023bddd78_31 e = outcome check_5f0023bddd78_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f0023bddd78_31.context = .yes ∧ e.party check_5f0023bddd78_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f0023bddd78_31.action = .yes ∧ qualification check_5f0023bddd78_31 e = .yes :=
  review_iff check_5f0023bddd78_31 e
example : tests check_5f0023bddd78_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第四十五条（节选）　机动车遇有前方车辆停车排队等候或者行驶缓慢时，应当停车等候或者依次行驶，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b63be49b9f98_45 : Rule :=
  ⟨"机动车遇有前方车辆停车排队等候或者行驶缓慢时，", "本分句依上下文确定的适用主体", "", "停车等候或者依次行驶", .duty⟩
theorem rule_b63be49b9f98_45 (e : Evidence) :
    review check_b63be49b9f98_45 e = outcome check_b63be49b9f98_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_b63be49b9f98_45.context = .yes ∧ e.party check_b63be49b9f98_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b63be49b9f98_45.action = .yes ∧ qualification check_b63be49b9f98_45 e = .yes :=
  review_iff check_b63be49b9f98_45 e
example : tests check_b63be49b9f98_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文节选
第三十条（节选）　小作坊、小餐饮店被吊销许可证，其负责人及其他直接责任人员，自处罚决定作出之日起5年内不得申请食品生产经营许可，或者从事食品生产经营管理工作、担任食品生产经营企业食品安全管理人员。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_02061cc0a627_30 : Rule :=
  ⟨"小作坊、小餐饮店被吊销许可证，其负责人及其他直接责任人员，自处罚决定作出之日起5年内", "本分句依上下文确定的适用主体", "", "申请食品生产经营许可，或者从事食品生产经营管理工作、担任食品生产经营企业食品安全管理人员", .ban⟩
theorem rule_02061cc0a627_30 (e : Evidence) :
    review check_02061cc0a627_30 e = outcome check_02061cc0a627_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_02061cc0a627_30.context = .yes ∧ e.party check_02061cc0a627_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02061cc0a627_30.action = .yes ∧ qualification check_02061cc0a627_30 e = .yes :=
  review_iff check_02061cc0a627_30 e
example : tests check_02061cc0a627_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第十一条（节选）　未成年人的父母或者其他监护人应当教育未成年人养成良好的学习和生活习惯，指导、支持未成年人参加家庭劳动、文体活动、社会公益活动和健康的社会交往活动；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1885527c062b_11 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "教育未成年人养成良好的学习和生活习惯，指导、支持未成年人参加家庭劳动、文体活动、社会公益活动和健康的社会交往活动", .duty⟩
theorem rule_1885527c062b_11 (e : Evidence) :
    review check_1885527c062b_11 e = outcome check_1885527c062b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1885527c062b_11.context = .yes ∧ e.party check_1885527c062b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1885527c062b_11.action = .yes ∧ qualification check_1885527c062b_11 e = .yes :=
  review_iff check_1885527c062b_11 e
example : tests check_1885527c062b_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第十五条（节选）　未成年人在校内、园内或者本校、本园组织的校外、园外活动中发生突发疾病、人身伤害事故等，学校、幼儿园应当立即救护，妥善处理，及时通知未成年人的父母或者其他监护人，并向有关部门报告。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1885527c062b_15 : Rule :=
  ⟨"未成年人在校内、园内或者本校、本园组织的校外、园外活动中发生突发疾病、人身伤害事故等，学校、幼儿园", "本分句依上下文确定的适用主体", "", "立即救护，妥善处理，及时通知未成年人的父母或者其他监护人，并向有关部门报告", .duty⟩
theorem rule_1885527c062b_15 (e : Evidence) :
    review check_1885527c062b_15 e = outcome check_1885527c062b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1885527c062b_15.context = .yes ∧ e.party check_1885527c062b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1885527c062b_15.action = .yes ∧ qualification check_1885527c062b_15 e = .yes :=
  review_iff check_1885527c062b_15 e
example : tests check_1885527c062b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第六十条（节选）　被建议单位应当在一个月内书面回复建议落实情况；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1885527c062b_60 : Rule :=
  ⟨"本条适用范围与共同条件", "被建议单位", "", "在一个月内书面回复建议落实情况", .duty⟩
theorem rule_1885527c062b_60 (e : Evidence) :
    review check_1885527c062b_60 e = outcome check_1885527c062b_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_1885527c062b_60.context = .yes ∧ e.party check_1885527c062b_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1885527c062b_60.action = .yes ∧ qualification check_1885527c062b_60 e = .yes :=
  review_iff check_1885527c062b_60 e
example : tests check_1885527c062b_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第一百零三条（节选）　根据实际需要，市人民政府可以决定将部分消防行政处罚权，交由乡镇人民政府和街道办事处行使。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e9ae54ac125c_103 : Rule :=
  ⟨"根据实际需要", "市人民政府", "", "决定将部分消防行政处罚权，交由乡镇人民政府和街道办事处行使", .choice⟩
theorem rule_e9ae54ac125c_103 (e : Evidence) :
    review check_e9ae54ac125c_103 e = outcome check_e9ae54ac125c_103.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9ae54ac125c_103.context = .yes ∧ e.party check_e9ae54ac125c_103.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9ae54ac125c_103.action = .yes ∧ qualification check_e9ae54ac125c_103 e = .yes :=
  review_iff check_e9ae54ac125c_103 e
example : tests check_e9ae54ac125c_103 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第十九条（节选）　停止城镇公共供水必须报市或者区人民政府批准。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9760137ced04_19 : Rule :=
  ⟨"停止城镇公共供水", "本分句依上下文确定的适用主体", "", "报市或者区人民政府批准", .duty⟩
theorem rule_9760137ced04_19 (e : Evidence) :
    review check_9760137ced04_19 e = outcome check_9760137ced04_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_9760137ced04_19.context = .yes ∧ e.party check_9760137ced04_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9760137ced04_19.action = .yes ∧ qualification check_9760137ced04_19 e = .yes :=
  review_iff check_9760137ced04_19 e
example : tests check_9760137ced04_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3
原文节选
第四条（节选）　查禁赌博应当依靠群众，实行综合治理，坚持教育与处罚相结合的原则。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2b21dabd7d8d_4 : Rule :=
  ⟨"查禁赌博", "本分句依上下文确定的适用主体", "", "依靠群众，实行综合治理，坚持教育与处罚相结合的原则", .duty⟩
theorem rule_2b21dabd7d8d_4 (e : Evidence) :
    review check_2b21dabd7d8d_4 e = outcome check_2b21dabd7d8d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b21dabd7d8d_4.context = .yes ∧ e.party check_2b21dabd7d8d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b21dabd7d8d_4.action = .yes ∧ qualification check_2b21dabd7d8d_4 e = .yes :=
  review_iff check_2b21dabd7d8d_4 e
example : tests check_2b21dabd7d8d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第三十五条（节选）　接受社区康复的，应当与当地街道办事处、乡镇人民政府签订社区康复协议。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ea0d759128f0_35 : Rule :=
  ⟨"接受社区康复的，", "本分句依上下文确定的适用主体", "", "与当地街道办事处、乡镇人民政府签订社区康复协议", .duty⟩
theorem rule_ea0d759128f0_35 (e : Evidence) :
    review check_ea0d759128f0_35 e = outcome check_ea0d759128f0_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea0d759128f0_35.context = .yes ∧ e.party check_ea0d759128f0_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea0d759128f0_35.action = .yes ∧ qualification check_ea0d759128f0_35 e = .yes :=
  review_iff check_ea0d759128f0_35 e
example : tests check_ea0d759128f0_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第八条（节选）　根据应急工作需要，可以提供个人健康状态查询服务。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d0d3c410d074_8 : Rule :=
  ⟨"根据应急工作需要，", "本分句依上下文确定的适用主体", "", "提供个人健康状态查询服务", .choice⟩
theorem rule_d0d3c410d074_8 (e : Evidence) :
    review check_d0d3c410d074_8 e = outcome check_d0d3c410d074_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0d3c410d074_8.context = .yes ∧ e.party check_d0d3c410d074_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0d3c410d074_8.action = .yes ∧ qualification check_d0d3c410d074_8 e = .yes :=
  review_iff check_d0d3c410d074_8 e
example : tests check_d0d3c410d074_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第四十一条（节选）　禁止携带物品目录由公安机关制定并公告。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_74c873796ae2_41 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "携带物品目录由公安机关制定并公告", .ban⟩
theorem rule_74c873796ae2_41 (e : Evidence) :
    review check_74c873796ae2_41 e = outcome check_74c873796ae2_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_74c873796ae2_41.context = .yes ∧ e.party check_74c873796ae2_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74c873796ae2_41.action = .yes ∧ qualification check_74c873796ae2_41 e = .yes :=
  review_iff check_74c873796ae2_41 e
example : tests check_74c873796ae2_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第七十四条（节选）　本条例规定的行政处罚和行政措施由市交通行政主管部门负责，市交通行政主管部门可以授权轨道交通管理机构实施。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_74c873796ae2_74 : Rule :=
  ⟨"本条例规定的行政处罚和行政措施由市交通行政主管部门负责", "市交通行政主管部门", "", "授权轨道交通管理机构实施", .choice⟩
theorem rule_74c873796ae2_74 (e : Evidence) :
    review check_74c873796ae2_74 e = outcome check_74c873796ae2_74.mode true ↔ e.sameEvent = true ∧
    e.applies check_74c873796ae2_74.context = .yes ∧ e.party check_74c873796ae2_74.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74c873796ae2_74.action = .yes ∧ qualification check_74c873796ae2_74 e = .yes :=
  review_iff check_74c873796ae2_74 e
example : tests check_74c873796ae2_74 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第二十六条（节选）　禁止食用陆生野生动物、列入名录的水生野生动物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_57c160480a31_26 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "食用陆生野生动物、列入名录的水生野生动物", .ban⟩
theorem rule_57c160480a31_26 (e : Evidence) :
    review check_57c160480a31_26 e = outcome check_57c160480a31_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_57c160480a31_26.context = .yes ∧ e.party check_57c160480a31_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57c160480a31_26.action = .yes ∧ qualification check_57c160480a31_26 e = .yes :=
  review_iff check_57c160480a31_26 e
example : tests check_57c160480a31_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第二十八条（节选）　禁止商场、超市、农贸市场等商品交易场所、网络交易平台，为违法买卖陆生野生动物及其制品、列入名录的水生野生动物及其制品，以及以陆生野生动物及其制品、列入名录的水生野生动物及其制品为原材料制作的食品，提供交易服务。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_57c160480a31_28 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "商场、超市、农贸市场等商品交易场所、网络交易平台，为违法买卖陆生野生动物及其制品、列入名录的水生野生动物及其制品，以及以陆生野生动物及其制品、列入名录的水生野生动物及其制品为原材料制作的食品，提供交易服务", .ban⟩
theorem rule_57c160480a31_28 (e : Evidence) :
    review check_57c160480a31_28 e = outcome check_57c160480a31_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_57c160480a31_28.context = .yes ∧ e.party check_57c160480a31_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57c160480a31_28.action = .yes ∧ qualification check_57c160480a31_28 e = .yes :=
  review_iff check_57c160480a31_28 e
example : tests check_57c160480a31_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第五十三条（节选）　开发利用非物质文化遗产，应当尊重其内涵及表现形式，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b5d83e6244aa_53 : Rule :=
  ⟨"开发利用非物质文化遗产，", "本分句依上下文确定的适用主体", "", "尊重其内涵及表现形式", .duty⟩
theorem rule_b5d83e6244aa_53 (e : Evidence) :
    review check_b5d83e6244aa_53 e = outcome check_b5d83e6244aa_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5d83e6244aa_53.context = .yes ∧ e.party check_b5d83e6244aa_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5d83e6244aa_53.action = .yes ∧ qualification check_b5d83e6244aa_53 e = .yes :=
  review_iff check_b5d83e6244aa_53 e
example : tests check_b5d83e6244aa_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
