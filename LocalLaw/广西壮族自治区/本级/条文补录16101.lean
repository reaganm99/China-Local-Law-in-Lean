import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第七条（节选）　代表建议、批评和意见涉及国家秘密的，在提出、交办、办理和答复过程中，代表和相关单位应当严格遵守相关法律和保密规定，做好保密工作。
分句明示条件·完整前件与应办分支
-/
def check_0dc394c97bb9_7 : Rule :=
  ⟨"代表建议、批评和意见涉及国家秘密的", "在提出、交办、办理和答复过程中，代表和相关单位应当严格遵守相关法律和保密规定，做好保密工作", .duty⟩
theorem rule_0dc394c97bb9_7 (e : Evidence) :
    applyRule check_0dc394c97bb9_7 e = result check_0dc394c97bb9_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0dc394c97bb9_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0dc394c97bb9_7.response = .yes :=
  triggered_iff check_0dc394c97bb9_7 e
example : tests check_0dc394c97bb9_7 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第十四条（节选）　不能即时办结的，应当在一个工作日内办结；
分句明示条件·完整前件与应办分支
-/
def check_07de1756cc35_14 : Rule :=
  ⟨"不能即时办结的", "应当在一个工作日内办结", .duty⟩
theorem rule_07de1756cc35_14 (e : Evidence) :
    applyRule check_07de1756cc35_14 e = result check_07de1756cc35_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_07de1756cc35_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_07de1756cc35_14.response = .yes :=
  triggered_iff check_07de1756cc35_14 e
example : tests check_07de1756cc35_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第二十六条（节选）　特别优秀的警务辅助人员报考公安机关人民警察职位的，按照国家有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_0725ff15442c_26 : Rule :=
  ⟨"特别优秀的警务辅助人员报考公安机关人民警察职位的", "按照国家有关规定执行", .referral⟩
theorem rule_0725ff15442c_26 (e : Evidence) :
    applyRule check_0725ff15442c_26 e = result check_0725ff15442c_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0725ff15442c_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0725ff15442c_26.response = .yes :=
  triggered_iff check_0725ff15442c_26 e
example : tests check_0725ff15442c_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第三十八条（节选）　当事人对处罚决定不服的，可以依法申请行政复议，或者向人民法院提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_db16ac8789e5_38 : Rule :=
  ⟨"当事人对处罚决定不服的", "可以依法申请行政复议，或者向人民法院提起诉讼", .option⟩
theorem rule_db16ac8789e5_38 (e : Evidence) :
    applyRule check_db16ac8789e5_38 e = result check_db16ac8789e5_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db16ac8789e5_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db16ac8789e5_38.response = .yes :=
  triggered_iff check_db16ac8789e5_38 e
example : tests check_db16ac8789e5_38 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第十五条（节选）　属于同一适宜生态区的其他省、自治区、直辖市审定的主要农作物品种，引种到本自治区行政区域内的，引种者应当将引种的品种和区域报自治区人民政府农业农村主管部门备案，并由自治区人民政府农业农村主管部门发布公告。
分句明示条件·完整前件与应办分支
-/
def check_d4664004c6ae_15 : Rule :=
  ⟨"属于同一适宜生态区的其他省、自治区、直辖市审定的主要农作物品种，引种到本自治区行政区域内的", "引种者应当将引种的品种和区域报自治区人民政府农业农村主管部门备案，并由自治区人民政府农业农村主管部门发布公告", .duty⟩
theorem rule_d4664004c6ae_15 (e : Evidence) :
    applyRule check_d4664004c6ae_15 e = result check_d4664004c6ae_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d4664004c6ae_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d4664004c6ae_15.response = .yes :=
  triggered_iff check_d4664004c6ae_15 e
example : tests check_d4664004c6ae_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第五十六条（节选）　农村地区未纳入公路规划的道路，经逐步改造后，符合技术等级要求的，可以由建设单位或者管理单位报请当地县级人民政府交通运输主管部门审核，并按程序报请自治区人民政府交通运输主管部门认定符合技术等级要求后，纳入农村公路统计年报里程。
分句明示条件·完整前件与可选分支
-/
def check_b794883fe0ab_56 : Rule :=
  ⟨"农村地区未纳入公路规划的道路，经逐步改造后，符合技术等级要求的", "可以由建设单位或者管理单位报请当地县级人民政府交通运输主管部门审核，并按程序报请自治区人民政府交通运输主管部门认定符合技术等级要求后，纳入农村公路统计年报里程", .option⟩
