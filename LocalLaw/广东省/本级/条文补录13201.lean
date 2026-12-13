import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第三十一条（节选）　专业技术人员违反本条例第十一条第（三）项规定，未完成规定的继续教育学时的，用人单位可以追偿学习经费。
完整前件与可选分支
-/
def check_b2edb1bc5388_31 : Rule :=
  ⟨"专业技术人员违反本条例第十一条第（三）项规定，未完成规定的继续教育学时的", "用人单位可以追偿学习经费", .option⟩
theorem rule_b2edb1bc5388_31 (e : Evidence) :
    applyRule check_b2edb1bc5388_31 e = result check_b2edb1bc5388_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b2edb1bc5388_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b2edb1bc5388_31.response = .yes :=
  triggered_iff check_b2edb1bc5388_31 e
example : tests check_b2edb1bc5388_31 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第十五条（节选）　法律、法规对产品质量监督检查另有规定的，依照有关法律、法规的规定执行。
完整前件与适用依据分支
-/
def check_8eac5d407c67_15 : Rule :=
  ⟨"法律、法规对产品质量监督检查另有规定的", "依照有关法律、法规的规定执行", .referral⟩
theorem rule_8eac5d407c67_15 (e : Evidence) :
    applyRule check_8eac5d407c67_15 e = result check_8eac5d407c67_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8eac5d407c67_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8eac5d407c67_15.response = .yes :=
  triggered_iff check_8eac5d407c67_15 e
example : tests check_8eac5d407c67_15 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第十七条（节选）　县级以上人民代表大会常务委员会对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神问题的，由省人民代表大会常务委员会向全国人民代表大会常务委员会报告或者书面提出审查请求。
完整前件与指定办理分支
-/
def check_b392c501fc4c_17 : Rule :=
  ⟨"县级以上人民代表大会常务委员会对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神问题的", "由省人民代表大会常务委员会向全国人民代表大会常务委员会报告或者书面提出审查请求", .assignment⟩
theorem rule_b392c501fc4c_17 (e : Evidence) :
    applyRule check_b392c501fc4c_17 e = result check_b392c501fc4c_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b392c501fc4c_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b392c501fc4c_17.response = .yes :=
  triggered_iff check_b392c501fc4c_17 e
example : tests check_b392c501fc4c_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第四十七条（节选）　制定机关违反本条例第三十条规定，未按照书面审查意见在规定期限内自行修改、废止规范性文件，或者不予修改、废止的理由不成立且未自行纠正的，由县级以上人民代表大会常务委员会依法纠正或者撤销后，给予通报。
完整前件与指定办理分支
-/
def check_b392c501fc4c_47 : Rule :=
  ⟨"制定机关违反本条例第三十条规定，未按照书面审查意见在规定期限内自行修改、废止规范性文件，或者不予修改、废止的理由不成立且未自行纠正的", "由县级以上人民代表大会常务委员会依法纠正或者撤销后，给予通报", .assignment⟩
theorem rule_b392c501fc4c_47 (e : Evidence) :
    applyRule check_b392c501fc4c_47 e = result check_b392c501fc4c_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b392c501fc4c_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b392c501fc4c_47.response = .yes :=
  triggered_iff check_b392c501fc4c_47 e
example : tests check_b392c501fc4c_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第八十四条（节选）　城市、县人民政府城乡规划主管部门根据本条例第四十六条规定，在规划条件核实过程中，发现未按照建设工程规划许可证的内容进行建设的，依照本条例第八十条的规定处理后可以依法组织竣工验收、办理产权登记手续。
完整前件与可选分支
-/
def check_af315c3996bd_84 : Rule :=
  ⟨"城市、县人民政府城乡规划主管部门根据本条例第四十六条规定，在规划条件核实过程中，发现未按照建设工程规划许可证的内容进行建设的", "依照本条例第八十条的规定处理后可以依法组织竣工验收、办理产权登记手续", .option⟩
theorem rule_af315c3996bd_84 (e : Evidence) :
    applyRule check_af315c3996bd_84 e = result check_af315c3996bd_84.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_af315c3996bd_84.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_af315c3996bd_84.response = .yes :=
  triggered_iff check_af315c3996bd_84 e
