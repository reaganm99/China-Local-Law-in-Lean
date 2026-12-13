import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第四十七条（节选）　在乡、民族乡、镇人民代表大会闭会期间，书面报告乡、民族乡、镇人民代表大会主席团，由主席团报告下一次人民代表大会会议。
事项与原文指定办理方
-/
def check_2469a33f4d6e_47 : Rule :=
  ⟨"在乡、民族乡、镇人民代表大会闭会期间，书面报告乡、民族乡、镇人民代表大会主席团，", "由主席团报告下一次人民代表大会会议", .assignment⟩
theorem rule_2469a33f4d6e_47 (e : Evidence) :
    applyRule check_2469a33f4d6e_47 e = result check_2469a33f4d6e_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2469a33f4d6e_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2469a33f4d6e_47.response = .yes :=
  triggered_iff check_2469a33f4d6e_47 e
example : tests check_2469a33f4d6e_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第十四条（节选）　每届市人民代表大会其余各次会议期间提出的代表议案，由大会秘书处送市人民代表大会有关专门委员会（以下简称有关专门委员会）审议，提出处理意见，大会秘书处汇总后向大会主席团提出代表议案处理意见的报告。
事项与原文指定办理方
-/
def check_60e5784da9e6_14 : Rule :=
  ⟨"每届市人民代表大会其余各次会议期间提出的代表议案，", "由大会秘书处送市人民代表大会有关专门委员会（以下简称有关专门委员会）审议，提出处理意见，大会秘书处汇总后向大会主席团提出代表议案处理意见的报告", .assignment⟩
theorem rule_60e5784da9e6_14 (e : Evidence) :
    applyRule check_60e5784da9e6_14 e = result check_60e5784da9e6_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_60e5784da9e6_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_60e5784da9e6_14.response = .yes :=
  triggered_iff check_60e5784da9e6_14 e
example : tests check_60e5784da9e6_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第二十条（节选）　民间纠纷，一般由纠纷当事人所在地或者纠纷发生地的人民调解委员会受理；
事项与原文指定办理方
-/
def check_d7c2c61d3d90_20 : Rule :=
  ⟨"民间纠纷，一般", "由纠纷当事人所在地或者纠纷发生地的人民调解委员会受理", .assignment⟩
theorem rule_d7c2c61d3d90_20 (e : Evidence) :
    applyRule check_d7c2c61d3d90_20 e = result check_d7c2c61d3d90_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d7c2c61d3d90_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d7c2c61d3d90_20.response = .yes :=
  triggered_iff check_d7c2c61d3d90_20 e
example : tests check_d7c2c61d3d90_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文节选
第十六条（节选）　对在科技成果转化项目实施过程中做出突出贡献的科技人员和管理决策人，由市科学技术行政主管部门推荐，市人民政府给予奖励。
事项与原文指定办理方
-/
def check_a891e7501187_16 : Rule :=
  ⟨"对在科技成果转化项目实施过程中做出突出贡献的科技人员和管理决策人，", "由市科学技术行政主管部门推荐，市人民政府给予奖励", .assignment⟩
theorem rule_a891e7501187_16 (e : Evidence) :
    applyRule check_a891e7501187_16 e = result check_a891e7501187_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a891e7501187_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a891e7501187_16.response = .yes :=
  triggered_iff check_a891e7501187_16 e
example : tests check_a891e7501187_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第六十四条（节选）　本条例规定的公共汽车客运违法行为，由交通综合行政执法机构以交通运输主管部门名义依法处理。
事项与原文指定办理方
-/
def check_e8bbcef12b25_64 : Rule :=
  ⟨"本条例规定的公共汽车客运违法行为，", "由交通综合行政执法机构以交通运输主管部门名义依法处理", .assignment⟩
theorem rule_e8bbcef12b25_64 (e : Evidence) :
    applyRule check_e8bbcef12b25_64 e = result check_e8bbcef12b25_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e8bbcef12b25_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e8bbcef12b25_64.response = .yes :=
  triggered_iff check_e8bbcef12b25_64 e