theorem rule_b794883fe0ab_56 (e : Evidence) :
    applyRule check_b794883fe0ab_56 e = result check_b794883fe0ab_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b794883fe0ab_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b794883fe0ab_56.response = .yes :=
  triggered_iff check_b794883fe0ab_56 e
example : tests check_b794883fe0ab_56 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第十条（节选）　司法鉴定机构在本自治区行政区域内设立分支机构的，分支机构应当符合第一款规定的条件，并经自治区人民政府司法行政部门审核登记后，方可依法开展司法鉴定活动。
分句明示条件·完整前件与应办分支
-/
def check_31a6894971ec_10 : Rule :=
  ⟨"司法鉴定机构在本自治区行政区域内设立分支机构的", "分支机构应当符合第一款规定的条件，并经自治区人民政府司法行政部门审核登记后，方可依法开展司法鉴定活动", .duty⟩
theorem rule_31a6894971ec_10 (e : Evidence) :
    applyRule check_31a6894971ec_10 e = result check_31a6894971ec_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_31a6894971ec_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_31a6894971ec_10.response = .yes :=
  triggered_iff check_31a6894971ec_10 e
example : tests check_31a6894971ec_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第三十二条（节选）　经审查，备案审查工作机构、相关专工委认为规范性文件有本条例第三章第二节所列情形之一的，可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况。
分句明示条件·完整前件与可选分支
-/
def check_e2d3e0481cbb_32 : Rule :=
  ⟨"经审查，备案审查工作机构、相关专工委认为规范性文件有本条例第三章第二节所列情形之一的", "可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况", .option⟩
theorem rule_e2d3e0481cbb_32 (e : Evidence) :
    applyRule check_e2d3e0481cbb_32 e = result check_e2d3e0481cbb_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2d3e0481cbb_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2d3e0481cbb_32.response = .yes :=
  triggered_iff check_e2d3e0481cbb_32 e
example : tests check_e2d3e0481cbb_32 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第四十二条（节选）　违反本条例第七条规定，利用土地山林水利权属纠纷扰乱社会管理秩序，或者阻挠、妨碍调处工作人员依法执行职务的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_edea94233596_42 : Rule :=
  ⟨"违反本条例第七条规定，利用土地山林水利权属纠纷扰乱社会管理秩序，或者阻挠、妨碍调处工作人员依法执行职务的", "由公安机关依法处理", .assignment⟩
theorem rule_edea94233596_42 (e : Evidence) :
    applyRule check_edea94233596_42 e = result check_edea94233596_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_edea94233596_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_edea94233596_42.response = .yes :=
  triggered_iff check_edea94233596_42 e
example : tests check_edea94233596_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第四十四条（节选）　依照本条例规定对地方金融组织处以罚款的，根据具体情形，自治区人民政府地方金融监督管理部门可以同时对负有直接责任的法定代表人、实际控制人、控股股东、董事、监事、高级管理人员和其他直接责任人员予以警告，并处五万元以下的罚款。
分句明示条件·完整前件与可选分支
-/
def check_5d3eb1b531dd_44 : Rule :=
  ⟨"依照本条例规定对地方金融组织处以罚款的", "根据具体情形，自治区人民政府地方金融监督管理部门可以同时对负有直接责任的法定代表人、实际控制人、控股股东、董事、监事、高级管理人员和其他直接责任人员予以警告，并处五万元以下的罚款", .option⟩
theorem rule_5d3eb1b531dd_44 (e : Evidence) :
    applyRule check_5d3eb1b531dd_44 e = result check_5d3eb1b531dd_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5d3eb1b531dd_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5d3eb1b531dd_44.response = .yes :=
  triggered_iff check_5d3eb1b531dd_44 e
