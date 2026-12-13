import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第十一条（节选）　违法行为轻微并及时纠正，没有造成危害后果的，不予行政处罚。
条件或办理时点对应的完整前件与排除分支
-/
def check_369c706ad985_11 : Rule :=
  ⟨"违法行为轻微并及时纠正，没有造成危害后果的", "不予行政处罚", .exclusion⟩
theorem rule_369c706ad985_11 (e : Evidence) :
    applyRule check_369c706ad985_11 e = result check_369c706ad985_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_369c706ad985_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_369c706ad985_11.response = .yes :=
  triggered_iff check_369c706ad985_11 e
example : tests check_369c706ad985_11 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第四十五条（节选）　具备法人资格的医疗机构设立养老机构的，按照国家规定可以不再另行设立新的法人。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_04240c5e77a3_45 : Rule :=
  ⟨"具备法人资格的医疗机构设立养老机构的", "按照国家规定可以不再另行设立新的法人", .referral⟩
theorem rule_04240c5e77a3_45 (e : Evidence) :
    applyRule check_04240c5e77a3_45 e = result check_04240c5e77a3_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_04240c5e77a3_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_04240c5e77a3_45.response = .yes :=
  triggered_iff check_04240c5e77a3_45 e
example : tests check_04240c5e77a3_45 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第三十六条（节选）　在畜禽、水产养殖过程中，不得使用人用药品、原料药；
条件或办理时点对应的完整前件与禁止分支
-/
def check_f1aa2e44d4e4_36 : Rule :=
  ⟨"在畜禽、水产养殖过程中", "不得使用人用药品、原料药", .ban⟩
theorem rule_f1aa2e44d4e4_36 (e : Evidence) :
    applyRule check_f1aa2e44d4e4_36 e = result check_f1aa2e44d4e4_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f1aa2e44d4e4_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f1aa2e44d4e4_36.response = .yes :=
  triggered_iff check_f1aa2e44d4e4_36 e
example : tests check_f1aa2e44d4e4_36 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省刘公岛甲午战争纪念地保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f65f6868
原文节选
第二十一条（节选）　与纪念地相关的文物保护、环境保护、旅游管理、森林管理、城建规划、国土资源管理、交通管理、公安、工商行政管理、风景名胜区管理等，国家法律、法规已有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_7effc0f8ff6e_21 : Rule :=
  ⟨"与纪念地相关的文物保护、环境保护、旅游管理、森林管理、城建规划、国土资源管理、交通管理、公安、工商行政管理、风景名胜区管理等，国家法律、法规已有规定的", "从其规定", .referral⟩
theorem rule_7effc0f8ff6e_21 (e : Evidence) :
    applyRule check_7effc0f8ff6e_21 e = result check_7effc0f8ff6e_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7effc0f8ff6e_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7effc0f8ff6e_21.response = .yes :=
  triggered_iff check_7effc0f8ff6e_21 e
example : tests check_7effc0f8ff6e_21 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第四十七条（节选）　构成违反治安管理行为的，由公安机关依法处理；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ad20becafe1b_47 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法处理", .assignment⟩
theorem rule_ad20becafe1b_47 (e : Evidence) :
    applyRule check_ad20becafe1b_47 e = result check_ad20becafe1b_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ad20becafe1b_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ad20becafe1b_47.response = .yes :=
  triggered_iff check_ad20becafe1b_47 e
example : tests check_ad20becafe1b_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第四十七条（节选）　投票站投票结束后，由主持选举人员和监票、计票人员将投票人数和票数加以核对，作出记录，并由监票人签字，送选区统一计票；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1e09e07284c3_47 : Rule :=
  ⟨"投票站投票结束后", "由主持选举人员和监票、计票人员将投票人数和票数加以核对，作出记录，并由监票人签字，送选区统一计票", .assignment⟩