example : tests check_e8bbcef12b25_64 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第三十八条（节选）　评卷工作完成后的答卷和评分参考由市教育考试机构按国家有关保密规定保管和销毁。
事项与原文指定办理方
-/
def check_dcc49163d979_38 : Rule :=
  ⟨"评卷工作完成后的答卷和评分参考", "由市教育考试机构按国家有关保密规定保管和销毁", .assignment⟩
theorem rule_dcc49163d979_38 (e : Evidence) :
    applyRule check_dcc49163d979_38 e = result check_dcc49163d979_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dcc49163d979_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dcc49163d979_38.response = .yes :=
  triggered_iff check_dcc49163d979_38 e
example : tests check_dcc49163d979_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第三十七条（节选）　大足石刻保护范围和建设控制地带内，与文物、旅游、林业、市政、园林绿化和除大气污染外的环境保护管理活动有关的行政处罚，由大足区文化旅游部门实施。
事项与原文指定办理方
-/
def check_b84bd87824c1_37 : Rule :=
  ⟨"大足石刻保护范围和建设控制地带内，与文物、旅游、林业、市政、园林绿化和除大气污染外的环境保护管理活动有关的行政处罚，", "由大足区文化旅游部门实施", .assignment⟩
theorem rule_b84bd87824c1_37 (e : Evidence) :
    applyRule check_b84bd87824c1_37 e = result check_b84bd87824c1_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b84bd87824c1_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b84bd87824c1_37.response = .yes :=
  triggered_iff check_b84bd87824c1_37 e
example : tests check_b84bd87824c1_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第四十九条（节选）　未组建工会的生产经营单位，由职工和其他从业人员代表参与本单位安全生产工作的民主管理和民主监督。
事项与原文指定办理方
-/
def check_a76a38920ba6_49 : Rule :=
  ⟨"未组建工会的生产经营单位，", "由职工和其他从业人员代表参与本单位安全生产工作的民主管理和民主监督", .assignment⟩
theorem rule_a76a38920ba6_49 (e : Evidence) :
    applyRule check_a76a38920ba6_49 e = result check_a76a38920ba6_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a76a38920ba6_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a76a38920ba6_49.response = .yes :=
  triggered_iff check_a76a38920ba6_49 e
example : tests check_a76a38920ba6_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第三十一条（节选）　情节严重的，其设置的户外广告设施，由城市管理主管部门、交通行政执法机构按照各自职责责令限期拆除。
事项与原文指定办理方
-/
def check_48c03fe9e630_31 : Rule :=
  ⟨"情节严重的，其设置的户外广告设施，", "由城市管理主管部门、交通行政执法机构按照各自职责责令限期拆除", .assignment⟩
theorem rule_48c03fe9e630_31 (e : Evidence) :
    applyRule check_48c03fe9e630_31 e = result check_48c03fe9e630_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_48c03fe9e630_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_48c03fe9e630_31.response = .yes :=
  triggered_iff check_48c03fe9e630_31 e
example : tests check_48c03fe9e630_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第六十二条（节选）　向未成年人发送有害信息的单位、个人，由公安等职能部门按有关法律、法规予以处罚。
事项与原文指定办理方
-/
def check_3319b6f498f7_62 : Rule :=
  ⟨"向未成年人发送有害信息的单位、个人，", "由公安等职能部门按有关法律、法规予以处罚", .assignment⟩
theorem rule_3319b6f498f7_62 (e : Evidence) :
    applyRule check_3319b6f498f7_62 e = result check_3319b6f498f7_62.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3319b6f498f7_62.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3319b6f498f7_62.response = .yes :=
  triggered_iff check_3319b6f498f7_62 e
example : tests check_3319b6f498f7_62 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第六十九条（节选）　铁路机车、海上设施和船舶、矿山井下使用的特种设备以及民用机场专用设备安全的监督管理，房屋建筑工地、市政工程工地用起重机械和场（厂）内专用机动车辆的安装、使用的监督管理，由有关部门依照特种设备安全管理法律法规和其他有关法律、法规的规定实施。
事项与原文指定办理方
-/
def check_27101f8a98b3_69 : Rule :=
  ⟨"铁路机车、海上设施和船舶、矿山井下使用的特种设备以及民用机场专用设备安全的监督管理，房屋建筑工地、市政工程工地用起重机械和场（厂）内专用机动车辆的安装、使用的监督管理，", "由有关部门依照特种设备安全管理法律法规和其他有关法律、法规的规定实施", .assignment⟩
