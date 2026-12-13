import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第四十六条（节选）　任何单位和个人，造成候鸟资源及其栖息地生态环境损害的，除依法承担相应行政责任、刑事责任外，还应当依法承担相应的损害赔偿责任。
按条内指引核对完整前件与应办分支
-/
def check_8654a3aeaf9c_46 : Rule :=
  ⟨"任何单位和个人，造成候鸟资源及其栖息地生态环境损害的", "除依法承担相应行政责任、刑事责任外，还应当依法承担相应的损害赔偿责任", .duty⟩
theorem rule_8654a3aeaf9c_46 (e : Evidence) :
    applyRule check_8654a3aeaf9c_46 e = result check_8654a3aeaf9c_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8654a3aeaf9c_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8654a3aeaf9c_46.response = .yes :=
  triggered_iff check_8654a3aeaf9c_46 e
example : tests check_8654a3aeaf9c_46 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第二十八条（节选）　违反第二十七条第一款规定逾期未处理的遗体，经报医疗机构执业登记的卫生健康主管部门批准和所在地公安机关备案后，由医疗机构按照第二十七条第二款规定处理。
按条内指引核对完整前件与指定办理分支
-/
def check_6bc161365c4e_28 : Rule :=
  ⟨"违反第二十七条第一款规定逾期未处理的遗体，经报医疗机构执业登记的卫生健康主管部门批准和所在地公安机关备案后", "由医疗机构按照第二十七条第二款规定处理", .assignment⟩
theorem rule_6bc161365c4e_28 (e : Evidence) :
    applyRule check_6bc161365c4e_28 e = result check_6bc161365c4e_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6bc161365c4e_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6bc161365c4e_28.response = .yes :=
  triggered_iff check_6bc161365c4e_28 e
example : tests check_6bc161365c4e_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第三十九条（节选）　对直接负责的主管人员和其他直接责任人员由有关机关给予批评教育或者责令其作出书面检查，造成不良后果或者影响的，由有关机关视情节依法给予处分。
按条内指引核对完整前件与指定办理分支
-/
def check_69e05ddb7c53_39 : Rule :=
  ⟨"对直接负责的主管人员和其他直接责任人员由有关机关给予批评教育或者责令其作出书面检查，造成不良后果或者影响的", "由有关机关视情节依法给予处分", .assignment⟩
theorem rule_69e05ddb7c53_39 (e : Evidence) :
    applyRule check_69e05ddb7c53_39 e = result check_69e05ddb7c53_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_69e05ddb7c53_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_69e05ddb7c53_39.response = .yes :=
  triggered_iff check_69e05ddb7c53_39 e
example : tests check_69e05ddb7c53_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第六十六条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_a29e12877af3_66 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_a29e12877af3_66 (e : Evidence) :
    applyRule check_a29e12877af3_66 e = result check_a29e12877af3_66.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a29e12877af3_66.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a29e12877af3_66.response = .yes :=
  triggered_iff check_a29e12877af3_66 e
example : tests check_a29e12877af3_66 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee26c52df2
原文节选
第十四条（节选）　人民政府、人民法院、人民检察院违反本规定，作出不适当决定的，或者对应当由常务委员会决定的事项擅自作出决定的，常务委员会应当责成其改正或者依法予以撤销。
按条内指引核对完整前件与应办分支
-/
def check_fb2e093ab1c9_14 : Rule :=
  ⟨"人民政府、人民法院、人民检察院违反本规定，作出不适当决定的，或者对应当由常务委员会决定的事项擅自作出决定的", "常务委员会应当责成其改正或者依法予以撤销", .duty⟩
theorem rule_fb2e093ab1c9_14 (e : Evidence) :
    applyRule check_fb2e093ab1c9_14 e = result check_fb2e093ab1c9_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fb2e093ab1c9_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fb2e093ab1c9_14.response = .yes :=
  triggered_iff check_fb2e093ab1c9_14 e
example : tests check_fb2e093ab1c9_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第四十九条（节选）　违反本办法规定，发包方有下列行为之一的，由县级以上人民政府农村土地承包经营管理部门或者乡（镇）人民政府责令限期改正。
按条内指引核对完整前件与指定办理分支
-/
def check_e091b4510f99_49 : Rule :=
  ⟨"违反本办法规定，发包方有下列行为之一的", "由县级以上人民政府农村土地承包经营管理部门或者乡（镇）人民政府责令限期改正", .assignment⟩