example : tests check_5d3eb1b531dd_44 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第五十九条（节选）　违反本办法第三十一条第二款规定，已经办理了建设工程规划许可证，但未按照建设工程规划许可证的规定进行建设的，由城乡规划主管部门或者自治区人民政府确定的镇人民政府责令停止建设；
分句明示条件·完整前件与指定办理分支
-/
def check_eb01f3285929_59 : Rule :=
  ⟨"违反本办法第三十一条第二款规定，已经办理了建设工程规划许可证，但未按照建设工程规划许可证的规定进行建设的", "由城乡规划主管部门或者自治区人民政府确定的镇人民政府责令停止建设", .assignment⟩
theorem rule_eb01f3285929_59 (e : Evidence) :
    applyRule check_eb01f3285929_59 e = result check_eb01f3285929_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb01f3285929_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb01f3285929_59.response = .yes :=
  triggered_iff check_eb01f3285929_59 e
example : tests check_eb01f3285929_59 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第十六条（节选）　用人单位中女性占多数的，由工会代表企业女职工一方与用人单位订立女职工权益保护专项集体合同；
分句明示条件·完整前件与指定办理分支
-/
def check_33663d30cb0a_16 : Rule :=
  ⟨"用人单位中女性占多数的", "由工会代表企业女职工一方与用人单位订立女职工权益保护专项集体合同", .assignment⟩
theorem rule_33663d30cb0a_16 (e : Evidence) :
    applyRule check_33663d30cb0a_16 e = result check_33663d30cb0a_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_33663d30cb0a_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_33663d30cb0a_16.response = .yes :=
  triggered_iff check_33663d30cb0a_16 e
example : tests check_33663d30cb0a_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第四十条（节选）　违反本办法规定，对侵害妇女权益的申诉、控告、检举，推诿、拖延、压制不予查处，或者对提出申诉、控告、检举的人进行打击报复的，由其所在单位、主管部门或者上级机关责令改正，并依法对直接负责的主管人员和其他直接责任人员给予行政处分。
分句明示条件·完整前件与指定办理分支
-/
def check_33663d30cb0a_40 : Rule :=
  ⟨"违反本办法规定，对侵害妇女权益的申诉、控告、检举，推诿、拖延、压制不予查处，或者对提出申诉、控告、检举的人进行打击报复的", "由其所在单位、主管部门或者上级机关责令改正，并依法对直接负责的主管人员和其他直接责任人员给予行政处分", .assignment⟩
theorem rule_33663d30cb0a_40 (e : Evidence) :
    applyRule check_33663d30cb0a_40 e = result check_33663d30cb0a_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_33663d30cb0a_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_33663d30cb0a_40.response = .yes :=
  triggered_iff check_33663d30cb0a_40 e
example : tests check_33663d30cb0a_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第四十三条（节选）　违反本办法第二十九条第一款规定，对妇女实施性骚扰的，由违法行为人所在单位或者上级主管部门、有关组织对其进行批评教育；
分句明示条件·完整前件与指定办理分支
-/
def check_33663d30cb0a_43 : Rule :=
  ⟨"违反本办法第二十九条第一款规定，对妇女实施性骚扰的", "由违法行为人所在单位或者上级主管部门、有关组织对其进行批评教育", .assignment⟩
theorem rule_33663d30cb0a_43 (e : Evidence) :
    applyRule check_33663d30cb0a_43 e = result check_33663d30cb0a_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_33663d30cb0a_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_33663d30cb0a_43.response = .yes :=
  triggered_iff check_33663d30cb0a_43 e
example : tests check_33663d30cb0a_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第三十四条（节选）　对违反本办法规定有以下情形之一的，由上级机关责令限期改正，并由有关部门对直接责任人员给予行政处分；
分句明示条件·完整前件与指定办理分支
-/
def check_dc5ccb12a94a_34 : Rule :=
  ⟨"对违反本办法规定有以下情形之一的", "由上级机关责令限期改正，并由有关部门对直接责任人员给予行政处分", .assignment⟩
theorem rule_dc5ccb12a94a_34 (e : Evidence) :
    applyRule check_dc5ccb12a94a_34 e = result check_dc5ccb12a94a_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dc5ccb12a94a_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dc5ccb12a94a_34.response = .yes :=
  triggered_iff check_dc5ccb12a94a_34 e