example : tests check_af315c3996bd_84 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第二十条（节选）　承担缴纳耕地开垦费义务的单位和个人，不按规定的期限和数额缴纳耕地开垦费的，应当从逾期之日起承担欠缴款额每日千分之二的滞纳金。
完整前件与应办分支
-/
def check_7d307a6cf9f1_20 : Rule :=
  ⟨"承担缴纳耕地开垦费义务的单位和个人，不按规定的期限和数额缴纳耕地开垦费的", "应当从逾期之日起承担欠缴款额每日千分之二的滞纳金", .duty⟩
theorem rule_7d307a6cf9f1_20 (e : Evidence) :
    applyRule check_7d307a6cf9f1_20 e = result check_7d307a6cf9f1_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7d307a6cf9f1_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7d307a6cf9f1_20.response = .yes :=
  triggered_iff check_7d307a6cf9f1_20 e
example : tests check_7d307a6cf9f1_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省外商投资企业与来料加工企业直通港澳自货自运厂车行政许可规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2257c928048c
原文节选
第六条（节选）　企业经营期限届满后，直通港澳自货自运厂车行政许可需要延期使用的，必须在办理企业延期手续后，到原行政许可审批机关办理车辆延期手续。
完整前件与应办分支
-/
def check_2be31e462720_6 : Rule :=
  ⟨"企业经营期限届满后，直通港澳自货自运厂车行政许可需要延期使用的", "必须在办理企业延期手续后，到原行政许可审批机关办理车辆延期手续", .duty⟩
theorem rule_2be31e462720_6 (e : Evidence) :
    applyRule check_2be31e462720_6 e = result check_2be31e462720_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2be31e462720_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2be31e462720_6.response = .yes :=
  triggered_iff check_2be31e462720_6 e
example : tests check_2be31e462720_6 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第二十四条（节选）　依法登记的宗教活动场所扩建、异地重建，其他固定宗教活动处所变更为寺观教堂的，按照申请设立宗教活动场所程序办理。
完整前件与适用依据分支
-/
def check_64a6d65d61f0_24 : Rule :=
  ⟨"依法登记的宗教活动场所扩建、异地重建，其他固定宗教活动处所变更为寺观教堂的", "按照申请设立宗教活动场所程序办理", .referral⟩
theorem rule_64a6d65d61f0_24 (e : Evidence) :
    applyRule check_64a6d65d61f0_24 e = result check_64a6d65d61f0_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_64a6d65d61f0_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_64a6d65d61f0_24.response = .yes :=
  triggered_iff check_64a6d65d61f0_24 e
example : tests check_64a6d65d61f0_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第十六条（节选）　对就业困难人员、其他登记失业人员和在法定劳动年龄内的本省户籍农村劳动者，按照规定给予职业培训或者创业培训补贴，其中就业困难人员、农村劳动者通过职业技能鉴定取得职业资格证书的，按照规定给予职业技能鉴定补贴。
完整前件与适用依据分支
-/
def check_2445601d2c54_16 : Rule :=
  ⟨"对就业困难人员、其他登记失业人员和在法定劳动年龄内的本省户籍农村劳动者，按照规定给予职业培训或者创业培训补贴，其中就业困难人员、农村劳动者通过职业技能鉴定取得职业资格证书的", "按照规定给予职业技能鉴定补贴", .referral⟩
theorem rule_2445601d2c54_16 (e : Evidence) :
    applyRule check_2445601d2c54_16 e = result check_2445601d2c54_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2445601d2c54_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2445601d2c54_16.response = .yes :=
  triggered_iff check_2445601d2c54_16 e
example : tests check_2445601d2c54_16 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第五条（节选）　县级以上人民政府对其所属部门有关招标投标活动的监督职责分工另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_5a53884468f0_5 : Rule :=
  ⟨"县级以上人民政府对其所属部门有关招标投标活动的监督职责分工另有规定的", "从其规定", .referral⟩
theorem rule_5a53884468f0_5 (e : Evidence) :
    applyRule check_5a53884468f0_5 e = result check_5a53884468f0_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5a53884468f0_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5a53884468f0_5.response = .yes :=
  triggered_iff check_5a53884468f0_5 e
