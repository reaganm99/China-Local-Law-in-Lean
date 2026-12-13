import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第二十二条（节选）　支持发展中药材规范化种植养殖，严格农药、化肥、植物生长调节剂等使用管理，分区域、分品种完善中药材农药残留、重金属限量标准，禁止使用剧毒、高毒、高残留农药。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e0158d0e7f7b_22 : Rule :=
  ⟨"支持发展中药材规范化种植养殖，严格农药、化肥、植物生长调节剂等使用管理，分区域、分品种完善中药材农药残留、重金属限量标准，", "本分句依上下文确定的适用主体", "", "使用剧毒、高毒、高残留农药", .ban⟩
theorem rule_e0158d0e7f7b_22 (e : Evidence) :
    review check_e0158d0e7f7b_22 e = outcome check_e0158d0e7f7b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0158d0e7f7b_22.context = .yes ∧ e.party check_e0158d0e7f7b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0158d0e7f7b_22.action = .yes ∧ qualification check_e0158d0e7f7b_22 e = .yes :=
  review_iff check_e0158d0e7f7b_22 e
example : tests check_e0158d0e7f7b_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第三十二条（节选）　工会经费主要用于为职工服务和工会活动，不得以企业名义用于改善劳动条件，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7f8c9d6542a0_32 : Rule :=
  ⟨"工会经费主要用于为职工服务和工会活动，", "本分句依上下文确定的适用主体", "", "以企业名义用于改善劳动条件", .ban⟩
theorem rule_7f8c9d6542a0_32 (e : Evidence) :
    review check_7f8c9d6542a0_32 e = outcome check_7f8c9d6542a0_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f8c9d6542a0_32.context = .yes ∧ e.party check_7f8c9d6542a0_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f8c9d6542a0_32.action = .yes ∧ qualification check_7f8c9d6542a0_32 e = .yes :=
  review_iff check_7f8c9d6542a0_32 e
example : tests check_7f8c9d6542a0_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第九条（节选）　各级人民政府及其有关部门和单位应当依法平等对待各类市场主体，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dbcf27b4b922_9 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府及其有关部门和单位", "依法", "平等对待各类市场主体", .duty⟩
theorem rule_dbcf27b4b922_9 (e : Evidence) :
    review check_dbcf27b4b922_9 e = outcome check_dbcf27b4b922_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbcf27b4b922_9.context = .yes ∧ e.party check_dbcf27b4b922_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbcf27b4b922_9.action = .yes ∧ qualification check_dbcf27b4b922_9 e = .yes :=
  review_iff check_dbcf27b4b922_9 e
example : tests check_dbcf27b4b922_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第十六条（节选）　研发机构、高等院校对其持有的科技成果，享有处分权、使用权、收益权，可以自主决定采用转让、许可或者作价投资等方式实施转化，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_063ba18f75c9_16 : Rule :=
  ⟨"研发机构、高等院校对其持有的科技成果，享有处分权、使用权、收益权，", "本分句依上下文确定的适用主体", "", "自主决定采用转让、许可或者作价投资等方式实施转化", .choice⟩
theorem rule_063ba18f75c9_16 (e : Evidence) :
    review check_063ba18f75c9_16 e = outcome check_063ba18f75c9_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_063ba18f75c9_16.context = .yes ∧ e.party check_063ba18f75c9_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_063ba18f75c9_16.action = .yes ∧ qualification check_063ba18f75c9_16 e = .yes :=
  review_iff check_063ba18f75c9_16 e
example : tests check_063ba18f75c9_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第十七条（节选）　开展前款工作依法需要具备相应资质的，应当取得相应资质。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_78a7762085a8_17 : Rule :=
  ⟨"开展前款工作依法需要具备相应资质的，", "本分句依上下文确定的适用主体", "", "取得相应资质", .duty⟩
