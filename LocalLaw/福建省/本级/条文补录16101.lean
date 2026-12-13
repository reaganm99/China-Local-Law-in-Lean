import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第六十五条（节选）　城市新区开发、城乡新建居民区或者旧城区改造时，建设单位未按照规划同步建设学校的，房屋登记机构不予办理房屋登记，并由县级以上地方人民政府城乡规划主管部门责令限期改正。
分句明示条件·完整前件与排除分支
-/
def check_6d460a97e7f6_65 : Rule :=
  ⟨"城市新区开发、城乡新建居民区或者旧城区改造时，建设单位未按照规划同步建设学校的", "房屋登记机构不予办理房屋登记，并由县级以上地方人民政府城乡规划主管部门责令限期改正", .exclusion⟩
theorem rule_6d460a97e7f6_65 (e : Evidence) :
    applyRule check_6d460a97e7f6_65 e = result check_6d460a97e7f6_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6d460a97e7f6_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6d460a97e7f6_65.response = .yes :=
  triggered_iff check_6d460a97e7f6_65 e
example : tests check_6d460a97e7f6_65 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第五十九条（节选）　调查委员会进行调查时，有关国家机关、社会团体、企业事业单位和公民有义务如实提供必要的材料，对材料来源要求保密的，调查委员会应当予以保密。
分句明示条件·完整前件与应办分支
-/
def check_5c39907991c8_59 : Rule :=
  ⟨"调查委员会进行调查时，有关国家机关、社会团体、企业事业单位和公民有义务如实提供必要的材料，对材料来源要求保密的", "调查委员会应当予以保密", .duty⟩
theorem rule_5c39907991c8_59 (e : Evidence) :
    applyRule check_5c39907991c8_59 e = result check_5c39907991c8_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5c39907991c8_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5c39907991c8_59.response = .yes :=
  triggered_iff check_5c39907991c8_59 e
example : tests check_5c39907991c8_59 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第十九条（节选）　上级价格主管部门对下级价格主管部门已经生效的行政行为，发现确有错误的，有权予以纠正或者责令重新处理。
分句明示条件·完整前件与行权分支
-/
def check_888be99381b8_19 : Rule :=
  ⟨"上级价格主管部门对下级价格主管部门已经生效的行政行为，发现确有错误的", "有权予以纠正或者责令重新处理", .right⟩
theorem rule_888be99381b8_19 (e : Evidence) :
    applyRule check_888be99381b8_19 e = result check_888be99381b8_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_888be99381b8_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_888be99381b8_19.response = .yes :=
  triggered_iff check_888be99381b8_19 e
example : tests check_888be99381b8_19 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第二十五条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_888be99381b8_25 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或提起诉讼", .option⟩
theorem rule_888be99381b8_25 (e : Evidence) :
    applyRule check_888be99381b8_25 e = result check_888be99381b8_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_888be99381b8_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_888be99381b8_25.response = .yes :=
  triggered_iff check_888be99381b8_25 e
example : tests check_888be99381b8_25 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第十四条（节选）　单位各部门应配合保卫组织做好保卫工作，对本部门存在的内部治安隐患，应及时消除，无法消除的，应及时报告行政领导和保卫组织，并采取必要的防范措施。
分句明示条件·完整前件与应办分支
-/
def check_cb1dedc137d1_14 : Rule :=
  ⟨"单位各部门应配合保卫组织做好保卫工作，对本部门存在的内部治安隐患，应及时消除，无法消除的", "应及时报告行政领导和保卫组织，并采取必要的防范措施", .duty⟩
theorem rule_cb1dedc137d1_14 (e : Evidence) :
    applyRule check_cb1dedc137d1_14 e = result check_cb1dedc137d1_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cb1dedc137d1_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cb1dedc137d1_14.response = .yes :=
  triggered_iff check_cb1dedc137d1_14 e
example : tests check_cb1dedc137d1_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第二十一条（节选）　拖拉机等农业机械在道路以外的乡（镇）、村道和田间、场院发生事故，属于轻微事故、一般事故的，由农业机械管理部门负责处理；
分句明示条件·完整前件与指定办理分支
-/
def check_258f51bbffcd_21 : Rule :=
  ⟨"拖拉机等农业机械在道路以外的乡（镇）、村道和田间、场院发生事故，属于轻微事故、一般事故的", "由农业机械管理部门负责处理", .assignment⟩
