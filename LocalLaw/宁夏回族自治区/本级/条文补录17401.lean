import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第五十八条（节选）　擅自移动、覆盖、拆除、损坏供热设施和供热安全警示标志，或者在供热管道及其附属设施安全保护距离范围内从事危害供热设施安全行为的，由供热主管部门责令停止违法行为，限期改正；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_99fc5d1f9424_58 : Rule :=
  ⟨"擅自移动、覆盖、拆除、损坏供热设施和供热安全警示标志，或者在供热管道及其附属设施安全保护距离范围内从事危害供热设施安全行为的", "由供热主管部门责令停止违法行为，限期改正", .assignment⟩
theorem rule_99fc5d1f9424_58 (e : Evidence) :
    applyRule check_99fc5d1f9424_58 e = result check_99fc5d1f9424_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99fc5d1f9424_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99fc5d1f9424_58.response = .yes :=
  triggered_iff check_99fc5d1f9424_58 e
example : tests check_99fc5d1f9424_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba
原文节选
第八条（节选）　确需引入外来物种的，按照有关法律、法规规定办理。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_e8e069265bd5_8 : Rule :=
  ⟨"确需引入外来物种的", "按照有关法律、法规规定办理", .referral⟩
theorem rule_e8e069265bd5_8 (e : Evidence) :
    applyRule check_e8e069265bd5_8 e = result check_e8e069265bd5_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e8e069265bd5_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e8e069265bd5_8.response = .yes :=
  triggered_iff check_e8e069265bd5_8 e
example : tests check_e8e069265bd5_8 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第三十一条（节选）　违反本条例规定，伪造、变造或者使用伪造、变造的拖拉机、联合收割机证书和牌照的，或者使用其他拖拉机、联合收割机的证书和牌照的，由县级以上人民政府农业机械化主管部门收缴伪造、变造或者使用的证书和牌照，并处二百元以上二千元以下罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d56eaefacec4_31 : Rule :=
  ⟨"违反本条例规定，伪造、变造或者使用伪造、变造的拖拉机、联合收割机证书和牌照的，或者使用其他拖拉机、联合收割机的证书和牌照的", "由县级以上人民政府农业机械化主管部门收缴伪造、变造或者使用的证书和牌照，并处二百元以上二千元以下罚款", .assignment⟩
theorem rule_d56eaefacec4_31 (e : Evidence) :
    applyRule check_d56eaefacec4_31 e = result check_d56eaefacec4_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d56eaefacec4_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d56eaefacec4_31.response = .yes :=
  triggered_iff check_d56eaefacec4_31 e
example : tests check_d56eaefacec4_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第四十八条（节选）　违反本条例规定，将重金属或者其他有毒有害物质含量超标的工业固体废物、生活垃圾、污染土壤等用于土地复垦的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_92d345c53998_48 : Rule :=
  ⟨"违反本条例规定，将重金属或者其他有毒有害物质含量超标的工业固体废物、生活垃圾、污染土壤等用于土地复垦的", "由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款", .assignment⟩
theorem rule_92d345c53998_48 (e : Evidence) :
    applyRule check_92d345c53998_48 e = result check_92d345c53998_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_92d345c53998_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_92d345c53998_48.response = .yes :=
  triggered_iff check_92d345c53998_48 e
example : tests check_92d345c53998_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第四十一条（节选）　违反本条例规定，擅自移动、覆盖、涂改、拆除、损坏地下管线安全警示标志的，由地下管线综合管理部门或者行业主管部门依照职权责令限期改正，恢复原状；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_fbf0b50c0bdb_41 : Rule :=
  ⟨"违反本条例规定，擅自移动、覆盖、涂改、拆除、损坏地下管线安全警示标志的", "由地下管线综合管理部门或者行业主管部门依照职权责令限期改正，恢复原状", .assignment⟩
