import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第六条（节选）　法律、行政法规另有规定的，从其规定。
另有规定援引核对
-/
def check_0b518ae15e59_6 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_0b518ae15e59_6 (e : Evidence) :
    review check_0b518ae15e59_6 e = branch check_0b518ae15e59_6 ↔ matched check_0b518ae15e59_6 e :=
  branch_iff check_0b518ae15e59_6 e
example : tests check_0b518ae15e59_6 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第三条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_d6ee9170b8fc_3 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_d6ee9170b8fc_3 (e : Evidence) :
    review check_d6ee9170b8fc_3 e = branch check_d6ee9170b8fc_3 ↔ matched check_d6ee9170b8fc_3 e :=
  branch_iff check_d6ee9170b8fc_3 e
example : tests check_d6ee9170b8fc_3 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第十四条（节选）　法律、法规、规章对行政决策听证程序另有规定的，依照其规定执行。
另有规定援引核对
-/
def check_d6ee9170b8fc_14 : Rule :=
  ⟨"", "法律、法规、规章对行政决策听证程序另有规定", "的，依照其规定执行", .law, [.regulation, .rules], true⟩
theorem rule_d6ee9170b8fc_14 (e : Evidence) :
    review check_d6ee9170b8fc_14 e = branch check_d6ee9170b8fc_14 ↔ matched check_d6ee9170b8fc_14 e :=
  branch_iff check_d6ee9170b8fc_14 e
example : tests check_d6ee9170b8fc_14 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第五十六条（节选）　十个工作日内不能办结的，应当及时通过电话、短信、电子邮件、网上公示等方式向投诉、举报人反馈处理进展情况，法律、法规、规章另有规定的除外。
另有规定例外核对
-/
def check_d6ee9170b8fc_56 : Rule :=
  ⟨"十个工作日内不能办结的，应当及时通过电话、短信、电子邮件、网上公示等方式向投诉、举报人反馈处理进展情况，", "法律、法规、规章另有规定", "的除外", .law, [.regulation, .rules], false⟩
theorem rule_d6ee9170b8fc_56 (e : Evidence) :
    review check_d6ee9170b8fc_56 e = branch check_d6ee9170b8fc_56 ↔ matched check_d6ee9170b8fc_56 e :=
  branch_iff check_d6ee9170b8fc_56 e
example : tests check_d6ee9170b8fc_56 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第四十九条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_ee33a9bef93f_49 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_ee33a9bef93f_49 (e : Evidence) :
    review check_ee33a9bef93f_49 e = branch check_ee33a9bef93f_49 ↔ matched check_ee33a9bef93f_49 e :=
  branch_iff check_ee33a9bef93f_49 e
example : tests check_ee33a9bef93f_49 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第五十七条（节选）　除法律、法规另有规定外，未经当事人同意，采集、使用、泄露或者售卖个人信息的，依法承担民事责任；
另有规定例外核对
-/
def check_ee33a9bef93f_57 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，未经当事人同意，采集、使用、泄露或者售卖个人信息的，依法承担民事责任", .law, [.regulation], false⟩
theorem rule_ee33a9bef93f_57 (e : Evidence) :
    review check_ee33a9bef93f_57 e = branch check_ee33a9bef93f_57 ↔ matched check_ee33a9bef93f_57 e :=
  branch_iff check_ee33a9bef93f_57 e
example : tests check_ee33a9bef93f_57 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第二十二条（节选）　公共汽车电车线路经营者取得线路经营许可后，不得转让线路经营许可，但法律、法规另有规定的除外。
另有规定例外核对
-/
def check_ac70a1a9a5c4_22 : Rule :=
  ⟨"公共汽车电车线路经营者取得线路经营许可后，不得转让线路经营许可，但", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_ac70a1a9a5c4_22 (e : Evidence) :
    review check_ac70a1a9a5c4_22 e = branch check_ac70a1a9a5c4_22 ↔ matched check_ac70a1a9a5c4_22 e :=
  branch_iff check_ac70a1a9a5c4_22 e
example : tests check_ac70a1a9a5c4_22 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第三十五条（节选）　南沙新区内涉港澳、国外合同的当事人，可以依法约定选择处理合同争议所适用的法律，可以依法约定选择与争议有实际联系地点的法院管辖案件，但法律另有规定的除外。
另有规定例外核对
-/
def check_2779f59e98d6_35 : Rule :=
  ⟨"南沙新区内涉港澳、国外合同的当事人，可以依法约定选择处理合同争议所适用的法律，可以依法约定选择与争议有实际联系地点的法院管辖案件，但", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_2779f59e98d6_35 (e : Evidence) :
    review check_2779f59e98d6_35 e = branch check_2779f59e98d6_35 ↔ matched check_2779f59e98d6_35 e :=
  branch_iff check_2779f59e98d6_35 e