theorem rule_78a7762085a8_17 (e : Evidence) :
    review check_78a7762085a8_17 e = outcome check_78a7762085a8_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_78a7762085a8_17.context = .yes ∧ e.party check_78a7762085a8_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78a7762085a8_17.action = .yes ∧ qualification check_78a7762085a8_17 e = .yes :=
  review_iff check_78a7762085a8_17 e
example : tests check_78a7762085a8_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第十六条（节选）　村道建设项目的招标可以由乡（镇）人民政府组织或者委托有相应资质的招标代理机构办理，县（市、区）人民政府交通运输主管部门对该活动履行监督职责。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d68e3d3cfcfe_16 : Rule :=
  ⟨"村道建设项目的招标", "本分句依上下文确定的适用主体", "", "由乡（镇）人民政府组织或者委托有相应资质的招标代理机构办理，县（市、区）人民政府交通运输主管部门对该活动履行监督职责", .choice⟩
theorem rule_d68e3d3cfcfe_16 (e : Evidence) :
    review check_d68e3d3cfcfe_16 e = outcome check_d68e3d3cfcfe_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d68e3d3cfcfe_16.context = .yes ∧ e.party check_d68e3d3cfcfe_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d68e3d3cfcfe_16.action = .yes ∧ qualification check_d68e3d3cfcfe_16 e = .yes :=
  review_iff check_d68e3d3cfcfe_16 e
example : tests check_d68e3d3cfcfe_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第十七条（节选）　受威胁区所在地的人民政府应当组织有关单位和个人采取紧急预防措施，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_423421a802a5_17 : Rule :=
  ⟨"本条适用范围与共同条件", "受威胁区所在地的人民政府", "", "组织有关单位和个人采取紧急预防措施", .duty⟩
theorem rule_423421a802a5_17 (e : Evidence) :
    review check_423421a802a5_17 e = outcome check_423421a802a5_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_423421a802a5_17.context = .yes ∧ e.party check_423421a802a5_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_423421a802a5_17.action = .yes ∧ qualification check_423421a802a5_17 e = .yes :=
  review_iff check_423421a802a5_17 e
example : tests check_423421a802a5_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第三十条（节选）　医疗保险定点医疗机构应当设置基本医疗保险管理部门，配备管理人员，履行医疗保险服务协议，遵循基本医疗保险结算程序，使用由财政和税务部门规定的收费票据或者发票，向医疗保险经办机构提供审核医疗费用所需的全部诊治资料及账目清单，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_eb51bd8a8dac_30 : Rule :=
  ⟨"本条适用范围与共同条件", "医疗保险定点医疗机构", "", "设置基本医疗保险管理部门，配备管理人员，履行医疗保险服务协议，遵循基本医疗保险结算程序，使用由财政和税务部门规定的收费票据或者发票，向医疗保险经办机构提供审核医疗费用所需的全部诊治资料及账目清单", .duty⟩
theorem rule_eb51bd8a8dac_30 (e : Evidence) :
    review check_eb51bd8a8dac_30 e = outcome check_eb51bd8a8dac_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb51bd8a8dac_30.context = .yes ∧ e.party check_eb51bd8a8dac_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb51bd8a8dac_30.action = .yes ∧ qualification check_eb51bd8a8dac_30 e = .yes :=
  review_iff check_eb51bd8a8dac_30 e
example : tests check_eb51bd8a8dac_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第四十五条（节选）　选民对于代表候选人可以表示赞成，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dbd3652ddcc7_45 : Rule :=
  ⟨"选民对于代表候选人", "本分句依上下文确定的适用主体", "", "表示赞成", .choice⟩
theorem rule_dbd3652ddcc7_45 (e : Evidence) :
    review check_dbd3652ddcc7_45 e = outcome check_dbd3652ddcc7_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbd3652ddcc7_45.context = .yes ∧ e.party check_dbd3652ddcc7_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbd3652ddcc7_45.action = .yes ∧ qualification check_dbd3652ddcc7_45 e = .yes :=
  review_iff check_dbd3652ddcc7_45 e
