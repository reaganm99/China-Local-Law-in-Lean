import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第十二条（节选）　申请材料不齐全或者不符合法定形式的，应当当场书面告知申请人不予受理并一次性书面告知申请人需要补正的材料。
分句条件义务
-/
def check_7def60b050f4_12 : Branch := ⟨.d, "申请材料不齐全或者不符合法定形式的", "", "当场书面告知申请人不予受理并一次性书面告知申请人需要补正的材料", ""⟩
theorem rule_7def60b050f4_12 (e) :
    evaluate check_7def60b050f4_12 e = .opposed ↔ Violated check_7def60b050f4_12 e :=
  conflict_iff _ _
example : tests check_7def60b050f4_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第二十条（节选）　建设单位已经办理配套公共服务设施首次登记的，应当与接收单位共同申请办理转移登记；
分句条件义务
-/
def check_7def60b050f4_20 : Branch := ⟨.d, "建设单位已经办理配套公共服务设施首次登记的", "", "与接收单位共同申请办理转移登记", ""⟩
theorem rule_7def60b050f4_20 (e) :
    evaluate check_7def60b050f4_20 e = .opposed ↔ Violated check_7def60b050f4_20 e :=
  conflict_iff _ _
example : tests check_7def60b050f4_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第二十六条（节选）　在办理转移、变更、抵押登记时，应当审查截至登记时点的海域使用金是否已缴齐。
分句条件义务
-/
def check_7def60b050f4_26 : Branch := ⟨.d, "在办理转移、变更、抵押登记时", "", "审查截至登记时点的海域使用金是否已缴齐", ""⟩
theorem rule_7def60b050f4_26 (e) :
    evaluate check_7def60b050f4_26 e = .opposed ↔ Violated check_7def60b050f4_26 e :=
  conflict_iff _ _
example : tests check_7def60b050f4_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文节选
第二十一条（节选）　中小学生发现自己存在心理行为问题且有意愿接受心理咨询或者就诊的，父母或者其他监护人应当支持，不得阻拦。
条件下的义务与禁止
-/
def check_bdab1d75184a_21 : Branch := ⟨.db, "中小学生发现自己存在心理行为问题且有意愿接受心理咨询或者就诊的", "父母或者其他监护人", "支持", "阻拦"⟩
theorem rule_bdab1d75184a_21 (e) :
    evaluate check_bdab1d75184a_21 e = .opposed ↔ Violated check_bdab1d75184a_21 e :=
  conflict_iff _ _
example : tests check_bdab1d75184a_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第二十九条（节选）　需要暂时调整或者停止适用本市政府规章的，市人民政府应当及时作出决定。
分句条件义务
-/
def check_4c678874e1e1_29 : Branch := ⟨.d, "需要暂时调整或者停止适用本市政府规章的", "市人民政府", "及时作出决定", ""⟩
theorem rule_4c678874e1e1_29 (e) :
    evaluate check_4c678874e1e1_29 e = .opposed ↔ Violated check_4c678874e1e1_29 e :=
  conflict_iff _ _
example : tests check_4c678874e1e1_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文节选
第十一条（节选）　人才中介机构应当公开服务内容和程序，不得提供虚假信息和以招用人才为名谋取不正当利益。
义务与禁止
-/
def check_ae28ce52073e_11 : Branch := ⟨.db, "", "人才中介机构", "公开服务内容和程序", "提供虚假信息和以招用人才为名谋取不正当利益"⟩
theorem rule_ae28ce52073e_11 (e) :
    evaluate check_ae28ce52073e_11 e = .opposed ↔ Violated check_ae28ce52073e_11 e :=
  conflict_iff _ _
example : tests check_ae28ce52073e_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第六条（节选）　代表大会举行会议时，代表联络工作机构应当在主席团决定的提交议案的截止时间之前，将代表议案转交大会秘书处议案工作机构。
分句条件义务
-/
def check_9fcdfb0695fa_6 : Branch := ⟨.d, "代表大会举行会议时", "代表联络工作机构", "在主席团决定的提交议案的截止时间之前，将代表议案转交大会秘书处议案工作机构", ""⟩
theorem rule_9fcdfb0695fa_6 (e) :
    evaluate check_9fcdfb0695fa_6 e = .opposed ↔ Violated check_9fcdfb0695fa_6 e :=
  conflict_iff _ _
example : tests check_9fcdfb0695fa_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文节选
第三十五条（节选）　依法认定为保密工程的，应当按照国家关于保密工程的有关规定确定发包方式；
分句条件义务
-/
def check_12a0c7c9fe66_35 : Branch := ⟨.d, "依法认定为保密工程的", "", "按照国家关于保密工程的有关规定确定发包方式", ""⟩
theorem rule_12a0c7c9fe66_35 (e) :
    evaluate check_12a0c7c9fe66_35 e = .opposed ↔ Violated check_12a0c7c9fe66_35 e :=
  conflict_iff _ _
example : tests check_12a0c7c9fe66_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市人民防空管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfedd039d49f6
原文节选
第五十三条（节选）　任何单位或者个人不得占用或者干扰人民防空专用频率，不得使用与人民防空通信、警报相混同的音响信号。
两项禁止
-/
def check_12a0c7c9fe66_53 : Branch := ⟨.bb, "", "任何单位或者个人", "占用或者干扰人民防空专用频率", "使用与人民防空通信、警报相混同的音响信号"⟩
theorem rule_12a0c7c9fe66_53 (e) :
    evaluate check_12a0c7c9fe66_53 e = .opposed ↔ Violated check_12a0c7c9fe66_53 e :=
  conflict_iff _ _
example : tests check_12a0c7c9fe66_53 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第五十二条（节选）　机关、事业单位应当履行向市场主体依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由拒绝履行、不完全履行或者迟延履行。
义务与禁止
-/
def check_0b518ae15e59_52 : Branch := ⟨.db, "", "机关、事业单位", "履行向市场主体依法作出的政策承诺以及依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由拒绝履行、不完全履行或者迟延履行"⟩
theorem rule_0b518ae15e59_52 (e) :
    evaluate check_0b518ae15e59_52 e = .opposed ↔ Violated check_0b518ae15e59_52 e :=
  conflict_iff _ _
example : tests check_0b518ae15e59_52 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第十八条（节选）　经批准建设但可能影响公共供水设施安全的，建设单位和施工单位应当在作业前三个工作日会同所在地供水单位商定相应的保护措施，并组织实施。
条件下的两项义务
-/
def check_4e2181b9fd90_18 : Branch := ⟨.dd, "经批准建设但可能影响公共供水设施安全的", "建设单位和施工单位", "在作业前三个工作日会同所在地供水单位商定相应的保护措施", "组织实施"⟩
theorem rule_4e2181b9fd90_18 (e) :
    evaluate check_4e2181b9fd90_18 e = .opposed ↔ Violated check_4e2181b9fd90_18 e :=
  conflict_iff _ _
example : tests check_4e2181b9fd90_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第五十九条（节选）　实行临时接管时，应当对供水单位的财产进行保护，并建立相关的财务管理制度。
条件下的两项义务
-/
def check_4e2181b9fd90_59 : Branch := ⟨.dd, "实行临时接管时", "", "对供水单位的财产进行保护", "建立相关的财务管理制度"⟩
theorem rule_4e2181b9fd90_59 (e) :
    evaluate check_4e2181b9fd90_59 e = .opposed ↔ Violated check_4e2181b9fd90_59 e :=
  conflict_iff _ _
example : tests check_4e2181b9fd90_59 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第二十五条（节选）　任何单位和个人不得损坏、封堵配电房等供电设施的检修通道，不得阻挠检修。
两项禁止
-/
def check_29dd1a75d8ad_25 : Branch := ⟨.bb, "", "任何单位和个人", "损坏、封堵配电房等供电设施的检修通道", "阻挠检修"⟩
theorem rule_29dd1a75d8ad_25 (e) :
    evaluate check_29dd1a75d8ad_25 e = .opposed ↔ Violated check_29dd1a75d8ad_25 e :=
  conflict_iff _ _
example : tests check_29dd1a75d8ad_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第二十八条（节选）　电动汽车充换电设施、通信基站等新型用电设施申请接入电网的，供电企业应当按照相关规定予以办理，不得拖延或者拒绝。
条件下的义务与禁止
-/
def check_29dd1a75d8ad_28 : Branch := ⟨.db, "电动汽车充换电设施、通信基站等新型用电设施申请接入电网的", "供电企业", "按照相关规定予以办理", "拖延或者拒绝"⟩
theorem rule_29dd1a75d8ad_28 (e) :
    evaluate check_29dd1a75d8ad_28 e = .opposed ↔ Violated check_29dd1a75d8ad_28 e :=
  conflict_iff _ _
example : tests check_29dd1a75d8ad_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第四十一条（节选）　行政执法主体对行政执法权限、标准等事项产生争议的，应当书面提交同级司法行政部门进行协调；
分句条件义务
-/
def check_d6ee9170b8fc_41 : Branch := ⟨.d, "行政执法主体对行政执法权限、标准等事项产生争议的", "", "书面提交同级司法行政部门进行协调", ""⟩
theorem rule_d6ee9170b8fc_41 (e) :
    evaluate check_d6ee9170b8fc_41 e = .opposed ↔ Violated check_d6ee9170b8fc_41 e :=
  conflict_iff _ _
