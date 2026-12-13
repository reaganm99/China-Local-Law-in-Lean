import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第四十六条（节选）　同一行政执法主体同一时期对同一检查对象实施多项检查的，原则上应当合并进行；
分句明示条件·完整前件与应办分支
-/
def check_fccf89162cd6_46 : Rule :=
  ⟨"同一行政执法主体同一时期对同一检查对象实施多项检查的", "原则上应当合并进行", .duty⟩
theorem rule_fccf89162cd6_46 (e : Evidence) :
    applyRule check_fccf89162cd6_46 e = result check_fccf89162cd6_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fccf89162cd6_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fccf89162cd6_46.response = .yes :=
  triggered_iff check_fccf89162cd6_46 e
example : tests check_fccf89162cd6_46 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第四十六条（节选）　违反本条例规定，赛事活动主办方、承办方、协办方及相关人员在全民健身赛事活动中涉嫌欺诈或者造成重大安全责任事故的，由县级以上人民政府体育主管部门会同有关部门依法调查处理；
分句明示条件·完整前件与指定办理分支
-/
def check_6b7b02789fb2_46 : Rule :=
  ⟨"违反本条例规定，赛事活动主办方、承办方、协办方及相关人员在全民健身赛事活动中涉嫌欺诈或者造成重大安全责任事故的", "由县级以上人民政府体育主管部门会同有关部门依法调查处理", .assignment⟩
theorem rule_6b7b02789fb2_46 (e : Evidence) :
    applyRule check_6b7b02789fb2_46 e = result check_6b7b02789fb2_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6b7b02789fb2_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6b7b02789fb2_46.response = .yes :=
  triggered_iff check_6b7b02789fb2_46 e
example : tests check_6b7b02789fb2_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第三十七条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或向人民法院起诉。
分句明示条件·完整前件与可选分支
-/
def check_65e679f0a48d_37 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或向人民法院起诉", .option⟩
theorem rule_65e679f0a48d_37 (e : Evidence) :
    applyRule check_65e679f0a48d_37 e = result check_65e679f0a48d_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65e679f0a48d_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65e679f0a48d_37.response = .yes :=
  triggered_iff check_65e679f0a48d_37 e
example : tests check_65e679f0a48d_37 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文节选
第二十三条（节选）　当事人对依照本条例作出的行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_09dc49391441_23 : Rule :=
  ⟨"当事人对依照本条例作出的行政处罚决定不服的", "可以依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_09dc49391441_23 (e : Evidence) :
    applyRule check_09dc49391441_23 e = result check_09dc49391441_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_09dc49391441_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_09dc49391441_23.response = .yes :=
  triggered_iff check_09dc49391441_23 e
example : tests check_09dc49391441_23 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第八条（节选）　申请从事的司法鉴定业务涉及相关行业特殊资质要求的，申请人还应当具备相应的资质。
分句明示条件·完整前件与应办分支
-/
def check_8d9affa2c75a_8 : Rule :=
  ⟨"申请从事的司法鉴定业务涉及相关行业特殊资质要求的", "申请人还应当具备相应的资质", .duty⟩
theorem rule_8d9affa2c75a_8 (e : Evidence) :
    applyRule check_8d9affa2c75a_8 e = result check_8d9affa2c75a_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8d9affa2c75a_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8d9affa2c75a_8.response = .yes :=
  triggered_iff check_8d9affa2c75a_8 e
example : tests check_8d9affa2c75a_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第二十九条（节选）　经审查，备案审查工作机构、有关专工委认为规范性文件存在本条例第十三条至第十五条所列情形之一的，可以与制定机关进行沟通，或者采取召开座谈会、情况通报会等方式与制定机关交换意见。
分句明示条件·完整前件与可选分支
-/
def check_062169a98956_29 : Rule :=
  ⟨"经审查，备案审查工作机构、有关专工委认为规范性文件存在本条例第十三条至第十五条所列情形之一的", "可以与制定机关进行沟通，或者采取召开座谈会、情况通报会等方式与制定机关交换意见", .option⟩
theorem rule_062169a98956_29 (e : Evidence) :
    applyRule check_062169a98956_29 e = result check_062169a98956_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_062169a98956_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_062169a98956_29.response = .yes :=
  triggered_iff check_062169a98956_29 e
example : tests check_062169a98956_29 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第二十二条（节选）　当事人对行政处罚不服的，可依法申请复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_9334f90994ee_22 : Rule :=
  ⟨"当事人对行政处罚不服的", "可依法申请复议或者提起行政诉讼", .option⟩
theorem rule_9334f90994ee_22 (e : Evidence) :
    applyRule check_9334f90994ee_22 e = result check_9334f90994ee_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9334f90994ee_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9334f90994ee_22.response = .yes :=
  triggered_iff check_9334f90994ee_22 e
