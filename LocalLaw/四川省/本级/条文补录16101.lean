import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第七十七条（节选）　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会进行调查。
分句明示条件·完整前件与可选分支
-/
def check_c8f68368cb0a_77 : Rule :=
  ⟨"常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织关于特定问题的调查委员会进行调查", .option⟩
theorem rule_c8f68368cb0a_77 (e : Evidence) :
    applyRule check_c8f68368cb0a_77 e = result check_c8f68368cb0a_77.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c8f68368cb0a_77.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c8f68368cb0a_77.response = .yes :=
  triggered_iff check_c8f68368cb0a_77 e
example : tests check_c8f68368cb0a_77 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第十五条（节选）　国土空间规划确需修改的，由原规划编制机关组织修改，报原批准机关批准。
分句明示条件·完整前件与指定办理分支
-/
def check_151546df6503_15 : Rule :=
  ⟨"国土空间规划确需修改的", "由原规划编制机关组织修改，报原批准机关批准", .assignment⟩
theorem rule_151546df6503_15 (e : Evidence) :
    applyRule check_151546df6503_15 e = result check_151546df6503_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_151546df6503_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_151546df6503_15.response = .yes :=
  triggered_iff check_151546df6503_15 e
example : tests check_151546df6503_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第四十条（节选）　侮辱、殴打教师情节较轻的，由其所在单位或其上级主管行政部门给予行政处分；
分句明示条件·完整前件与指定办理分支
-/
def check_76e25cb8a3bc_40 : Rule :=
  ⟨"侮辱、殴打教师情节较轻的", "由其所在单位或其上级主管行政部门给予行政处分", .assignment⟩
theorem rule_76e25cb8a3bc_40 (e : Evidence) :
    applyRule check_76e25cb8a3bc_40 e = result check_76e25cb8a3bc_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_76e25cb8a3bc_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_76e25cb8a3bc_40.response = .yes :=
  triggered_iff check_76e25cb8a3bc_40 e
example : tests check_76e25cb8a3bc_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第九条（节选）　医疗保健机构按本实施办法规定施行结扎、终止妊娠手术、助产技术及其他生殖保健服务的，由同级卫生行政部门许可。
分句明示条件·完整前件与指定办理分支
-/
def check_9d360930a176_9 : Rule :=
  ⟨"医疗保健机构按本实施办法规定施行结扎、终止妊娠手术、助产技术及其他生殖保健服务的", "由同级卫生行政部门许可", .assignment⟩
theorem rule_9d360930a176_9 (e : Evidence) :
    applyRule check_9d360930a176_9 e = result check_9d360930a176_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9d360930a176_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9d360930a176_9.response = .yes :=
  triggered_iff check_9d360930a176_9 e
example : tests check_9d360930a176_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第二十一条（节选）　在途中出生的，由其户籍所在地医疗保健机构审核后出具出生医学证明。
分句明示条件·完整前件与指定办理分支
-/
def check_9d360930a176_21 : Rule :=
  ⟨"在途中出生的", "由其户籍所在地医疗保健机构审核后出具出生医学证明", .assignment⟩
theorem rule_9d360930a176_21 (e : Evidence) :
    applyRule check_9d360930a176_21 e = result check_9d360930a176_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9d360930a176_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9d360930a176_21.response = .yes :=
  triggered_iff check_9d360930a176_21 e
example : tests check_9d360930a176_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第六十五条（节选）　列入省人民代表大会常务委员会会议议程审议的报请批准的地方性法规，在交付表决前，报请机关要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对报请批准的地方性法规的审议即行终止。
分句明示条件·完整前件与应办分支
-/
def check_1760ab9b4aa8_65 : Rule :=
  ⟨"列入省人民代表大会常务委员会会议议程审议的报请批准的地方性法规，在交付表决前，报请机关要求撤回的", "应当说明理由，经主任会议同意，并向常务委员会报告，对报请批准的地方性法规的审议即行终止", .duty⟩