theorem rule_258f51bbffcd_21 (e : Evidence) :
    applyRule check_258f51bbffcd_21 e = result check_258f51bbffcd_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_258f51bbffcd_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_258f51bbffcd_21.response = .yes :=
  triggered_iff check_258f51bbffcd_21 e
example : tests check_258f51bbffcd_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第十一条（节选）　法律、法规、规章未规定标准的，按省级农民负担监督管理部门会同财政、物价部门共同审核同意，省人民政府批准的文件执行。
分句明示条件·完整前件与适用依据分支
-/
def check_0e82387f850e_11 : Rule :=
  ⟨"法律、法规、规章未规定标准的", "按省级农民负担监督管理部门会同财政、物价部门共同审核同意，省人民政府批准的文件执行", .referral⟩
theorem rule_0e82387f850e_11 (e : Evidence) :
    applyRule check_0e82387f850e_11 e = result check_0e82387f850e_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0e82387f850e_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0e82387f850e_11.response = .yes :=
  triggered_iff check_0e82387f850e_11 e
example : tests check_0e82387f850e_11 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第四十五条（节选）　本条例施行前，土地权利已经登记部门登记的，不再重新办理登记。
分句明示条件·完整前件与排除分支
-/
def check_2e6325da2d62_45 : Rule :=
  ⟨"本条例施行前，土地权利已经登记部门登记的", "不再重新办理登记", .exclusion⟩
theorem rule_2e6325da2d62_45 (e : Evidence) :
    applyRule check_2e6325da2d62_45 e = result check_2e6325da2d62_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2e6325da2d62_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2e6325da2d62_45.response = .yes :=
  triggered_iff check_2e6325da2d62_45 e
example : tests check_2e6325da2d62_45 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第十条（节选）　申请人因不可抗力或者其他正当理由不能在本条例规定的期限内申请登记的，在障碍消除后，申请登记的时限可以顺延。
分句明示条件·完整前件与可选分支
-/
def check_ce545c71258e_10 : Rule :=
  ⟨"申请人因不可抗力或者其他正当理由不能在本条例规定的期限内申请登记的", "在障碍消除后，申请登记的时限可以顺延", .option⟩
theorem rule_ce545c71258e_10 (e : Evidence) :
    applyRule check_ce545c71258e_10 e = result check_ce545c71258e_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ce545c71258e_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ce545c71258e_10.response = .yes :=
  triggered_iff check_ce545c71258e_10 e
example : tests check_ce545c71258e_10 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第三十八条（节选）　本条例施行前，房屋产权已经登记部门登记的，不再重新办理登记。
分句明示条件·完整前件与排除分支
-/
def check_ce545c71258e_38 : Rule :=
  ⟨"本条例施行前，房屋产权已经登记部门登记的", "不再重新办理登记", .exclusion⟩
theorem rule_ce545c71258e_38 (e : Evidence) :
    applyRule check_ce545c71258e_38 e = result check_ce545c71258e_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ce545c71258e_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ce545c71258e_38.response = .yes :=
  triggered_iff check_ce545c71258e_38 e
example : tests check_ce545c71258e_38 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第四十二条（节选）　当事人逾期不申请复议、也不起诉、又不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。
分句明示条件·完整前件与指定办理分支
-/
def check_ba140424a521_42 : Rule :=
  ⟨"当事人逾期不申请复议、也不起诉、又不履行处罚决定的", "由作出处罚决定的机关申请人民法院强制执行", .assignment⟩
theorem rule_ba140424a521_42 (e : Evidence) :
    applyRule check_ba140424a521_42 e = result check_ba140424a521_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ba140424a521_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ba140424a521_42.response = .yes :=
  triggered_iff check_ba140424a521_42 e
example : tests check_ba140424a521_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第十五条（节选）　相关费用不在保险支付范围的，由见义勇为发生地县级人民政府见义勇为专项经费支付；
分句明示条件·完整前件与指定办理分支
-/
def check_0f8ef197873c_15 : Rule :=
  ⟨"相关费用不在保险支付范围的", "由见义勇为发生地县级人民政府见义勇为专项经费支付", .assignment⟩