example : tests check_5a53884468f0_5 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第三十一条（节选）　未成年人的父母或者其他监护人依法委托他人或者有关机构代为照护未成年人的，被委托人应当加强与其父母或者其他监护人的沟通，配合做好家庭教育有关工作。
完整前件与应办分支
-/
def check_b7f049e921a7_31 : Rule :=
  ⟨"未成年人的父母或者其他监护人依法委托他人或者有关机构代为照护未成年人的", "被委托人应当加强与其父母或者其他监护人的沟通，配合做好家庭教育有关工作", .duty⟩
theorem rule_b7f049e921a7_31 (e : Evidence) :
    applyRule check_b7f049e921a7_31 e = result check_b7f049e921a7_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b7f049e921a7_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b7f049e921a7_31.response = .yes :=
  triggered_iff check_b7f049e921a7_31 e
example : tests check_b7f049e921a7_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f406eb3412
原文节选
第十七条（节选）　工会劳动法律监督员违反本条例第十五条规定的，依照有关法律、法规的规定处理。
完整前件与适用依据分支
-/
def check_b96782351f07_17 : Rule :=
  ⟨"工会劳动法律监督员违反本条例第十五条规定的", "依照有关法律、法规的规定处理", .referral⟩
theorem rule_b96782351f07_17 (e : Evidence) :
    applyRule check_b96782351f07_17 e = result check_b96782351f07_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b96782351f07_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b96782351f07_17.response = .yes :=
  triggered_iff check_b96782351f07_17 e
example : tests check_b96782351f07_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第六十三条（节选）　劳动者达到法定退休年龄或者已经依法享受基本养老保险待遇的，不适用本条例。
完整前件与排除分支
-/
def check_bc79c915c2e6_63 : Rule :=
  ⟨"劳动者达到法定退休年龄或者已经依法享受基本养老保险待遇的", "不适用本条例", .exclusion⟩
theorem rule_bc79c915c2e6_63 (e : Evidence) :
    applyRule check_bc79c915c2e6_63 e = result check_bc79c915c2e6_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bc79c915c2e6_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bc79c915c2e6_63.response = .yes :=
  triggered_iff check_bc79c915c2e6_63 e
example : tests check_bc79c915c2e6_63 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第二十三条（节选）　经人力资源社会保障部门批准实行不定时工作制的，不适用本条例第二十条的规定。
完整前件与排除分支
-/
def check_f9550d03b971_23 : Rule :=
  ⟨"经人力资源社会保障部门批准实行不定时工作制的", "不适用本条例第二十条的规定", .exclusion⟩
theorem rule_f9550d03b971_23 (e : Evidence) :
    applyRule check_f9550d03b971_23 e = result check_f9550d03b971_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9550d03b971_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9550d03b971_23.response = .yes :=
  triggered_iff check_f9550d03b971_23 e
example : tests check_f9550d03b971_23 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第五十一条（节选）　工会组织对用人单位遵守工资支付法律、法规的情况依法进行监督，发现违法行为的，有权要求用人单位改正，并及时向人力资源社会保障部门通报。
完整前件与行权分支
-/
def check_f9550d03b971_51 : Rule :=
  ⟨"工会组织对用人单位遵守工资支付法律、法规的情况依法进行监督，发现违法行为的", "有权要求用人单位改正，并及时向人力资源社会保障部门通报", .right⟩
theorem rule_f9550d03b971_51 (e : Evidence) :
    applyRule check_f9550d03b971_51 e = result check_f9550d03b971_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9550d03b971_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9550d03b971_51.response = .yes :=
  triggered_iff check_f9550d03b971_51 e
example : tests check_f9550d03b971_51 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第十四条（节选）　商事登记前置许可事项范围按照国家编制的目录执行，确需调整的，由省人民政府按照法定程序报请有权机关批准或者取得授权。
完整前件与指定办理分支
-/
def check_4dc9ee201108_14 : Rule :=
  ⟨"商事登记前置许可事项范围按照国家编制的目录执行，确需调整的", "由省人民政府按照法定程序报请有权机关批准或者取得授权", .assignment⟩
theorem rule_4dc9ee201108_14 (e : Evidence) :
    applyRule check_4dc9ee201108_14 e = result check_4dc9ee201108_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4dc9ee201108_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4dc9ee201108_14.response = .yes :=
  triggered_iff check_4dc9ee201108_14 e