example : tests check_dbd3652ddcc7_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第十九条（节选）　代表参加本级人民代表大会表决，可以表示赞成，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_45c62a798ac7_19 : Rule :=
  ⟨"代表参加本级人民代表大会表决，", "本分句依上下文确定的适用主体", "", "表示赞成", .choice⟩
theorem rule_45c62a798ac7_19 (e : Evidence) :
    review check_45c62a798ac7_19 e = outcome check_45c62a798ac7_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_45c62a798ac7_19.context = .yes ∧ e.party check_45c62a798ac7_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45c62a798ac7_19.action = .yes ∧ qualification check_45c62a798ac7_19 e = .yes :=
  review_iff check_45c62a798ac7_19 e
example : tests check_45c62a798ac7_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第八条（节选）　任何组织或者个人发现不利于未成年人身心健康或者侵犯未成年人合法权益的情形，都有权劝阻、制止或者向公安、民政、教育等有关部门提出检举、控告，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_56303d26da9f_8 : Rule :=
  ⟨"任何组织或者个人发现不利于未成年人身心健康或者侵犯未成年人合法权益的情形，都", "本分句依上下文确定的适用主体", "", "劝阻、制止或者向公安、民政、教育等有关部门提出检举、控告", .right⟩
theorem rule_56303d26da9f_8 (e : Evidence) :
    review check_56303d26da9f_8 e = outcome check_56303d26da9f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_56303d26da9f_8.context = .yes ∧ e.party check_56303d26da9f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56303d26da9f_8.action = .yes ∧ qualification check_56303d26da9f_8 e = .yes :=
  review_iff check_56303d26da9f_8 e
example : tests check_56303d26da9f_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第三十七条（节选）　村民委员会、村民会议或者村民代表会议讨论决定与前款规定的单位有关的事项，应当与其协商。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_338b9f9fd12f_37 : Rule :=
  ⟨"村民委员会、村民会议或者村民代表会议讨论决定与前款规定的单位有关的事项，", "本分句依上下文确定的适用主体", "", "与其协商", .duty⟩
theorem rule_338b9f9fd12f_37 (e : Evidence) :
    review check_338b9f9fd12f_37 e = outcome check_338b9f9fd12f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_338b9f9fd12f_37.context = .yes ∧ e.party check_338b9f9fd12f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_338b9f9fd12f_37.action = .yes ∧ qualification check_338b9f9fd12f_37 e = .yes :=
  review_iff check_338b9f9fd12f_37 e
example : tests check_338b9f9fd12f_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第十六条（节选）　未成年人的父母或者其他监护人不得因性别、身体状况、智力等歧视未成年人，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d0a85bb772f3_16 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "因性别、身体状况、智力等歧视未成年人", .ban⟩
theorem rule_d0a85bb772f3_16 (e : Evidence) :
    review check_d0a85bb772f3_16 e = outcome check_d0a85bb772f3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0a85bb772f3_16.context = .yes ∧ e.party check_d0a85bb772f3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0a85bb772f3_16.action = .yes ∧ qualification check_d0a85bb772f3_16 e = .yes :=
  review_iff check_d0a85bb772f3_16 e
example : tests check_d0a85bb772f3_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第四十二条（节选）　公安机关、人民检察院、人民法院可以会同教育行政部门、妇女联合会和其他有关单位督促前款受到训诫或者接受家庭教育指导的未成年人的父母或者其他监护人依法履行家庭教育责任，并进行跟踪回访。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d0a85bb772f3_42 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、人民检察院、人民法院", "", "会同教育行政部门、妇女联合会和其他有关单位督促前款受到训诫或者接受家庭教育指导的未成年人的父母或者其他监护人依法履行家庭教育责任，并进行跟踪回访", .choice⟩
theorem rule_d0a85bb772f3_42 (e : Evidence) :
    review check_d0a85bb772f3_42 e = outcome check_d0a85bb772f3_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0a85bb772f3_42.context = .yes ∧ e.party check_d0a85bb772f3_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0a85bb772f3_42.action = .yes ∧ qualification check_d0a85bb772f3_42 e = .yes :=
  review_iff check_d0a85bb772f3_42 e
