import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第五十四条（节选）　监察委员会、人民法院、人民检察院等有权机关对不动产依法实施查封等措施的，应当依照生效法律文书要求办理查封登记。
适用语境与履行义务
-/
def check_adf5ac18c003_54 : Rule :=
  ⟨"监察委员会、人民法院、人民检察院等有权机关对不动产依法实施查封等措施的", "监察委员会、人民法院、人民检察院等有权机关对不动产依法实施查封等措施的", "", "依照生效法律文书要求办理查封登记", .duty⟩
theorem rule_adf5ac18c003_54 (e : Evidence) :
    review check_adf5ac18c003_54 e = outcome check_adf5ac18c003_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_adf5ac18c003_54.context = .yes ∧ e.party check_adf5ac18c003_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_adf5ac18c003_54.action = .yes ∧ qualification check_adf5ac18c003_54 e = .yes :=
  review_iff check_adf5ac18c003_54 e
example : tests check_adf5ac18c003_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第五十九条（节选）　不动产登记电子档案应当在全市登记机构范围内实现互联互通。
适用语境与履行义务
-/
def check_adf5ac18c003_59 : Rule :=
  ⟨"不动产登记电子档案", "不动产登记电子档案", "", "在全市登记机构范围内实现互联互通", .duty⟩
theorem rule_adf5ac18c003_59 (e : Evidence) :
    review check_adf5ac18c003_59 e = outcome check_adf5ac18c003_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_adf5ac18c003_59.context = .yes ∧ e.party check_adf5ac18c003_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_adf5ac18c003_59.action = .yes ∧ qualification check_adf5ac18c003_59 e = .yes :=
  review_iff check_adf5ac18c003_59 e
example : tests check_adf5ac18c003_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第七十八条（节选）　人民法院应当探索建立重整识别、预重整等破产拯救机制，帮助具有发展前景和挽救价值的危困企业进行重整、重组，推行破产案件繁简分流、简易破产案件快速审理等机制，简化破产流程。
适用语境与履行义务
-/
def check_fdb5285a6d90_78 : Rule :=
  ⟨"人民法院", "人民法院", "", "探索建立重整识别、预重整等破产拯救机制，帮助具有发展前景和挽救价值的危困企业进行重整、重组，推行破产案件繁简分流、简易破产案件快速审理等机制，简化破产流程", .duty⟩
theorem rule_fdb5285a6d90_78 (e : Evidence) :
    review check_fdb5285a6d90_78 e = outcome check_fdb5285a6d90_78.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdb5285a6d90_78.context = .yes ∧ e.party check_fdb5285a6d90_78.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdb5285a6d90_78.action = .yes ∧ qualification check_fdb5285a6d90_78 e = .yes :=
  review_iff check_fdb5285a6d90_78 e
example : tests check_fdb5285a6d90_78 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第十四条（节选）　工业和信息化等部门应当推动实现通信网络对低空空域的全覆盖。
适用语境与履行义务
-/
def check_87fabaf35add_14 : Rule :=
  ⟨"工业和信息化等部门", "工业和信息化等部门", "", "推动实现通信网络对低空空域的全覆盖", .duty⟩
theorem rule_87fabaf35add_14 (e : Evidence) :
    review check_87fabaf35add_14 e = outcome check_87fabaf35add_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_87fabaf35add_14.context = .yes ∧ e.party check_87fabaf35add_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87fabaf35add_14.action = .yes ∧ qualification check_87fabaf35add_14 e = .yes :=
  review_iff check_87fabaf35add_14 e
example : tests check_87fabaf35add_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第四十条（节选）　新建、改建、扩建公路竣工后五年内或者大修竣工后三年内不得挖掘。
适用语境与禁止行为
-/
def check_583625fa1c80_40 : Rule :=
  ⟨"新建、改建、扩建公路竣工后五年内或者大修竣工后三年内", "新建、改建、扩建公路竣工后五年内或者大修竣工后三年内", "", "挖掘", .ban⟩
theorem rule_583625fa1c80_40 (e : Evidence) :
    review check_583625fa1c80_40 e = outcome check_583625fa1c80_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_583625fa1c80_40.context = .yes ∧ e.party check_583625fa1c80_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_583625fa1c80_40.action = .yes ∧ qualification check_583625fa1c80_40 e = .yes :=
  review_iff check_583625fa1c80_40 e