example : tests check_9334f90994ee_22 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文节选
第二十条（节选）　当事人对行政处罚决定不服的，可依法申请复议或者向人民法院起诉。
分句明示条件·完整前件与可选分支
-/
def check_f9b96ddbc9d3_20 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请复议或者向人民法院起诉", .option⟩
theorem rule_f9b96ddbc9d3_20 (e : Evidence) :
    applyRule check_f9b96ddbc9d3_20 e = result check_f9b96ddbc9d3_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9b96ddbc9d3_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9b96ddbc9d3_20.response = .yes :=
  triggered_iff check_f9b96ddbc9d3_20 e
example : tests check_f9b96ddbc9d3_20 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第四十三条（节选）　确需延期的，可依法申请延期1年。
分句明示条件·完整前件与可选分支
-/
def check_8182a9dcd187_43 : Rule :=
  ⟨"确需延期的", "可依法申请延期1年", .option⟩
theorem rule_8182a9dcd187_43 (e : Evidence) :
    applyRule check_8182a9dcd187_43 e = result check_8182a9dcd187_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8182a9dcd187_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8182a9dcd187_43.response = .yes :=
  triggered_iff check_8182a9dcd187_43 e
example : tests check_8182a9dcd187_43 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第二条（节选）　有关法律、法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_aada10e7d458_2 : Rule :=
  ⟨"有关法律、法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的", "适用其规定", .referral⟩
theorem rule_aada10e7d458_2 (e : Evidence) :
    applyRule check_aada10e7d458_2 e = result check_aada10e7d458_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aada10e7d458_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aada10e7d458_2.response = .yes :=
  triggered_iff check_aada10e7d458_2 e
example : tests check_aada10e7d458_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第四十二条（节选）　违反本办法规定，侵占、挪用或者任意调拨工会财产、经费拒不返还或者补偿的，工会有权向人民法院提起诉讼，要求返还，并赔偿损失。
分句明示条件·完整前件与行权分支
-/
def check_6d2ca807370c_42 : Rule :=
  ⟨"违反本办法规定，侵占、挪用或者任意调拨工会财产、经费拒不返还或者补偿的", "工会有权向人民法院提起诉讼，要求返还，并赔偿损失", .right⟩
theorem rule_6d2ca807370c_42 (e : Evidence) :
    applyRule check_6d2ca807370c_42 e = result check_6d2ca807370c_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6d2ca807370c_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6d2ca807370c_42.response = .yes :=
  triggered_iff check_6d2ca807370c_42 e
example : tests check_6d2ca807370c_42 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第二十六条（节选）　当事人对行政处罚决定不服的，可依法申请复议或者向人民法院起诉。
分句明示条件·完整前件与可选分支
-/
def check_926344260f0c_26 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请复议或者向人民法院起诉", .option⟩
theorem rule_926344260f0c_26 (e : Evidence) :
    applyRule check_926344260f0c_26 e = result check_926344260f0c_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_926344260f0c_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_926344260f0c_26.response = .yes :=
  triggered_iff check_926344260f0c_26 e
example : tests check_926344260f0c_26 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第九条（节选）　接受婚检的人，对婚检结果有异议的，可到卫生健康主管部门指定的专科医院进一步检查，也可以向当地医学技术鉴定委员会申请医学技术鉴定。
分句明示条件·完整前件与可选分支
-/
def check_55aa4e3a1c75_9 : Rule :=
  ⟨"接受婚检的人，对婚检结果有异议的", "可到卫生健康主管部门指定的专科医院进一步检查，也可以向当地医学技术鉴定委员会申请医学技术鉴定", .option⟩
theorem rule_55aa4e3a1c75_9 (e : Evidence) :
    applyRule check_55aa4e3a1c75_9 e = result check_55aa4e3a1c75_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_55aa4e3a1c75_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_55aa4e3a1c75_9.response = .yes :=
  triggered_iff check_55aa4e3a1c75_9 e
example : tests check_55aa4e3a1c75_9 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第七十二条（节选）　饮酒后驾驶营运机动车的，处十五日拘留，并处5千元罚款，吊销机动车驾驶证，五年内不得重新取得机动车驾驶证。
分句明示条件·完整前件与禁止分支
-/
def check_c95c89e21102_72 : Rule :=
  ⟨"饮酒后驾驶营运机动车的", "处十五日拘留，并处5千元罚款，吊销机动车驾驶证，五年内不得重新取得机动车驾驶证", .ban⟩
theorem rule_c95c89e21102_72 (e : Evidence) :
    applyRule check_c95c89e21102_72 e = result check_c95c89e21102_72.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c95c89e21102_72.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c95c89e21102_72.response = .yes :=
  triggered_iff check_c95c89e21102_72 e
