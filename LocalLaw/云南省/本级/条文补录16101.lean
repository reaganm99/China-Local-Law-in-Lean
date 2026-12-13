import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第十九条（节选）　法律、法规对产品质量检验机构另有规定的，依照有关法律、法规的规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_a038fca6cae9_19 : Rule :=
  ⟨"法律、法规对产品质量检验机构另有规定的", "依照有关法律、法规的规定执行", .referral⟩
theorem rule_a038fca6cae9_19 (e : Evidence) :
    applyRule check_a038fca6cae9_19 e = result check_a038fca6cae9_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a038fca6cae9_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a038fca6cae9_19.response = .yes :=
  triggered_iff check_a038fca6cae9_19 e
example : tests check_a038fca6cae9_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第二十一条（节选）　省人大常委会对重大经济事项监督时，需要作出决议、决定，但有关重大事实不清的，可以组织特定问题调查委员会进行调查，并根据调查委员会的调查报告作出相应的决议、决定。
分句明示条件·完整前件与可选分支
-/
def check_45e8c844b237_21 : Rule :=
  ⟨"省人大常委会对重大经济事项监督时，需要作出决议、决定，但有关重大事实不清的", "可以组织特定问题调查委员会进行调查，并根据调查委员会的调查报告作出相应的决议、决定", .option⟩
theorem rule_45e8c844b237_21 (e : Evidence) :
    applyRule check_45e8c844b237_21 e = result check_45e8c844b237_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_45e8c844b237_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_45e8c844b237_21.response = .yes :=
  triggered_iff check_45e8c844b237_21 e
example : tests check_45e8c844b237_21 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第二十九条（节选）　对依照本条例作出的行政处罚不服的，依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的有关规定办理。
分句明示条件·完整前件与适用依据分支
-/
def check_b22d08aeb300_29 : Rule :=
  ⟨"对依照本条例作出的行政处罚不服的", "依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的有关规定办理", .referral⟩
theorem rule_b22d08aeb300_29 (e : Evidence) :
    applyRule check_b22d08aeb300_29 e = result check_b22d08aeb300_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b22d08aeb300_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b22d08aeb300_29.response = .yes :=
  triggered_iff check_b22d08aeb300_29 e
example : tests check_b22d08aeb300_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第三十八条（节选）　面向警务辅助人员招录人民警察的，按照国家有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_78a7762085a8_38 : Rule :=
  ⟨"面向警务辅助人员招录人民警察的", "按照国家有关规定执行", .referral⟩
theorem rule_78a7762085a8_38 (e : Evidence) :
    applyRule check_78a7762085a8_38 e = result check_78a7762085a8_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_78a7762085a8_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_78a7762085a8_38.response = .yes :=
  triggered_iff check_78a7762085a8_38 e
example : tests check_78a7762085a8_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第十三条（节选）　农业机械及驾驶、操作人员因跨区作业不能返回原籍参加定期检验、审验的，由原发证的农机监理机构委托作业所在地的农机监理机构代检、代审。
分句明示条件·完整前件与指定办理分支
-/
def check_20cb3e65ad13_13 : Rule :=
  ⟨"农业机械及驾驶、操作人员因跨区作业不能返回原籍参加定期检验、审验的", "由原发证的农机监理机构委托作业所在地的农机监理机构代检、代审", .assignment⟩
theorem rule_20cb3e65ad13_13 (e : Evidence) :
    applyRule check_20cb3e65ad13_13 e = result check_20cb3e65ad13_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20cb3e65ad13_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20cb3e65ad13_13.response = .yes :=
  triggered_iff check_20cb3e65ad13_13 e
example : tests check_20cb3e65ad13_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第十八条（节选）　上道路行驶的拖拉机发生交通事故的，由公安机关按照国家有关规定处理。
分句明示条件·完整前件与指定办理分支
-/
def check_20cb3e65ad13_18 : Rule :=
  ⟨"上道路行驶的拖拉机发生交通事故的", "由公安机关按照国家有关规定处理", .assignment⟩
theorem rule_20cb3e65ad13_18 (e : Evidence) :
    applyRule check_20cb3e65ad13_18 e = result check_20cb3e65ad13_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20cb3e65ad13_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20cb3e65ad13_18.response = .yes :=
  triggered_iff check_20cb3e65ad13_18 e
