import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第三十条（节选）　不动产登记服务涉及历史遗留问题的，按照最有利于保护当事人权利的原则，依据有关法律、法规以及国家政策规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_6aed884532a2_30 : Rule :=
  ⟨"不动产登记服务涉及历史遗留问题的", "按照最有利于保护当事人权利的原则，依据有关法律、法规以及国家政策规定执行", .referral⟩
theorem rule_6aed884532a2_30 (e : Evidence) :
    applyRule check_6aed884532a2_30 e = result check_6aed884532a2_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6aed884532a2_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6aed884532a2_30.response = .yes :=
  triggered_iff check_6aed884532a2_30 e
example : tests check_6aed884532a2_30 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第二十三条（节选）　住房租赁企业、房地产经纪机构两年内因违法发布房源信息受到三次以上行政处罚，或者在停业整顿期间的，互联网信息平台经营者应当在一定期限内限制其发布相关信息。
分句明示条件·完整前件与应办分支
-/
def check_607d4feb01b4_23 : Rule :=
  ⟨"住房租赁企业、房地产经纪机构两年内因违法发布房源信息受到三次以上行政处罚，或者在停业整顿期间的", "互联网信息平台经营者应当在一定期限内限制其发布相关信息", .duty⟩
theorem rule_607d4feb01b4_23 (e : Evidence) :
    applyRule check_607d4feb01b4_23 e = result check_607d4feb01b4_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_607d4feb01b4_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_607d4feb01b4_23.response = .yes :=
  triggered_iff check_607d4feb01b4_23 e
example : tests check_607d4feb01b4_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第三十三条（节选）　住房租赁企业存在支付房屋权利人租金高于收取承租人租金、收取承租人租金周期长于给付房屋权利人租金周期等高风险经营行为的，市住房保障和房地产管理部门应当加强监测，对高风险行为进行警示，市场监督管理、公安等部门按照职责做好相关监管工作。
分句明示条件·完整前件与应办分支
-/
def check_607d4feb01b4_33 : Rule :=
  ⟨"住房租赁企业存在支付房屋权利人租金高于收取承租人租金、收取承租人租金周期长于给付房屋权利人租金周期等高风险经营行为的", "市住房保障和房地产管理部门应当加强监测，对高风险行为进行警示，市场监督管理、公安等部门按照职责做好相关监管工作", .duty⟩
theorem rule_607d4feb01b4_33 (e : Evidence) :
    applyRule check_607d4feb01b4_33 e = result check_607d4feb01b4_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_607d4feb01b4_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_607d4feb01b4_33.response = .yes :=
  triggered_iff check_607d4feb01b4_33 e
example : tests check_607d4feb01b4_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第三十条（节选）　停车供需矛盾突出的住宅区，其周边道路具备夜间、法定节假日等时段性停车条件的，由公安机关交通管理会同城市管理部门设置时段性城市道路路内停车泊位，公示免费停放时段、停放范围、违法停放处理等内容。
分句明示条件·完整前件与指定办理分支
-/
def check_35b11c7e1a24_30 : Rule :=
  ⟨"停车供需矛盾突出的住宅区，其周边道路具备夜间、法定节假日等时段性停车条件的", "由公安机关交通管理会同城市管理部门设置时段性城市道路路内停车泊位，公示免费停放时段、停放范围、违法停放处理等内容", .assignment⟩
theorem rule_35b11c7e1a24_30 (e : Evidence) :
    applyRule check_35b11c7e1a24_30 e = result check_35b11c7e1a24_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_35b11c7e1a24_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_35b11c7e1a24_30.response = .yes :=
  triggered_iff check_35b11c7e1a24_30 e
example : tests check_35b11c7e1a24_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市公共场所禁止吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa
原文节选
第十五条（节选）　当事人对行政处罚决定不服的，可以根据《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_c7120acc21f7_15 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可以根据《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼", .option⟩
theorem rule_c7120acc21f7_15 (e : Evidence) :
    applyRule check_c7120acc21f7_15 e = result check_c7120acc21f7_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c7120acc21f7_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c7120acc21f7_15.response = .yes :=
  triggered_iff check_c7120acc21f7_15 e
example : tests check_c7120acc21f7_15 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第四十五条（节选）　有条件的，应当在城市公共汽车上张贴禁止携带违禁物品乘车的提示。
分句明示条件·完整前件与应办分支
-/
def check_30f08d120002_45 : Rule :=
  ⟨"有条件的", "应当在城市公共汽车上张贴禁止携带违禁物品乘车的提示", .duty⟩