theorem rule_0f8ef197873c_15 (e : Evidence) :
    applyRule check_0f8ef197873c_15 e = result check_0f8ef197873c_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0f8ef197873c_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0f8ef197873c_15.response = .yes :=
  triggered_iff check_0f8ef197873c_15 e
example : tests check_0f8ef197873c_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第十七条（节选）　因见义勇为负伤的人员构成伤残的，由县级以上地方人民政府民政、人力资源和社会保障等部门按照《军人抚恤优待条例》、《伤残抚恤管理办法》和《工伤保险条例》的有关规定，依法对其认定、评定伤残等级。
分句明示条件·完整前件与指定办理分支
-/
def check_0f8ef197873c_17 : Rule :=
  ⟨"因见义勇为负伤的人员构成伤残的", "由县级以上地方人民政府民政、人力资源和社会保障等部门按照《军人抚恤优待条例》、《伤残抚恤管理办法》和《工伤保险条例》的有关规定，依法对其认定、评定伤残等级", .assignment⟩
theorem rule_0f8ef197873c_17 (e : Evidence) :
    applyRule check_0f8ef197873c_17 e = result check_0f8ef197873c_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0f8ef197873c_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0f8ef197873c_17.response = .yes :=
  triggered_iff check_0f8ef197873c_17 e
example : tests check_0f8ef197873c_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第四十八条（节选）　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。
分句明示条件·完整前件与可选分支
-/
def check_0b08bedcdc43_48 : Rule :=
  ⟨"常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织关于特定问题的调查委员会", .option⟩
theorem rule_0b08bedcdc43_48 (e : Evidence) :
    applyRule check_0b08bedcdc43_48 e = result check_0b08bedcdc43_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0b08bedcdc43_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0b08bedcdc43_48.response = .yes :=
  triggered_iff check_0b08bedcdc43_48 e
example : tests check_0b08bedcdc43_48 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第五十五条（节选）　违反本办法规定，无正当理由对依法履行职责的工会工作人员调动工作岗位、扣减工资福利、降职降级、免除职务等，或者存在其他打击报复行为的，由劳动行政部门责令改正并恢复原工作；
分句明示条件·完整前件与指定办理分支
-/
def check_e6a3cf3b0c02_55 : Rule :=
  ⟨"违反本办法规定，无正当理由对依法履行职责的工会工作人员调动工作岗位、扣减工资福利、降职降级、免除职务等，或者存在其他打击报复行为的", "由劳动行政部门责令改正并恢复原工作", .assignment⟩
theorem rule_e6a3cf3b0c02_55 (e : Evidence) :
    applyRule check_e6a3cf3b0c02_55 e = result check_e6a3cf3b0c02_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e6a3cf3b0c02_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e6a3cf3b0c02_55.response = .yes :=
  triggered_iff check_e6a3cf3b0c02_55 e
example : tests check_e6a3cf3b0c02_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第五十七条（节选）　违反本办法规定，侵占、挪用、任意调拨工会经费和财产拒不返还的，工会可以向人民法院提起诉讼，要求返还并赔偿损失。
分句明示条件·完整前件与可选分支
-/
def check_e6a3cf3b0c02_57 : Rule :=
  ⟨"违反本办法规定，侵占、挪用、任意调拨工会经费和财产拒不返还的", "工会可以向人民法院提起诉讼，要求返还并赔偿损失", .option⟩
theorem rule_e6a3cf3b0c02_57 (e : Evidence) :
    applyRule check_e6a3cf3b0c02_57 e = result check_e6a3cf3b0c02_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e6a3cf3b0c02_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e6a3cf3b0c02_57.response = .yes :=
  triggered_iff check_e6a3cf3b0c02_57 e
example : tests check_e6a3cf3b0c02_57 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第三十条（节选）　经营者提供服务违反保价约定的，按照约定的保价额赔偿消费者损失。
分句明示条件·完整前件与适用依据分支
-/
def check_daa5c4dc28a9_30 : Rule :=
  ⟨"经营者提供服务违反保价约定的", "按照约定的保价额赔偿消费者损失", .referral⟩
theorem rule_daa5c4dc28a9_30 (e : Evidence) :
    applyRule check_daa5c4dc28a9_30 e = result check_daa5c4dc28a9_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_daa5c4dc28a9_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_daa5c4dc28a9_30.response = .yes :=
  triggered_iff check_daa5c4dc28a9_30 e