example : tests check_d6ee9170b8fc_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第十三条（节选）　确有必要作出重大变更的，编制机关应当向原批准机关报告变更的理由，并按照原批准程序重新报批。
条件下的两项义务
-/
def check_ee33a9bef93f_13 : Branch := ⟨.dd, "确有必要作出重大变更的", "编制机关", "向原批准机关报告变更的理由", "按照原批准程序重新报批"⟩
theorem rule_ee33a9bef93f_13 (e) :
    evaluate check_ee33a9bef93f_13 e = .opposed ↔ Violated check_ee33a9bef93f_13 e :=
  conflict_iff _ _
example : tests check_ee33a9bef93f_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第二十四条（节选）　任何组织和个人不得擅自侵占、损坏或者拆除公共体育设施，不得擅自改变公共体育设施的功能、用途。
两项禁止
-/
def check_f8e710213dd4_24 : Branch := ⟨.bb, "", "任何组织和个人", "擅自侵占、损坏或者拆除公共体育设施", "擅自改变公共体育设施的功能、用途"⟩
theorem rule_f8e710213dd4_24 (e) :
    evaluate check_f8e710213dd4_24 e = .opposed ↔ Violated check_f8e710213dd4_24 e :=
  conflict_iff _ _
example : tests check_f8e710213dd4_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第二十九条（节选）　任何单位和个人不得擅自改变配套体育设施的用地性质，不得降低其用地指标或者缩小建设规模。
两项禁止
-/
def check_f8e710213dd4_29 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变配套体育设施的用地性质", "降低其用地指标或者缩小建设规模"⟩
theorem rule_f8e710213dd4_29 (e) :
    evaluate check_f8e710213dd4_29 e = .opposed ↔ Violated check_f8e710213dd4_29 e :=
  conflict_iff _ _
example : tests check_f8e710213dd4_29 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市公共场所外语标识管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e65df1c0e84
原文节选
第七条（节选）　没有相关译写标准的，应当符合外语通常使用习惯和惯例。
分句条件义务
-/
def check_6b5e15663763_7 : Branch := ⟨.d, "没有相关译写标准的", "", "符合外语通常使用习惯和惯例", ""⟩
theorem rule_6b5e15663763_7 (e) :
    evaluate check_6b5e15663763_7 e = .opposed ↔ Violated check_6b5e15663763_7 e :=
  conflict_iff _ _
example : tests check_6b5e15663763_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第十二条（节选）　确需修改的，应当报原审批部门批准。
分句条件义务
-/
def check_7f49e8eb3eca_12 : Branch := ⟨.d, "确需修改的", "", "报原审批部门批准", ""⟩
theorem rule_7f49e8eb3eca_12 (e) :
    evaluate check_7f49e8eb3eca_12 e = .opposed ↔ Violated check_7f49e8eb3eca_12 e :=
  conflict_iff _ _
example : tests check_7f49e8eb3eca_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第二十五条（节选）　临时禁入区域划定后，应当予以公布，并设置犬只禁入标志。
条件下的两项义务
-/
def check_c559b71113f0_25 : Branch := ⟨.dd, "临时禁入区域划定后", "", "予以公布", "设置犬只禁入标志"⟩
theorem rule_c559b71113f0_25 (e) :
    evaluate check_c559b71113f0_25 e = .opposed ↔ Violated check_c559b71113f0_25 e :=
  conflict_iff _ _
example : tests check_c559b71113f0_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第三十八条（节选）　任何单位和个人不得随意抛弃犬只尸体，不得设置坟墓埋葬犬只尸体。
两项禁止
-/
def check_c559b71113f0_38 : Branch := ⟨.bb, "", "任何单位和个人", "随意抛弃犬只尸体", "设置坟墓埋葬犬只尸体"⟩
theorem rule_c559b71113f0_38 (e) :
    evaluate check_c559b71113f0_38 e = .opposed ↔ Violated check_c559b71113f0_38 e :=
  conflict_iff _ _
example : tests check_c559b71113f0_38 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第十九条（节选）　居家社区养老服务组织开展养老服务期间，应当具备与服务内容相适应的场所、设施和人员；
分句条件义务
-/
def check_9082bdd79955_19 : Branch := ⟨.d, "居家社区养老服务组织开展养老服务期间", "", "具备与服务内容相适应的场所、设施和人员", ""⟩
theorem rule_9082bdd79955_19 (e) :
    evaluate check_9082bdd79955_19 e = .opposed ↔ Violated check_9082bdd79955_19 e :=
  conflict_iff _ _
example : tests check_9082bdd79955_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第二十六条（节选）　材料不齐全的，应当指导养老机构补正。
分句条件义务
-/
def check_9082bdd79955_26 : Branch := ⟨.d, "材料不齐全的", "", "指导养老机构补正", ""⟩
theorem rule_9082bdd79955_26 (e) :
    evaluate check_9082bdd79955_26 e = .opposed ↔ Violated check_9082bdd79955_26 e :=
  conflict_iff _ _
example : tests check_9082bdd79955_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第十五条（节选）　劳动行政主管部门会同同级发改委、财政局、国资委、统计局等相关行政管理部门研究制定区域或者行业内企业工资指导线时，应当根据上一统计年度数据，并参考同级三方协商会议的建议。
条件下的两项义务
-/
def check_a711f98c7327_15 : Branch := ⟨.dd, "劳动行政主管部门会同同级发改委、财政局、国资委、统计局等相关行政管理部门研究制定区域或者行业内企业工资指导线时", "", "根据上一统计年度数据", "参考同级三方协商会议的建议"⟩
theorem rule_a711f98c7327_15 (e) :
    evaluate check_a711f98c7327_15 e = .opposed ↔ Violated check_a711f98c7327_15 e :=
  conflict_iff _ _
example : tests check_a711f98c7327_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第八条（节选）　对由南沙新区管理机构直接向省级以上人民政府行政管理部门报请审批的，市人民政府行政管理部门应当提供便利和支持。
分句条件义务
-/
def check_2779f59e98d6_8 : Branch := ⟨.d, "对由南沙新区管理机构直接向省级以上人民政府行政管理部门报请审批的", "市人民政府行政管理部门", "提供便利和支持", ""⟩
theorem rule_2779f59e98d6_8 (e) :
    evaluate check_2779f59e98d6_8 e = .opposed ↔ Violated check_2779f59e98d6_8 e :=
  conflict_iff _ _
example : tests check_2779f59e98d6_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第三十二条（节选）　市规划和自然资源部门在作出规划许可前，应当根据工程具体情况征求文化广电旅游、住房城乡建设或者其他行政管理部门的书面意见，组织专家论证和征求公众意见。
分句条件义务
-/
def check_f9130055c8cc_32 : Branch := ⟨.d, "市规划和自然资源部门在作出规划许可前", "", "根据工程具体情况征求文化广电旅游、住房城乡建设或者其他行政管理部门的书面意见，组织专家论证和征求公众意见", ""⟩
theorem rule_f9130055c8cc_32 (e) :
    evaluate check_f9130055c8cc_32 e = .opposed ↔ Violated check_f9130055c8cc_32 e :=
  conflict_iff _ _
example : tests check_f9130055c8cc_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第四十三条（节选）　历史文化名城保护利用项目与乡村振兴协同实施时，应当按照集约用地原则，统筹安排建设用地指标。
分句条件义务
-/
def check_f9130055c8cc_43 : Branch := ⟨.d, "历史文化名城保护利用项目与乡村振兴协同实施时", "", "按照集约用地原则，统筹安排建设用地指标", ""⟩
theorem rule_f9130055c8cc_43 (e) :
    evaluate check_f9130055c8cc_43 e = .opposed ↔ Violated check_f9130055c8cc_43 e :=
  conflict_iff _ _
example : tests check_f9130055c8cc_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第五十一条（节选）　建设单位或者个人在申请办理建设工程规划许可前，应当按照规定委托具有相应测绘资质的单位放线；
分句条件义务
-/
def check_394abda6a156_51 : Branch := ⟨.d, "建设单位或者个人在申请办理建设工程规划许可前", "", "按照规定委托具有相应测绘资质的单位放线", ""⟩
theorem rule_394abda6a156_51 (e) :
    evaluate check_394abda6a156_51 e = .opposed ↔ Violated check_394abda6a156_51 e :=
  conflict_iff _ _
example : tests check_394abda6a156_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第五十六条（节选）　暂不实施的，应当主要采用原状维修方式。
分句条件义务
-/
def check_394abda6a156_56 : Branch := ⟨.d, "暂不实施的", "", "主要采用原状维修方式", ""⟩
theorem rule_394abda6a156_56 (e) :
    evaluate check_394abda6a156_56 e = .opposed ↔ Violated check_394abda6a156_56 e :=
  conflict_iff _ _
example : tests check_394abda6a156_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第二十四条（节选）　征收集体土地涉及非村民房屋的，应当充分听取意见并对其合法权益予以合理补偿；
分句条件义务
-/
def check_b0f3d1000090_24 : Branch := ⟨.d, "征收集体土地涉及非村民房屋的", "", "充分听取意见并对其合法权益予以合理补偿", ""⟩
theorem rule_b0f3d1000090_24 (e) :
    evaluate check_b0f3d1000090_24 e = .opposed ↔ Violated check_b0f3d1000090_24 e :=
  conflict_iff _ _