example : tests check_d0a85bb772f3_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第十三条（节选）　工会劳动法律监督员应当公正守法，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b1b055269ebd_13 : Rule :=
  ⟨"工会劳动法律监督员", "本分句依上下文确定的适用主体", "", "公正守法", .duty⟩
theorem rule_b1b055269ebd_13 (e : Evidence) :
    review check_b1b055269ebd_13 e = outcome check_b1b055269ebd_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1b055269ebd_13.context = .yes ∧ e.party check_b1b055269ebd_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1b055269ebd_13.action = .yes ∧ qualification check_b1b055269ebd_13 e = .yes :=
  review_iff check_b1b055269ebd_13 e
example : tests check_b1b055269ebd_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第二十四条（节选）　职工申请仲裁、提起诉讼时需要使用工会实施劳动法律监督获取的有关资料的，在不违反保密等规定的前提下，工会应当向职工提供。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b1b055269ebd_24 : Rule :=
  ⟨"职工申请仲裁、提起诉讼时需要使用工会实施劳动法律监督获取的有关资料的，在不违反保密等规定的前提下，工会", "本分句依上下文确定的适用主体", "", "向职工提供", .duty⟩
theorem rule_b1b055269ebd_24 (e : Evidence) :
    review check_b1b055269ebd_24 e = outcome check_b1b055269ebd_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1b055269ebd_24.context = .yes ∧ e.party check_b1b055269ebd_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1b055269ebd_24.action = .yes ∧ qualification check_b1b055269ebd_24 e = .yes :=
  review_iff check_b1b055269ebd_24 e
example : tests check_b1b055269ebd_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第十六条（节选）　发包方或其代理人，可以将一个建设工程发包给一个总承包单位，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5ef6de54a6c4_16 : Rule :=
  ⟨"发包方或其代理人，", "本分句依上下文确定的适用主体", "", "将一个建设工程发包给一个总承包单位", .choice⟩
theorem rule_5ef6de54a6c4_16 (e : Evidence) :
    review check_5ef6de54a6c4_16 e = outcome check_5ef6de54a6c4_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ef6de54a6c4_16.context = .yes ∧ e.party check_5ef6de54a6c4_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ef6de54a6c4_16.action = .yes ∧ qualification check_5ef6de54a6c4_16 e = .yes :=
  review_iff check_5ef6de54a6c4_16 e
example : tests check_5ef6de54a6c4_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第四十三条（节选）　建设、勘察设计、地震安全性评价单位及施工图审查机构及其工作人员，对有关部门的检查、调查取证，应当予以配合，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6f45621a6835_43 : Rule :=
  ⟨"建设、勘察设计、地震安全性评价单位及施工图审查机构及其工作人员，对有关部门的检查、调查取证，", "本分句依上下文确定的适用主体", "", "予以配合", .duty⟩
theorem rule_6f45621a6835_43 (e : Evidence) :
    review check_6f45621a6835_43 e = outcome check_6f45621a6835_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f45621a6835_43.context = .yes ∧ e.party check_6f45621a6835_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f45621a6835_43.action = .yes ∧ qualification check_6f45621a6835_43 e = .yes :=
  review_iff check_6f45621a6835_43 e
example : tests check_6f45621a6835_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第五条（节选）　任何单位和个人对保护区都有保护的义务，并有权对破坏保护区生态环境、伤害黑颈鹤及其他野生动物等行为进行制止、检举和控告。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_073a43434952_5 : Rule :=
  ⟨"任何单位和个人对保护区都有保护的义务，并", "本分句依上下文确定的适用主体", "", "对破坏保护区生态环境、伤害黑颈鹤及其他野生动物等行为进行制止、检举和控告", .right⟩