theorem rule_e091b4510f99_49 (e : Evidence) :
    applyRule check_e091b4510f99_49 e = result check_e091b4510f99_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e091b4510f99_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e091b4510f99_49.response = .yes :=
  triggered_iff check_e091b4510f99_49 e
example : tests check_e091b4510f99_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第三十六条（节选）　不得任意侵占上述职工文化活动场所，确需易地重建的，政府或者有关单位应当确保迁建所需土地和资金补偿。
按条内指引核对完整前件与应办分支
-/
def check_3d0fd4af6e80_36 : Rule :=
  ⟨"不得任意侵占上述职工文化活动场所，确需易地重建的", "政府或者有关单位应当确保迁建所需土地和资金补偿", .duty⟩
theorem rule_3d0fd4af6e80_36 (e : Evidence) :
    applyRule check_3d0fd4af6e80_36 e = result check_3d0fd4af6e80_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3d0fd4af6e80_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3d0fd4af6e80_36.response = .yes :=
  triggered_iff check_3d0fd4af6e80_36 e
example : tests check_3d0fd4af6e80_36 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第二十二条（节选）　对捐赠的非货币形式的资产，应当按照其市场公允价值计算，需要评估的，应当由专业评估机构进行评估。
按条内指引核对完整前件与应办分支
-/
def check_b7594f51f245_22 : Rule :=
  ⟨"对捐赠的非货币形式的资产，应当按照其市场公允价值计算，需要评估的", "应当由专业评估机构进行评估", .duty⟩
theorem rule_b7594f51f245_22 (e : Evidence) :
    applyRule check_b7594f51f245_22 e = result check_b7594f51f245_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b7594f51f245_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b7594f51f245_22.response = .yes :=
  triggered_iff check_b7594f51f245_22 e
example : tests check_b7594f51f245_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第四十一条（节选）　违反本办法规定，县级以上人民政府野生动物主管部门、工商行政管理部门、城乡建设主管部门或者其他有关部门及其工作人员，有下列行为之一的，由其上级行政机关或者监察机关责令改正；
按条内指引核对完整前件与指定办理分支
-/
def check_ef334dbfde52_41 : Rule :=
  ⟨"违反本办法规定，县级以上人民政府野生动物主管部门、工商行政管理部门、城乡建设主管部门或者其他有关部门及其工作人员，有下列行为之一的", "由其上级行政机关或者监察机关责令改正", .assignment⟩
theorem rule_ef334dbfde52_41 (e : Evidence) :
    applyRule check_ef334dbfde52_41 e = result check_ef334dbfde52_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ef334dbfde52_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ef334dbfde52_41.response = .yes :=
  triggered_iff check_ef334dbfde52_41 e
example : tests check_ef334dbfde52_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第三十七条（节选）　在村镇规划区内，未按规划审批程序批准或者违反规划的规定进行建设，严重影响村镇规划的，由县级人民政府建设主管部门责令停止建设，限期拆除，拒不拆除的，可以依法申请人民法院强制拆除；
按条内指引核对完整前件与可选分支
-/
def check_c1bc5351dba3_37 : Rule :=
  ⟨"在村镇规划区内，未按规划审批程序批准或者违反规划的规定进行建设，严重影响村镇规划的，由县级人民政府建设主管部门责令停止建设，限期拆除，拒不拆除的", "可以依法申请人民法院强制拆除", .option⟩
theorem rule_c1bc5351dba3_37 (e : Evidence) :
    applyRule check_c1bc5351dba3_37 e = result check_c1bc5351dba3_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c1bc5351dba3_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c1bc5351dba3_37.response = .yes :=
  triggered_iff check_c1bc5351dba3_37 e
example : tests check_c1bc5351dba3_37 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第二十八条（节选）　森林资源转让后应当进行更新造林的，受让人应当于当年或者次年内，按照管理该森林资源的县级以上人民政府林业主管部门的规划设计，完成迹地更新造林，并通过该林业主管部门的造林质量验收和成林验收。
按条内指引核对完整前件与应办分支
-/
def check_9b197cccc512_28 : Rule :=
  ⟨"森林资源转让后应当进行更新造林的", "受让人应当于当年或者次年内，按照管理该森林资源的县级以上人民政府林业主管部门的规划设计，完成迹地更新造林，并通过该林业主管部门的造林质量验收和成林验收", .duty⟩