example : tests check_daa5c4dc28a9_30 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第三十六条（节选）　当事人对行政处罚决定不服的，可依法申请复议或提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_536d3066d874_36 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请复议或提起诉讼", .option⟩
theorem rule_536d3066d874_36 (e : Evidence) :
    applyRule check_536d3066d874_36 e = result check_536d3066d874_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_536d3066d874_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_536d3066d874_36.response = .yes :=
  triggered_iff check_536d3066d874_36 e
example : tests check_536d3066d874_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第五条（节选）　公安机关对集会、游行、示威的管辖权不明的，由共同上一级公安机关指定管辖。
分句明示条件·完整前件与指定办理分支
-/
def check_1f0192212018_5 : Rule :=
  ⟨"公安机关对集会、游行、示威的管辖权不明的", "由共同上一级公安机关指定管辖", .assignment⟩
theorem rule_1f0192212018_5 (e : Evidence) :
    applyRule check_1f0192212018_5 e = result check_1f0192212018_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1f0192212018_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1f0192212018_5.response = .yes :=
  triggered_iff check_1f0192212018_5 e
example : tests check_1f0192212018_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第二十五条（节选）　参加集会、游行、示威的人员违反本实施办法第二十一条、第二十二条规定，或者有其他违法犯罪行为的，人民警察可以将其强行带离现场或者立即予以拘留。
分句明示条件·完整前件与可选分支
-/
def check_1f0192212018_25 : Rule :=
  ⟨"参加集会、游行、示威的人员违反本实施办法第二十一条、第二十二条规定，或者有其他违法犯罪行为的", "人民警察可以将其强行带离现场或者立即予以拘留", .option⟩
theorem rule_1f0192212018_25 (e : Evidence) :
    applyRule check_1f0192212018_25 e = result check_1f0192212018_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1f0192212018_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1f0192212018_25.response = .yes :=
  triggered_iff check_1f0192212018_25 e
example : tests check_1f0192212018_25 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第十九条（节选）　工会劳动法律监督委员会认为用人单位可能违反本条例第十八条所列事项的，可以给予口头提示、沟通协商；
分句明示条件·完整前件与可选分支
-/
def check_65c6174df4a3_19 : Rule :=
  ⟨"工会劳动法律监督委员会认为用人单位可能违反本条例第十八条所列事项的", "可以给予口头提示、沟通协商", .option⟩
theorem rule_65c6174df4a3_19 (e : Evidence) :
    applyRule check_65c6174df4a3_19 e = result check_65c6174df4a3_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65c6174df4a3_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65c6174df4a3_19.response = .yes :=
  triggered_iff check_65c6174df4a3_19 e
example : tests check_65c6174df4a3_19 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第四十二条（节选）　利用志愿服务组织、志愿者或者以志愿服务组织、志愿者的名义进行非法、营利活动的，由民政、市场监督管理、公安等部门依法查处。
分句明示条件·完整前件与指定办理分支
-/
def check_6a930fcade2b_42 : Rule :=
  ⟨"利用志愿服务组织、志愿者或者以志愿服务组织、志愿者的名义进行非法、营利活动的", "由民政、市场监督管理、公安等部门依法查处", .assignment⟩
theorem rule_6a930fcade2b_42 (e : Evidence) :
    applyRule check_6a930fcade2b_42 e = result check_6a930fcade2b_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6a930fcade2b_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6a930fcade2b_42.response = .yes :=
  triggered_iff check_6a930fcade2b_42 e
example : tests check_6a930fcade2b_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第十条（节选）　对新兴行业、领域的房屋使用安全监督管理职责不明确的，由县级以上地方人民政府按照业务相近的原则确定监督管理部门。
分句明示条件·完整前件与指定办理分支
-/
def check_acc8978a5a84_10 : Rule :=
  ⟨"对新兴行业、领域的房屋使用安全监督管理职责不明确的", "由县级以上地方人民政府按照业务相近的原则确定监督管理部门", .assignment⟩
theorem rule_acc8978a5a84_10 (e : Evidence) :
    applyRule check_acc8978a5a84_10 e = result check_acc8978a5a84_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_acc8978a5a84_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_acc8978a5a84_10.response = .yes :=
  triggered_iff check_acc8978a5a84_10 e