example : tests check_c95c89e21102_72 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第七十六条（节选）　伪造、变造或者使用伪造、变造的机动车登记证书、号牌、行驶证、驾驶证的，由公安机关交通管理部门予以收缴，扣留该机动车，处十五日以下拘留，并处5千元罚款；
分句明示条件·完整前件与指定办理分支
-/
def check_c95c89e21102_76 : Rule :=
  ⟨"伪造、变造或者使用伪造、变造的机动车登记证书、号牌、行驶证、驾驶证的", "由公安机关交通管理部门予以收缴，扣留该机动车，处十五日以下拘留，并处5千元罚款", .assignment⟩
theorem rule_c95c89e21102_76 (e : Evidence) :
    applyRule check_c95c89e21102_76 e = result check_c95c89e21102_76.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c95c89e21102_76.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c95c89e21102_76.response = .yes :=
  triggered_iff check_c95c89e21102_76 e
example : tests check_c95c89e21102_76 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第三条（节选）　国家法律、法规另有规定的，按照有关规定办理。
分句明示条件·完整前件与适用依据分支
-/
def check_2128ffcf33db_3 : Rule :=
  ⟨"国家法律、法规另有规定的", "按照有关规定办理", .referral⟩
theorem rule_2128ffcf33db_3 (e : Evidence) :
    applyRule check_2128ffcf33db_3 e = result check_2128ffcf33db_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2128ffcf33db_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2128ffcf33db_3.response = .yes :=
  triggered_iff check_2128ffcf33db_3 e
example : tests check_2128ffcf33db_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第四十七条（节选）　有服兵役义务的公民拒绝、逃避兵役登记的，由县级人民政府责令限期改正；
分句明示条件·完整前件与指定办理分支
-/
def check_968c326561c4_47 : Rule :=
  ⟨"有服兵役义务的公民拒绝、逃避兵役登记的", "由县级人民政府责令限期改正", .assignment⟩
theorem rule_968c326561c4_47 (e : Evidence) :
    applyRule check_968c326561c4_47 e = result check_968c326561c4_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_968c326561c4_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_968c326561c4_47.response = .yes :=
  triggered_iff check_968c326561c4_47 e
example : tests check_968c326561c4_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第二十八条（节选）　流转期满时林木未达到规定森林资源保有量的，由县级以上人民政府林业主管部门对流入方处达到该保有量所需费用二倍以下罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_e2a8a2e390c8_28 : Rule :=
  ⟨"流转期满时林木未达到规定森林资源保有量的", "由县级以上人民政府林业主管部门对流入方处达到该保有量所需费用二倍以下罚款", .assignment⟩
theorem rule_e2a8a2e390c8_28 (e : Evidence) :
    applyRule check_e2a8a2e390c8_28 e = result check_e2a8a2e390c8_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2a8a2e390c8_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2a8a2e390c8_28.response = .yes :=
  triggered_iff check_e2a8a2e390c8_28 e
example : tests check_e2a8a2e390c8_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第十一条（节选）　刑事诉讼中，犯罪嫌疑人、公诉案件中的被告人、公诉案件中的被害人及其法定代理人或者近亲属，以及自诉案件中的自诉人及其法定代理人，因经济困难没有聘请律师或者委托诉讼代理人的，可以向法律援助机构申请法律援助。
分句明示条件·完整前件与可选分支
-/
def check_09bf010a5a0e_11 : Rule :=
  ⟨"刑事诉讼中，犯罪嫌疑人、公诉案件中的被告人、公诉案件中的被害人及其法定代理人或者近亲属，以及自诉案件中的自诉人及其法定代理人，因经济困难没有聘请律师或者委托诉讼代理人的", "可以向法律援助机构申请法律援助", .option⟩
theorem rule_09bf010a5a0e_11 (e : Evidence) :
    applyRule check_09bf010a5a0e_11 e = result check_09bf010a5a0e_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_09bf010a5a0e_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_09bf010a5a0e_11.response = .yes :=
  triggered_iff check_09bf010a5a0e_11 e
example : tests check_09bf010a5a0e_11 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第三十条（节选）　爱卫会成员部门、爱卫会办公室工作人员、爱国卫生督查人员在爱国卫生工作中滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级主管部门通报批评；
分句明示条件·完整前件与指定办理分支
-/
def check_9b9720f8ac2b_30 : Rule :=
  ⟨"爱卫会成员部门、爱卫会办公室工作人员、爱国卫生督查人员在爱国卫生工作中滥用职权、玩忽职守、徇私舞弊的", "由其所在单位或者上级主管部门通报批评", .assignment⟩