theorem rule_1760ab9b4aa8_65 (e : Evidence) :
    applyRule check_1760ab9b4aa8_65 e = result check_1760ab9b4aa8_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1760ab9b4aa8_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1760ab9b4aa8_65.response = .yes :=
  triggered_iff check_1760ab9b4aa8_65 e
example : tests check_1760ab9b4aa8_65 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第四十七条（节选）　被处罚的当事人对行政处罚不服的，可依法申请行政复议或依法向人民法院起诉。
分句明示条件·完整前件与可选分支
-/
def check_b18bf3acba7a_47 : Rule :=
  ⟨"被处罚的当事人对行政处罚不服的", "可依法申请行政复议或依法向人民法院起诉", .option⟩
theorem rule_b18bf3acba7a_47 (e : Evidence) :
    applyRule check_b18bf3acba7a_47 e = result check_b18bf3acba7a_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b18bf3acba7a_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b18bf3acba7a_47.response = .yes :=
  triggered_iff check_b18bf3acba7a_47 e
example : tests check_b18bf3acba7a_47 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第四十二条（节选）　违反本条例第三十五条规定，经营国家确认的具有危险性的体育项目未达到相应国家、行业、地方强制性标准要求的，由县级以上人民政府质量技术监督部门依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_b9927828a38e_42 : Rule :=
  ⟨"违反本条例第三十五条规定，经营国家确认的具有危险性的体育项目未达到相应国家、行业、地方强制性标准要求的", "由县级以上人民政府质量技术监督部门依法处理", .assignment⟩
theorem rule_b9927828a38e_42 (e : Evidence) :
    applyRule check_b9927828a38e_42 e = result check_b9927828a38e_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b9927828a38e_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b9927828a38e_42.response = .yes :=
  triggered_iff check_b9927828a38e_42 e
example : tests check_b9927828a38e_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第四十三条（节选）　当事人对行政处罚决定不服的，可依法申请复议或者直接向人民法院起诉。
分句明示条件·完整前件与可选分支
-/
def check_b6471b7a2ca4_43 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请复议或者直接向人民法院起诉", .option⟩
theorem rule_b6471b7a2ca4_43 (e : Evidence) :
    applyRule check_b6471b7a2ca4_43 e = result check_b6471b7a2ca4_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b6471b7a2ca4_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b6471b7a2ca4_43.response = .yes :=
  triggered_iff check_b6471b7a2ca4_43 e
example : tests check_b6471b7a2ca4_43 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第三十六条（节选）　经审查，备案审查工作机构、相关专工委认为规范性文件可能存在本条例第三章第二节所列情形之一的，可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况。
分句明示条件·完整前件与可选分支
-/
def check_7247cfc6f78e_36 : Rule :=
  ⟨"经审查，备案审查工作机构、相关专工委认为规范性文件可能存在本条例第三章第二节所列情形之一的", "可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况", .option⟩
theorem rule_7247cfc6f78e_36 (e : Evidence) :
    applyRule check_7247cfc6f78e_36 e = result check_7247cfc6f78e_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7247cfc6f78e_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7247cfc6f78e_36.response = .yes :=
  triggered_iff check_7247cfc6f78e_36 e
example : tests check_7247cfc6f78e_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第二十五条（节选）　违反本条例规定，未经审查验收、批准将地方志文稿交付出版，或者地方志存在违反宪法、法律、法规规定内容的，由上级人民政府或者本级人民政府责令采取相应措施予以纠正，并视情节追究有关单位和个人的责任。
分句明示条件·完整前件与指定办理分支
-/
def check_aae3b2e48026_25 : Rule :=
  ⟨"违反本条例规定，未经审查验收、批准将地方志文稿交付出版，或者地方志存在违反宪法、法律、法规规定内容的", "由上级人民政府或者本级人民政府责令采取相应措施予以纠正，并视情节追究有关单位和个人的责任", .assignment⟩
theorem rule_aae3b2e48026_25 (e : Evidence) :
    applyRule check_aae3b2e48026_25 e = result check_aae3b2e48026_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aae3b2e48026_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aae3b2e48026_25.response = .yes :=
  triggered_iff check_aae3b2e48026_25 e