example : tests check_b0f3d1000090_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市城市快速路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b95d61047668
原文节选
第十四条（节选）　造成通行车辆损坏、人员伤亡的，应当承担相应的民事责任。
分句条件义务
-/
def check_2697bb2360ec_14 : Branch := ⟨.d, "造成通行车辆损坏、人员伤亡的", "", "承担相应的民事责任", ""⟩
theorem rule_2697bb2360ec_14 (e) :
    evaluate check_2697bb2360ec_14 e = .opposed ↔ Violated check_2697bb2360ec_14 e :=
  conflict_iff _ _
example : tests check_2697bb2360ec_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第二十二条（节选）　违法施工行为纠正后，应当在二十四小时内书面通知供电、供水企业恢复供电、供水。
分句条件义务
-/
def check_cc21165aaf13_22 : Branch := ⟨.d, "违法施工行为纠正后", "", "在二十四小时内书面通知供电、供水企业恢复供电、供水", ""⟩
theorem rule_cc21165aaf13_22 (e) :
    evaluate check_cc21165aaf13_22 e = .opposed ↔ Violated check_cc21165aaf13_22 e :=
  conflict_iff _ _
example : tests check_cc21165aaf13_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第四十条（节选）　发现其不履行执法职责的，应当责令改正或者直接查处。
分句条件义务
-/
def check_cc21165aaf13_40 : Branch := ⟨.d, "发现其不履行执法职责的", "", "责令改正或者直接查处", ""⟩
theorem rule_cc21165aaf13_40 (e) :
    evaluate check_cc21165aaf13_40 e = .opposed ↔ Violated check_cc21165aaf13_40 e :=
  conflict_iff _ _
example : tests check_cc21165aaf13_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第十八条（节选）　城市轨道交通经营单位应当执行政府确定的票价和票价相关政策，不得擅自调整。
义务与禁止
-/
def check_bd6d64d17615_18 : Branch := ⟨.db, "", "城市轨道交通经营单位", "执行政府确定的票价和票价相关政策", "擅自调整"⟩
theorem rule_bd6d64d17615_18 (e) :
    evaluate check_bd6d64d17615_18 e = .opposed ↔ Violated check_bd6d64d17615_18 e :=
  conflict_iff _ _
example : tests check_bd6d64d17615_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第十条（节选）　当事人应当对其提交的申请登记材料实质内容的真实性负责，不得采取隐瞒真实情况或者伪造证件、文件等非法手段骗取登记。
义务与禁止
-/
def check_05334fdfe300_10 : Branch := ⟨.db, "", "当事人", "对其提交的申请登记材料实质内容的真实性负责", "采取隐瞒真实情况或者伪造证件、文件等非法手段骗取登记"⟩
theorem rule_05334fdfe300_10 (e) :
    evaluate check_05334fdfe300_10 e = .opposed ↔ Violated check_05334fdfe300_10 e :=
  conflict_iff _ _
example : tests check_05334fdfe300_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第十二条（节选）　医疗单位因对见义勇为而负伤的人员应当积极抢救和治疗，不得以任何借口推诿、拒绝或者拖延。
义务与禁止
-/
def check_c3c0c3cf606d_12 : Branch := ⟨.db, "", "医疗单位因对见义勇为而负伤的人员", "积极抢救和治疗", "以任何借口推诿、拒绝或者拖延"⟩
theorem rule_c3c0c3cf606d_12 (e) :
    evaluate check_c3c0c3cf606d_12 e = .opposed ↔ Violated check_c3c0c3cf606d_12 e :=
  conflict_iff _ _
example : tests check_c3c0c3cf606d_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第九条（节选）　卫生行政管理部门发现谎报或者瞒报女婴死亡、失踪情况的，应当依法追究有关责任人员的行政责任；
分句条件义务
-/
def check_9b8b8c0ce158_9 : Branch := ⟨.d, "卫生行政管理部门发现谎报或者瞒报女婴死亡、失踪情况的", "", "依法追究有关责任人员的行政责任", ""⟩
theorem rule_9b8b8c0ce158_9 (e) :
    evaluate check_9b8b8c0ce158_9 e = .opposed ↔ Violated check_9b8b8c0ce158_9 e :=
  conflict_iff _ _
example : tests check_9b8b8c0ce158_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第十二条（节选）　工业企业新建、扩建、改建生产工作用房时，应当按照国家有关工业企业设计卫生标准的规定，设计、配备保护女职工的设施。
分句条件义务
-/
def check_9b8b8c0ce158_12 : Branch := ⟨.d, "工业企业新建、扩建、改建生产工作用房时", "", "按照国家有关工业企业设计卫生标准的规定，设计、配备保护女职工的设施", ""⟩
theorem rule_9b8b8c0ce158_12 (e) :
    evaluate check_9b8b8c0ce158_12 e = .opposed ↔ Violated check_9b8b8c0ce158_12 e :=
  conflict_iff _ _
example : tests check_9b8b8c0ce158_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第十三条（节选）　女职工在孕期、产期、哺乳期期间，用人单位不得违法变更其工作岗位或者降低其工资和福利待遇，不得违法解除或者终止劳动合同。
条件下的两项禁止
-/
def check_9b8b8c0ce158_13 : Branch := ⟨.bb, "女职工在孕期、产期、哺乳期期间", "用人单位", "违法变更其工作岗位或者降低其工资和福利待遇", "违法解除或者终止劳动合同"⟩
theorem rule_9b8b8c0ce158_13 (e) :
    evaluate check_9b8b8c0ce158_13 e = .opposed ↔ Violated check_9b8b8c0ce158_13 e :=
  conflict_iff _ _
example : tests check_9b8b8c0ce158_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第三十条（节选）　公安部门接到报警后，应当及时出警；
分句条件义务
-/
def check_9b8b8c0ce158_30 : Branch := ⟨.d, "公安部门接到报警后", "", "及时出警", ""⟩
theorem rule_9b8b8c0ce158_30 (e) :
    evaluate check_9b8b8c0ce158_30 e = .opposed ↔ Violated check_9b8b8c0ce158_30 e :=
  conflict_iff _ _
example : tests check_9b8b8c0ce158_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第十一条（节选）　经普查发现疑似危房的，应当向学校及其主管部门发出房屋使用安全鉴定通知。
分句条件义务
-/
def check_ae4730b3c2da_11 : Branch := ⟨.d, "经普查发现疑似危房的", "", "向学校及其主管部门发出房屋使用安全鉴定通知", ""⟩
theorem rule_ae4730b3c2da_11 (e) :
    evaluate check_ae4730b3c2da_11 e = .opposed ↔ Violated check_ae4730b3c2da_11 e :=
  conflict_iff _ _
example : tests check_ae4730b3c2da_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第十八条（节选）　经告知或者通过其他方式发现在职教职工具有上述情形的，学校应当立即停止其工作，并及时解聘。
条件下的两项义务
-/
def check_ae4730b3c2da_18 : Branch := ⟨.dd, "经告知或者通过其他方式发现在职教职工具有上述情形的", "学校", "立即停止其工作", "及时解聘"⟩
theorem rule_ae4730b3c2da_18 (e) :
    evaluate check_ae4730b3c2da_18 e = .opposed ↔ Violated check_ae4730b3c2da_18 e :=
  conflict_iff _ _
example : tests check_ae4730b3c2da_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第三十二条（节选）　学校应当妥善保管日常教学和管理中获得的教职工、学生及其监护人的个人信息，不得泄露、篡改、出售或者非法向第三方提供。
义务与禁止
-/
def check_ae4730b3c2da_32 : Branch := ⟨.db, "", "学校", "妥善保管日常教学和管理中获得的教职工、学生及其监护人的个人信息", "泄露、篡改、出售或者非法向第三方提供"⟩
theorem rule_ae4730b3c2da_32 (e) :
    evaluate check_ae4730b3c2da_32 e = .opposed ↔ Violated check_ae4730b3c2da_32 e :=
  conflict_iff _ _
example : tests check_ae4730b3c2da_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第三十三条（节选）　学校教职工发现学生有生理或者心理异常情况的，应当给予关注和照顾，并及时通知学生监护人。
条件下的两项义务
-/
def check_ae4730b3c2da_33 : Branch := ⟨.dd, "学校教职工发现学生有生理或者心理异常情况的", "", "给予关注和照顾", "及时通知学生监护人"⟩
theorem rule_ae4730b3c2da_33 (e) :
    evaluate check_ae4730b3c2da_33 e = .opposed ↔ Violated check_ae4730b3c2da_33 e :=
  conflict_iff _ _
example : tests check_ae4730b3c2da_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第三十二条（节选）　生产经营单位应当为从业人员无偿提供足够数量的、符合国家标准或者行业标准的劳动防护用品，不得以货币或者其他物品替代。
义务与禁止
-/
def check_bf01e52da037_32 : Branch := ⟨.db, "", "生产经营单位", "为从业人员无偿提供足够数量的、符合国家标准或者行业标准的劳动防护用品", "以货币或者其他物品替代"⟩
theorem rule_bf01e52da037_32 (e) :
    evaluate check_bf01e52da037_32 e = .opposed ↔ Violated check_bf01e52da037_32 e :=
  conflict_iff _ _