theorem rule_1e09e07284c3_47 (e : Evidence) :
    applyRule check_1e09e07284c3_47 e = result check_1e09e07284c3_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e09e07284c3_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e09e07284c3_47.response = .yes :=
  triggered_iff check_1e09e07284c3_47 e
example : tests check_1e09e07284c3_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第二十九条（节选）　国家对保障性住房另有规定的，按照国家有关规定执行。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_7ee3cbba4920_29 : Rule :=
  ⟨"国家对保障性住房另有规定的", "按照国家有关规定执行", .referral⟩
theorem rule_7ee3cbba4920_29 (e : Evidence) :
    applyRule check_7ee3cbba4920_29 e = result check_7ee3cbba4920_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7ee3cbba4920_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7ee3cbba4920_29.response = .yes :=
  triggered_iff check_7ee3cbba4920_29 e
example : tests check_7ee3cbba4920_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第三十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_da28f18c756f_33 : Rule :=
  ⟨"构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_da28f18c756f_33 (e : Evidence) :
    applyRule check_da28f18c756f_33 e = result check_da28f18c756f_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da28f18c756f_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da28f18c756f_33.response = .yes :=
  triggered_iff check_da28f18c756f_33 e
example : tests check_da28f18c756f_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第十八条（节选）　因受地质构造条件限制或者地震观测特殊条件要求不可迁移的地震监测设施，在其观测环境保护范围内，不得进行造成破坏或者影响的工程项目建设；
条件或办理时点对应的完整前件与禁止分支
-/
def check_ea48909bb21a_18 : Rule :=
  ⟨"因受地质构造条件限制或者地震观测特殊条件要求不可迁移的地震监测设施，在其观测环境保护范围内", "不得进行造成破坏或者影响的工程项目建设", .ban⟩
theorem rule_ea48909bb21a_18 (e : Evidence) :
    applyRule check_ea48909bb21a_18 e = result check_ea48909bb21a_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea48909bb21a_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea48909bb21a_18.response = .yes :=
  triggered_iff check_ea48909bb21a_18 e
example : tests check_ea48909bb21a_18 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第五十九条（节选）　情节严重的，由公安机关进行警示教育或者予以训诫；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_a9a199b748f7_59 : Rule :=
  ⟨"情节严重的", "由公安机关进行警示教育或者予以训诫", .assignment⟩
theorem rule_a9a199b748f7_59 (e : Evidence) :
    applyRule check_a9a199b748f7_59 e = result check_a9a199b748f7_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a9a199b748f7_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a9a199b748f7_59.response = .yes :=
  triggered_iff check_a9a199b748f7_59 e
example : tests check_a9a199b748f7_59 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第二十八条（节选）　构成违反治安管理行为的，由公安机关依法给予处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_6b19ac689f38_28 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法给予处罚", .assignment⟩
theorem rule_6b19ac689f38_28 (e : Evidence) :
    applyRule check_6b19ac689f38_28 e = result check_6b19ac689f38_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6b19ac689f38_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6b19ac689f38_28.response = .yes :=
  triggered_iff check_6b19ac689f38_28 e
example : tests check_6b19ac689f38_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第四十条（节选）　对违反本办法规定的，渔业执法人员在确认违法事实后，应当将违法情况记载在捕捞许可证备注栏内。
条件或办理时点对应的完整前件与应办分支
-/
def check_18009cbf8e22_40 : Rule :=
  ⟨"对违反本办法规定的，渔业执法人员在确认违法事实后", "应当将违法情况记载在捕捞许可证备注栏内", .duty⟩
theorem rule_18009cbf8e22_40 (e : Evidence) :
    applyRule check_18009cbf8e22_40 e = result check_18009cbf8e22_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_18009cbf8e22_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_18009cbf8e22_40.response = .yes :=
  triggered_iff check_18009cbf8e22_40 e