example : tests check_dc5ccb12a94a_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第二十九条（节选）　因养殖、科研或者其他特殊需要，捕捞有重要经济价值的苗种或者禁捕的怀卵亲体的，应当经国务院渔业行政主管部门或者自治区人民政府渔业行政主管部门批准后，在指定的区域和时间内，按照限额捕捞。
分句明示条件·完整前件与应办分支
-/
def check_c58b2087891c_29 : Rule :=
  ⟨"因养殖、科研或者其他特殊需要，捕捞有重要经济价值的苗种或者禁捕的怀卵亲体的", "应当经国务院渔业行政主管部门或者自治区人民政府渔业行政主管部门批准后，在指定的区域和时间内，按照限额捕捞", .duty⟩
theorem rule_c58b2087891c_29 (e : Evidence) :
    applyRule check_c58b2087891c_29 e = result check_c58b2087891c_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c58b2087891c_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c58b2087891c_29.response = .yes :=
  triggered_iff check_c58b2087891c_29 e
example : tests check_c58b2087891c_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第四十二条（节选）　对正在作业的涉嫌违法渔船因风浪等条件限制不能当场作出和执行行政处罚决定的，渔业行政主管部门可以根据现场违法行为监督记录资料，结合其他证据材料，在渔船回港后依法予以处罚。
分句明示条件·完整前件与可选分支
-/
def check_c58b2087891c_42 : Rule :=
  ⟨"对正在作业的涉嫌违法渔船因风浪等条件限制不能当场作出和执行行政处罚决定的", "渔业行政主管部门可以根据现场违法行为监督记录资料，结合其他证据材料，在渔船回港后依法予以处罚", .option⟩
theorem rule_c58b2087891c_42 (e : Evidence) :
    applyRule check_c58b2087891c_42 e = result check_c58b2087891c_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c58b2087891c_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c58b2087891c_42.response = .yes :=
  triggered_iff check_c58b2087891c_42 e
example : tests check_c58b2087891c_42 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第四十六条（节选）　生产、销售、安装禁用渔具的，由有关行政主管部门按照职责分工，没收非法生产、销售、安装的渔具和违法所得，并处一千元以上三千元以下罚款；
分句明示条件·完整前件与指定办理分支
-/
def check_c58b2087891c_46 : Rule :=
  ⟨"生产、销售、安装禁用渔具的", "由有关行政主管部门按照职责分工，没收非法生产、销售、安装的渔具和违法所得，并处一千元以上三千元以下罚款", .assignment⟩
theorem rule_c58b2087891c_46 (e : Evidence) :
    applyRule check_c58b2087891c_46 e = result check_c58b2087891c_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c58b2087891c_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c58b2087891c_46.response = .yes :=
  triggered_iff check_c58b2087891c_46 e
example : tests check_c58b2087891c_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第三十七条（节选）　本条例第三十五条、第三十六条、第三十七条的行政处罚，属国家和自治区重点建设专业工程的，由县级以上人民政府工业、交通、水利等有关行政主管部门作出决定。
分句明示条件·完整前件与指定办理分支
-/
def check_6dcfe50c32d3_37 : Rule :=
  ⟨"本条例第三十五条、第三十六条、第三十七条的行政处罚，属国家和自治区重点建设专业工程的", "由县级以上人民政府工业、交通、水利等有关行政主管部门作出决定", .assignment⟩
theorem rule_6dcfe50c32d3_37 (e : Evidence) :
    applyRule check_6dcfe50c32d3_37 e = result check_6dcfe50c32d3_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6dcfe50c32d3_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6dcfe50c32d3_37.response = .yes :=
  triggered_iff check_6dcfe50c32d3_37 e
example : tests check_6dcfe50c32d3_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第二十六条（节选）　有服兵役义务的公民拒绝、逃避兵役登记的，由县级人民政府责令限期改正；
分句明示条件·完整前件与指定办理分支
-/
def check_e77a4d17dba5_26 : Rule :=
  ⟨"有服兵役义务的公民拒绝、逃避兵役登记的", "由县级人民政府责令限期改正", .assignment⟩