example : tests check_20cb3e65ad13_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第二十七条（节选）　逾期不申请复议，也不起诉，又不执行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。
分句明示条件·完整前件与指定办理分支
-/
def check_20cb3e65ad13_27 : Rule :=
  ⟨"逾期不申请复议，也不起诉，又不执行处罚决定的", "由作出处罚决定的机关申请人民法院强制执行", .assignment⟩
theorem rule_20cb3e65ad13_27 (e : Evidence) :
    applyRule check_20cb3e65ad13_27 e = result check_20cb3e65ad13_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20cb3e65ad13_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20cb3e65ad13_27.response = .yes :=
  triggered_iff check_20cb3e65ad13_27 e
example : tests check_20cb3e65ad13_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第三十二条（节选）　对依照本条例作出的行政处罚不服的，依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的有关规定办理。
分句明示条件·完整前件与适用依据分支
-/
def check_3721f41a2614_32 : Rule :=
  ⟨"对依照本条例作出的行政处罚不服的", "依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的有关规定办理", .referral⟩
theorem rule_3721f41a2614_32 (e : Evidence) :
    applyRule check_3721f41a2614_32 e = result check_3721f41a2614_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3721f41a2614_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3721f41a2614_32.response = .yes :=
  triggered_iff check_3721f41a2614_32 e
example : tests check_3721f41a2614_32 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第四十五条（节选）　在同一医疗机构设置规划区域内，多个社会主体同时申请举办医疗机构超出规划限定数额的，由具有审批权限的卫生行政部门通过公开竞争方式确定举办主体。
分句明示条件·完整前件与指定办理分支
-/
def check_eb51bd8a8dac_45 : Rule :=
  ⟨"在同一医疗机构设置规划区域内，多个社会主体同时申请举办医疗机构超出规划限定数额的", "由具有审批权限的卫生行政部门通过公开竞争方式确定举办主体", .assignment⟩
theorem rule_eb51bd8a8dac_45 (e : Evidence) :
    applyRule check_eb51bd8a8dac_45 e = result check_eb51bd8a8dac_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb51bd8a8dac_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb51bd8a8dac_45.response = .yes :=
  triggered_iff check_eb51bd8a8dac_45 e
example : tests check_eb51bd8a8dac_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第十条（节选）　受到停止执业处罚期满未逾3年的，不得担任司法鉴定机构的法定代表人或者负责人。
分句明示条件·完整前件与禁止分支
-/
def check_1e78d0a27883_10 : Rule :=
  ⟨"受到停止执业处罚期满未逾3年的", "不得担任司法鉴定机构的法定代表人或者负责人", .ban⟩
theorem rule_1e78d0a27883_10 (e : Evidence) :
    applyRule check_1e78d0a27883_10 e = result check_1e78d0a27883_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e78d0a27883_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e78d0a27883_10.response = .yes :=
  triggered_iff check_1e78d0a27883_10 e
example : tests check_1e78d0a27883_10 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第三十四条（节选）　经审查，备案审查工作机构、相关专工委认为规范性文件有本条例第三章第二节所列情形之一的，可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况。
分句明示条件·完整前件与可选分支
-/
def check_82e591382a37_34 : Rule :=
  ⟨"经审查，备案审查工作机构、相关专工委认为规范性文件有本条例第三章第二节所列情形之一的", "可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况", .option⟩
theorem rule_82e591382a37_34 (e : Evidence) :
    applyRule check_82e591382a37_34 e = result check_82e591382a37_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_82e591382a37_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_82e591382a37_34.response = .yes :=
  triggered_iff check_82e591382a37_34 e
example : tests check_82e591382a37_34 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文节选
第二十四条（节选）　当事人对行政处罚不服的，可依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_e38c14fe24de_24 : Rule :=
  ⟨"当事人对行政处罚不服的", "可依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_e38c14fe24de_24 (e : Evidence) :
    applyRule check_e38c14fe24de_24 e = result check_e38c14fe24de_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e38c14fe24de_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e38c14fe24de_24.response = .yes :=
  triggered_iff check_e38c14fe24de_24 e