example : tests check_acc8978a5a84_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第二十四条（节选）　义务兵服现役期间被评为有灵魂、有本事、有血性、有品德优秀军人的，由其优待金发放单位增发优待奖励金，标准为当年优待金的百分之十。
分句明示条件·完整前件与指定办理分支
-/
def check_e28281b09d7b_24 : Rule :=
  ⟨"义务兵服现役期间被评为有灵魂、有本事、有血性、有品德优秀军人的", "由其优待金发放单位增发优待奖励金，标准为当年优待金的百分之十", .assignment⟩
theorem rule_e28281b09d7b_24 (e : Evidence) :
    applyRule check_e28281b09d7b_24 e = result check_e28281b09d7b_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e28281b09d7b_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e28281b09d7b_24.response = .yes :=
  triggered_iff check_e28281b09d7b_24 e
example : tests check_e28281b09d7b_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第二十八条（节选）　抚恤优待对象按照属地原则，参加基本医疗保险和基本养老保险的，根据有关规定享受缴费参保优惠政策。
分句明示条件·完整前件与适用依据分支
-/
def check_e28281b09d7b_28 : Rule :=
  ⟨"抚恤优待对象按照属地原则，参加基本医疗保险和基本养老保险的", "根据有关规定享受缴费参保优惠政策", .referral⟩
theorem rule_e28281b09d7b_28 (e : Evidence) :
    applyRule check_e28281b09d7b_28 e = result check_e28281b09d7b_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e28281b09d7b_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e28281b09d7b_28.response = .yes :=
  triggered_iff check_e28281b09d7b_28 e
example : tests check_e28281b09d7b_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第三十四条（节选）　随军的军人配偶从事个体经营的，按照规定享受增值税和个人所得税优惠；
分句明示条件·完整前件与适用依据分支
-/
def check_e28281b09d7b_34 : Rule :=
  ⟨"随军的军人配偶从事个体经营的", "按照规定享受增值税和个人所得税优惠", .referral⟩
theorem rule_e28281b09d7b_34 (e : Evidence) :
    applyRule check_e28281b09d7b_34 e = result check_e28281b09d7b_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e28281b09d7b_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e28281b09d7b_34.response = .yes :=
  triggered_iff check_e28281b09d7b_34 e
example : tests check_e28281b09d7b_34 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第三十五条（节选）　未经批准进入保护区修筑设施的，由保护区管理机构责令其限期拆除，恢复植被；
分句明示条件·完整前件与指定办理分支
-/
def check_8c2a5e439b99_35 : Rule :=
  ⟨"未经批准进入保护区修筑设施的", "由保护区管理机构责令其限期拆除，恢复植被", .assignment⟩
theorem rule_8c2a5e439b99_35 (e : Evidence) :
    applyRule check_8c2a5e439b99_35 e = result check_8c2a5e439b99_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8c2a5e439b99_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8c2a5e439b99_35.response = .yes :=
  triggered_iff check_8c2a5e439b99_35 e
example : tests check_8c2a5e439b99_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第三十条（节选）　参加森林火灾扑救，被确认为见义勇为的，按照《福建省奖励和保护见义勇为人员条例》的规定执行；
分句明示条件·完整前件与适用依据分支
-/
def check_7241dc953955_30 : Rule :=
  ⟨"参加森林火灾扑救，被确认为见义勇为的", "按照《福建省奖励和保护见义勇为人员条例》的规定执行", .referral⟩
theorem rule_7241dc953955_30 (e : Evidence) :
    applyRule check_7241dc953955_30 e = result check_7241dc953955_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7241dc953955_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7241dc953955_30.response = .yes :=
  triggered_iff check_7241dc953955_30 e
example : tests check_7241dc953955_30 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省水政监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128719cf62fae
原文节选
第十五条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议，或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_5bae0adced72_15 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可以依法申请行政复议，或者提起行政诉讼", .option⟩
theorem rule_5bae0adced72_15 (e : Evidence) :
    applyRule check_5bae0adced72_15 e = result check_5bae0adced72_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5bae0adced72_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5bae0adced72_15.response = .yes :=
  triggered_iff check_5bae0adced72_15 e