example : tests check_bf01e52da037_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第三十三条（节选）　日最高气温在三十七摄氏度以上的，生产经营单位应当停止中午十二点至下午四点高温时段露天作业；
分句条件义务
-/
def check_bf01e52da037_33 : Branch := ⟨.d, "日最高气温在三十七摄氏度以上的", "生产经营单位", "停止中午十二点至下午四点高温时段露天作业", ""⟩
theorem rule_bf01e52da037_33 (e) :
    evaluate check_bf01e52da037_33 e = .opposed ↔ Violated check_bf01e52da037_33 e :=
  conflict_iff _ _
example : tests check_bf01e52da037_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第三十三条（节选）　宗教教职人员和其他任何人员不得将宗教团体、宗教院校、宗教活动场所的财物据为己有，不得将宗教团体、宗教院校、宗教活动场所资金存入个人银行结算账户。
两项禁止
-/
def check_e73e734fcea9_33 : Branch := ⟨.bb, "", "宗教教职人员和其他任何人员", "将宗教团体、宗教院校、宗教活动场所的财物据为己有", "将宗教团体、宗教院校、宗教活动场所资金存入个人银行结算账户"⟩
theorem rule_e73e734fcea9_33 (e) :
    evaluate check_e73e734fcea9_33 e = .opposed ↔ Violated check_e73e734fcea9_33 e :=
  conflict_iff _ _
example : tests check_e73e734fcea9_33 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第四十二条（节选）　宗教团体、宗教院校、宗教活动场所违反国家安全、国土空间规划、建设、消防、治安管理、出版、文物保护、环境保护等法律、法规规定的，有关部门应当依法查处，宗教事务部门予以配合。
分句条件义务
-/
def check_e73e734fcea9_42 : Branch := ⟨.d, "宗教团体、宗教院校、宗教活动场所违反国家安全、国土空间规划、建设、消防、治安管理、出版、文物保护、环境保护等法律、法规规定的", "有关部门", "依法查处，宗教事务部门予以配合", ""⟩
theorem rule_e73e734fcea9_42 (e) :
    evaluate check_e73e734fcea9_42 e = .opposed ↔ Violated check_e73e734fcea9_42 e :=
  conflict_iff _ _
example : tests check_e73e734fcea9_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第十四条（节选）　从事巡游出租汽车经营的，应当依法取得交通行政主管部门核发的《道路运输经营许可证》《道路运输证》；
分句条件义务
-/
def check_78c65d315673_14 : Branch := ⟨.d, "从事巡游出租汽车经营的", "", "依法取得交通行政主管部门核发的《道路运输经营许可证》《道路运输证》", ""⟩
theorem rule_78c65d315673_14 (e) :
    evaluate check_78c65d315673_14 e = .opposed ↔ Violated check_78c65d315673_14 e :=
  conflict_iff _ _
example : tests check_78c65d315673_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第二十六条（节选）　驾驶员有不按照合理路线或者乘客要求的路线行驶、不按照规定的项目和标准向乘客收费、未经乘客同意加载他人、拒载或者中途终止载客等违法行为的，应当予以教育、整改；
分句条件义务
-/
def check_78c65d315673_26 : Branch := ⟨.d, "驾驶员有不按照合理路线或者乘客要求的路线行驶、不按照规定的项目和标准向乘客收费、未经乘客同意加载他人、拒载或者中途终止载客等违法行为的", "", "予以教育、整改", ""⟩
theorem rule_78c65d315673_26 (e) :
    evaluate check_78c65d315673_26 e = .opposed ↔ Violated check_78c65d315673_26 e :=
  conflict_iff _ _
example : tests check_78c65d315673_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第三十八条（节选）　巡游出租汽车经营者和驾驶员因承担上述政府指令性任务造成经济损失的，交通行政主管部门应当依法给予补偿，所需费用纳入同级政府财政预算。
分句条件义务
-/
def check_78c65d315673_38 : Branch := ⟨.d, "巡游出租汽车经营者和驾驶员因承担上述政府指令性任务造成经济损失的", "交通行政主管部门", "依法给予补偿，所需费用纳入同级政府财政预算", ""⟩
theorem rule_78c65d315673_38 (e) :
    evaluate check_78c65d315673_38 e = .opposed ↔ Violated check_78c65d315673_38 e :=
  conflict_iff _ _
example : tests check_78c65d315673_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第四十四条（节选）　居民应当自觉维护居住区的整洁，不得在屋顶和公共场所堆积垃圾、杂物。
义务与禁止
-/
def check_96bfb17d468d_44 : Branch := ⟨.db, "", "居民", "自觉维护居住区的整洁", "在屋顶和公共场所堆积垃圾、杂物"⟩
theorem rule_96bfb17d468d_44 (e) :
    evaluate check_96bfb17d468d_44 e = .opposed ↔ Violated check_96bfb17d468d_44 e :=
  conflict_iff _ _
example : tests check_96bfb17d468d_44 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第十二条（节选）　市规划自然资源部门在核发建设工程规划许可证时，应当根据规划条件审查配套幼儿园的用地、位置、建设规模等，并将审批结果抄送教育、住房城乡建设部门。
条件下的两项义务
-/
def check_9d783a2744d0_12 : Branch := ⟨.dd, "市规划自然资源部门在核发建设工程规划许可证时", "", "根据规划条件审查配套幼儿园的用地、位置、建设规模等", "将审批结果抄送教育、住房城乡建设部门"⟩
theorem rule_9d783a2744d0_12 (e) :
    evaluate check_9d783a2744d0_12 e = .opposed ↔ Violated check_9d783a2744d0_12 e :=
  conflict_iff _ _
example : tests check_9d783a2744d0_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第十九条（节选）　区教育行政部门应当会同区财政部门制定本行政区域内的幼儿园生均公用经费和公办幼儿园生均财政拨款的标准，且不得低于国家、省、市规定的最低标准。
义务与禁止
-/
def check_9d783a2744d0_19 : Branch := ⟨.db, "", "区教育行政部门", "会同区财政部门制定本行政区域内的幼儿园生均公用经费和公办幼儿园生均财政拨款的标准", "低于国家、省、市规定的最低标准"⟩
theorem rule_9d783a2744d0_19 (e) :
    evaluate check_9d783a2744d0_19 e = .opposed ↔ Violated check_9d783a2744d0_19 e :=
  conflict_iff _ _
example : tests check_9d783a2744d0_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第四十四条（节选）　紧急情况下用药的，应当及时告知监护人用药情况。
分句条件义务
-/
def check_9d783a2744d0_44 : Branch := ⟨.d, "紧急情况下用药的", "", "及时告知监护人用药情况", ""⟩
theorem rule_9d783a2744d0_44 (e) :
    evaluate check_9d783a2744d0_44 e = .opposed ↔ Violated check_9d783a2744d0_44 e :=
  conflict_iff _ _
example : tests check_9d783a2744d0_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第五十一条（节选）　十个工作日内不能办结的，应当及时通过电话、短信、电子邮件、网上公示等方式向投诉、举报人反馈处理进展情况。
分句条件义务
-/
def check_9d783a2744d0_51 : Branch := ⟨.d, "十个工作日内不能办结的", "", "及时通过电话、短信、电子邮件、网上公示等方式向投诉、举报人反馈处理进展情况", ""⟩
theorem rule_9d783a2744d0_51 (e) :
    evaluate check_9d783a2744d0_51 e = .opposed ↔ Violated check_9d783a2744d0_51 e :=
  conflict_iff _ _
example : tests check_9d783a2744d0_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第十二条（节选）　因抢险、救灾等进行紧急施工排放建筑废弃物的，应当在险情、灾情消除后二十四小时内书面报告城市管理综合执法部门，并补办建筑废弃物处置证。
条件下的两项义务
-/
def check_a50098e4f01b_12 : Branch := ⟨.dd, "因抢险、救灾等进行紧急施工排放建筑废弃物的", "", "在险情、灾情消除后二十四小时内书面报告城市管理综合执法部门", "补办建筑废弃物处置证"⟩
theorem rule_a50098e4f01b_12 (e) :
    evaluate check_a50098e4f01b_12 e = .opposed ↔ Violated check_a50098e4f01b_12 e :=
  conflict_iff _ _
example : tests check_a50098e4f01b_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第十一条（节选）　快递企业、快递末端服务设施运营企业在住宅小区、商业楼宇、高等院校、产业园区、交通枢纽等人口密集区域设置快递末端服务设施的，业主、业主委员会、物业管理委员会、物业服务人以及相关管理单位应当予以配合。
分句条件义务
-/
def check_66dcc5a3f5d9_11 : Branch := ⟨.d, "快递企业、快递末端服务设施运营企业在住宅小区、商业楼宇、高等院校、产业园区、交通枢纽等人口密集区域设置快递末端服务设施的", "业主、业主委员会、物业管理委员会、物业服务人以及相关管理单位", "予以配合", ""⟩
theorem rule_66dcc5a3f5d9_11 (e) :
    evaluate check_66dcc5a3f5d9_11 e = .opposed ↔ Violated check_66dcc5a3f5d9_11 e :=
  conflict_iff _ _