example : tests check_aae3b2e48026_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第十七条（节选）　勘查、开采矿产资源造成地质环境破坏或引发地质灾害的，应及时向当地地质矿产行政主管部门报告，并采取必要的恢复和治理措施，防止灾害扩大。
分句明示条件·完整前件与应办分支
-/
def check_875e9e82cd67_17 : Rule :=
  ⟨"勘查、开采矿产资源造成地质环境破坏或引发地质灾害的", "应及时向当地地质矿产行政主管部门报告，并采取必要的恢复和治理措施，防止灾害扩大", .duty⟩
theorem rule_875e9e82cd67_17 (e : Evidence) :
    applyRule check_875e9e82cd67_17 e = result check_875e9e82cd67_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_875e9e82cd67_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_875e9e82cd67_17.response = .yes :=
  triggered_iff check_875e9e82cd67_17 e
example : tests check_875e9e82cd67_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第三十六条（节选）　当事人对行政处罚不服的，可依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_875e9e82cd67_36 : Rule :=
  ⟨"当事人对行政处罚不服的", "可依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_875e9e82cd67_36 (e : Evidence) :
    applyRule check_875e9e82cd67_36 e = result check_875e9e82cd67_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_875e9e82cd67_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_875e9e82cd67_36.response = .yes :=
  triggered_iff check_875e9e82cd67_36 e
example : tests check_875e9e82cd67_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第四十四条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼；
分句明示条件·完整前件与可选分支
-/
def check_0b15e21c1158_44 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可以依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_0b15e21c1158_44 (e : Evidence) :
    applyRule check_0b15e21c1158_44 e = result check_0b15e21c1158_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0b15e21c1158_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0b15e21c1158_44.response = .yes :=
  triggered_iff check_0b15e21c1158_44 e
example : tests check_0b15e21c1158_44 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第二十六条（节选）　女性失业人员在享受失业保险待遇期间，符合国家计划生育规定生育、未享受生育保险待遇的，可向失业保险经办机构申请生育补助金，经审核后可一次性发给其3个月失业保险金标准的生育补助金。
分句明示条件·完整前件与可选分支
-/
def check_de1a15ab58c6_26 : Rule :=
  ⟨"女性失业人员在享受失业保险待遇期间，符合国家计划生育规定生育、未享受生育保险待遇的", "可向失业保险经办机构申请生育补助金，经审核后可一次性发给其3个月失业保险金标准的生育补助金", .option⟩
theorem rule_de1a15ab58c6_26 (e : Evidence) :
    applyRule check_de1a15ab58c6_26 e = result check_de1a15ab58c6_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_de1a15ab58c6_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_de1a15ab58c6_26.response = .yes :=
  triggered_iff check_de1a15ab58c6_26 e
example : tests check_de1a15ab58c6_26 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第四十一条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_de1a15ab58c6_41 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或提起行政诉讼", .option⟩
theorem rule_de1a15ab58c6_41 (e : Evidence) :
    applyRule check_de1a15ab58c6_41 e = result check_de1a15ab58c6_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_de1a15ab58c6_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_de1a15ab58c6_41.response = .yes :=
  triggered_iff check_de1a15ab58c6_41 e
example : tests check_de1a15ab58c6_41 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第四十一条（节选）　阻碍广播电视行政执法人员依法执行职务的，由公安机关依照《中华人民共和国治安管理处罚法》处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_e334d9eded5e_41 : Rule :=
  ⟨"阻碍广播电视行政执法人员依法执行职务的", "由公安机关依照《中华人民共和国治安管理处罚法》处罚", .assignment⟩
theorem rule_e334d9eded5e_41 (e : Evidence) :
    applyRule check_e334d9eded5e_41 e = result check_e334d9eded5e_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e334d9eded5e_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e334d9eded5e_41.response = .yes :=
  triggered_iff check_e334d9eded5e_41 e
example : tests check_e334d9eded5e_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第五十二条（节选）　当事人对行政处罚不服的，可依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_c7d575a98049_52 : Rule :=
  ⟨"当事人对行政处罚不服的", "可依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_c7d575a98049_52 (e : Evidence) :
    applyRule check_c7d575a98049_52 e = result check_c7d575a98049_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c7d575a98049_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c7d575a98049_52.response = .yes :=
  triggered_iff check_c7d575a98049_52 e