example : tests check_e38c14fe24de_24 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第四十七条（节选）　被责令停止招生或者停止办园的，由县级教育行政部门向社会公示。
分句明示条件·完整前件与指定办理分支
-/
def check_f8a63c1ff232_47 : Rule :=
  ⟨"被责令停止招生或者停止办园的", "由县级教育行政部门向社会公示", .assignment⟩
theorem rule_f8a63c1ff232_47 (e : Evidence) :
    applyRule check_f8a63c1ff232_47 e = result check_f8a63c1ff232_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f8a63c1ff232_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f8a63c1ff232_47.response = .yes :=
  triggered_iff check_f8a63c1ff232_47 e
example : tests check_f8a63c1ff232_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第五十五条（节选）　学生、学生父母或者其他监护人以及其他人员违反本条例规定，构成违反治安管理行为的，由公安机关依法处理；
分句明示条件·完整前件与指定办理分支
-/
def check_97b28c9ae061_55 : Rule :=
  ⟨"学生、学生父母或者其他监护人以及其他人员违反本条例规定，构成违反治安管理行为的", "由公安机关依法处理", .assignment⟩
theorem rule_97b28c9ae061_55 (e : Evidence) :
    applyRule check_97b28c9ae061_55 e = result check_97b28c9ae061_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_97b28c9ae061_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_97b28c9ae061_55.response = .yes :=
  triggered_iff check_97b28c9ae061_55 e
example : tests check_97b28c9ae061_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第二条（节选）　有关法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_2f23ad7f1a9c_2 : Rule :=
  ⟨"有关法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的", "适用其规定", .referral⟩
theorem rule_2f23ad7f1a9c_2 (e : Evidence) :
    applyRule check_2f23ad7f1a9c_2 e = result check_2f23ad7f1a9c_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2f23ad7f1a9c_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2f23ad7f1a9c_2.response = .yes :=
  triggered_iff check_2f23ad7f1a9c_2 e
example : tests check_2f23ad7f1a9c_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第五十八条（节选）　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会进行调查。
分句明示条件·完整前件与可选分支
-/
def check_3bc990566fe4_58 : Rule :=
  ⟨"常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织关于特定问题的调查委员会进行调查", .option⟩
theorem rule_3bc990566fe4_58 (e : Evidence) :
    applyRule check_3bc990566fe4_58 e = result check_3bc990566fe4_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3bc990566fe4_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3bc990566fe4_58.response = .yes :=
  triggered_iff check_3bc990566fe4_58 e
example : tests check_3bc990566fe4_58 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第五十一条（节选）　违反本办法规定，对侵害妇女权益的申诉、控告、检举，推诿、拖延、压制不予查处，或者对提出申诉、控告、检举的人进行打击报复的，由其所在单位、主管部门或者上级机关责令改正，并依法对直接负责的主管人员和其他直接责任人员给予行政处分。
分句明示条件·完整前件与指定办理分支
-/
def check_8db231baf677_51 : Rule :=
  ⟨"违反本办法规定，对侵害妇女权益的申诉、控告、检举，推诿、拖延、压制不予查处，或者对提出申诉、控告、检举的人进行打击报复的", "由其所在单位、主管部门或者上级机关责令改正，并依法对直接负责的主管人员和其他直接责任人员给予行政处分", .assignment⟩
theorem rule_8db231baf677_51 (e : Evidence) :
    applyRule check_8db231baf677_51 e = result check_8db231baf677_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8db231baf677_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8db231baf677_51.response = .yes :=
  triggered_iff check_8db231baf677_51 e
example : tests check_8db231baf677_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第四十三条（节选）　对依照本条例作出的行政处罚不服的，依照行政复议和行政诉讼的有关法律、法规规定办理。
分句明示条件·完整前件与适用依据分支
-/
def check_4b13c7f8c6f2_43 : Rule :=
  ⟨"对依照本条例作出的行政处罚不服的", "依照行政复议和行政诉讼的有关法律、法规规定办理", .referral⟩
theorem rule_4b13c7f8c6f2_43 (e : Evidence) :
    applyRule check_4b13c7f8c6f2_43 e = result check_4b13c7f8c6f2_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b13c7f8c6f2_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b13c7f8c6f2_43.response = .yes :=
  triggered_iff check_4b13c7f8c6f2_43 e