theorem rule_9b9720f8ac2b_30 (e : Evidence) :
    applyRule check_9b9720f8ac2b_30 e = result check_9b9720f8ac2b_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b9720f8ac2b_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b9720f8ac2b_30.response = .yes :=
  triggered_iff check_9b9720f8ac2b_30 e
example : tests check_9b9720f8ac2b_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第三十条（节选）　当事人对行政处罚决定不服的，可依法申请复议或者向人民法院起诉；
分句明示条件·完整前件与可选分支
-/
def check_5816917c217b_30 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请复议或者向人民法院起诉", .option⟩
theorem rule_5816917c217b_30 (e : Evidence) :
    applyRule check_5816917c217b_30 e = result check_5816917c217b_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5816917c217b_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5816917c217b_30.response = .yes :=
  triggered_iff check_5816917c217b_30 e
example : tests check_5816917c217b_30 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第四十八条（节选）　药品零售企业经营终止妊娠药品的，由县级以上人民政府药品监督管理部门按照《中华人民共和国药品管理法》的规定处理。
分句明示条件·完整前件与指定办理分支
-/
def check_85d358200c7f_48 : Rule :=
  ⟨"药品零售企业经营终止妊娠药品的", "由县级以上人民政府药品监督管理部门按照《中华人民共和国药品管理法》的规定处理", .assignment⟩
theorem rule_85d358200c7f_48 (e : Evidence) :
    applyRule check_85d358200c7f_48 e = result check_85d358200c7f_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85d358200c7f_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85d358200c7f_48.response = .yes :=
  triggered_iff check_85d358200c7f_48 e
example : tests check_85d358200c7f_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第四十九条（节选）　因行政执法机关的负责人干预而导致执法错误的，由本级人民政府或者上级主管部门追究该负责人的责任。
分句明示条件·完整前件与指定办理分支
-/
def check_5c25e84629db_49 : Rule :=
  ⟨"因行政执法机关的负责人干预而导致执法错误的", "由本级人民政府或者上级主管部门追究该负责人的责任", .assignment⟩
theorem rule_5c25e84629db_49 (e : Evidence) :
    applyRule check_5c25e84629db_49 e = result check_5c25e84629db_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5c25e84629db_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5c25e84629db_49.response = .yes :=
  triggered_iff check_5c25e84629db_49 e
example : tests check_5c25e84629db_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第二十九条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或者向人民法院提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_419863ec2cee_29 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或者向人民法院提起诉讼", .option⟩
theorem rule_419863ec2cee_29 (e : Evidence) :
    applyRule check_419863ec2cee_29 e = result check_419863ec2cee_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_419863ec2cee_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_419863ec2cee_29.response = .yes :=
  triggered_iff check_419863ec2cee_29 e
example : tests check_419863ec2cee_29 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第四十二条（节选）　未成年人驾驶机动车或者非法改装的车辆轰鸣疾驶、追逐竞驶，或者在经营场所从事陪酒、陪唱等有偿陪侍活动的，公安机关可以依照本条例第四十一条规定采取相应的矫治教育措施。
分句明示条件·完整前件与可选分支
-/
def check_cfc90dae5a2f_42 : Rule :=
  ⟨"未成年人驾驶机动车或者非法改装的车辆轰鸣疾驶、追逐竞驶，或者在经营场所从事陪酒、陪唱等有偿陪侍活动的", "公安机关可以依照本条例第四十一条规定采取相应的矫治教育措施", .option⟩
theorem rule_cfc90dae5a2f_42 (e : Evidence) :
    applyRule check_cfc90dae5a2f_42 e = result check_cfc90dae5a2f_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cfc90dae5a2f_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cfc90dae5a2f_42.response = .yes :=
  triggered_iff check_cfc90dae5a2f_42 e
example : tests check_cfc90dae5a2f_42 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第八十一条（节选）　已取得许可证的食品生产加工小作坊、小餐饮不再符合本条例规定的许可条件，继续从事食品生产经营的，由县级以上人民政府食品安全监督管理部门予以警告，责令限期改正；
分句明示条件·完整前件与指定办理分支
-/
def check_73230c315ebb_81 : Rule :=
  ⟨"已取得许可证的食品生产加工小作坊、小餐饮不再符合本条例规定的许可条件，继续从事食品生产经营的", "由县级以上人民政府食品安全监督管理部门予以警告，责令限期改正", .assignment⟩
theorem rule_73230c315ebb_81 (e : Evidence) :
    applyRule check_73230c315ebb_81 e = result check_73230c315ebb_81.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_73230c315ebb_81.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_73230c315ebb_81.response = .yes :=
  triggered_iff check_73230c315ebb_81 e
example : tests check_73230c315ebb_81 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