theorem rule_30f08d120002_45 (e : Evidence) :
    applyRule check_30f08d120002_45 e = result check_30f08d120002_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_30f08d120002_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_30f08d120002_45.response = .yes :=
  triggered_iff check_30f08d120002_45 e
example : tests check_30f08d120002_45 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第十二条（节选）　公有房屋需要拆除的，房屋所有权人或建设单位应当持不动产权属证书和有关批准文件，到房产管理等部门办理相关手续后，方可拆除。
分句明示条件·完整前件与应办分支
-/
def check_412aa4014a8c_12 : Rule :=
  ⟨"公有房屋需要拆除的", "房屋所有权人或建设单位应当持不动产权属证书和有关批准文件，到房产管理等部门办理相关手续后，方可拆除", .duty⟩
theorem rule_412aa4014a8c_12 (e : Evidence) :
    applyRule check_412aa4014a8c_12 e = result check_412aa4014a8c_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_412aa4014a8c_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_412aa4014a8c_12.response = .yes :=
  triggered_iff check_412aa4014a8c_12 e
example : tests check_412aa4014a8c_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第四十条（节选）　机动车驾驶人在城市禁鸣区内鸣喇叭的，由市公安机关交通管理部门给予警告或者五十元罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_aa2dbb1b1725_40 : Rule :=
  ⟨"机动车驾驶人在城市禁鸣区内鸣喇叭的", "由市公安机关交通管理部门给予警告或者五十元罚款", .assignment⟩
theorem rule_aa2dbb1b1725_40 (e : Evidence) :
    applyRule check_aa2dbb1b1725_40 e = result check_aa2dbb1b1725_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aa2dbb1b1725_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aa2dbb1b1725_40.response = .yes :=
  triggered_iff check_aa2dbb1b1725_40 e
example : tests check_aa2dbb1b1725_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第四十一条（节选）　施工单位拒不停止违法行为、恢复交通的，由市公安机关交通管理部门组织恢复交通，所需费用由施工单位承担。
分句明示条件·完整前件与指定办理分支
-/
def check_aa2dbb1b1725_41 : Rule :=
  ⟨"施工单位拒不停止违法行为、恢复交通的", "由市公安机关交通管理部门组织恢复交通，所需费用由施工单位承担", .assignment⟩
theorem rule_aa2dbb1b1725_41 (e : Evidence) :
    applyRule check_aa2dbb1b1725_41 e = result check_aa2dbb1b1725_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aa2dbb1b1725_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aa2dbb1b1725_41.response = .yes :=
  triggered_iff check_aa2dbb1b1725_41 e
example : tests check_aa2dbb1b1725_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第十六条（节选）　地下设施出现突发故障需要掘动道路进行抢修的，掘动单位应当在开挖抢修的同时，报市政工程管理机构和公安机关交通管理部门，并在二十四小时内办理道路掘动手续，在限定时间内抢修完毕。
分句明示条件·完整前件与应办分支
-/
def check_dacd27a390c5_16 : Rule :=
  ⟨"地下设施出现突发故障需要掘动道路进行抢修的", "掘动单位应当在开挖抢修的同时，报市政工程管理机构和公安机关交通管理部门，并在二十四小时内办理道路掘动手续，在限定时间内抢修完毕", .duty⟩
theorem rule_dacd27a390c5_16 (e : Evidence) :
    applyRule check_dacd27a390c5_16 e = result check_dacd27a390c5_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dacd27a390c5_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dacd27a390c5_16.response = .yes :=
  triggered_iff check_dacd27a390c5_16 e
example : tests check_dacd27a390c5_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第二十九条（节选）　危险房屋危及公共安全，房屋使用安全责任人拒不治理的，由县（市）、区人民政府组织房屋使用安全管理部门、乡（镇）人民政府、街道办事处等采取加固、修缮、拆除、改建等措施进行治理。
分句明示条件·完整前件与指定办理分支
-/
def check_46296775661d_29 : Rule :=
  ⟨"危险房屋危及公共安全，房屋使用安全责任人拒不治理的", "由县（市）、区人民政府组织房屋使用安全管理部门、乡（镇）人民政府、街道办事处等采取加固、修缮、拆除、改建等措施进行治理", .assignment⟩