example : tests check_4b13c7f8c6f2_43 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第二十七条（节选）　当事人对行政处罚决定不服的，依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定办理。
分句明示条件·完整前件与适用依据分支
-/
def check_1822cd00a144_27 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定办理", .referral⟩
theorem rule_1822cd00a144_27 (e : Evidence) :
    applyRule check_1822cd00a144_27 e = result check_1822cd00a144_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1822cd00a144_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1822cd00a144_27.response = .yes :=
  triggered_iff check_1822cd00a144_27 e
example : tests check_1822cd00a144_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第四十一条（节选）　各级人民政府未完成征兵工作任务的，由其上一级人民政府给予通报批评，并对直接负责的主管人员和其他直接责任人员依法给予行政处分。
分句明示条件·完整前件与指定办理分支
-/
def check_4cf538d97d2c_41 : Rule :=
  ⟨"各级人民政府未完成征兵工作任务的", "由其上一级人民政府给予通报批评，并对直接负责的主管人员和其他直接责任人员依法给予行政处分", .assignment⟩
theorem rule_4cf538d97d2c_41 (e : Evidence) :
    applyRule check_4cf538d97d2c_41 e = result check_4cf538d97d2c_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4cf538d97d2c_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4cf538d97d2c_41.response = .yes :=
  triggered_iff check_4cf538d97d2c_41 e
example : tests check_4cf538d97d2c_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第二十九条（节选）　采取应急供水、限水措施可能影响其他行政区域供用水的，由各方人民政府防汛抗旱指挥机构协商一致后实施，并报共同的上一级人民政府防汛抗旱指挥机构备案。
分句明示条件·完整前件与指定办理分支
-/
def check_a6530fa5b52f_29 : Rule :=
  ⟨"采取应急供水、限水措施可能影响其他行政区域供用水的", "由各方人民政府防汛抗旱指挥机构协商一致后实施，并报共同的上一级人民政府防汛抗旱指挥机构备案", .assignment⟩
theorem rule_a6530fa5b52f_29 (e : Evidence) :
    applyRule check_a6530fa5b52f_29 e = result check_a6530fa5b52f_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a6530fa5b52f_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a6530fa5b52f_29.response = .yes :=
  triggered_iff check_a6530fa5b52f_29 e
example : tests check_a6530fa5b52f_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第三十五条（节选）　当事人对行政处罚不服的，按照《中华人民共和国行政诉讼法》和《行政复议条例》的规定办理。
分句明示条件·完整前件与适用依据分支
-/
def check_edad8907ec2f_35 : Rule :=
  ⟨"当事人对行政处罚不服的", "按照《中华人民共和国行政诉讼法》和《行政复议条例》的规定办理", .referral⟩
theorem rule_edad8907ec2f_35 (e : Evidence) :
    applyRule check_edad8907ec2f_35 e = result check_edad8907ec2f_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_edad8907ec2f_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_edad8907ec2f_35.response = .yes :=
  triggered_iff check_edad8907ec2f_35 e
example : tests check_edad8907ec2f_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第九条（节选）　刑事案件的犯罪嫌疑人、被告人因经济困难或者其他原因没有委托辩护人的，本人及其近亲属可以向法律援助机构申请法律援助。
分句明示条件·完整前件与可选分支
-/
def check_88ed7bdd31cf_9 : Rule :=
  ⟨"刑事案件的犯罪嫌疑人、被告人因经济困难或者其他原因没有委托辩护人的", "本人及其近亲属可以向法律援助机构申请法律援助", .option⟩
theorem rule_88ed7bdd31cf_9 (e : Evidence) :
    applyRule check_88ed7bdd31cf_9 e = result check_88ed7bdd31cf_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88ed7bdd31cf_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88ed7bdd31cf_9.response = .yes :=
  triggered_iff check_88ed7bdd31cf_9 e
example : tests check_88ed7bdd31cf_9 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第十条（节选）　其他适用普通程序审理的刑事案件，被告人没有委托辩护人的，人民法院可以通知法律援助机构指派律师担任辩护人。
分句明示条件·完整前件与可选分支
-/
def check_88ed7bdd31cf_10 : Rule :=
  ⟨"其他适用普通程序审理的刑事案件，被告人没有委托辩护人的", "人民法院可以通知法律援助机构指派律师担任辩护人", .option⟩