theorem rule_073a43434952_5 (e : Evidence) :
    review check_073a43434952_5 e = outcome check_073a43434952_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_073a43434952_5.context = .yes ∧ e.party check_073a43434952_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_073a43434952_5.action = .yes ∧ qualification check_073a43434952_5 e = .yes :=
  review_iff check_073a43434952_5 e
example : tests check_073a43434952_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第十八条（节选）　经营者应当为消费者提供安全的消费环境，对可能危及人身、财产安全的场所或者经营项目，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_213c6e873c81_18 : Rule :=
  ⟨"本条适用范围与共同条件", "经营者", "", "为消费者提供安全的消费环境，对可能危及人身、财产安全的场所或者经营项目", .duty⟩
theorem rule_213c6e873c81_18 (e : Evidence) :
    review check_213c6e873c81_18 e = outcome check_213c6e873c81_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_213c6e873c81_18.context = .yes ∧ e.party check_213c6e873c81_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_213c6e873c81_18.action = .yes ∧ qualification check_213c6e873c81_18 e = .yes :=
  review_iff check_213c6e873c81_18 e
example : tests check_213c6e873c81_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第四十九条（节选）　行政部门和其他单位违反法律、法规规定，侵犯消费者自主选择商品或者服务的合法权益，消费者有权拒绝或者向人民法院提起诉讼。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_213c6e873c81_49 : Rule :=
  ⟨"行政部门和其他单位违反法律、法规规定，侵犯消费者自主选择商品或者服务的合法权益，消费者", "本分句依上下文确定的适用主体", "", "拒绝或者向人民法院提起诉讼", .right⟩
theorem rule_213c6e873c81_49 (e : Evidence) :
    review check_213c6e873c81_49 e = outcome check_213c6e873c81_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_213c6e873c81_49.context = .yes ∧ e.party check_213c6e873c81_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_213c6e873c81_49.action = .yes ∧ qualification check_213c6e873c81_49 e = .yes :=
  review_iff check_213c6e873c81_49 e
example : tests check_213c6e873c81_49 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第八条（节选）　少数民族聚居的地方在不违反法律法规的情况下可以按照少数民族风俗习惯开展矛盾纠纷化解工作。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_107e7062defb_8 : Rule :=
  ⟨"少数民族聚居的地方在不违反法律法规的情况下", "本分句依上下文确定的适用主体", "", "按照少数民族风俗习惯开展矛盾纠纷化解工作", .choice⟩
theorem rule_107e7062defb_8 (e : Evidence) :
    review check_107e7062defb_8 e = outcome check_107e7062defb_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_107e7062defb_8.context = .yes ∧ e.party check_107e7062defb_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_107e7062defb_8.action = .yes ∧ qualification check_107e7062defb_8 e = .yes :=
  review_iff check_107e7062defb_8 e
example : tests check_107e7062defb_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第四十条（节选）　自愿戒毒的人员可以到设有专门区域的公立医院、戒毒医疗机构、戒毒康复场所或者强制隔离戒毒所接受戒毒治疗，并签订和履行自愿戒毒协议。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0b7bf317dc4a_40 : Rule :=
  ⟨"本条适用范围与共同条件", "自愿戒毒的人员", "", "到设有专门区域的公立医院、戒毒医疗机构、戒毒康复场所或者强制隔离戒毒所接受戒毒治疗，并签订和履行自愿戒毒协议", .choice⟩
theorem rule_0b7bf317dc4a_40 (e : Evidence) :
    review check_0b7bf317dc4a_40 e = outcome check_0b7bf317dc4a_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7bf317dc4a_40.context = .yes ∧ e.party check_0b7bf317dc4a_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7bf317dc4a_40.action = .yes ∧ qualification check_0b7bf317dc4a_40 e = .yes :=
  review_iff check_0b7bf317dc4a_40 e