theorem rule_46296775661d_29 (e : Evidence) :
    applyRule check_46296775661d_29 e = result check_46296775661d_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_46296775661d_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_46296775661d_29.response = .yes :=
  triggered_iff check_46296775661d_29 e
example : tests check_46296775661d_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第四十九条（节选）　当事人对行政处罚决定不服的，可依法申请复议或提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_c436ee3d9097_49 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请复议或提起诉讼", .option⟩
theorem rule_c436ee3d9097_49 (e : Evidence) :
    applyRule check_c436ee3d9097_49 e = result check_c436ee3d9097_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c436ee3d9097_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c436ee3d9097_49.response = .yes :=
  triggered_iff check_c436ee3d9097_49 e
example : tests check_c436ee3d9097_49 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第二十九条（节选）　物业服务用房、供水、供电、消防等配套设施设备和相关场地共用不能分割的，应当划为一个物业服务区域。
分句明示条件·完整前件与应办分支
-/
def check_b41c2e8766ba_29 : Rule :=
  ⟨"物业服务用房、供水、供电、消防等配套设施设备和相关场地共用不能分割的", "应当划为一个物业服务区域", .duty⟩
theorem rule_b41c2e8766ba_29 (e : Evidence) :
    applyRule check_b41c2e8766ba_29 e = result check_b41c2e8766ba_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b41c2e8766ba_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b41c2e8766ba_29.response = .yes :=
  triggered_iff check_b41c2e8766ba_29 e
example : tests check_b41c2e8766ba_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第四十四条（节选）　乡（镇）、村办企事业单位和个人依法使用农民集体土地进行非农业建设的，可依法确定其集体土地建设用地使用权。
分句明示条件·完整前件与可选分支
-/
def check_3a24525bf72e_44 : Rule :=
  ⟨"乡（镇）、村办企事业单位和个人依法使用农民集体土地进行非农业建设的", "可依法确定其集体土地建设用地使用权", .option⟩
theorem rule_3a24525bf72e_44 (e : Evidence) :
    applyRule check_3a24525bf72e_44 e = result check_3a24525bf72e_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a24525bf72e_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a24525bf72e_44.response = .yes :=
  triggered_iff check_3a24525bf72e_44 e
example : tests check_3a24525bf72e_44 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第三十七条（节选）　对弄虚作假骗取财政拨付的科技经费的，由下达科技计划项目的主管部门追回骗取的科技经费；
分句明示条件·完整前件与指定办理分支
-/
def check_f1bcee1d83e9_37 : Rule :=
  ⟨"对弄虚作假骗取财政拨付的科技经费的", "由下达科技计划项目的主管部门追回骗取的科技经费", .assignment⟩
theorem rule_f1bcee1d83e9_37 (e : Evidence) :
    applyRule check_f1bcee1d83e9_37 e = result check_f1bcee1d83e9_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f1bcee1d83e9_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f1bcee1d83e9_37.response = .yes :=
  triggered_iff check_f1bcee1d83e9_37 e
example : tests check_f1bcee1d83e9_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市规范城市客运行为若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01858153327f0c1c
原文节选
第十二条（节选）　驾驶机动车非法从事出租汽车客运的，由公安机关交通管理部门暂扣其机动车驾驶证三个月至六个月。
分句明示条件·完整前件与指定办理分支
-/
def check_655318b15074_12 : Rule :=
  ⟨"驾驶机动车非法从事出租汽车客运的", "由公安机关交通管理部门暂扣其机动车驾驶证三个月至六个月", .assignment⟩
theorem rule_655318b15074_12 (e : Evidence) :
    applyRule check_655318b15074_12 e = result check_655318b15074_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_655318b15074_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_655318b15074_12.response = .yes :=
  triggered_iff check_655318b15074_12 e
example : tests check_655318b15074_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第十九条（节选）　申请举行的集会、游行、示威，需报市人民政府批准的，由市公安局呈报；
分句明示条件·完整前件与指定办理分支
-/
def check_7acf1d803c0b_19 : Rule :=
  ⟨"申请举行的集会、游行、示威，需报市人民政府批准的", "由市公安局呈报", .assignment⟩
theorem rule_7acf1d803c0b_19 (e : Evidence) :
    applyRule check_7acf1d803c0b_19 e = result check_7acf1d803c0b_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7acf1d803c0b_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7acf1d803c0b_19.response = .yes :=
  triggered_iff check_7acf1d803c0b_19 e
example : tests check_7acf1d803c0b_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