theorem rule_88ed7bdd31cf_10 (e : Evidence) :
    applyRule check_88ed7bdd31cf_10 e = result check_88ed7bdd31cf_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88ed7bdd31cf_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88ed7bdd31cf_10.response = .yes :=
  triggered_iff check_88ed7bdd31cf_10 e
example : tests check_88ed7bdd31cf_10 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第十二条（节选）　刑事公诉案件的被害人及其法定代理人或者近亲属，刑事自诉案件的自诉人及其法定代理人，刑事附带民事诉讼案件的原告人及其法定代理人，因经济困难没有委托诉讼代理人的，可以向法律援助机构申请法律援助。
分句明示条件·完整前件与可选分支
-/
def check_88ed7bdd31cf_12 : Rule :=
  ⟨"刑事公诉案件的被害人及其法定代理人或者近亲属，刑事自诉案件的自诉人及其法定代理人，刑事附带民事诉讼案件的原告人及其法定代理人，因经济困难没有委托诉讼代理人的", "可以向法律援助机构申请法律援助", .option⟩
theorem rule_88ed7bdd31cf_12 (e : Evidence) :
    applyRule check_88ed7bdd31cf_12 e = result check_88ed7bdd31cf_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88ed7bdd31cf_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88ed7bdd31cf_12.response = .yes :=
  triggered_iff check_88ed7bdd31cf_12 e
example : tests check_88ed7bdd31cf_12 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第四十二条（节选）　消费者因使用商品或者接受服务造成人身伤害、财产损失，经营者不能证明商品或者服务合格的，应当对造成的人身伤害、财产损失承担相应的法律责任。
分句明示条件·完整前件与应办分支
-/
def check_213c6e873c81_42 : Rule :=
  ⟨"消费者因使用商品或者接受服务造成人身伤害、财产损失，经营者不能证明商品或者服务合格的", "应当对造成的人身伤害、财产损失承担相应的法律责任", .duty⟩
theorem rule_213c6e873c81_42 (e : Evidence) :
    applyRule check_213c6e873c81_42 e = result check_213c6e873c81_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_213c6e873c81_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_213c6e873c81_42.response = .yes :=
  triggered_iff check_213c6e873c81_42 e
example : tests check_213c6e873c81_42 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第二十七条（节选）　公民因维护社会治安，保卫或者抢救人民生命和国家、集体、个人所有的财产，同违法犯罪分子英勇斗争而光荣牺牲的，根据《革命烈士褒扬条例》规定，授予烈士称号，并依照有关规定对其家属进行抚恤。
分句明示条件·完整前件与适用依据分支
-/
def check_7782c8f83ee5_27 : Rule :=
  ⟨"公民因维护社会治安，保卫或者抢救人民生命和国家、集体、个人所有的财产，同违法犯罪分子英勇斗争而光荣牺牲的", "根据《革命烈士褒扬条例》规定，授予烈士称号，并依照有关规定对其家属进行抚恤", .referral⟩
theorem rule_7782c8f83ee5_27 (e : Evidence) :
    applyRule check_7782c8f83ee5_27 e = result check_7782c8f83ee5_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7782c8f83ee5_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7782c8f83ee5_27.response = .yes :=
  triggered_iff check_7782c8f83ee5_27 e
example : tests check_7782c8f83ee5_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第三十一条（节选）　不能出示的，有关单位不得为其提供运输、仓储等服务。
分句明示条件·完整前件与禁止分支
-/
def check_0b7bf317dc4a_31 : Rule :=
  ⟨"不能出示的", "有关单位不得为其提供运输、仓储等服务", .ban⟩
theorem rule_0b7bf317dc4a_31 (e : Evidence) :
    applyRule check_0b7bf317dc4a_31 e = result check_0b7bf317dc4a_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0b7bf317dc4a_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0b7bf317dc4a_31.response = .yes :=
  triggered_iff check_0b7bf317dc4a_31 e
example : tests check_0b7bf317dc4a_31 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第二十五条（节选）　当事人对行政处罚决定不服的，可依法申请复议或提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_8c9a3280ebba_25 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请复议或提起诉讼", .option⟩
theorem rule_8c9a3280ebba_25 (e : Evidence) :
    applyRule check_8c9a3280ebba_25 e = result check_8c9a3280ebba_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8c9a3280ebba_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8c9a3280ebba_25.response = .yes :=
  triggered_iff check_8c9a3280ebba_25 e