example : tests check_2779f59e98d6_35 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第六十九条（节选）　社会组织可以直接向社会组织登记管理机关申请成立登记，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_2779f59e98d6_69 : Rule :=
  ⟨"社会组织可以直接向社会组织登记管理机关申请成立登记，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_2779f59e98d6_69 (e : Evidence) :
    review check_2779f59e98d6_69 e = branch check_2779f59e98d6_69 ↔ matched check_2779f59e98d6_69 e :=
  branch_iff check_2779f59e98d6_69 e
example : tests check_2779f59e98d6_69 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第七十三条（节选）　法律、法规另有规定的，从其规定。
另有规定援引核对
-/
def check_2779f59e98d6_73 : Rule :=
  ⟨"", "法律、法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_2779f59e98d6_73 (e : Evidence) :
    review check_2779f59e98d6_73 e = branch check_2779f59e98d6_73 ↔ matched check_2779f59e98d6_73 e :=
  branch_iff check_2779f59e98d6_73 e
example : tests check_2779f59e98d6_73 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第三十条（节选）　他人对博物馆藏品享有知识产权的，博物馆应当与藏品的知识产权权利人就藏品知识产权的行使及藏品衍生产品知识产权的归属进行约定，但法律另有规定的除外。
另有规定例外核对
-/
def check_a7d4bffbd845_30 : Rule :=
  ⟨"他人对博物馆藏品享有知识产权的，博物馆应当与藏品的知识产权权利人就藏品知识产权的行使及藏品衍生产品知识产权的归属进行约定，但", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_a7d4bffbd845_30 (e : Evidence) :
    review check_a7d4bffbd845_30 e = branch check_a7d4bffbd845_30 ↔ matched check_a7d4bffbd845_30 e :=
  branch_iff check_a7d4bffbd845_30 e
example : tests check_a7d4bffbd845_30 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第四十四条（节选）　申请办理建设工程规划许可证应当提供建设工程规划设计方案、使用土地有关证明等材料，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_394abda6a156_44 : Rule :=
  ⟨"申请办理建设工程规划许可证应当提供建设工程规划设计方案、使用土地有关证明等材料，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_394abda6a156_44 (e : Evidence) :
    review check_394abda6a156_44 e = branch check_394abda6a156_44 ↔ matched check_394abda6a156_44 e :=
  branch_iff check_394abda6a156_44 e
example : tests check_394abda6a156_44 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第八条（节选）　申请和批准地名命名，应当与地名规划已经确定的名称保持一致，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_0bddd17f4d7f_8 : Rule :=
  ⟨"申请和批准地名命名，应当与地名规划已经确定的名称保持一致，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_0bddd17f4d7f_8 (e : Evidence) :
    review check_0bddd17f4d7f_8 e = branch check_0bddd17f4d7f_8 ↔ matched check_0bddd17f4d7f_8 e :=
  branch_iff check_0bddd17f4d7f_8 e
example : tests check_0bddd17f4d7f_8 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第三十二条（节选）　列入常务委员会会议议程的地方性法规案，应当经三次常务委员会会议审议后再交付表决，本办法另有规定的除外。
另有规定例外核对
-/
def check_c864b564e634_32 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规案，应当经三次常务委员会会议审议后再交付表决，", "本办法另有规定", "的除外", .current, [], false⟩
theorem rule_c864b564e634_32 (e : Evidence) :
    review check_c864b564e634_32 e = branch check_c864b564e634_32 ↔ matched check_c864b564e634_32 e :=
  branch_iff check_c864b564e634_32 e
example : tests check_c864b564e634_32 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第七十三条（节选）　地方性法规对规范性文件的制定期限另有规定的，从其规定。
另有规定援引核对
-/
def check_c864b564e634_73 : Rule :=
  ⟨"", "地方性法规对规范性文件的制定期限另有规定", "的，从其规定", .localRule, [], true⟩
theorem rule_c864b564e634_73 (e : Evidence) :
    review check_c864b564e634_73 e = branch check_c864b564e634_73 ↔ matched check_c864b564e634_73 e :=
  branch_iff check_c864b564e634_73 e
example : tests check_c864b564e634_73 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第九条（节选）　本办法另有规定的从其规定。
另有规定援引核对
-/
def check_05334fdfe300_9 : Rule :=
  ⟨"", "本办法另有规定", "的从其规定", .current, [], true⟩