theorem rule_fbf0b50c0bdb_41 (e : Evidence) :
    applyRule check_fbf0b50c0bdb_41 e = result check_fbf0b50c0bdb_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fbf0b50c0bdb_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fbf0b50c0bdb_41.response = .yes :=
  triggered_iff check_fbf0b50c0bdb_41 e
example : tests check_fbf0b50c0bdb_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第五十三条（节选）　调查委员会在调查过程中，可以不公布调查的情况和材料。
条件或办理时点对应的完整前件与可选分支
-/
def check_b4591d5a5cb1_53 : Rule :=
  ⟨"调查委员会在调查过程中", "可以不公布调查的情况和材料", .option⟩
theorem rule_b4591d5a5cb1_53 (e : Evidence) :
    applyRule check_b4591d5a5cb1_53 e = result check_b4591d5a5cb1_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b4591d5a5cb1_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b4591d5a5cb1_53.response = .yes :=
  triggered_iff check_b4591d5a5cb1_53 e
example : tests check_b4591d5a5cb1_53 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第二十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_f50ca03f939c_27 : Rule :=
  ⟨"构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_f50ca03f939c_27 (e : Evidence) :
    applyRule check_f50ca03f939c_27 e = result check_f50ca03f939c_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f50ca03f939c_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f50ca03f939c_27.response = .yes :=
  triggered_iff check_f50ca03f939c_27 e
example : tests check_f50ca03f939c_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第三十二条（节选）　对严重威胁公共安全的重大火灾隐患，可能对经济和社会生活产生较大影响的，住房和城乡建设主管部门或者应急管理部门应当及时提出责令停产停业的意见，报请本级人民政府决定，有关人民政府在接到报告后七日内作出决定。
条件或办理时点对应的完整前件与应办分支
-/
def check_c603a37ff111_32 : Rule :=
  ⟨"对严重威胁公共安全的重大火灾隐患，可能对经济和社会生活产生较大影响的", "住房和城乡建设主管部门或者应急管理部门应当及时提出责令停产停业的意见，报请本级人民政府决定，有关人民政府在接到报告后七日内作出决定", .duty⟩
theorem rule_c603a37ff111_32 (e : Evidence) :
    applyRule check_c603a37ff111_32 e = result check_c603a37ff111_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c603a37ff111_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c603a37ff111_32.response = .yes :=
  triggered_iff check_c603a37ff111_32 e
example : tests check_c603a37ff111_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第三十九条（节选）　造成重大损失的，由相关部门依法吊销营业执照，并对有关责任人员采取终身市场禁入措施。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c603a37ff111_39 : Rule :=
  ⟨"造成重大损失的", "由相关部门依法吊销营业执照，并对有关责任人员采取终身市场禁入措施", .assignment⟩
theorem rule_c603a37ff111_39 (e : Evidence) :
    applyRule check_c603a37ff111_39 e = result check_c603a37ff111_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c603a37ff111_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c603a37ff111_39.response = .yes :=
  triggered_iff check_c603a37ff111_39 e
example : tests check_c603a37ff111_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第九条（节选）　矿山建设工程安全设施竣工后，由管理矿山企业的主管部门组织验收，并须有同级矿山安全行政主管部门和工会参加。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0e915245e41b_9 : Rule :=
  ⟨"矿山建设工程安全设施竣工后", "由管理矿山企业的主管部门组织验收，并须有同级矿山安全行政主管部门和工会参加", .assignment⟩
theorem rule_0e915245e41b_9 (e : Evidence) :
    applyRule check_0e915245e41b_9 e = result check_0e915245e41b_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0e915245e41b_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0e915245e41b_9.response = .yes :=
  triggered_iff check_0e915245e41b_9 e