theorem rule_e77a4d17dba5_26 (e : Evidence) :
    applyRule check_e77a4d17dba5_26 e = result check_e77a4d17dba5_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e77a4d17dba5_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e77a4d17dba5_26.response = .yes :=
  triggered_iff check_e77a4d17dba5_26 e
example : tests check_e77a4d17dba5_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第二十二条（节选）　投资项目完工后，投资者提出联合验收申请的，县级以上人民政府应当明确有关部门牵头组织实行规划、土地、消防、人防等事项的联合验收，统一出具验收意见。
分句明示条件·完整前件与应办分支
-/
def check_589507efeda6_22 : Rule :=
  ⟨"投资项目完工后，投资者提出联合验收申请的", "县级以上人民政府应当明确有关部门牵头组织实行规划、土地、消防、人防等事项的联合验收，统一出具验收意见", .duty⟩
theorem rule_589507efeda6_22 (e : Evidence) :
    applyRule check_589507efeda6_22 e = result check_589507efeda6_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_589507efeda6_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_589507efeda6_22.response = .yes :=
  triggered_iff check_589507efeda6_22 e
example : tests check_589507efeda6_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第二十八条（节选）　无居民海岛使用涉及建筑工程、港口码头、矿产资源、废弃物处理、安全生产、消防安全等管理的，由有关部门参照有居民海岛的管理规定实施管理。
分句明示条件·完整前件与指定办理分支
-/
def check_33235bf33820_28 : Rule :=
  ⟨"无居民海岛使用涉及建筑工程、港口码头、矿产资源、废弃物处理、安全生产、消防安全等管理的", "由有关部门参照有居民海岛的管理规定实施管理", .assignment⟩
theorem rule_33235bf33820_28 (e : Evidence) :
    applyRule check_33235bf33820_28 e = result check_33235bf33820_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_33235bf33820_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_33235bf33820_28.response = .yes :=
  triggered_iff check_33235bf33820_28 e
example : tests check_33235bf33820_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第三十八条（节选）　违反本办法第二十九条规定，采取不正当手段妨碍村民行使选举权、被选举权，破坏村民委员会选举，违反《中华人民共和国治安管理处罚法》的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_94fa0fd9c1e6_38 : Rule :=
  ⟨"违反本办法第二十九条规定，采取不正当手段妨碍村民行使选举权、被选举权，破坏村民委员会选举，违反《中华人民共和国治安管理处罚法》的", "由公安机关依法处理", .assignment⟩
theorem rule_94fa0fd9c1e6_38 (e : Evidence) :
    applyRule check_94fa0fd9c1e6_38 e = result check_94fa0fd9c1e6_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_94fa0fd9c1e6_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_94fa0fd9c1e6_38.response = .yes :=
  triggered_iff check_94fa0fd9c1e6_38 e
example : tests check_94fa0fd9c1e6_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第四十五条（节选）　县级以上人民政府未按照本条例规定履行法治宣传教育工作职责的，由上级人民政府约谈其主要负责人或者通报批评，并限期改正；
分句明示条件·完整前件与指定办理分支
-/
def check_577d70d66d58_45 : Rule :=
  ⟨"县级以上人民政府未按照本条例规定履行法治宣传教育工作职责的", "由上级人民政府约谈其主要负责人或者通报批评，并限期改正", .assignment⟩
theorem rule_577d70d66d58_45 (e : Evidence) :
    applyRule check_577d70d66d58_45 e = result check_577d70d66d58_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_577d70d66d58_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_577d70d66d58_45.response = .yes :=
  triggered_iff check_577d70d66d58_45 e
example : tests check_577d70d66d58_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第八条（节选）　经营者以商业广告、产品说明、实物样品或者通知、声明、店堂告示等公示方式，对商品或者服务的质量、价格、售后责任等向消费者作出承诺的，其提供的商品或者服务应当与承诺相一致。
分句明示条件·完整前件与应办分支
-/
def check_806d2f66e240_8 : Rule :=
  ⟨"经营者以商业广告、产品说明、实物样品或者通知、声明、店堂告示等公示方式，对商品或者服务的质量、价格、售后责任等向消费者作出承诺的", "其提供的商品或者服务应当与承诺相一致", .duty⟩