example : tests check_66dcc5a3f5d9_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第十七条（节选）　未经许可，任何单位和个人不得经营快递业务。
分句条件禁止
-/
def check_66dcc5a3f5d9_17 : Branch := ⟨.b, "未经许可", "任何单位和个人", "经营快递业务", ""⟩
theorem rule_66dcc5a3f5d9_17 (e) :
    evaluate check_66dcc5a3f5d9_17 e = .opposed ↔ Violated check_66dcc5a3f5d9_17 e :=
  conflict_iff _ _
example : tests check_66dcc5a3f5d9_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第二十一条（节选）　快递企业使用智能快件箱、快递服务站等方式投递快件的，应当事先征得收件人的同意，并告知快件投放的地址、免费保管期限以及超时保管收费标准等信息。
条件下的两项义务
-/
def check_66dcc5a3f5d9_21 : Branch := ⟨.dd, "快递企业使用智能快件箱、快递服务站等方式投递快件的", "", "事先征得收件人的同意", "告知快件投放的地址、免费保管期限以及超时保管收费标准等信息"⟩
theorem rule_66dcc5a3f5d9_21 (e) :
    evaluate check_66dcc5a3f5d9_21 e = .opposed ↔ Violated check_66dcc5a3f5d9_21 e :=
  conflict_iff _ _
example : tests check_66dcc5a3f5d9_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第三十四条（节选）　发现求助人涉嫌骗取捐赠的，应当立即停止发布求助信息，并向公安、民政等有关部门报告。
条件下的两项义务
-/
def check_c057acaf272e_34 : Branch := ⟨.dd, "发现求助人涉嫌骗取捐赠的", "", "立即停止发布求助信息", "向公安、民政等有关部门报告"⟩
theorem rule_c057acaf272e_34 (e) :
    evaluate check_c057acaf272e_34 e = .opposed ↔ Violated check_c057acaf272e_34 e :=
  conflict_iff _ _
example : tests check_c057acaf272e_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第十条（节选）　遇台风、暴雨等极端异常天气的，应当增加巡查频次。
分句条件义务
-/
def check_f9097eda5949_10 : Branch := ⟨.d, "遇台风、暴雨等极端异常天气的", "", "增加巡查频次", ""⟩
theorem rule_f9097eda5949_10 (e) :
    evaluate check_f9097eda5949_10 e = .opposed ↔ Violated check_f9097eda5949_10 e :=
  conflict_iff _ _
example : tests check_f9097eda5949_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第十六条（节选）　依法对自建房进行改建、扩建的，应当经过专业设计和专业施工，并执行相关房屋质量安全强制性标准。
条件下的两项义务
-/
def check_f9097eda5949_16 : Branch := ⟨.dd, "依法对自建房进行改建、扩建的", "", "经过专业设计和专业施工", "执行相关房屋质量安全强制性标准"⟩
theorem rule_f9097eda5949_16 (e) :
    evaluate check_f9097eda5949_16 e = .opposed ↔ Violated check_f9097eda5949_16 e :=
  conflict_iff _ _
example : tests check_f9097eda5949_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第三十五条（节选）　在危险房屋治理结束后，区住房城乡建设行政主管部门应当通知房屋使用安全责任人或者房屋使用人限期迁出临时住房；
分句条件义务
-/
def check_f9097eda5949_35 : Branch := ⟨.d, "在危险房屋治理结束后", "区住房城乡建设行政主管部门", "通知房屋使用安全责任人或者房屋使用人限期迁出临时住房", ""⟩
theorem rule_f9097eda5949_35 (e) :
    evaluate check_f9097eda5949_35 e = .opposed ↔ Violated check_f9097eda5949_35 e :=
  conflict_iff _ _
example : tests check_f9097eda5949_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第三十六条（节选）　余泥经无害化处理后运送至建筑废弃物消纳场处置的，应当符合《广州市建筑废弃物管理条例》有关规定。
分句条件义务
-/
def check_a15888d3b283_36 : Branch := ⟨.d, "余泥经无害化处理后运送至建筑废弃物消纳场处置的", "", "符合《广州市建筑废弃物管理条例》有关规定", ""⟩
theorem rule_a15888d3b283_36 (e) :
    evaluate check_a15888d3b283_36 e = .opposed ↔ Violated check_a15888d3b283_36 e :=
  conflict_iff _ _
example : tests check_a15888d3b283_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第三十二条（节选）　市、区人民政府及其有关部门应当支持民营经济组织依法平等进入重大项目建设、市政基础设施、公共服务和公用事业等领域，不得设置针对性的准入条件。
义务与禁止
-/
def check_74a02a9f1691_32 : Branch := ⟨.db, "", "市、区人民政府及其有关部门", "支持民营经济组织依法平等进入重大项目建设、市政基础设施、公共服务和公用事业等领域", "设置针对性的准入条件"⟩
theorem rule_74a02a9f1691_32 (e) :
    evaluate check_74a02a9f1691_32 e = .opposed ↔ Violated check_74a02a9f1691_32 e :=
  conflict_iff _ _
example : tests check_74a02a9f1691_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第五十三条（节选）　任何组织和个人不得收取进场费、接入费、协调费、分摊费等费用，不得设置不合理的条件。
两项禁止
-/
def check_7fd2a85a6232_53 : Branch := ⟨.bb, "", "任何组织和个人", "收取进场费、接入费、协调费、分摊费等费用", "设置不合理的条件"⟩
theorem rule_7fd2a85a6232_53 (e) :
    evaluate check_7fd2a85a6232_53 e = .opposed ↔ Violated check_7fd2a85a6232_53 e :=
  conflict_iff _ _
example : tests check_7fd2a85a6232_53 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第八条（节选）　已经建成的，应当按照有关规定进行整合。
分句条件义务
-/
def check_97846c2bffa8_8 : Branch := ⟨.d, "已经建成的", "", "按照有关规定进行整合", ""⟩
theorem rule_97846c2bffa8_8 (e) :
    evaluate check_97846c2bffa8_8 e = .opposed ↔ Violated check_97846c2bffa8_8 e :=
  conflict_iff _ _
example : tests check_97846c2bffa8_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第二十六条（节选）　在公布文物保护单位之前，市、区文物行政主管部门应当根据文物保护的职责分工，会同规划行政管理部门划出临时保护范围和临时建设控制地带。
分句条件义务
-/
def check_e055e87aa3da_26 : Branch := ⟨.d, "在公布文物保护单位之前", "市、区文物行政主管部门", "根据文物保护的职责分工，会同规划行政管理部门划出临时保护范围和临时建设控制地带", ""⟩
theorem rule_e055e87aa3da_26 (e) :
    evaluate check_e055e87aa3da_26 e = .opposed ↔ Violated check_e055e87aa3da_26 e :=
  conflict_iff _ _
example : tests check_e055e87aa3da_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第三十一条（节选）　文物行政主管部门在划定文物保护范围和建设控制地带、确定保护控制要求和组织编制文物保护单位的保护规划时，应当组织专家论证，并听取利益相关人的意见和建议。
条件下的两项义务
-/
def check_e055e87aa3da_31 : Branch := ⟨.dd, "文物行政主管部门在划定文物保护范围和建设控制地带、确定保护控制要求和组织编制文物保护单位的保护规划时", "", "组织专家论证", "听取利益相关人的意见和建议"⟩
theorem rule_e055e87aa3da_31 (e) :
    evaluate check_e055e87aa3da_31 e = .opposed ↔ Violated check_e055e87aa3da_31 e :=
  conflict_iff _ _
example : tests check_e055e87aa3da_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第三十二条（节选）　旅游行业、专业协会向行政管理部门反映会员、会员单位诉求或者对扰乱旅游市场秩序的个人和单位提出依法处理建议的，有关行政管理部门应当在收到书面反映或者建议之日起的一个月内，将调查或者处理结果书面回复协会。
分句条件义务
-/
def check_f7b9a5611aae_32 : Branch := ⟨.d, "旅游行业、专业协会向行政管理部门反映会员、会员单位诉求或者对扰乱旅游市场秩序的个人和单位提出依法处理建议的", "有关行政管理部门", "在收到书面反映或者建议之日起的一个月内，将调查或者处理结果书面回复协会", ""⟩
theorem rule_f7b9a5611aae_32 (e) :
    evaluate check_f7b9a5611aae_32 e = .opposed ↔ Violated check_f7b9a5611aae_32 e :=
  conflict_iff _ _
example : tests check_f7b9a5611aae_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第十四条（节选）　市、区人民政府在统筹推进智慧城市基础设施建设时，应当按照资源共享、数据共用的原则，同步建设智能化路侧基础设施或者预留通信、供电、杆件等车路协同基础设施建设条件。
分句条件义务
-/
def check_892ede9c75cb_14 : Branch := ⟨.d, "市、区人民政府在统筹推进智慧城市基础设施建设时", "", "按照资源共享、数据共用的原则，同步建设智能化路侧基础设施或者预留通信、供电、杆件等车路协同基础设施建设条件", ""⟩
theorem rule_892ede9c75cb_14 (e) :
    evaluate check_892ede9c75cb_14 e = .opposed ↔ Violated check_892ede9c75cb_14 e :=
  conflict_iff _ _