example : tests check_0e915245e41b_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第三十六条（节选）　违反本条例规定，在收费公路上私开道口、便道，为车辆绕行收费站提供方便的，自治区人民政府交通主管部门或者其委托的管理公路机构应当及时制止；
条件或办理时点对应的完整前件与应办分支
-/
def check_7c328f5835db_36 : Rule :=
  ⟨"违反本条例规定，在收费公路上私开道口、便道，为车辆绕行收费站提供方便的", "自治区人民政府交通主管部门或者其委托的管理公路机构应当及时制止", .duty⟩
theorem rule_7c328f5835db_36 (e : Evidence) :
    applyRule check_7c328f5835db_36 e = result check_7c328f5835db_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7c328f5835db_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7c328f5835db_36.response = .yes :=
  triggered_iff check_7c328f5835db_36 e
example : tests check_7c328f5835db_36 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第四十九条（节选）　当选村民委员会成员的，由乡、镇人民政府或者县（市、区）人民政府宣布其当选无效；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_03e8974e4416_49 : Rule :=
  ⟨"当选村民委员会成员的", "由乡、镇人民政府或者县（市、区）人民政府宣布其当选无效", .assignment⟩
theorem rule_03e8974e4416_49 (e : Evidence) :
    applyRule check_03e8974e4416_49 e = result check_03e8974e4416_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_03e8974e4416_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_03e8974e4416_49.response = .yes :=
  triggered_iff check_03e8974e4416_49 e
example : tests check_03e8974e4416_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第四十八条（节选）　拒不改正的，由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ebb54f093d10_48 : Rule :=
  ⟨"拒不改正的", "由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分", .assignment⟩
theorem rule_ebb54f093d10_48 (e : Evidence) :
    applyRule check_ebb54f093d10_48 e = result check_ebb54f093d10_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ebb54f093d10_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ebb54f093d10_48.response = .yes :=
  triggered_iff check_ebb54f093d10_48 e
example : tests check_ebb54f093d10_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第四十一条（节选）　尚不构成犯罪的，由相关有权机关给予处分。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_2ddb56b6a1aa_41 : Rule :=
  ⟨"尚不构成犯罪的", "由相关有权机关给予处分", .assignment⟩
theorem rule_2ddb56b6a1aa_41 (e : Evidence) :
    applyRule check_2ddb56b6a1aa_41 e = result check_2ddb56b6a1aa_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ddb56b6a1aa_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ddb56b6a1aa_41.response = .yes :=
  triggered_iff check_2ddb56b6a1aa_41 e
example : tests check_2ddb56b6a1aa_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第三十一条（节选）　管道燃气经营企业与单位燃气用户对燃气设施、燃气燃烧器具的维护、更新、管理另有约定的，从其约定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_31dd8a21a374_31 : Rule :=
  ⟨"管道燃气经营企业与单位燃气用户对燃气设施、燃气燃烧器具的维护、更新、管理另有约定的", "从其约定", .referral⟩
theorem rule_31dd8a21a374_31 (e : Evidence) :
    applyRule check_31dd8a21a374_31 e = result check_31dd8a21a374_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_31dd8a21a374_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_31dd8a21a374_31.response = .yes :=
  triggered_iff check_31dd8a21a374_31 e
example : tests check_31dd8a21a374_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第四十七条（节选）　违反本条例规定，商场、宾馆、农贸市场等重点场所的经营管理单位未按规定配备病媒生物预防控制设施设备或者病媒生物密度超出国家标准的，由县级以上人民政府卫生健康主管部门或者政府确定的部门责令限期改正；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_7927c0488fde_47 : Rule :=
  ⟨"违反本条例规定，商场、宾馆、农贸市场等重点场所的经营管理单位未按规定配备病媒生物预防控制设施设备或者病媒生物密度超出国家标准的", "由县级以上人民政府卫生健康主管部门或者政府确定的部门责令限期改正", .assignment⟩
theorem rule_7927c0488fde_47 (e : Evidence) :
    applyRule check_7927c0488fde_47 e = result check_7927c0488fde_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7927c0488fde_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7927c0488fde_47.response = .yes :=
  triggered_iff check_7927c0488fde_47 e