theorem rule_806d2f66e240_8 (e : Evidence) :
    applyRule check_806d2f66e240_8 e = result check_806d2f66e240_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_806d2f66e240_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_806d2f66e240_8.response = .yes :=
  triggered_iff check_806d2f66e240_8 e
example : tests check_806d2f66e240_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第二十五条（节选）　价格、财政、审计主管部门的工作人员不履行职责，玩忽职守，徇私舞弊的，由其主管部门或者监察机关视其情节，给予处分；
分句明示条件·完整前件与指定办理分支
-/
def check_78251c3ff5b0_25 : Rule :=
  ⟨"价格、财政、审计主管部门的工作人员不履行职责，玩忽职守，徇私舞弊的", "由其主管部门或者监察机关视其情节，给予处分", .assignment⟩
theorem rule_78251c3ff5b0_25 (e : Evidence) :
    applyRule check_78251c3ff5b0_25 e = result check_78251c3ff5b0_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_78251c3ff5b0_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_78251c3ff5b0_25.response = .yes :=
  triggered_iff check_78251c3ff5b0_25 e
example : tests check_78251c3ff5b0_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第二十六条（节选）　阻碍监督管理人员执行公务的，由公安机关按《中华人民共和国治安管理处罚法》的规定予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_78251c3ff5b0_26 : Rule :=
  ⟨"阻碍监督管理人员执行公务的", "由公安机关按《中华人民共和国治安管理处罚法》的规定予以处罚", .assignment⟩
theorem rule_78251c3ff5b0_26 (e : Evidence) :
    applyRule check_78251c3ff5b0_26 e = result check_78251c3ff5b0_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_78251c3ff5b0_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_78251c3ff5b0_26.response = .yes :=
  triggered_iff check_78251c3ff5b0_26 e
example : tests check_78251c3ff5b0_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第十五条（节选）　经鉴定为预防接种异常反应或者预防接种事故的，按照国家有关法律和规定处理。
分句明示条件·完整前件与适用依据分支
-/
def check_bb4dc76cee02_15 : Rule :=
  ⟨"经鉴定为预防接种异常反应或者预防接种事故的", "按照国家有关法律和规定处理", .referral⟩
theorem rule_bb4dc76cee02_15 (e : Evidence) :
    applyRule check_bb4dc76cee02_15 e = result check_bb4dc76cee02_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bb4dc76cee02_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bb4dc76cee02_15.response = .yes :=
  triggered_iff check_bb4dc76cee02_15 e
example : tests check_bb4dc76cee02_15 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第三十七条（节选）　机动车因特殊情况需要在限制、禁止通行的区域或者路段通行、停靠的，应当向公安机关交通管理部门申请办理通行证件并随车携带，按照指定的时间、路线、区域、地点和速度通行、停靠。
分句明示条件·完整前件与应办分支
-/
def check_2ae4e0e4396f_37 : Rule :=
  ⟨"机动车因特殊情况需要在限制、禁止通行的区域或者路段通行、停靠的", "应当向公安机关交通管理部门申请办理通行证件并随车携带，按照指定的时间、路线、区域、地点和速度通行、停靠", .duty⟩
theorem rule_2ae4e0e4396f_37 (e : Evidence) :
    applyRule check_2ae4e0e4396f_37 e = result check_2ae4e0e4396f_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ae4e0e4396f_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ae4e0e4396f_37.response = .yes :=
  triggered_iff check_2ae4e0e4396f_37 e
example : tests check_2ae4e0e4396f_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第五十一条（节选）　经公安机关交通管理部门调解，当事人未达成协议或者调解书生效后不履行的，当事人可以向人民法院提起民事诉讼。
分句明示条件·完整前件与可选分支
-/
def check_2ae4e0e4396f_51 : Rule :=
  ⟨"经公安机关交通管理部门调解，当事人未达成协议或者调解书生效后不履行的", "当事人可以向人民法院提起民事诉讼", .option⟩