example : tests check_5bae0adced72_15 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第四十三条（节选）　遇险船舶、海上设施瞒报、谎报海上险情的，由此发生的海上搜寻救助费用由当事人承担。
分句明示条件·完整前件与指定办理分支
-/
def check_f310a655a25c_43 : Rule :=
  ⟨"遇险船舶、海上设施瞒报、谎报海上险情的", "由此发生的海上搜寻救助费用由当事人承担", .assignment⟩
theorem rule_f310a655a25c_43 (e : Evidence) :
    applyRule check_f310a655a25c_43 e = result check_f310a655a25c_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f310a655a25c_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f310a655a25c_43.response = .yes :=
  triggered_iff check_f310a655a25c_43 e
example : tests check_f310a655a25c_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第二十三条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或向人民法院起诉。
分句明示条件·完整前件与可选分支
-/
def check_25d68d00f837_23 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或向人民法院起诉", .option⟩
theorem rule_25d68d00f837_23 (e : Evidence) :
    applyRule check_25d68d00f837_23 e = result check_25d68d00f837_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25d68d00f837_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25d68d00f837_23.response = .yes :=
  triggered_iff check_25d68d00f837_23 e
example : tests check_25d68d00f837_23 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第二十八条（节选）　因物业服务区域调整等原因需要解散业主大会的，由业主委员会、业主监事会、物业服务企业、村（居）民委员会组成清算组，在乡（镇）人民政府或者街道办事处监督下，做好物业服务区域内业主共同财产清算工作。
分句明示条件·完整前件与指定办理分支
-/
def check_52156570acf2_28 : Rule :=
  ⟨"因物业服务区域调整等原因需要解散业主大会的", "由业主委员会、业主监事会、物业服务企业、村（居）民委员会组成清算组，在乡（镇）人民政府或者街道办事处监督下，做好物业服务区域内业主共同财产清算工作", .assignment⟩
theorem rule_52156570acf2_28 (e : Evidence) :
    applyRule check_52156570acf2_28 e = result check_52156570acf2_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52156570acf2_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52156570acf2_28.response = .yes :=
  triggered_iff check_52156570acf2_28 e
example : tests check_52156570acf2_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第八十八条（节选）　其他管理人按照物业服务合同约定，为业主提供建筑物及其附属设施维修养护、环境卫生和相关秩序管理维护等物业服务的，适用本条例有关物业服务合同的规定。
分句明示条件·完整前件与适用依据分支
-/
def check_52156570acf2_88 : Rule :=
  ⟨"其他管理人按照物业服务合同约定，为业主提供建筑物及其附属设施维修养护、环境卫生和相关秩序管理维护等物业服务的", "适用本条例有关物业服务合同的规定", .referral⟩
theorem rule_52156570acf2_88 (e : Evidence) :
    applyRule check_52156570acf2_88 e = result check_52156570acf2_88.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52156570acf2_88.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52156570acf2_88.response = .yes :=
  triggered_iff check_52156570acf2_88 e
example : tests check_52156570acf2_88 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第四十一条（节选）　公安机关商请农业农村主管部门给予检验、认定、无害化处理等协助的，农业农村主管部门应当给予协助。
分句明示条件·完整前件与应办分支
-/
def check_f61940fa982d_41 : Rule :=
  ⟨"公安机关商请农业农村主管部门给予检验、认定、无害化处理等协助的", "农业农村主管部门应当给予协助", .duty⟩
theorem rule_f61940fa982d_41 (e : Evidence) :
    applyRule check_f61940fa982d_41 e = result check_f61940fa982d_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f61940fa982d_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f61940fa982d_41.response = .yes :=
  triggered_iff check_f61940fa982d_41 e
example : tests check_f61940fa982d_41 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第二十六条（节选）　违反本办法第六条第五项、第十一条第四项规定，对淫秽色情表演、卖淫嫖娼违法犯罪活动放任不管，不采取措施制止的，由县级以上公安机关责令停业整顿，并处一万元以上十万元以下的罚款；
分句明示条件·完整前件与指定办理分支
-/
def check_c4cdc9040c4a_26 : Rule :=
  ⟨"违反本办法第六条第五项、第十一条第四项规定，对淫秽色情表演、卖淫嫖娼违法犯罪活动放任不管，不采取措施制止的", "由县级以上公安机关责令停业整顿，并处一万元以上十万元以下的罚款", .assignment⟩