example : tests check_0b7bf317dc4a_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第十七条（节选）　用材林、经济林、薪炭林及其林地使用权可以依法转让，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7b28f62dd237_17 : Rule :=
  ⟨"用材林、经济林、薪炭林及其林地使用权", "本分句依上下文确定的适用主体", "", "依法转让", .choice⟩
theorem rule_7b28f62dd237_17 (e : Evidence) :
    review check_7b28f62dd237_17 e = outcome check_7b28f62dd237_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b28f62dd237_17.context = .yes ∧ e.party check_7b28f62dd237_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b28f62dd237_17.action = .yes ∧ qualification check_7b28f62dd237_17 e = .yes :=
  review_iff check_7b28f62dd237_17 e
example : tests check_7b28f62dd237_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第二十条（节选）　相同、相关行业经济组织和个人承认协会章程，自愿申请并经行业协会同意，可以成为该协会会员，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a92ef30ec1ab_20 : Rule :=
  ⟨"相同、相关行业经济组织和个人承认协会章程，自愿申请并经行业协会同意，", "本分句依上下文确定的适用主体", "", "成为该协会会员", .choice⟩
theorem rule_a92ef30ec1ab_20 (e : Evidence) :
    review check_a92ef30ec1ab_20 e = outcome check_a92ef30ec1ab_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a92ef30ec1ab_20.context = .yes ∧ e.party check_a92ef30ec1ab_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a92ef30ec1ab_20.action = .yes ∧ qualification check_a92ef30ec1ab_20 e = .yes :=
  review_iff check_a92ef30ec1ab_20 e
example : tests check_a92ef30ec1ab_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省补选省、自治州、设区的市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761ecdb187afa
原文节选
第五条（节选）　也可以同应选代表的名额相等。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e154f41831cd_5 : Rule :=
  ⟨"也", "本分句依上下文确定的适用主体", "", "同应选代表的名额相等", .choice⟩
theorem rule_e154f41831cd_5 (e : Evidence) :
    review check_e154f41831cd_5 e = outcome check_e154f41831cd_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e154f41831cd_5.context = .yes ∧ e.party check_e154f41831cd_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e154f41831cd_5.action = .yes ∧ qualification check_e154f41831cd_5 e = .yes :=
  review_iff check_e154f41831cd_5 e
example : tests check_e154f41831cd_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第十条（节选）　实施前款规定的行为，向外事部门咨询的，外事部门应当给予指导和帮助；
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7c834a18e29e_10 : Rule :=
  ⟨"实施前款规定的行为，向外事部门咨询的", "外事部门", "", "给予指导和帮助", .duty⟩
theorem rule_7c834a18e29e_10 (e : Evidence) :
    review check_7c834a18e29e_10 e = outcome check_7c834a18e29e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c834a18e29e_10.context = .yes ∧ e.party check_7c834a18e29e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c834a18e29e_10.action = .yes ∧ qualification check_7c834a18e29e_10 e = .yes :=
  review_iff check_7c834a18e29e_10 e
example : tests check_7c834a18e29e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第二十六条（节选）　风景名胜区内的水源、水体应当严加保护，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4527826d65d0_26 : Rule :=
  ⟨"风景名胜区内的水源、水体", "本分句依上下文确定的适用主体", "", "严加保护", .duty⟩
theorem rule_4527826d65d0_26 (e : Evidence) :
    review check_4527826d65d0_26 e = outcome check_4527826d65d0_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_4527826d65d0_26.context = .yes ∧ e.party check_4527826d65d0_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4527826d65d0_26.action = .yes ∧ qualification check_4527826d65d0_26 e = .yes :=
  review_iff check_4527826d65d0_26 e
example : tests check_4527826d65d0_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