theorem rule_2ae4e0e4396f_51 (e : Evidence) :
    applyRule check_2ae4e0e4396f_51 e = result check_2ae4e0e4396f_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ae4e0e4396f_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ae4e0e4396f_51.response = .yes :=
  triggered_iff check_2ae4e0e4396f_51 e
example : tests check_2ae4e0e4396f_51 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第三十一条（节选）　搬运装卸的货物有特殊要求的，必须按照货物包装上标明的要求作业。
分句明示条件·完整前件与应办分支
-/
def check_80f6237fcd7d_31 : Rule :=
  ⟨"搬运装卸的货物有特殊要求的", "必须按照货物包装上标明的要求作业", .duty⟩
theorem rule_80f6237fcd7d_31 (e : Evidence) :
    applyRule check_80f6237fcd7d_31 e = result check_80f6237fcd7d_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_80f6237fcd7d_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_80f6237fcd7d_31.response = .yes :=
  triggered_iff check_80f6237fcd7d_31 e
example : tests check_80f6237fcd7d_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第二十一条（节选）　铁路沿线各级人民政府未履行铁路安全管理职责，未及时消除铁路安全隐患的，上级人民政府应当对其主要负责人进行责任约谈。
分句明示条件·完整前件与应办分支
-/
def check_2defe9659d0d_21 : Rule :=
  ⟨"铁路沿线各级人民政府未履行铁路安全管理职责，未及时消除铁路安全隐患的", "上级人民政府应当对其主要负责人进行责任约谈", .duty⟩
theorem rule_2defe9659d0d_21 (e : Evidence) :
    applyRule check_2defe9659d0d_21 e = result check_2defe9659d0d_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2defe9659d0d_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2defe9659d0d_21.response = .yes :=
  triggered_iff check_2defe9659d0d_21 e
example : tests check_2defe9659d0d_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第四十八条（节选）　违反本条例规定，有不良行为的未成年人的父母或者其他监护人有监护能力但不履行监护责任的，公安机关、村（居）民委员会应当督促其依法履行监护职责。
分句明示条件·完整前件与应办分支
-/
def check_7fb4ee274020_48 : Rule :=
  ⟨"违反本条例规定，有不良行为的未成年人的父母或者其他监护人有监护能力但不履行监护责任的", "公安机关、村（居）民委员会应当督促其依法履行监护职责", .duty⟩
theorem rule_7fb4ee274020_48 (e : Evidence) :
    applyRule check_7fb4ee274020_48 e = result check_7fb4ee274020_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7fb4ee274020_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7fb4ee274020_48.response = .yes :=
  triggered_iff check_7fb4ee274020_48 e
example : tests check_7fb4ee274020_48 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第四十一条（节选）　有本条例第二十二条规定的禁止行为之一的，由市场监督管理部门处二千元以上二万元以下罚款；
分句明示条件·完整前件与指定办理分支
-/
def check_a5651f64cedf_41 : Rule :=
  ⟨"有本条例第二十二条规定的禁止行为之一的", "由市场监督管理部门处二千元以上二万元以下罚款", .assignment⟩
theorem rule_a5651f64cedf_41 (e : Evidence) :
    applyRule check_a5651f64cedf_41 e = result check_a5651f64cedf_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5651f64cedf_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5651f64cedf_41.response = .yes :=
  triggered_iff check_a5651f64cedf_41 e
example : tests check_a5651f64cedf_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第四十三条（节选）　有本条例第二十八条规定的禁止行为之一的，由市场监督管理部门给予警告，责令限期改正；
分句明示条件·完整前件与指定办理分支
-/
def check_a5651f64cedf_43 : Rule :=
  ⟨"有本条例第二十八条规定的禁止行为之一的", "由市场监督管理部门给予警告，责令限期改正", .assignment⟩
theorem rule_a5651f64cedf_43 (e : Evidence) :
    applyRule check_a5651f64cedf_43 e = result check_a5651f64cedf_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5651f64cedf_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5651f64cedf_43.response = .yes :=
  triggered_iff check_a5651f64cedf_43 e
example : tests check_a5651f64cedf_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