theorem rule_c4cdc9040c4a_26 (e : Evidence) :
    applyRule check_c4cdc9040c4a_26 e = result check_c4cdc9040c4a_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4cdc9040c4a_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4cdc9040c4a_26.response = .yes :=
  triggered_iff check_c4cdc9040c4a_26 e
example : tests check_c4cdc9040c4a_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第三十六条（节选）　公安民警违反本办法规定，在治安管理中，滥用职权、玩忽职守、徇私舞弊的，由上级主管部门或者所在单位根据情节给予批评教育或者行政处分；
分句明示条件·完整前件与指定办理分支
-/
def check_c4cdc9040c4a_36 : Rule :=
  ⟨"公安民警违反本办法规定，在治安管理中，滥用职权、玩忽职守、徇私舞弊的", "由上级主管部门或者所在单位根据情节给予批评教育或者行政处分", .assignment⟩
theorem rule_c4cdc9040c4a_36 (e : Evidence) :
    applyRule check_c4cdc9040c4a_36 e = result check_c4cdc9040c4a_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4cdc9040c4a_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4cdc9040c4a_36.response = .yes :=
  triggered_iff check_c4cdc9040c4a_36 e
example : tests check_c4cdc9040c4a_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第五十五条（节选）　任何单位和个人明知他人从事国家明令禁止的污染环境、破坏生态的生产经营活动的，不得为其违法生产经营活动提供经营场所、运输、保管、仓储等条件。
分句明示条件·完整前件与禁止分支
-/
def check_476cf185ee3b_55 : Rule :=
  ⟨"任何单位和个人明知他人从事国家明令禁止的污染环境、破坏生态的生产经营活动的", "不得为其违法生产经营活动提供经营场所、运输、保管、仓储等条件", .ban⟩
theorem rule_476cf185ee3b_55 (e : Evidence) :
    applyRule check_476cf185ee3b_55 e = result check_476cf185ee3b_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_476cf185ee3b_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_476cf185ee3b_55.response = .yes :=
  triggered_iff check_476cf185ee3b_55 e
example : tests check_476cf185ee3b_55 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第二条（节选）　个人或者单个家庭自用电梯不适用本条例，但是改作公共使用的，依照本条例执行。
分句明示条件·完整前件与适用依据分支
-/
def check_28cf3d04b0e9_2 : Rule :=
  ⟨"个人或者单个家庭自用电梯不适用本条例，但是改作公共使用的", "依照本条例执行", .referral⟩
theorem rule_28cf3d04b0e9_2 (e : Evidence) :
    applyRule check_28cf3d04b0e9_2 e = result check_28cf3d04b0e9_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_28cf3d04b0e9_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_28cf3d04b0e9_2.response = .yes :=
  triggered_iff check_28cf3d04b0e9_2 e
example : tests check_28cf3d04b0e9_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第三十条（节选）　采矿权人申请采矿权抵押的，应向抵押权人提交采矿许可证和矿山开发经营现状报告。
分句明示条件·完整前件与应办分支
-/
def check_db10386e0afb_30 : Rule :=
  ⟨"采矿权人申请采矿权抵押的", "应向抵押权人提交采矿许可证和矿山开发经营现状报告", .duty⟩
theorem rule_db10386e0afb_30 (e : Evidence) :
    applyRule check_db10386e0afb_30 e = result check_db10386e0afb_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db10386e0afb_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db10386e0afb_30.response = .yes :=
  triggered_iff check_db10386e0afb_30 e
example : tests check_db10386e0afb_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第四十二条（节选）　按照《中华人民共和国矿产资源法》等有关调整矿产资源法律、法规的规定，应给予行政处罚而不给予行政处罚的，上级地质矿产主管部门有权责令改正或者直接给予行政处罚。
分句明示条件·完整前件与行权分支
-/
def check_db10386e0afb_42 : Rule :=
  ⟨"按照《中华人民共和国矿产资源法》等有关调整矿产资源法律、法规的规定，应给予行政处罚而不给予行政处罚的", "上级地质矿产主管部门有权责令改正或者直接给予行政处罚", .right⟩
theorem rule_db10386e0afb_42 (e : Evidence) :
    applyRule check_db10386e0afb_42 e = result check_db10386e0afb_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db10386e0afb_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db10386e0afb_42.response = .yes :=
  triggered_iff check_db10386e0afb_42 e
example : tests check_db10386e0afb_42 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