example : tests check_583625fa1c80_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文节选
第十三条（节选）　超过保质期限或者不符合卫生标准和要求的外送快餐必须销毁。
适用语境与履行义务
-/
def check_4d530027a2df_13 : Rule :=
  ⟨"超过保质期限或者不符合卫生标准和要求的外送快餐", "超过保质期限或者不符合卫生标准和要求的外送快餐", "", "销毁", .duty⟩
theorem rule_4d530027a2df_13 (e : Evidence) :
    review check_4d530027a2df_13 e = outcome check_4d530027a2df_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d530027a2df_13.context = .yes ∧ e.party check_4d530027a2df_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d530027a2df_13.action = .yes ∧ qualification check_4d530027a2df_13 e = .yes :=
  review_iff check_4d530027a2df_13 e
example : tests check_4d530027a2df_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文节选
第十六条（节选）　运输外送快餐应当使用封闭式专用车辆或者容器。
适用语境与履行义务
-/
def check_4d530027a2df_16 : Rule :=
  ⟨"运输外送快餐", "运输外送快餐", "", "使用封闭式专用车辆或者容器", .duty⟩
theorem rule_4d530027a2df_16 (e : Evidence) :
    review check_4d530027a2df_16 e = outcome check_4d530027a2df_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d530027a2df_16.context = .yes ∧ e.party check_4d530027a2df_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d530027a2df_16.action = .yes ∧ qualification check_4d530027a2df_16 e = .yes :=
  review_iff check_4d530027a2df_16 e
example : tests check_4d530027a2df_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文节选
第十七条（节选）　外送快餐生产经营者应当每天对从业人员的健康状况和个人卫生情况等进行检查。
适用语境与履行义务
-/
def check_4d530027a2df_17 : Rule :=
  ⟨"外送快餐生产经营者", "外送快餐生产经营者", "", "每天对从业人员的健康状况和个人卫生情况等进行检查", .duty⟩
theorem rule_4d530027a2df_17 (e : Evidence) :
    review check_4d530027a2df_17 e = outcome check_4d530027a2df_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d530027a2df_17.context = .yes ∧ e.party check_4d530027a2df_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d530027a2df_17.action = .yes ∧ qualification check_4d530027a2df_17 e = .yes :=
  review_iff check_4d530027a2df_17 e
example : tests check_4d530027a2df_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_3f1138a69e6d_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_3f1138a69e6d_3 (e : Evidence) :
    review check_3f1138a69e6d_3 e = outcome check_3f1138a69e6d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f1138a69e6d_3.context = .yes ∧ e.party check_3f1138a69e6d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f1138a69e6d_3.action = .yes ∧ qualification check_3f1138a69e6d_3 e = .yes :=
  review_iff check_3f1138a69e6d_3 e
example : tests check_3f1138a69e6d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第六条（节选）　安全生产委员会应当根据行业、领域的特点设立相应的安全生产专业委员会。
适用语境与履行义务
-/
def check_3f1138a69e6d_6 : Rule :=
  ⟨"安全生产委员会", "安全生产委员会", "", "根据行业、领域的特点设立相应的安全生产专业委员会", .duty⟩
theorem rule_3f1138a69e6d_6 (e : Evidence) :
    review check_3f1138a69e6d_6 e = outcome check_3f1138a69e6d_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f1138a69e6d_6.context = .yes ∧ e.party check_3f1138a69e6d_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f1138a69e6d_6.action = .yes ∧ qualification check_3f1138a69e6d_6 e = .yes :=
  review_iff check_3f1138a69e6d_6 e
example : tests check_3f1138a69e6d_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第十二条（节选）　生产经营单位的决策机构、主要负责人或者个人经营的投资人应当保证安全生产所必需的资金投入，安全生产资金纳入年度生产经营计划和财务预算。
适用语境与履行义务
-/
def check_3f1138a69e6d_12 : Rule :=
  ⟨"生产经营单位的决策机构、主要负责人或者个人经营的投资人", "生产经营单位的决策机构、主要负责人或者个人经营的投资人", "", "保证安全生产所必需的资金投入，安全生产资金纳入年度生产经营计划和财务预算", .duty⟩