example : tests check_8c9a3280ebba_25 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第五十八条（节选）　阻碍、拒绝、恐吓和威胁艾滋病防治工作人员执行公务的，由公安机关依法处理；
分句明示条件·完整前件与指定办理分支
-/
def check_e18947a3f914_58 : Rule :=
  ⟨"阻碍、拒绝、恐吓和威胁艾滋病防治工作人员执行公务的", "由公安机关依法处理", .assignment⟩
theorem rule_e18947a3f914_58 (e : Evidence) :
    applyRule check_e18947a3f914_58 e = result check_e18947a3f914_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e18947a3f914_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e18947a3f914_58.response = .yes :=
  triggered_iff check_e18947a3f914_58 e
example : tests check_e18947a3f914_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第三十九条（节选）　未经登记以行业协会名义进行活动的，由登记管理机关予以取缔，没收非法财产。
分句明示条件·完整前件与指定办理分支
-/
def check_a92ef30ec1ab_39 : Rule :=
  ⟨"未经登记以行业协会名义进行活动的", "由登记管理机关予以取缔，没收非法财产", .assignment⟩
theorem rule_a92ef30ec1ab_39 (e : Evidence) :
    applyRule check_a92ef30ec1ab_39 e = result check_a92ef30ec1ab_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a92ef30ec1ab_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a92ef30ec1ab_39.response = .yes :=
  triggered_iff check_a92ef30ec1ab_39 e
example : tests check_a92ef30ec1ab_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第四十六条（节选）　本条例施行前已经登记成立的行业协会，不符合本条例规定的，应当在本条例施行之日起一年内达到本条例规定的要求。
分句明示条件·完整前件与应办分支
-/
def check_a92ef30ec1ab_46 : Rule :=
  ⟨"本条例施行前已经登记成立的行业协会，不符合本条例规定的", "应当在本条例施行之日起一年内达到本条例规定的要求", .duty⟩
theorem rule_a92ef30ec1ab_46 (e : Evidence) :
    applyRule check_a92ef30ec1ab_46 e = result check_a92ef30ec1ab_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a92ef30ec1ab_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a92ef30ec1ab_46.response = .yes :=
  triggered_iff check_a92ef30ec1ab_46 e
example : tests check_a92ef30ec1ab_46 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第五十九条（节选）　牵拉、牵引的宠物、牲畜在道路上因车辆致伤或者死亡的，由公安机关交通管理部门按照交通事故案件处理。
分句明示条件·完整前件与指定办理分支
-/
def check_3448b42a8954_59 : Rule :=
  ⟨"牵拉、牵引的宠物、牲畜在道路上因车辆致伤或者死亡的", "由公安机关交通管理部门按照交通事故案件处理", .assignment⟩
theorem rule_3448b42a8954_59 (e : Evidence) :
    applyRule check_3448b42a8954_59 e = result check_3448b42a8954_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3448b42a8954_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3448b42a8954_59.response = .yes :=
  triggered_iff check_3448b42a8954_59 e
example : tests check_3448b42a8954_59 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第六十五条（节选）　违反道路交通安全法律、法规，发生重大交通事故，公安机关交通管理部门依法作出吊销当事人机动车驾驶证的处罚决定之前，被扣留机动车驾驶证期限未满两年，当事人重新申请机动车驾驶证的，其间隔时间可以自扣留机动车驾驶证之日起相应折抵，扣留1日折抵1日；
分句明示条件·完整前件与可选分支
-/
def check_3448b42a8954_65 : Rule :=
  ⟨"违反道路交通安全法律、法规，发生重大交通事故，公安机关交通管理部门依法作出吊销当事人机动车驾驶证的处罚决定之前，被扣留机动车驾驶证期限未满两年，当事人重新申请机动车驾驶证的", "其间隔时间可以自扣留机动车驾驶证之日起相应折抵，扣留1日折抵1日", .option⟩
theorem rule_3448b42a8954_65 (e : Evidence) :
    applyRule check_3448b42a8954_65 e = result check_3448b42a8954_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3448b42a8954_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3448b42a8954_65.response = .yes :=
  triggered_iff check_3448b42a8954_65 e