example : tests check_892ede9c75cb_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第三十一条（节选）　在智能网联汽车发生或者可能发生危及人身、财产安全的重大故障或者紧急状况时，应当按照智能网联汽车使用主体、驾驶人或者乘客的要求，提供及时、全面的技术支持和救援服务。
分句条件义务
-/
def check_892ede9c75cb_31 : Branch := ⟨.d, "在智能网联汽车发生或者可能发生危及人身、财产安全的重大故障或者紧急状况时", "", "按照智能网联汽车使用主体、驾驶人或者乘客的要求，提供及时、全面的技术支持和救援服务", ""⟩
theorem rule_892ede9c75cb_31 (e) :
    evaluate check_892ede9c75cb_31 e = .opposed ↔ Violated check_892ede9c75cb_31 e :=
  conflict_iff _ _
example : tests check_892ede9c75cb_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第四十二条（节选）　互联网上网服务营业场所经营者应当依法在营业场所入口处设置未成年人禁入标志，不得接纳未成年人进入营业场所。
义务与禁止
-/
def check_d166b0c88325_42 : Branch := ⟨.db, "", "互联网上网服务营业场所经营者", "依法在营业场所入口处设置未成年人禁入标志", "接纳未成年人进入营业场所"⟩
theorem rule_d166b0c88325_42 (e) :
    evaluate check_d166b0c88325_42 e = .opposed ↔ Violated check_d166b0c88325_42 e :=
  conflict_iff _ _
example : tests check_d166b0c88325_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第二十一条（节选）　已购买墓穴、骨灰位的，不得私自买卖。
分句条件禁止
-/
def check_32b2fa54186e_21 : Branch := ⟨.b, "已购买墓穴、骨灰位的", "", "私自买卖", ""⟩
theorem rule_32b2fa54186e_21 (e) :
    evaluate check_32b2fa54186e_21 e = .opposed ↔ Violated check_32b2fa54186e_21 e :=
  conflict_iff _ _
example : tests check_32b2fa54186e_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第二十三条（节选）　未经民政部门同意，公墓、骨灰堂（楼）的经营者不得发布经营性骨灰堂（楼）、公墓广告。
分句条件禁止
-/
def check_32b2fa54186e_23 : Branch := ⟨.b, "未经民政部门同意", "公墓、骨灰堂（楼）的经营者", "发布经营性骨灰堂（楼）、公墓广告", ""⟩
theorem rule_32b2fa54186e_23 (e) :
    evaluate check_32b2fa54186e_23 e = .opposed ↔ Violated check_32b2fa54186e_23 e :=
  conflict_iff _ _
example : tests check_32b2fa54186e_23 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第三十五条（节选）　新建、改建、扩建的建设项目需要配套建设排水设施的，应当根据排水规划采取雨污分流、地表径流控制和雨水综合利用等工程措施，使建设后的地表径流量不超过建设前的地表径流量。
分句条件义务
-/
def check_ec3525720597_35 : Branch := ⟨.d, "新建、改建、扩建的建设项目需要配套建设排水设施的", "", "根据排水规划采取雨污分流、地表径流控制和雨水综合利用等工程措施，使建设后的地表径流量不超过建设前的地表径流量", ""⟩
theorem rule_ec3525720597_35 (e) :
    evaluate check_ec3525720597_35 e = .opposed ↔ Violated check_ec3525720597_35 e :=
  conflict_iff _ _
example : tests check_ec3525720597_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第二十八条（节选）　建筑废弃物水运码头的经营管理人应当加强对建筑废弃物装载作业的监督管理，不得为开底船、未安装行驶及装卸记录仪或者未取得《广州市建筑废弃物处置证》的船舶提供建筑废弃物装载服务。
义务与禁止
-/
def check_d3b001ac09d2_28 : Branch := ⟨.db, "", "建筑废弃物水运码头的经营管理人", "加强对建筑废弃物装载作业的监督管理", "为开底船、未安装行驶及装卸记录仪或者未取得《广州市建筑废弃物处置证》的船舶提供建筑废弃物装载服务"⟩
theorem rule_d3b001ac09d2_28 (e) :
    evaluate check_d3b001ac09d2_28 e = .opposed ↔ Violated check_d3b001ac09d2_28 e :=
  conflict_iff _ _
example : tests check_d3b001ac09d2_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第九条（节选）　市政消火栓建设达不到相关标准和规定要求的，区消防救援机构应当根据灭火救援需要会同区水务部门提出增补建设计划，报区人民政府批准后实施。
分句条件义务
-/
def check_6ed59a425910_9 : Branch := ⟨.d, "市政消火栓建设达不到相关标准和规定要求的", "区消防救援机构", "根据灭火救援需要会同区水务部门提出增补建设计划，报区人民政府批准后实施", ""⟩
theorem rule_6ed59a425910_9 (e) :
    evaluate check_6ed59a425910_9 e = .opposed ↔ Violated check_6ed59a425910_9 e :=
  conflict_iff _ _
example : tests check_6ed59a425910_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第十条（节选）　管理人发现占用、堵塞、封闭消防车道或者妨碍消防车通行行为的，应当及时制止；
分句条件义务
-/
def check_6ed59a425910_10 : Branch := ⟨.d, "管理人发现占用、堵塞、封闭消防车道或者妨碍消防车通行行为的", "", "及时制止", ""⟩
theorem rule_6ed59a425910_10 (e) :
    evaluate check_6ed59a425910_10 e = .opposed ↔ Violated check_6ed59a425910_10 e :=
  conflict_iff _ _
example : tests check_6ed59a425910_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第十六条（节选）　由多家物业服务人管理且相互间不构成隶属关系的，应当分别组建微型消防站；
分句条件义务
-/
def check_6ed59a425910_16 : Branch := ⟨.d, "由多家物业服务人管理且相互间不构成隶属关系的", "", "分别组建微型消防站", ""⟩
theorem rule_6ed59a425910_16 (e) :
    evaluate check_6ed59a425910_16 e = .opposed ↔ Violated check_6ed59a425910_16 e :=
  conflict_iff _ _
example : tests check_6ed59a425910_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第十八条（节选）　出租人或者实际管理人发现违规住人的，应当及时制止；
分句条件义务
-/
def check_6ed59a425910_18 : Branch := ⟨.d, "出租人或者实际管理人发现违规住人的", "", "及时制止", ""⟩
theorem rule_6ed59a425910_18 (e) :
    evaluate check_6ed59a425910_18 e = .opposed ↔ Violated check_6ed59a425910_18 e :=
  conflict_iff _ _
example : tests check_6ed59a425910_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第三十七条（节选）　对不听劝阻的，应当及时向该湿地的行政主管部门或者管护责任单位报告。
分句条件义务
-/
def check_67d15eb20b3b_37 : Branch := ⟨.d, "对不听劝阻的", "", "及时向该湿地的行政主管部门或者管护责任单位报告", ""⟩
theorem rule_67d15eb20b3b_37 (e) :
    evaluate check_67d15eb20b3b_37 e = .opposed ↔ Violated check_67d15eb20b3b_37 e :=
  conflict_iff _ _
example : tests check_67d15eb20b3b_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第四十一条（节选）　被检查单位或者个人应当如实提供相关资料，不得拒绝或者阻碍检查。
义务与禁止
-/
def check_67d15eb20b3b_41 : Branch := ⟨.db, "", "被检查单位或者个人", "如实提供相关资料", "拒绝或者阻碍检查"⟩
theorem rule_67d15eb20b3b_41 (e) :
    evaluate check_67d15eb20b3b_41 e = .opposed ↔ Violated check_67d15eb20b3b_41 e :=
  conflict_iff _ _
example : tests check_67d15eb20b3b_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176219334634cb6
原文节选
第十三条（节选）　经由道路运输烟花爆竹的，应当依法取得公安机关的运输许可，并遵守有关法律法规规定。
条件下的两项义务
-/
def check_f869bbc21598_13 : Branch := ⟨.dd, "经由道路运输烟花爆竹的", "", "依法取得公安机关的运输许可", "遵守有关法律法规规定"⟩
theorem rule_f869bbc21598_13 (e) :
    evaluate check_f869bbc21598_13 e = .opposed ↔ Violated check_f869bbc21598_13 e :=
  conflict_iff _ _
example : tests check_f869bbc21598_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第三十三条（节选）　对存在重大安全隐患且用户拒不整改或者不按照要求整改可能造成安全事故的，燃气经营者应当告知用户、报告燃气管理部门，并按照约定采取中止供气等安全保护措施；
条件下的两项义务
-/
def check_bec106dd19b2_33 : Branch := ⟨.dd, "对存在重大安全隐患且用户拒不整改或者不按照要求整改可能造成安全事故的", "燃气经营者", "告知用户、报告燃气管理部门", "按照约定采取中止供气等安全保护措施"⟩
theorem rule_bec106dd19b2_33 (e) :
    evaluate check_bec106dd19b2_33 e = .opposed ↔ Violated check_bec106dd19b2_33 e :=
  conflict_iff _ _
example : tests check_bec106dd19b2_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第三十六条（节选）　施工单位在施工过程中发现有未查明的燃气设施的，应当立即停止施工，并向建设单位和燃气经营者报告。
条件下的两项义务
-/
def check_bec106dd19b2_36 : Branch := ⟨.dd, "施工单位在施工过程中发现有未查明的燃气设施的", "", "立即停止施工", "向建设单位和燃气经营者报告"⟩
theorem rule_bec106dd19b2_36 (e) :
    evaluate check_bec106dd19b2_36 e = .opposed ↔ Violated check_bec106dd19b2_36 e :=
  conflict_iff _ _