example : tests check_18009cbf8e22_40 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第二十五条（节选）　不符合国家标准或者行业标准的，不得使用。
条件或办理时点对应的完整前件与禁止分支
-/
def check_f44f060c38a5_25 : Rule :=
  ⟨"不符合国家标准或者行业标准的", "不得使用", .ban⟩
theorem rule_f44f060c38a5_25 (e : Evidence) :
    applyRule check_f44f060c38a5_25 e = result check_f44f060c38a5_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f44f060c38a5_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f44f060c38a5_25.response = .yes :=
  triggered_iff check_f44f060c38a5_25 e
example : tests check_f44f060c38a5_25 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第三十六条（节选）　旅馆、宾馆、酒店以及其他提供住宿服务的经营者接待未成年人入住，或者接待未成年人和成年人共同入住时，应当查验入住未成年人身份证件，询问未成年人的父母或者其他监护人的联系方式、入住人员的身份关系等有关情况，并按照规定做好信息登记、报送和访客管理等。
条件或办理时点对应的完整前件与应办分支
-/
def check_bb709dcc5de3_36 : Rule :=
  ⟨"旅馆、宾馆、酒店以及其他提供住宿服务的经营者接待未成年人入住，或者接待未成年人和成年人共同入住时", "应当查验入住未成年人身份证件，询问未成年人的父母或者其他监护人的联系方式、入住人员的身份关系等有关情况，并按照规定做好信息登记、报送和访客管理等", .duty⟩
theorem rule_bb709dcc5de3_36 (e : Evidence) :
    applyRule check_bb709dcc5de3_36 e = result check_bb709dcc5de3_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bb709dcc5de3_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bb709dcc5de3_36.response = .yes :=
  triggered_iff check_bb709dcc5de3_36 e
example : tests check_bb709dcc5de3_36 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第五十七条（节选）　符合烈士评定条件的，按照国家有关烈士褒扬的规定办理。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_ca9dd422bfcd_57 : Rule :=
  ⟨"符合烈士评定条件的", "按照国家有关烈士褒扬的规定办理", .referral⟩
theorem rule_ca9dd422bfcd_57 (e : Evidence) :
    applyRule check_ca9dd422bfcd_57 e = result check_ca9dd422bfcd_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ca9dd422bfcd_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ca9dd422bfcd_57.response = .yes :=
  triggered_iff check_ca9dd422bfcd_57 e
example : tests check_ca9dd422bfcd_57 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第十条（节选）　物业服务区域划定后，确需调整的，由物业主管部门按照本条例的规定重新进行划分登记，并应当经相关物业服务区域内业主依法共同决定。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4a45af942e52_10 : Rule :=
  ⟨"物业服务区域划定后，确需调整的", "由物业主管部门按照本条例的规定重新进行划分登记，并应当经相关物业服务区域内业主依法共同决定", .assignment⟩
theorem rule_4a45af942e52_10 (e : Evidence) :
    applyRule check_4a45af942e52_10 e = result check_4a45af942e52_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a45af942e52_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a45af942e52_10.response = .yes :=
  triggered_iff check_4a45af942e52_10 e
example : tests check_4a45af942e52_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第三十五条（节选）　供电企业发现涉嫌窃电行为时，有权制止并收集、提取有关窃电行为的证据，报电力管理部门或者公安机关依法处理。
条件或办理时点对应的完整前件与行权分支
-/
def check_eb386d22c9e8_35 : Rule :=
  ⟨"供电企业发现涉嫌窃电行为时", "有权制止并收集、提取有关窃电行为的证据，报电力管理部门或者公安机关依法处理", .right⟩
theorem rule_eb386d22c9e8_35 (e : Evidence) :
    applyRule check_eb386d22c9e8_35 e = result check_eb386d22c9e8_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb386d22c9e8_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb386d22c9e8_35.response = .yes :=
  triggered_iff check_eb386d22c9e8_35 e