theorem rule_27101f8a98b3_69 (e : Evidence) :
    applyRule check_27101f8a98b3_69 e = result check_27101f8a98b3_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27101f8a98b3_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27101f8a98b3_69.response = .yes :=
  triggered_iff check_27101f8a98b3_69 e
example : tests check_27101f8a98b3_69 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第二十八条（节选）　本条例规定的行政处罚，依照第十五条划定的责任范围，分别由林业、园林主管部门依法决定。
事项与原文指定办理方
-/
def check_6a51f6bb66ea_28 : Rule :=
  ⟨"本条例规定的行政处罚，依照第十五条划定的责任范围，分别", "由林业、园林主管部门依法决定", .assignment⟩
theorem rule_6a51f6bb66ea_28 (e : Evidence) :
    applyRule check_6a51f6bb66ea_28 e = result check_6a51f6bb66ea_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6a51f6bb66ea_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6a51f6bb66ea_28.response = .yes :=
  triggered_iff check_6a51f6bb66ea_28 e
example : tests check_6a51f6bb66ea_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第九条（节选）　航道规划由市交通主管部门会同市发展改革、规划自然资源、生态环境、水利等部门编制，依法报经批准后公布。
事项与原文指定办理方
-/
def check_01b1d183b832_9 : Rule :=
  ⟨"航道规划", "由市交通主管部门会同市发展改革、规划自然资源、生态环境、水利等部门编制，依法报经批准后公布", .assignment⟩
theorem rule_01b1d183b832_9 (e : Evidence) :
    applyRule check_01b1d183b832_9 e = result check_01b1d183b832_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_01b1d183b832_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_01b1d183b832_9.response = .yes :=
  triggered_iff check_01b1d183b832_9 e
example : tests check_01b1d183b832_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第十四条（节选）　具体办法由市公安机关交通管理部门制定。
事项与原文指定办理方
-/
def check_01e10a361e8c_14 : Rule :=
  ⟨"具体办法", "由市公安机关交通管理部门制定", .assignment⟩
theorem rule_01e10a361e8c_14 (e : Evidence) :
    applyRule check_01e10a361e8c_14 e = result check_01e10a361e8c_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_01e10a361e8c_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_01e10a361e8c_14.response = .yes :=
  triggered_iff check_01e10a361e8c_14 e
example : tests check_01e10a361e8c_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第二十一条（节选）　协商会议由双方首席代表轮流召集和主持。
事项与原文指定办理方
-/
def check_eb6d09f35f2d_21 : Rule :=
  ⟨"协商会议", "由双方首席代表轮流召集和主持", .assignment⟩
theorem rule_eb6d09f35f2d_21 (e : Evidence) :
    applyRule check_eb6d09f35f2d_21 e = result check_eb6d09f35f2d_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb6d09f35f2d_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb6d09f35f2d_21.response = .yes :=
  triggered_iff check_eb6d09f35f2d_21 e
example : tests check_eb6d09f35f2d_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第四十一条（节选）　对依法接受社区戒毒或者解除强制隔离戒毒措施的未成年人，由其户籍所在地或者居住地乡镇人民政府、街道办事处组织村（居）民委员会与其父母或者其他监护人共同落实社区戒毒和帮教措施。
事项与原文指定办理方
-/
def check_da9d7d22325c_41 : Rule :=
  ⟨"对依法接受社区戒毒或者解除强制隔离戒毒措施的未成年人，", "由其户籍所在地或者居住地乡镇人民政府、街道办事处组织村（居）民委员会与其父母或者其他监护人共同落实社区戒毒和帮教措施", .assignment⟩
theorem rule_da9d7d22325c_41 (e : Evidence) :
    applyRule check_da9d7d22325c_41 e = result check_da9d7d22325c_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da9d7d22325c_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da9d7d22325c_41.response = .yes :=
  triggered_iff check_da9d7d22325c_41 e
example : tests check_da9d7d22325c_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