example : tests check_bec106dd19b2_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第四十条（节选）　有关单位和个人应当予以配合，不得以任何理由阻挠或者干扰抢险、抢修。
义务与禁止
-/
def check_bec106dd19b2_40 : Branch := ⟨.db, "", "有关单位和个人", "予以配合", "以任何理由阻挠或者干扰抢险、抢修"⟩
theorem rule_bec106dd19b2_40 (e) :
    evaluate check_bec106dd19b2_40 e = .opposed ↔ Violated check_bec106dd19b2_40 e :=
  conflict_iff _ _
example : tests check_bec106dd19b2_40 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市物业小区电动汽车充电设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d0971010781
原文节选
第六条（节选）　同步建设充电设施的，应当具备智能有序充电功能；
分句条件义务
-/
def check_1fe36ad3fe2d_6 : Branch := ⟨.d, "同步建设充电设施的", "", "具备智能有序充电功能", ""⟩
theorem rule_1fe36ad3fe2d_6 (e) :
    evaluate check_1fe36ad3fe2d_6 e = .opposed ↔ Violated check_1fe36ad3fe2d_6 e :=
  conflict_iff _ _
example : tests check_1fe36ad3fe2d_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市物业小区电动汽车充电设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d0971010781
原文节选
第十一条（节选）　充电设施质保期届满的，应当定期进行安全风险评估。
分句条件义务
-/
def check_1fe36ad3fe2d_11 : Branch := ⟨.d, "充电设施质保期届满的", "", "定期进行安全风险评估", ""⟩
theorem rule_1fe36ad3fe2d_11 (e) :
    evaluate check_1fe36ad3fe2d_11 e = .opposed ↔ Violated check_1fe36ad3fe2d_11 e :=
  conflict_iff _ _
example : tests check_1fe36ad3fe2d_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第十五条（节选）　工程项目竣工后，林业行政主管部门应当按照合同约定和有关技术标准组织验收。
分句条件义务
-/
def check_94541b94951b_15 : Branch := ⟨.d, "工程项目竣工后", "林业行政主管部门", "按照合同约定和有关技术标准组织验收", ""⟩
theorem rule_94541b94951b_15 (e) :
    evaluate check_94541b94951b_15 e = .opposed ↔ Violated check_94541b94951b_15 e :=
  conflict_iff _ _
example : tests check_94541b94951b_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第三十六条（节选）　进行建筑施工作业的，施工单位应当在施工现场显著位置设置公告栏，向周围居民公告项目名称、施工单位名称、施工场所、施工内容和期限、施工污染防治措施、投诉渠道、监督电话等信息。
分句条件义务
-/
def check_369481497de3_36 : Branch := ⟨.d, "进行建筑施工作业的", "施工单位", "在施工现场显著位置设置公告栏，向周围居民公告项目名称、施工单位名称、施工场所、施工内容和期限、施工污染防治措施、投诉渠道、监督电话等信息", ""⟩
theorem rule_369481497de3_36 (e) :
    evaluate check_369481497de3_36 e = .opposed ↔ Violated check_369481497de3_36 e :=
  conflict_iff _ _
example : tests check_369481497de3_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第四十七条（节选）　发现自动监测设备传输数据异常的，应当及时报告生态环境主管部门，并进行检查、修复。
条件下的两项义务
-/
def check_369481497de3_47 : Branch := ⟨.dd, "发现自动监测设备传输数据异常的", "", "及时报告生态环境主管部门", "进行检查、修复"⟩
theorem rule_369481497de3_47 (e) :
    evaluate check_369481497de3_47 e = .opposed ↔ Violated check_369481497de3_47 e :=
  conflict_iff _ _
example : tests check_369481497de3_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第十四条（节选）　产生含油污水的，应当油水分离。
分句条件义务
-/
def check_b0306e9adc9d_14 : Branch := ⟨.d, "产生含油污水的", "", "油水分离", ""⟩
theorem rule_b0306e9adc9d_14 (e) :
    evaluate check_b0306e9adc9d_14 e = .opposed ↔ Violated check_b0306e9adc9d_14 e :=
  conflict_iff _ _
example : tests check_b0306e9adc9d_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第七条（节选）　通过电子商务平台销售的，应当在披露的商品信息中包含强制性产品认证证明。
分句条件义务
-/
def check_4d4de3aad202_7 : Branch := ⟨.d, "通过电子商务平台销售的", "", "在披露的商品信息中包含强制性产品认证证明", ""⟩
theorem rule_4d4de3aad202_7 (e) :
    evaluate check_4d4de3aad202_7 e = .opposed ↔ Violated check_4d4de3aad202_7 e :=
  conflict_iff _ _
example : tests check_4d4de3aad202_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第二十八条（节选）　电动自行车所有人将电动自行车交由他人驾驶的，应当告知驾驶人接受调查、处理。
分句条件义务
-/
def check_4d4de3aad202_28 : Branch := ⟨.d, "电动自行车所有人将电动自行车交由他人驾驶的", "", "告知驾驶人接受调查、处理", ""⟩
theorem rule_4d4de3aad202_28 (e) :
    evaluate check_4d4de3aad202_28 e = .opposed ↔ Violated check_4d4de3aad202_28 e :=
  conflict_iff _ _
example : tests check_4d4de3aad202_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第三十四条（节选）　既有建筑场所已设置电动自行车停放场所的，驾驶人应当将电动自行车停放在停放场所；
分句条件义务
-/
def check_4d4de3aad202_34 : Branch := ⟨.d, "既有建筑场所已设置电动自行车停放场所的", "驾驶人", "将电动自行车停放在停放场所", ""⟩
theorem rule_4d4de3aad202_34 (e) :
    evaluate check_4d4de3aad202_34 e = .opposed ↔ Violated check_4d4de3aad202_34 e :=
  conflict_iff _ _
example : tests check_4d4de3aad202_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第三十八条（节选）　劝阻、制止无效的，应当及时报告镇人民政府、街道办事处或者消防救援机构、公安派出所并协助处理。
分句条件义务
-/
def check_4d4de3aad202_38 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时报告镇人民政府、街道办事处或者消防救援机构、公安派出所并协助处理", ""⟩
theorem rule_4d4de3aad202_38 (e) :
    evaluate check_4d4de3aad202_38 e = .opposed ↔ Violated check_4d4de3aad202_38 e :=
  conflict_iff _ _
example : tests check_4d4de3aad202_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第十四条（节选）　参保人员不得同时参加本统筹地区的职工社会医疗保险和城乡居民社会医疗保险，也不得同时参加本统筹地区和其他统筹地区的社会医疗保险。
两项禁止
-/
def check_c44b958f285e_14 : Branch := ⟨.bb, "", "参保人员", "同时参加本统筹地区的职工社会医疗保险和城乡居民社会医疗保险", "同时参加本统筹地区和其他统筹地区的社会医疗保险"⟩
theorem rule_c44b958f285e_14 (e) :
    evaluate check_c44b958f285e_14 e = .opposed ↔ Violated check_c44b958f285e_14 e :=
  conflict_iff _ _
example : tests check_c44b958f285e_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第三十条（节选）　用人单位欠缴职工社会医疗保险费的，社会保险费征收机构应当要求用人单位及时补缴，并将有关情况通知职工本人。
条件下的两项义务
-/
def check_c44b958f285e_30 : Branch := ⟨.dd, "用人单位欠缴职工社会医疗保险费的", "社会保险费征收机构", "要求用人单位及时补缴", "将有关情况通知职工本人"⟩
theorem rule_c44b958f285e_30 (e) :
    evaluate check_c44b958f285e_30 e = .opposed ↔ Violated check_c44b958f285e_30 e :=
  conflict_iff _ _
example : tests check_c44b958f285e_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第四十四条（节选）　定点医疗机构、定点零售药店、参保人或者其他相关单位、人员应当如实提供有关资料，不得伪造、变造或者隐匿。
义务与禁止
-/
def check_c44b958f285e_44 : Branch := ⟨.db, "", "定点医疗机构、定点零售药店、参保人或者其他相关单位、人员", "如实提供有关资料", "伪造、变造或者隐匿"⟩
theorem rule_c44b958f285e_44 (e) :
    evaluate check_c44b958f285e_44 e = .opposed ↔ Violated check_c44b958f285e_44 e :=
  conflict_iff _ _
example : tests check_c44b958f285e_44 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第五十一条（节选）　市社会保险行政主管部门对社会医疗保险基金的收支和管理情况进行监督检查时，被检查的单位和个人应当如实提供有关资料，不得拒绝检查、谎报或者瞒报情况。
条件下的义务与禁止
-/
def check_c44b958f285e_51 : Branch := ⟨.db, "市社会保险行政主管部门对社会医疗保险基金的收支和管理情况进行监督检查时", "被检查的单位和个人", "如实提供有关资料", "拒绝检查、谎报或者瞒报情况"⟩
theorem rule_c44b958f285e_51 (e) :
    evaluate check_c44b958f285e_51 e = .opposed ↔ Violated check_c44b958f285e_51 e :=
  conflict_iff _ _