example : tests check_7927c0488fde_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第二十六条（节选）　违反本规定，驾驶的电动自行车制动、喇叭、照明装置、反光装置等不符合安全技术要求，或者驾驶电动自行车时牵引动物、手持物品或者以手持方式拨打电话、手持电子设备浏览的，由公安机关交通管理部门责令改正，处二十元罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_780393bb079a_26 : Rule :=
  ⟨"违反本规定，驾驶的电动自行车制动、喇叭、照明装置、反光装置等不符合安全技术要求，或者驾驶电动自行车时牵引动物、手持物品或者以手持方式拨打电话、手持电子设备浏览的", "由公安机关交通管理部门责令改正，处二十元罚款", .assignment⟩
theorem rule_780393bb079a_26 (e : Evidence) :
    applyRule check_780393bb079a_26 e = result check_780393bb079a_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_780393bb079a_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_780393bb079a_26.response = .yes :=
  triggered_iff check_780393bb079a_26 e
example : tests check_780393bb079a_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第二十二条（节选）　畜禽定点屠宰厂（场）的畜禽产品未经肉品品质检验或者经肉品品质检验不合格的，不得出厂（场）。
条件或办理时点对应的完整前件与禁止分支
-/
def check_1c587638c036_22 : Rule :=
  ⟨"畜禽定点屠宰厂（场）的畜禽产品未经肉品品质检验或者经肉品品质检验不合格的", "不得出厂（场）", .ban⟩
theorem rule_1c587638c036_22 (e : Evidence) :
    applyRule check_1c587638c036_22 e = result check_1c587638c036_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1c587638c036_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1c587638c036_22.response = .yes :=
  triggered_iff check_1c587638c036_22 e
example : tests check_1c587638c036_22 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第二十五条（节选）　畜禽定点屠宰厂（场）未按本条例规定召回的，县级以上人民政府食品药品监督管理部门应当责令其召回。
条件或办理时点对应的完整前件与应办分支
-/
def check_1c587638c036_25 : Rule :=
  ⟨"畜禽定点屠宰厂（场）未按本条例规定召回的", "县级以上人民政府食品药品监督管理部门应当责令其召回", .duty⟩
theorem rule_1c587638c036_25 (e : Evidence) :
    applyRule check_1c587638c036_25 e = result check_1c587638c036_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1c587638c036_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1c587638c036_25.response = .yes :=
  triggered_iff check_1c587638c036_25 e
example : tests check_1c587638c036_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第三十九条（节选）　造成严重后果，或者两次以上对畜禽、畜禽产品注水或者注入其他物质的，由设区的市人民政府取消其畜禽定点屠宰厂（场）资格。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1c587638c036_39 : Rule :=
  ⟨"造成严重后果，或者两次以上对畜禽、畜禽产品注水或者注入其他物质的", "由设区的市人民政府取消其畜禽定点屠宰厂（场）资格", .assignment⟩
theorem rule_1c587638c036_39 (e : Evidence) :
    applyRule check_1c587638c036_39 e = result check_1c587638c036_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1c587638c036_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1c587638c036_39.response = .yes :=
  triggered_iff check_1c587638c036_39 e
example : tests check_1c587638c036_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第四十条（节选）　造成严重后果的，由设区的市人民政府取消其畜禽定点屠宰厂（场）资格。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1c587638c036_40 : Rule :=
  ⟨"造成严重后果的", "由设区的市人民政府取消其畜禽定点屠宰厂（场）资格", .assignment⟩
theorem rule_1c587638c036_40 (e : Evidence) :
    applyRule check_1c587638c036_40 e = result check_1c587638c036_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1c587638c036_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1c587638c036_40.response = .yes :=
  triggered_iff check_1c587638c036_40 e
example : tests check_1c587638c036_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第四十三条（节选）　造成严重后果的，由设区的市人民政府取消其畜禽定点屠宰厂（场）资格。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1c587638c036_43 : Rule :=
  ⟨"造成严重后果的", "由设区的市人民政府取消其畜禽定点屠宰厂（场）资格", .assignment⟩