theorem rule_05334fdfe300_9 (e : Evidence) :
    review check_05334fdfe300_9 e = branch check_05334fdfe300_9 ↔ matched check_05334fdfe300_9 e :=
  branch_iff check_05334fdfe300_9 e
example : tests check_05334fdfe300_9 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第六十五条（节选）　有关法律、法规对行政处罚的决定机关另有规定的，适用其规定。
另有规定援引核对
-/
def check_bf01e52da037_65 : Rule :=
  ⟨"", "有关法律、法规对行政处罚的决定机关另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_bf01e52da037_65 (e : Evidence) :
    review check_bf01e52da037_65 e = branch check_bf01e52da037_65 ↔ matched check_bf01e52da037_65 e :=
  branch_iff check_bf01e52da037_65 e
example : tests check_bf01e52da037_65 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市房屋租赁管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174099f4b89500a
原文节选
第二条（节选）　法律、法规对公共租赁住房、公有房屋租赁另有规定的，从其规定。
另有规定援引核对
-/
def check_10f9a8bd0f4f_2 : Rule :=
  ⟨"", "法律、法规对公共租赁住房、公有房屋租赁另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_10f9a8bd0f4f_2 (e : Evidence) :
    review check_10f9a8bd0f4f_2 e = branch check_10f9a8bd0f4f_2 ↔ matched check_10f9a8bd0f4f_2 e :=
  branch_iff check_10f9a8bd0f4f_2 e
example : tests check_10f9a8bd0f4f_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第三十七条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_74a02a9f1691_37 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_74a02a9f1691_37 (e : Evidence) :
    review check_74a02a9f1691_37 e = branch check_74a02a9f1691_37 ↔ matched check_74a02a9f1691_37 e :=
  branch_iff check_74a02a9f1691_37 e
example : tests check_74a02a9f1691_37 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第六条（节选）　法律法规另有规定的除外。
另有规定例外核对
-/
def check_32b2fa54186e_6 : Rule :=
  ⟨"", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_32b2fa54186e_6 (e : Evidence) :
    review check_32b2fa54186e_6 e = branch check_32b2fa54186e_6 ↔ matched check_32b2fa54186e_6 e :=
  branch_iff check_32b2fa54186e_6 e
example : tests check_32b2fa54186e_6 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第十一条（节选）　市水务行政主管部门应当会同市国土资源行政管理部门依法划定地下水限制开采区和禁止开采区，并提出取水总量控制目标和水源替代方案，报市人民政府批准后实施，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_ec3525720597_11 : Rule :=
  ⟨"市水务行政主管部门应当会同市国土资源行政管理部门依法划定地下水限制开采区和禁止开采区，并提出取水总量控制目标和水源替代方案，报市人民政府批准后实施，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_ec3525720597_11 (e : Evidence) :
    review check_ec3525720597_11 e = branch check_ec3525720597_11 ↔ matched check_ec3525720597_11 e :=
  branch_iff check_ec3525720597_11 e
example : tests check_ec3525720597_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市白云山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95b2c4a7ab7
原文节选
第二十二条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_3eb914793bf4_22 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_3eb914793bf4_22 (e : Evidence) :
    review check_3eb914793bf4_22 e = branch check_3eb914793bf4_22 ↔ matched check_3eb914793bf4_22 e :=
  branch_iff check_3eb914793bf4_22 e
example : tests check_3eb914793bf4_22 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第十条（节选）　管理费用最高不得超过购买服务资金总额的百分之十，但法律、法规另有规定的除外。
另有规定例外核对
-/
def check_6b7cfa451e48_10 : Rule :=
  ⟨"管理费用最高不得超过购买服务资金总额的百分之十，但", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_6b7cfa451e48_10 (e : Evidence) :
    review check_6b7cfa451e48_10 e = branch check_6b7cfa451e48_10 ↔ matched check_6b7cfa451e48_10 e :=
  branch_iff check_6b7cfa451e48_10 e
example : tests check_6b7cfa451e48_10 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第十条（节选）　法律、法规对餐饮场所选址另有规定的，从其规定。
另有规定援引核对
-/
def check_daa0d0b27457_10 : Rule :=
  ⟨"", "法律、法规对餐饮场所选址另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_daa0d0b27457_10 (e : Evidence) :
    review check_daa0d0b27457_10 e = branch check_daa0d0b27457_10 ↔ matched check_daa0d0b27457_10 e :=
  branch_iff check_daa0d0b27457_10 e
example : tests check_daa0d0b27457_10 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