theorem rule_9b197cccc512_28 (e : Evidence) :
    applyRule check_9b197cccc512_28 e = result check_9b197cccc512_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b197cccc512_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b197cccc512_28.response = .yes :=
  triggered_iff check_9b197cccc512_28 e
example : tests check_9b197cccc512_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第三十八条（节选）　未办理权属变更登记手续的，转让人、受让人应当在本条例施行之日起六个月内，按本条例规定程序将有关材料报县级以上不动产登记机构部门审核，符合法定转让条件的，可以补办权属变更登记。
按条内指引核对完整前件与可选分支
-/
def check_9b197cccc512_38 : Rule :=
  ⟨"未办理权属变更登记手续的，转让人、受让人应当在本条例施行之日起六个月内，按本条例规定程序将有关材料报县级以上不动产登记机构部门审核，符合法定转让条件的", "可以补办权属变更登记", .option⟩
theorem rule_9b197cccc512_38 (e : Evidence) :
    applyRule check_9b197cccc512_38 e = result check_9b197cccc512_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b197cccc512_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b197cccc512_38.response = .yes :=
  triggered_iff check_9b197cccc512_38 e
example : tests check_9b197cccc512_38 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文节选
第十一条（节选）　自动监测数据用于判定污染物排放浓度是否超过排放限值时，按照国家、省污染物排放标准和排污许可等有关规定执行。
按条内指引核对完整前件与适用依据分支
-/
def check_323badb83ed1_11 : Rule :=
  ⟨"自动监测数据用于判定污染物排放浓度是否超过排放限值时", "按照国家、省污染物排放标准和排污许可等有关规定执行", .referral⟩
theorem rule_323badb83ed1_11 (e : Evidence) :
    applyRule check_323badb83ed1_11 e = result check_323badb83ed1_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_323badb83ed1_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_323badb83ed1_11.response = .yes :=
  triggered_iff check_323badb83ed1_11 e
example : tests check_323badb83ed1_11 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文节选
第十二条（节选）　自动监测数据用于判定污染物排放是否超过总量控制指标时，按照排污许可的有关规定执行。
按条内指引核对完整前件与适用依据分支
-/
def check_323badb83ed1_12 : Rule :=
  ⟨"自动监测数据用于判定污染物排放是否超过总量控制指标时", "按照排污许可的有关规定执行", .referral⟩
theorem rule_323badb83ed1_12 (e : Evidence) :
    applyRule check_323badb83ed1_12 e = result check_323badb83ed1_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_323badb83ed1_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_323badb83ed1_12.response = .yes :=
  triggered_iff check_323badb83ed1_12 e
example : tests check_323badb83ed1_12 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第二十七条（节选）　前款规定的内容属于国家重要地理信息数据的，按照国家有关规定进行审核、公布。
按条内指引核对完整前件与适用依据分支
-/
def check_7233263cad29_27 : Rule :=
  ⟨"前款规定的内容属于国家重要地理信息数据的", "按照国家有关规定进行审核、公布", .referral⟩
theorem rule_7233263cad29_27 (e : Evidence) :
    applyRule check_7233263cad29_27 e = result check_7233263cad29_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7233263cad29_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7233263cad29_27.response = .yes :=
  triggered_iff check_7233263cad29_27 e
example : tests check_7233263cad29_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第六十九条（节选）　消防救援机构在消防监督检查中发现下列火灾隐患的，应当通知有关单位或者个人立即采取措施消除隐患；
按条内指引核对完整前件与应办分支
-/
def check_af7a4912421b_69 : Rule :=
  ⟨"消防救援机构在消防监督检查中发现下列火灾隐患的", "应当通知有关单位或者个人立即采取措施消除隐患", .duty⟩
theorem rule_af7a4912421b_69 (e : Evidence) :
    applyRule check_af7a4912421b_69 e = result check_af7a4912421b_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_af7a4912421b_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_af7a4912421b_69.response = .yes :=
  triggered_iff check_af7a4912421b_69 e