example : tests check_c7d575a98049_52 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文节选
第八条（节选）　市场交易的技术涉及国家安全、国家秘密或者国家重大利益需要保密的，按国家有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_fa9f1e9728de_8 : Rule :=
  ⟨"市场交易的技术涉及国家安全、国家秘密或者国家重大利益需要保密的", "按国家有关规定执行", .referral⟩
theorem rule_fa9f1e9728de_8 (e : Evidence) :
    applyRule check_fa9f1e9728de_8 e = result check_fa9f1e9728de_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa9f1e9728de_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa9f1e9728de_8.response = .yes :=
  triggered_iff check_fa9f1e9728de_8 e
example : tests check_fa9f1e9728de_8 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第二十五条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或向人民法院提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_ff6dbec764d2_25 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或向人民法院提起行政诉讼", .option⟩
theorem rule_ff6dbec764d2_25 (e : Evidence) :
    applyRule check_ff6dbec764d2_25 e = result check_ff6dbec764d2_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ff6dbec764d2_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ff6dbec764d2_25.response = .yes :=
  triggered_iff check_ff6dbec764d2_25 e
example : tests check_ff6dbec764d2_25 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省民族自治地方自治条例和单行条例报批程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128245ed7669d
原文节选
第十二条（节选）　列入省人民代表大会常务委员会会议议程审议的自治条例和单行条例，在交付表决前，报请机关要求撤回的，应当说明理由，经常务委员会主任会议同意，并向常务委员会报告，对该自治条例和单行条例的审议即行终止。
分句明示条件·完整前件与应办分支
-/
def check_b079fe003397_12 : Rule :=
  ⟨"列入省人民代表大会常务委员会会议议程审议的自治条例和单行条例，在交付表决前，报请机关要求撤回的", "应当说明理由，经常务委员会主任会议同意，并向常务委员会报告，对该自治条例和单行条例的审议即行终止", .duty⟩
theorem rule_b079fe003397_12 (e : Evidence) :
    applyRule check_b079fe003397_12 e = result check_b079fe003397_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b079fe003397_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b079fe003397_12.response = .yes :=
  triggered_iff check_b079fe003397_12 e
example : tests check_b079fe003397_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第七十三条（节选）　因不合格的商品、服务造成第三人人身伤害、财产损失的，适用本条例。
分句明示条件·完整前件与适用依据分支
-/
def check_4ba3cd5029e6_73 : Rule :=
  ⟨"因不合格的商品、服务造成第三人人身伤害、财产损失的", "适用本条例", .referral⟩
theorem rule_4ba3cd5029e6_73 (e : Evidence) :
    applyRule check_4ba3cd5029e6_73 e = result check_4ba3cd5029e6_73.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ba3cd5029e6_73.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ba3cd5029e6_73.response = .yes :=
  triggered_iff check_4ba3cd5029e6_73 e
example : tests check_4ba3cd5029e6_73 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第八十五条（节选）　环境影响评价机构、环境监测机构以及从事环境监测设备维护和防治污染设施维护、运营的机构，在有关环境服务活动中弄虚作假的，由县级以上地方人民政府环境保护主管部门和其他负有环境保护监督管理职责的部门将该机构和涉及弄虚作假行为的人员列入不良记录名单，禁止其参与政府购买环境服务或者政府委托项目；
分句明示条件·完整前件与指定办理分支
-/
def check_e344322d1fe5_85 : Rule :=
  ⟨"环境影响评价机构、环境监测机构以及从事环境监测设备维护和防治污染设施维护、运营的机构，在有关环境服务活动中弄虚作假的", "由县级以上地方人民政府环境保护主管部门和其他负有环境保护监督管理职责的部门将该机构和涉及弄虚作假行为的人员列入不良记录名单，禁止其参与政府购买环境服务或者政府委托项目", .assignment⟩