theorem rule_1c587638c036_43 (e : Evidence) :
    applyRule check_1c587638c036_43 e = result check_1c587638c036_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1c587638c036_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1c587638c036_43.response = .yes :=
  triggered_iff check_1c587638c036_43 e
example : tests check_1c587638c036_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第四十四条（节选）　违反本条例规定，运输、物流、邮政、快递企业以及娱乐场所、机场、车站、旅店、网吧等经营场所的经营者、管理者，未在场所显著位置设置禁毒警示标识的，由公安机关责令改正，并给予警告。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_031f7a523a6c_44 : Rule :=
  ⟨"违反本条例规定，运输、物流、邮政、快递企业以及娱乐场所、机场、车站、旅店、网吧等经营场所的经营者、管理者，未在场所显著位置设置禁毒警示标识的", "由公安机关责令改正，并给予警告", .assignment⟩
theorem rule_031f7a523a6c_44 (e : Evidence) :
    applyRule check_031f7a523a6c_44 e = result check_031f7a523a6c_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_031f7a523a6c_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_031f7a523a6c_44.response = .yes :=
  triggered_iff check_031f7a523a6c_44 e
example : tests check_031f7a523a6c_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第二十七条（节选）　情节严重的，由发证机关注销其行政执法监督证，并依法给予处分；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_59a581020a34_27 : Rule :=
  ⟨"情节严重的", "由发证机关注销其行政执法监督证，并依法给予处分", .assignment⟩
theorem rule_59a581020a34_27 (e : Evidence) :
    applyRule check_59a581020a34_27 e = result check_59a581020a34_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_59a581020a34_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_59a581020a34_27.response = .yes :=
  triggered_iff check_59a581020a34_27 e
example : tests check_59a581020a34_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第二十条（节选）　见义勇为负伤人员在救治期间的医疗费、护理费等相关费用，有加害人、责任人的，由加害人、责任人依法承担；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d13b2347e786_20 : Rule :=
  ⟨"见义勇为负伤人员在救治期间的医疗费、护理费等相关费用，有加害人、责任人的", "由加害人、责任人依法承担", .assignment⟩
theorem rule_d13b2347e786_20 (e : Evidence) :
    applyRule check_d13b2347e786_20 e = result check_d13b2347e786_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d13b2347e786_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d13b2347e786_20.response = .yes :=
  triggered_iff check_d13b2347e786_20 e
example : tests check_d13b2347e786_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第四十条（节选）　已报验的出口商品属于假冒伪劣商品的，由宁夏商检机构或者宁夏商检机构会同有关主管部门责令生产、经营单位停止生产和出口，并可监督销毁有关商品，单处或者并处有关商品等值以下罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_f48e19602511_40 : Rule :=
  ⟨"已报验的出口商品属于假冒伪劣商品的", "由宁夏商检机构或者宁夏商检机构会同有关主管部门责令生产、经营单位停止生产和出口，并可监督销毁有关商品，单处或者并处有关商品等值以下罚款", .assignment⟩
theorem rule_f48e19602511_40 (e : Evidence) :
    applyRule check_f48e19602511_40 e = result check_f48e19602511_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f48e19602511_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f48e19602511_40.response = .yes :=
  triggered_iff check_f48e19602511_40 e
example : tests check_f48e19602511_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第二十三条（节选）　已申领机动车驾驶证的，由公安机关交通管理部门注销其机动车驾驶证。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_50e39f718b2e_23 : Rule :=
  ⟨"已申领机动车驾驶证的", "由公安机关交通管理部门注销其机动车驾驶证", .assignment⟩
theorem rule_50e39f718b2e_23 (e : Evidence) :
    applyRule check_50e39f718b2e_23 e = result check_50e39f718b2e_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_50e39f718b2e_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_50e39f718b2e_23.response = .yes :=
  triggered_iff check_50e39f718b2e_23 e