example : tests check_af7a4912421b_69 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第二十七条（节选）　各责任主体发现纠纷或者收到当事人化解纠纷申请后，对于可以依法调解的，应当引导当事人先行协商和解；
按条内指引核对完整前件与应办分支
-/
def check_0c592052d1b8_27 : Rule :=
  ⟨"各责任主体发现纠纷或者收到当事人化解纠纷申请后，对于可以依法调解的", "应当引导当事人先行协商和解", .duty⟩
theorem rule_0c592052d1b8_27 (e : Evidence) :
    applyRule check_0c592052d1b8_27 e = result check_0c592052d1b8_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0c592052d1b8_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0c592052d1b8_27.response = .yes :=
  triggered_iff check_0c592052d1b8_27 e
example : tests check_0c592052d1b8_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第四十八条（节选）　考核鉴定机构违反本条例第十七条第二款规定，拒不按照劳动保障行政部门的要求改进鉴定条件，劳动保障行政部门经核查，确认其已无法满足考核鉴定职业或者等级的需要时，可以变更其考核鉴定职业、等级等事项，或者吊销其许可证。
按条内指引核对完整前件与可选分支
-/
def check_1ca409835cf5_48 : Rule :=
  ⟨"考核鉴定机构违反本条例第十七条第二款规定，拒不按照劳动保障行政部门的要求改进鉴定条件，劳动保障行政部门经核查，确认其已无法满足考核鉴定职业或者等级的需要时", "可以变更其考核鉴定职业、等级等事项，或者吊销其许可证", .option⟩
theorem rule_1ca409835cf5_48 (e : Evidence) :
    applyRule check_1ca409835cf5_48 e = result check_1ca409835cf5_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1ca409835cf5_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1ca409835cf5_48.response = .yes :=
  triggered_iff check_1ca409835cf5_48 e
example : tests check_1ca409835cf5_48 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第十三条（节选）　依照法律、法规及本条例规定，应当提交职工代表大会审议、通过、决定的事项而未提交的，企业、事业单位以及其他组织就此事项作出的决定不得实施。
按条内指引核对完整前件与禁止分支
-/
def check_e4717c4274ad_13 : Rule :=
  ⟨"依照法律、法规及本条例规定，应当提交职工代表大会审议、通过、决定的事项而未提交的", "企业、事业单位以及其他组织就此事项作出的决定不得实施", .ban⟩
theorem rule_e4717c4274ad_13 (e : Evidence) :
    applyRule check_e4717c4274ad_13 e = result check_e4717c4274ad_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e4717c4274ad_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e4717c4274ad_13.response = .yes :=
  triggered_iff check_e4717c4274ad_13 e
example : tests check_e4717c4274ad_13 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第三十二条（节选）　企业、事业单位以及其他组织有下列行为之一的，由县级以上工会向企业、事业单位以及其他组织下发限期改正书。
按条内指引核对完整前件与指定办理分支
-/
def check_e4717c4274ad_32 : Rule :=
  ⟨"企业、事业单位以及其他组织有下列行为之一的", "由县级以上工会向企业、事业单位以及其他组织下发限期改正书", .assignment⟩
theorem rule_e4717c4274ad_32 (e : Evidence) :
    applyRule check_e4717c4274ad_32 e = result check_e4717c4274ad_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e4717c4274ad_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e4717c4274ad_32.response = .yes :=
  triggered_iff check_e4717c4274ad_32 e
example : tests check_e4717c4274ad_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第四十二条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼，在法定期限内不申请复议也不起诉，逾期又不履行处罚决定的，由作出处罚决定的部门依法申请人民法院强制执行。
按条内指引核对完整前件与指定办理分支
-/
def check_43fb2cfbb66b_42 : Rule :=
  ⟨"当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼，在法定期限内不申请复议也不起诉，逾期又不履行处罚决定的", "由作出处罚决定的部门依法申请人民法院强制执行", .assignment⟩
theorem rule_43fb2cfbb66b_42 (e : Evidence) :
    applyRule check_43fb2cfbb66b_42 e = result check_43fb2cfbb66b_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_43fb2cfbb66b_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_43fb2cfbb66b_42.response = .yes :=
  triggered_iff check_43fb2cfbb66b_42 e
example : tests check_43fb2cfbb66b_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