theorem rule_e344322d1fe5_85 (e : Evidence) :
    applyRule check_e344322d1fe5_85 e = result check_e344322d1fe5_85.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e344322d1fe5_85.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e344322d1fe5_85.response = .yes :=
  triggered_iff check_e344322d1fe5_85 e
example : tests check_e344322d1fe5_85 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第二条（节选）　单一家庭自用电梯不适用本条例，但是住宅改作公共使用的，依照本条例执行。
分句明示条件·完整前件与适用依据分支
-/
def check_435a94e3f23a_2 : Rule :=
  ⟨"单一家庭自用电梯不适用本条例，但是住宅改作公共使用的", "依照本条例执行", .referral⟩
theorem rule_435a94e3f23a_2 (e : Evidence) :
    applyRule check_435a94e3f23a_2 e = result check_435a94e3f23a_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_435a94e3f23a_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_435a94e3f23a_2.response = .yes :=
  triggered_iff check_435a94e3f23a_2 e
example : tests check_435a94e3f23a_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第二十一条（节选）　不能出示的，有关单位不得为其提供运输、仓储等服务。
分句明示条件·完整前件与禁止分支
-/
def check_7458e3c7f8a3_21 : Rule :=
  ⟨"不能出示的", "有关单位不得为其提供运输、仓储等服务", .ban⟩
theorem rule_7458e3c7f8a3_21 (e : Evidence) :
    applyRule check_7458e3c7f8a3_21 e = result check_7458e3c7f8a3_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7458e3c7f8a3_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7458e3c7f8a3_21.response = .yes :=
  triggered_iff check_7458e3c7f8a3_21 e
example : tests check_7458e3c7f8a3_21 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第四十条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_d25c6b33b03c_40 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_d25c6b33b03c_40 (e : Evidence) :
    applyRule check_d25c6b33b03c_40 e = result check_d25c6b33b03c_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d25c6b33b03c_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d25c6b33b03c_40.response = .yes :=
  triggered_iff check_d25c6b33b03c_40 e
example : tests check_d25c6b33b03c_40 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第四十六条（节选）　其他单位和个人阻挠、妨碍行政执法监督工作的，由行政执法监督机关对有关责任人员给予批评教育；
分句明示条件·完整前件与指定办理分支
-/
def check_1f564556526d_46 : Rule :=
  ⟨"其他单位和个人阻挠、妨碍行政执法监督工作的", "由行政执法监督机关对有关责任人员给予批评教育", .assignment⟩
theorem rule_1f564556526d_46 (e : Evidence) :
    applyRule check_1f564556526d_46 e = result check_1f564556526d_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1f564556526d_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1f564556526d_46.response = .yes :=
  triggered_iff check_1f564556526d_46 e
example : tests check_1f564556526d_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第三十八条（节选）　当事人对行政处罚和行政强制措施不服的，可依法申请复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_1cb93e0d50bb_38 : Rule :=
  ⟨"当事人对行政处罚和行政强制措施不服的", "可依法申请复议或提起行政诉讼", .option⟩
theorem rule_1cb93e0d50bb_38 (e : Evidence) :
    applyRule check_1cb93e0d50bb_38 e = result check_1cb93e0d50bb_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1cb93e0d50bb_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1cb93e0d50bb_38.response = .yes :=
  triggered_iff check_1cb93e0d50bb_38 e
example : tests check_1cb93e0d50bb_38 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第四十七条（节选）　当事人既不申请复议或者提起诉讼，又不执行处罚决定的，由作出行政处罚决定的机关申请人民法院强制执行。
分句明示条件·完整前件与指定办理分支
-/
def check_e5ac3e7d973e_47 : Rule :=
  ⟨"当事人既不申请复议或者提起诉讼，又不执行处罚决定的", "由作出行政处罚决定的机关申请人民法院强制执行", .assignment⟩
theorem rule_e5ac3e7d973e_47 (e : Evidence) :
    applyRule check_e5ac3e7d973e_47 e = result check_e5ac3e7d973e_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e5ac3e7d973e_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e5ac3e7d973e_47.response = .yes :=
  triggered_iff check_e5ac3e7d973e_47 e
example : tests check_e5ac3e7d973e_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