example : tests check_eb386d22c9e8_35 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第四十条（节选）　严重精神障碍患者因存在危害他人安全的行为或者危险需要住院治疗的，由其监护人办理住院手续；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_2ea357cf28ea_40 : Rule :=
  ⟨"严重精神障碍患者因存在危害他人安全的行为或者危险需要住院治疗的", "由其监护人办理住院手续", .assignment⟩
theorem rule_2ea357cf28ea_40 (e : Evidence) :
    applyRule check_2ea357cf28ea_40 e = result check_2ea357cf28ea_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ea357cf28ea_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ea357cf28ea_40.response = .yes :=
  triggered_iff check_2ea357cf28ea_40 e
example : tests check_2ea357cf28ea_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第五十条（节选）　强行进站、乘车的，由公安机关依法处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_9086c9792e3b_50 : Rule :=
  ⟨"强行进站、乘车的", "由公安机关依法处理", .assignment⟩
theorem rule_9086c9792e3b_50 (e : Evidence) :
    applyRule check_9086c9792e3b_50 e = result check_9086c9792e3b_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9086c9792e3b_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9086c9792e3b_50.response = .yes :=
  triggered_iff check_9086c9792e3b_50 e
example : tests check_9086c9792e3b_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第三十五条（节选）　违反第四项规定，构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚条例》的有关规定予以处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_e6384622f691_35 : Rule :=
  ⟨"违反第四项规定，构成违反治安管理行为的", "由公安机关依照《中华人民共和国治安管理处罚条例》的有关规定予以处罚", .assignment⟩
theorem rule_e6384622f691_35 (e : Evidence) :
    applyRule check_e6384622f691_35 e = result check_e6384622f691_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e6384622f691_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e6384622f691_35.response = .yes :=
  triggered_iff check_e6384622f691_35 e
example : tests check_e6384622f691_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第三十三条（节选）　经评价无法保证安全的，由县级人民政府有关部门责令产权人或者使用人立即停止使用相关设施、设备。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_643007594580_33 : Rule :=
  ⟨"经评价无法保证安全的", "由县级人民政府有关部门责令产权人或者使用人立即停止使用相关设施、设备", .assignment⟩
theorem rule_643007594580_33 (e : Evidence) :
    applyRule check_643007594580_33 e = result check_643007594580_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_643007594580_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_643007594580_33.response = .yes :=
  triggered_iff check_643007594580_33 e
example : tests check_643007594580_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第二十条（节选）　法律、法规另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_39e54b726faf_20 : Rule :=
  ⟨"法律、法规另有规定的", "从其规定", .referral⟩
theorem rule_39e54b726faf_20 (e : Evidence) :
    applyRule check_39e54b726faf_20 e = result check_39e54b726faf_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_39e54b726faf_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_39e54b726faf_20.response = .yes :=
  triggered_iff check_39e54b726faf_20 e
example : tests check_39e54b726faf_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第六十条（节选）　违反本条例规定，未成年人的父母或者其他监护人不依法履行监护职责，放任未成年人实施严重不良行为或者犯罪行为的，由公安机关、人民检察院、人民法院予以训诫，并可以通过告诫书、督促监护令、家庭教育指导令等形式责令其接受家庭教育指导，督促其履行监护职责。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0384efc776c0_60 : Rule :=
  ⟨"违反本条例规定，未成年人的父母或者其他监护人不依法履行监护职责，放任未成年人实施严重不良行为或者犯罪行为的", "由公安机关、人民检察院、人民法院予以训诫，并可以通过告诫书、督促监护令、家庭教育指导令等形式责令其接受家庭教育指导，督促其履行监护职责", .assignment⟩
theorem rule_0384efc776c0_60 (e : Evidence) :
    applyRule check_0384efc776c0_60 e = result check_0384efc776c0_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0384efc776c0_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0384efc776c0_60.response = .yes :=
  triggered_iff check_0384efc776c0_60 e
example : tests check_0384efc776c0_60 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