example : tests check_c44b958f285e_51 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第二十一条（节选）　不能提供服务的，应当说明原因并记录归档。
分句条件义务
-/
def check_6b7cfa451e48_21 : Branch := ⟨.d, "不能提供服务的", "", "说明原因并记录归档", ""⟩
theorem rule_6b7cfa451e48_21 (e) :
    evaluate check_6b7cfa451e48_21 e = .opposed ↔ Violated check_6b7cfa451e48_21 e :=
  conflict_iff _ _
example : tests check_6b7cfa451e48_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第二十八条（节选）　任何单位和个人不得强行指派社会工作服务机构或者社会工作者提供社会工作服务，不得利用社会工作服务机构或者社会工作者的名义进行以营利为目的的活动或者从事非法活动。
两项禁止
-/
def check_6b7cfa451e48_28 : Branch := ⟨.bb, "", "任何单位和个人", "强行指派社会工作服务机构或者社会工作者提供社会工作服务", "利用社会工作服务机构或者社会工作者的名义进行以营利为目的的活动或者从事非法活动"⟩
theorem rule_6b7cfa451e48_28 (e) :
    evaluate check_6b7cfa451e48_28 e = .opposed ↔ Violated check_6b7cfa451e48_28 e :=
  conflict_iff _ _
example : tests check_6b7cfa451e48_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文节选
第十二条（节选）　铁路运输、道路运输、航运、航空、邮政、快递等企业发现非法运输、携带、寄递野生动物及其制品的，应当及时向林业、农业农村行政管理部门报告并协助其依法查处，不得承运、收寄。
条件下的义务与禁止
-/
def check_3a5b581ffc8d_12 : Branch := ⟨.db, "铁路运输、道路运输、航运、航空、邮政、快递等企业发现非法运输、携带、寄递野生动物及其制品的", "", "及时向林业、农业农村行政管理部门报告并协助其依法查处", "承运、收寄"⟩
theorem rule_3a5b581ffc8d_12 (e) :
    evaluate check_3a5b581ffc8d_12 e = .opposed ↔ Violated check_3a5b581ffc8d_12 e :=
  conflict_iff _ _
example : tests check_3a5b581ffc8d_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第二十二条（节选）　企业申报或者联合高等学校、科研机构申报国家或者省级重大科技项目获准立项、组织单位有明确资金配套要求和配套比例的，市或者区财政部门应当按照配套要求或者比例予以配套；
分句条件义务
-/
def check_ff3556877d73_22 : Branch := ⟨.d, "企业申报或者联合高等学校、科研机构申报国家或者省级重大科技项目获准立项、组织单位有明确资金配套要求和配套比例的", "市或者区财政部门", "按照配套要求或者比例予以配套", ""⟩
theorem rule_ff3556877d73_22 (e) :
    evaluate check_ff3556877d73_22 e = .opposed ↔ Violated check_ff3556877d73_22 e :=
  conflict_iff _ _
example : tests check_ff3556877d73_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第九十一条（节选）　有关机关经审查认为符合免责或者容错规定的，应当撤销责任追究决定或者重新作出从轻、减轻处理的决定。
分句条件义务
-/
def check_ff3556877d73_91 : Branch := ⟨.d, "有关机关经审查认为符合免责或者容错规定的", "", "撤销责任追究决定或者重新作出从轻、减轻处理的决定", ""⟩
theorem rule_ff3556877d73_91 (e) :
    evaluate check_ff3556877d73_91 e = .opposed ↔ Violated check_ff3556877d73_91 e :=
  conflict_iff _ _
example : tests check_ff3556877d73_91 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第十二条（节选）　选用外来植物种类的，应当对其适应性、安全性等进行专项论证并明确相应的技术措施。
分句条件义务
-/
def check_68e198947cb1_12 : Branch := ⟨.d, "选用外来植物种类的", "", "对其适应性、安全性等进行专项论证并明确相应的技术措施", ""⟩
theorem rule_68e198947cb1_12 (e) :
    evaluate check_68e198947cb1_12 e = .opposed ↔ Violated check_68e198947cb1_12 e :=
  conflict_iff _ _
example : tests check_68e198947cb1_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第五十一条（节选）　因重大公益性市政建设确需迁移古树名木的，应当经市绿化行政主管部门审核同意，并报市人民政府审批。
条件下的两项义务
-/
def check_68e198947cb1_51 : Branch := ⟨.dd, "因重大公益性市政建设确需迁移古树名木的", "", "经市绿化行政主管部门审核同意", "报市人民政府审批"⟩
theorem rule_68e198947cb1_51 (e) :
    evaluate check_68e198947cb1_51 e = .opposed ↔ Violated check_68e198947cb1_51 e :=
  conflict_iff _ _
example : tests check_68e198947cb1_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第十二条（节选）　当事人进入被查封施工现场继续实施违法建设的，查处机关应当对继续实施违法建设行为依法及时予以制止，并依照《中华人民共和国城乡规划法》的相关规定予以处罚；
条件下的两项义务
-/
def check_a4f4e0273283_12 : Branch := ⟨.dd, "当事人进入被查封施工现场继续实施违法建设的", "查处机关", "对继续实施违法建设行为依法及时予以制止", "依照《中华人民共和国城乡规划法》的相关规定予以处罚"⟩
theorem rule_a4f4e0273283_12 (e) :
    evaluate check_a4f4e0273283_12 e = .opposed ↔ Violated check_a4f4e0273283_12 e :=
  conflict_iff _ _
example : tests check_a4f4e0273283_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第八条（节选）　由邮政企业自行建设的，市、区人民政府应当按照有关土地管理法律、法规的规定保障建设用地。
分句条件义务
-/
def check_34af9452b85c_8 : Branch := ⟨.d, "由邮政企业自行建设的", "市、区人民政府", "按照有关土地管理法律、法规的规定保障建设用地", ""⟩
theorem rule_34af9452b85c_8 (e) :
    evaluate check_34af9452b85c_8 e = .opposed ↔ Violated check_34af9452b85c_8 e :=
  conflict_iff _ _
example : tests check_34af9452b85c_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第二十九条（节选）　残疾人机动轮椅车的所有人或者行驶证载明的其他使用人不得出租车辆，不得将车辆出借给不符合本规定第二十三条规定条件的其他人驾驶。
两项禁止
-/
def check_670724c0a563_29 : Branch := ⟨.bb, "", "残疾人机动轮椅车的所有人或者行驶证载明的其他使用人", "出租车辆", "将车辆出借给不符合本规定第二十三条规定条件的其他人驾驶"⟩
theorem rule_670724c0a563_29 (e) :
    evaluate check_670724c0a563_29 e = .opposed ↔ Violated check_670724c0a563_29 e :=
  conflict_iff _ _
example : tests check_670724c0a563_29 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第三十五条（节选）　发现摩托车驶入禁行区域、电动自行车等非机动车驶入禁行路段等多次违法行为的，应当依法扣留车辆并及时处理。
分句条件义务
-/
def check_670724c0a563_35 : Branch := ⟨.d, "发现摩托车驶入禁行区域、电动自行车等非机动车驶入禁行路段等多次违法行为的", "", "依法扣留车辆并及时处理", ""⟩
theorem rule_670724c0a563_35 (e) :
    evaluate check_670724c0a563_35 e = .opposed ↔ Violated check_670724c0a563_35 e :=
  conflict_iff _ _
example : tests check_670724c0a563_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第三十六条（节选）　国家机关和有关单位应当接受新闻媒体监督，不得妨碍新闻记者合法的采访活动。
义务与禁止
-/
def check_d5f65e098446_36 : Branch := ⟨.db, "", "国家机关和有关单位", "接受新闻媒体监督", "妨碍新闻记者合法的采访活动"⟩
theorem rule_d5f65e098446_36 (e) :
    evaluate check_d5f65e098446_36 e = .opposed ↔ Violated check_d5f65e098446_36 e :=
  conflict_iff _ _
example : tests check_d5f65e098446_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第二十三条（节选）　生态环境、水务等部门接到投诉、举报后，应当按照法定权限和程序进行处理，并将处理结果反馈投诉、举报人。
条件下的两项义务
-/
def check_daa0d0b27457_23 : Branch := ⟨.dd, "生态环境、水务等部门接到投诉、举报后", "", "按照法定权限和程序进行处理", "将处理结果反馈投诉、举报人"⟩
theorem rule_daa0d0b27457_23 (e) :
    evaluate check_daa0d0b27457_23 e = .opposed ↔ Violated check_daa0d0b27457_23 e :=
  conflict_iff _ _
example : tests check_daa0d0b27457_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第十一条（节选）　本市饮用水水源保护区、准保护区划定或者调整后，市人民政府应当公布具体地理边界、面积，并在周边区域公共场所张贴公告。
条件下的两项义务
-/
def check_3f6dbab5c7fe_11 : Branch := ⟨.dd, "本市饮用水水源保护区、准保护区划定或者调整后", "市人民政府", "公布具体地理边界、面积", "在周边区域公共场所张贴公告"⟩
theorem rule_3f6dbab5c7fe_11 (e) :
    evaluate check_3f6dbab5c7fe_11 e = .opposed ↔ Violated check_3f6dbab5c7fe_11 e :=
  conflict_iff _ _
example : tests check_3f6dbab5c7fe_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