example : tests check_50e39f718b2e_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第六十九条（节选）　机动车未参加第三者责任强制保险的，由机动车一方按照相当于机动车第三者责任强制保险责任限额予以赔偿。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_50e39f718b2e_69 : Rule :=
  ⟨"机动车未参加第三者责任强制保险的", "由机动车一方按照相当于机动车第三者责任强制保险责任限额予以赔偿", .assignment⟩
theorem rule_50e39f718b2e_69 (e : Evidence) :
    applyRule check_50e39f718b2e_69 e = result check_50e39f718b2e_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_50e39f718b2e_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_50e39f718b2e_69.response = .yes :=
  triggered_iff check_50e39f718b2e_69 e
example : tests check_50e39f718b2e_69 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第七十九条（节选）　凡测速标志设置不合格、不清晰或不按规定设置的，测速数据不得作为处罚依据；
条件或办理时点对应的完整前件与禁止分支
-/
def check_50e39f718b2e_79 : Rule :=
  ⟨"凡测速标志设置不合格、不清晰或不按规定设置的", "测速数据不得作为处罚依据", .ban⟩
theorem rule_50e39f718b2e_79 (e : Evidence) :
    applyRule check_50e39f718b2e_79 e = result check_50e39f718b2e_79.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_50e39f718b2e_79.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_50e39f718b2e_79.response = .yes :=
  triggered_iff check_50e39f718b2e_79 e
example : tests check_50e39f718b2e_79 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第四十六条（节选）　对违反本条例规定的，《中华人民共和国邮政法》已经作出处理、处罚规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_4014c059d9c5_46 : Rule :=
  ⟨"对违反本条例规定的，《中华人民共和国邮政法》已经作出处理、处罚规定的", "从其规定", .referral⟩
theorem rule_4014c059d9c5_46 (e : Evidence) :
    applyRule check_4014c059d9c5_46 e = result check_4014c059d9c5_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4014c059d9c5_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4014c059d9c5_46.response = .yes :=
  triggered_iff check_4014c059d9c5_46 e
example : tests check_4014c059d9c5_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第三十六条（节选）　在长城建设控制地带内，建设污染长城及其环境的设施的，或者对已有的污染长城及其环境的设施未在规定期限内完成治理的，由生态环境主管部门依照法律、法规给予处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0653c7d0b8f3_36 : Rule :=
  ⟨"在长城建设控制地带内，建设污染长城及其环境的设施的，或者对已有的污染长城及其环境的设施未在规定期限内完成治理的", "由生态环境主管部门依照法律、法规给予处罚", .assignment⟩
theorem rule_0653c7d0b8f3_36 (e : Evidence) :
    applyRule check_0653c7d0b8f3_36 e = result check_0653c7d0b8f3_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0653c7d0b8f3_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0653c7d0b8f3_36.response = .yes :=
  triggered_iff check_0653c7d0b8f3_36 e
example : tests check_0653c7d0b8f3_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第四十三条（节选）　疾病预防控制机构、接种单位拒不改正或者造成严重后果的，由卫生行政主管部门对主要负责人、直接负责的主管人员和其他直接责任人员依法给予行政处分，并吊销接种单位的接种资格；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_e7c441122edf_43 : Rule :=
  ⟨"疾病预防控制机构、接种单位拒不改正或者造成严重后果的", "由卫生行政主管部门对主要负责人、直接负责的主管人员和其他直接责任人员依法给予行政处分，并吊销接种单位的接种资格", .assignment⟩
theorem rule_e7c441122edf_43 (e : Evidence) :
    applyRule check_e7c441122edf_43 e = result check_e7c441122edf_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e7c441122edf_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e7c441122edf_43.response = .yes :=
  triggered_iff check_e7c441122edf_43 e
example : tests check_e7c441122edf_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