theorem rule_3f1138a69e6d_12 (e : Evidence) :
    review check_3f1138a69e6d_12 e = outcome check_3f1138a69e6d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f1138a69e6d_12.context = .yes ∧ e.party check_3f1138a69e6d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f1138a69e6d_12.action = .yes ∧ qualification check_3f1138a69e6d_12 e = .yes :=
  review_iff check_3f1138a69e6d_12 e
example : tests check_3f1138a69e6d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第三十八条（节选）　国有独资企业、国有独资公司、国有资本控股公司主要负责人应当按照规定，向国有资产管理部门和负有安全生产监督管理职责的部门提交安全生产履职报告。
适用语境与履行义务
-/
def check_3f1138a69e6d_38 : Rule :=
  ⟨"国有独资企业、国有独资公司、国有资本控股公司主要负责人", "国有独资企业、国有独资公司、国有资本控股公司主要负责人", "", "按照规定，向国有资产管理部门和负有安全生产监督管理职责的部门提交安全生产履职报告", .duty⟩
theorem rule_3f1138a69e6d_38 (e : Evidence) :
    review check_3f1138a69e6d_38 e = outcome check_3f1138a69e6d_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f1138a69e6d_38.context = .yes ∧ e.party check_3f1138a69e6d_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f1138a69e6d_38.action = .yes ∧ qualification check_3f1138a69e6d_38 e = .yes :=
  review_iff check_3f1138a69e6d_38 e
example : tests check_3f1138a69e6d_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第五十五条（节选）　工会、共青团、妇联等群团组织应当依法维护职工群众的知情权、参与权与监督权。
适用语境与履行义务
-/
def check_3f1138a69e6d_55 : Rule :=
  ⟨"工会、共青团、妇联等群团组织", "工会、共青团、妇联等群团组织", "", "依法维护职工群众的知情权、参与权与监督权", .duty⟩
theorem rule_3f1138a69e6d_55 (e : Evidence) :
    review check_3f1138a69e6d_55 e = outcome check_3f1138a69e6d_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f1138a69e6d_55.context = .yes ∧ e.party check_3f1138a69e6d_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f1138a69e6d_55.action = .yes ∧ qualification check_3f1138a69e6d_55 e = .yes :=
  review_iff check_3f1138a69e6d_55 e
example : tests check_3f1138a69e6d_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第十三条（节选）　对表现突出的献血者和捐献者，市、县级市、区人民政府或者卫生行政主管部门和红十字会应当给予表扬奖励。
适用语境与履行义务
-/
def check_f8e4ccbfedfb_13 : Rule :=
  ⟨"对表现突出的献血者和捐献者", "市、县级市、区人民政府或者卫生行政主管部门和红十字会", "", "给予表扬奖励", .duty⟩
theorem rule_f8e4ccbfedfb_13 (e : Evidence) :
    review check_f8e4ccbfedfb_13 e = outcome check_f8e4ccbfedfb_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8e4ccbfedfb_13.context = .yes ∧ e.party check_f8e4ccbfedfb_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8e4ccbfedfb_13.action = .yes ∧ qualification check_f8e4ccbfedfb_13 e = .yes :=
  review_iff check_f8e4ccbfedfb_13 e
example : tests check_f8e4ccbfedfb_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第三十六条（节选）　人民调解委员会或者社会团体、其他组织可以设立旅游纠纷人民调解委员会，调解旅游民事权益纠纷。
适用语境与选择办理
-/
def check_59f5b49100cd_36 : Rule :=
  ⟨"人民调解委员会或者社会团体、其他组织", "人民调解委员会或者社会团体、其他组织", "", "设立旅游纠纷人民调解委员会，调解旅游民事权益纠纷", .choice⟩
theorem rule_59f5b49100cd_36 (e : Evidence) :
    review check_59f5b49100cd_36 e = outcome check_59f5b49100cd_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_59f5b49100cd_36.context = .yes ∧ e.party check_59f5b49100cd_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59f5b49100cd_36.action = .yes ∧ qualification check_59f5b49100cd_36 e = .yes :=
  review_iff check_59f5b49100cd_36 e