example : tests check_4dc9ee201108_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第五十七条（节选）　国家机关及其工作人员、法律援助机构及其工作人员，律师事务所、基层法律服务所、律师、基层法律服务工作者在法律援助工作中违反规定的，依照有关法律、法规、规章承担相应的法律责任。
完整前件与适用依据分支
-/
def check_722b769ff7dd_57 : Rule :=
  ⟨"国家机关及其工作人员、法律援助机构及其工作人员，律师事务所、基层法律服务所、律师、基层法律服务工作者在法律援助工作中违反规定的", "依照有关法律、法规、规章承担相应的法律责任", .referral⟩
theorem rule_722b769ff7dd_57 (e : Evidence) :
    applyRule check_722b769ff7dd_57 e = result check_722b769ff7dd_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_722b769ff7dd_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_722b769ff7dd_57.response = .yes :=
  triggered_iff check_722b769ff7dd_57 e
example : tests check_722b769ff7dd_57 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第四十二条（节选）　合作区的改革创新试验需要暂时调整或者暂时停止适用法律、行政法规部分规定，或者涉及国家有关部门权限的，按照法定程序提请全国人大及其常委会、国务院、国家有关部门作出授权或者决定后实施。
完整前件与适用依据分支
-/
def check_4b047e1ff6a9_42 : Rule :=
  ⟨"合作区的改革创新试验需要暂时调整或者暂时停止适用法律、行政法规部分规定，或者涉及国家有关部门权限的", "按照法定程序提请全国人大及其常委会、国务院、国家有关部门作出授权或者决定后实施", .referral⟩
theorem rule_4b047e1ff6a9_42 (e : Evidence) :
    applyRule check_4b047e1ff6a9_42 e = result check_4b047e1ff6a9_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b047e1ff6a9_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b047e1ff6a9_42.response = .yes :=
  triggered_iff check_4b047e1ff6a9_42 e
example : tests check_4b047e1ff6a9_42 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第六十五条（节选）　业主委员会作出的决定违反法律法规规定或者业主大会决定，给业主、物业服务企业造成损害的，由签字同意该决定的业主委员会委员承担民事责任。
完整前件与指定办理分支
-/
def check_ed8512bba398_65 : Rule :=
  ⟨"业主委员会作出的决定违反法律法规规定或者业主大会决定，给业主、物业服务企业造成损害的", "由签字同意该决定的业主委员会委员承担民事责任", .assignment⟩
theorem rule_ed8512bba398_65 (e : Evidence) :
    applyRule check_ed8512bba398_65 e = result check_ed8512bba398_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed8512bba398_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed8512bba398_65.response = .yes :=
  triggered_iff check_ed8512bba398_65 e
example : tests check_ed8512bba398_65 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文节选
第八条（节选）　行政事业性收费项目的设立依据已经明确具体收费对象、收费范围和收费标准的，依照其规定执行。
完整前件与适用依据分支
-/
def check_89d8cbfbea7f_8 : Rule :=
  ⟨"行政事业性收费项目的设立依据已经明确具体收费对象、收费范围和收费标准的", "依照其规定执行", .referral⟩
theorem rule_89d8cbfbea7f_8 (e : Evidence) :
    applyRule check_89d8cbfbea7f_8 e = result check_89d8cbfbea7f_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_89d8cbfbea7f_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_89d8cbfbea7f_8.response = .yes :=
  triggered_iff check_89d8cbfbea7f_8 e
example : tests check_89d8cbfbea7f_8 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第三十七条（节选）　违反本条例第十八条、第二十三条、第二十五条、第二十六条的规定，破坏或者损害属于不可移动文物、历史建筑、烈士纪念设施等革命遗址本体、历史风貌和周边环境，相关法律法规对其法律责任已有规定的，依照相关法律法规执行。
完整前件与适用依据分支
-/
def check_7bb08f1a1c01_37 : Rule :=
  ⟨"违反本条例第十八条、第二十三条、第二十五条、第二十六条的规定，破坏或者损害属于不可移动文物、历史建筑、烈士纪念设施等革命遗址本体、历史风貌和周边环境，相关法律法规对其法律责任已有规定的", "依照相关法律法规执行", .referral⟩
theorem rule_7bb08f1a1c01_37 (e : Evidence) :
    applyRule check_7bb08f1a1c01_37 e = result check_7bb08f1a1c01_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7bb08f1a1c01_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7bb08f1a1c01_37.response = .yes :=
  triggered_iff check_7bb08f1a1c01_37 e
example : tests check_7bb08f1a1c01_37 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