example : tests check_3448b42a8954_65 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第六十八条（节选）　车辆在道路以外通行发生的事故，公安机关交通管理部门接到报案的，参照有关法律、法规和本条例的规定办理。
分句明示条件·完整前件与适用依据分支
-/
def check_3448b42a8954_68 : Rule :=
  ⟨"车辆在道路以外通行发生的事故，公安机关交通管理部门接到报案的", "参照有关法律、法规和本条例的规定办理", .referral⟩
theorem rule_3448b42a8954_68 (e : Evidence) :
    applyRule check_3448b42a8954_68 e = result check_3448b42a8954_68.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3448b42a8954_68.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3448b42a8954_68.response = .yes :=
  triggered_iff check_3448b42a8954_68 e
example : tests check_3448b42a8954_68 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第二十九条（节选）　依照本条例规定，责令限期拆除违法占用河道、湖泊的建（构）筑物和其他设施未按期拆除的，由作出处罚决定的水行政主管部门依法申请人民法院强制执行，费用由违法者承担。
分句明示条件·完整前件与指定办理分支
-/
def check_2ad8874db37a_29 : Rule :=
  ⟨"依照本条例规定，责令限期拆除违法占用河道、湖泊的建（构）筑物和其他设施未按期拆除的", "由作出处罚决定的水行政主管部门依法申请人民法院强制执行，费用由违法者承担", .assignment⟩
theorem rule_2ad8874db37a_29 (e : Evidence) :
    applyRule check_2ad8874db37a_29 e = result check_2ad8874db37a_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ad8874db37a_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ad8874db37a_29.response = .yes :=
  triggered_iff check_2ad8874db37a_29 e
example : tests check_2ad8874db37a_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第二十二条（节选）　网络平台经营者发现平台存在非法陆生野生动物及其制品或者禁止使用的猎捕工具交易行为的，应当立即采取删除、屏蔽、断开链接、终止交易和服务等必要措施，并按照有关部门要求提供相关数据和信息。
分句明示条件·完整前件与应办分支
-/
def check_70c04c95a4c5_22 : Rule :=
  ⟨"网络平台经营者发现平台存在非法陆生野生动物及其制品或者禁止使用的猎捕工具交易行为的", "应当立即采取删除、屏蔽、断开链接、终止交易和服务等必要措施，并按照有关部门要求提供相关数据和信息", .duty⟩
theorem rule_70c04c95a4c5_22 (e : Evidence) :
    applyRule check_70c04c95a4c5_22 e = result check_70c04c95a4c5_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_70c04c95a4c5_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_70c04c95a4c5_22.response = .yes :=
  triggered_iff check_70c04c95a4c5_22 e
example : tests check_70c04c95a4c5_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第三十七条（节选）　违反本条例第二十九条规定情形之一的，依照国务院《财政违法行为处罚处分条例》的有关规定予以查处。
分句明示条件·完整前件与适用依据分支
-/
def check_177328e32259_37 : Rule :=
  ⟨"违反本条例第二十九条规定情形之一的", "依照国务院《财政违法行为处罚处分条例》的有关规定予以查处", .referral⟩
theorem rule_177328e32259_37 (e : Evidence) :
    applyRule check_177328e32259_37 e = result check_177328e32259_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_177328e32259_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_177328e32259_37.response = .yes :=
  triggered_iff check_177328e32259_37 e
example : tests check_177328e32259_37 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第三十四条（节选）　未成年人实施刑法规定的行为、因不满法定刑事责任年龄不予刑事处罚的，经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定对其进行专门矫治教育。
分句明示条件·完整前件与可选分支
-/
def check_ad2cf94bfbcd_34 : Rule :=
  ⟨"未成年人实施刑法规定的行为、因不满法定刑事责任年龄不予刑事处罚的", "经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定对其进行专门矫治教育", .option⟩
theorem rule_ad2cf94bfbcd_34 (e : Evidence) :
    applyRule check_ad2cf94bfbcd_34 e = result check_ad2cf94bfbcd_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ad2cf94bfbcd_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ad2cf94bfbcd_34.response = .yes :=
  triggered_iff check_ad2cf94bfbcd_34 e
example : tests check_ad2cf94bfbcd_34 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