example : tests check_59f5b49100cd_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《无锡市水土保持规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1
原文节选
第九条（节选）　生产建设项目水土保持设施的所有权人、管理人或者使用人应当加强水土保持设施的管理与维护，保证水土保持设施功能正常。
适用语境与履行义务
-/
def check_75a4bf7afca4_9 : Rule :=
  ⟨"生产建设项目水土保持设施的所有权人、管理人或者使用人", "生产建设项目水土保持设施的所有权人、管理人或者使用人", "", "加强水土保持设施的管理与维护，保证水土保持设施功能正常", .duty⟩
theorem rule_75a4bf7afca4_9 (e : Evidence) :
    review check_75a4bf7afca4_9 e = outcome check_75a4bf7afca4_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_75a4bf7afca4_9.context = .yes ∧ e.party check_75a4bf7afca4_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75a4bf7afca4_9.action = .yes ∧ qualification check_75a4bf7afca4_9 e = .yes :=
  review_iff check_75a4bf7afca4_9 e
example : tests check_75a4bf7afca4_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第三十一条（节选）　化工园区、化工集中区所在地人民政府应当组织规划建设符合要求的清洗点。
适用语境与履行义务
-/
def check_163d6b0a7b41_31 : Rule :=
  ⟨"化工园区、化工集中区所在地人民政府", "化工园区、化工集中区所在地人民政府", "", "组织规划建设符合要求的清洗点", .duty⟩
theorem rule_163d6b0a7b41_31 (e : Evidence) :
    review check_163d6b0a7b41_31 e = outcome check_163d6b0a7b41_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_163d6b0a7b41_31.context = .yes ∧ e.party check_163d6b0a7b41_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_163d6b0a7b41_31.action = .yes ∧ qualification check_163d6b0a7b41_31 e = .yes :=
  review_iff check_163d6b0a7b41_31 e
example : tests check_163d6b0a7b41_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第六条（节选）　市、县级市人民政府应当成立湿地保护委员会，研究、协调湿地保护工作中的重大事项。
适用语境与履行义务
-/
def check_11af47361a40_6 : Rule :=
  ⟨"市、县级市人民政府", "市、县级市人民政府", "", "成立湿地保护委员会，研究、协调湿地保护工作中的重大事项", .duty⟩
theorem rule_11af47361a40_6 (e : Evidence) :
    review check_11af47361a40_6 e = outcome check_11af47361a40_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_11af47361a40_6.context = .yes ∧ e.party check_11af47361a40_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11af47361a40_6.action = .yes ∧ qualification check_11af47361a40_6 e = .yes :=
  review_iff check_11af47361a40_6 e
example : tests check_11af47361a40_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第五十五条（节选）　业主大会、业主委员会应当做好使用方案公示和沟通解释、施工过程协调监管以及竣工后的验收工作。
适用语境与履行义务
-/
def check_0ff0fc08b1af_55 : Rule :=
  ⟨"业主大会、业主委员会", "业主大会、业主委员会", "", "做好使用方案公示和沟通解释、施工过程协调监管以及竣工后的验收工作", .duty⟩
theorem rule_0ff0fc08b1af_55 (e : Evidence) :
    review check_0ff0fc08b1af_55 e = outcome check_0ff0fc08b1af_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ff0fc08b1af_55.context = .yes ∧ e.party check_0ff0fc08b1af_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ff0fc08b1af_55.action = .yes ∧ qualification check_0ff0fc08b1af_55 e = .yes :=
  review_iff check_0ff0fc08b1af_55 e
example : tests check_0ff0fc08b1af_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第二十四条（节选）　血站应当将献血者相关信息录入献血工作信息平台，作为献血者及其亲属用血时核销相关费用的依据。
适用语境与履行义务
-/
def check_9dd445fd9ce9_24 : Rule :=
  ⟨"血站", "血站", "", "将献血者相关信息录入献血工作信息平台，作为献血者及其亲属用血时核销相关费用的依据", .duty⟩
theorem rule_9dd445fd9ce9_24 (e : Evidence) :
    review check_9dd445fd9ce9_24 e = outcome check_9dd445fd9ce9_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dd445fd9ce9_24.context = .yes ∧ e.party check_9dd445fd9ce9_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dd445fd9ce9_24.action = .yes ∧ qualification check_9dd445fd9ce9_24 e = .yes :=
  review_iff check_9dd445fd9ce9_24 e
example : tests check_9dd445fd9ce9_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
