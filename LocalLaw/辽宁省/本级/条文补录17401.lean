import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第二十三条（节选）　常务委员会全体会议听取议案说明后，由分组会议、联组会议进行审议，并由有关的专门委员会进行审议、提出报告。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_fce6857bffaa_23 : Rule :=
  ⟨"常务委员会全体会议听取议案说明后", "由分组会议、联组会议进行审议，并由有关的专门委员会进行审议、提出报告", .assignment⟩
theorem rule_fce6857bffaa_23 (e : Evidence) :
    applyRule check_fce6857bffaa_23 e = result check_fce6857bffaa_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fce6857bffaa_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fce6857bffaa_23.response = .yes :=
  triggered_iff check_fce6857bffaa_23 e
example : tests check_fce6857bffaa_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第三十九条（节选）　构成违反治安管理行为的，由公安机关依法给予治安管理处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_5a79a9060513_39 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .assignment⟩
theorem rule_5a79a9060513_39 (e : Evidence) :
    applyRule check_5a79a9060513_39 e = result check_5a79a9060513_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5a79a9060513_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5a79a9060513_39.response = .yes :=
  triggered_iff check_5a79a9060513_39 e
example : tests check_5a79a9060513_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第二十八条（节选）　对倒卖、涂改、转借《养犬登记证》的，由公安机关处1000元罚款，并吊销其《养犬登记证》。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_484b83c44705_28 : Rule :=
  ⟨"对倒卖、涂改、转借《养犬登记证》的", "由公安机关处1000元罚款，并吊销其《养犬登记证》", .assignment⟩
theorem rule_484b83c44705_28 (e : Evidence) :
    applyRule check_484b83c44705_28 e = result check_484b83c44705_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_484b83c44705_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_484b83c44705_28.response = .yes :=
  triggered_iff check_484b83c44705_28 e
example : tests check_484b83c44705_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第六条（节选）　没有农村集体经济组织管理机构的，由村民委员会代行所有权。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_5695f3c00412_6 : Rule :=
  ⟨"没有农村集体经济组织管理机构的", "由村民委员会代行所有权", .assignment⟩
theorem rule_5695f3c00412_6 (e : Evidence) :
    applyRule check_5695f3c00412_6 e = result check_5695f3c00412_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5695f3c00412_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5695f3c00412_6.response = .yes :=
  triggered_iff check_5695f3c00412_6 e
example : tests check_5695f3c00412_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第四十六条（节选）　违反治安管理的，由公安机关依法给予处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0020b69fd860_46 : Rule :=
  ⟨"违反治安管理的", "由公安机关依法给予处罚", .assignment⟩
theorem rule_0020b69fd860_46 (e : Evidence) :
    applyRule check_0020b69fd860_46 e = result check_0020b69fd860_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0020b69fd860_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0020b69fd860_46.response = .yes :=
  triggered_iff check_0020b69fd860_46 e
example : tests check_0020b69fd860_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第十八条（节选）　无固定收入、生活困难的，由当地县级人民政府给予生活补助。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d780a4c143d3_18 : Rule :=
  ⟨"无固定收入、生活困难的", "由当地县级人民政府给予生活补助", .assignment⟩
theorem rule_d780a4c143d3_18 (e : Evidence) :
    applyRule check_d780a4c143d3_18 e = result check_d780a4c143d3_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d780a4c143d3_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d780a4c143d3_18.response = .yes :=
  triggered_iff check_d780a4c143d3_18 e
example : tests check_d780a4c143d3_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省娱乐饮食服务场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
原文节选
第十四条（节选）　被处罚的当事人和被处罚的营业场所的法定代表人或者经营负责人，对依照本条例处罚不服的，依据行政复议程序和行政诉讼程序，行使权利。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_444a3ba97230_14 : Rule :=
  ⟨"被处罚的当事人和被处罚的营业场所的法定代表人或者经营负责人，对依照本条例处罚不服的", "依据行政复议程序和行政诉讼程序，行使权利", .referral⟩
theorem rule_444a3ba97230_14 (e : Evidence) :
    applyRule check_444a3ba97230_14 e = result check_444a3ba97230_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_444a3ba97230_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_444a3ba97230_14.response = .yes :=
  triggered_iff check_444a3ba97230_14 e
example : tests check_444a3ba97230_14 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第四十六条（节选）　未经家长事前同意，给儿童服用药品的，由教育主管部门降低幼儿园评估等级，处三万元罚款；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c9f258317277_46 : Rule :=
  ⟨"未经家长事前同意，给儿童服用药品的", "由教育主管部门降低幼儿园评估等级，处三万元罚款", .assignment⟩
theorem rule_c9f258317277_46 (e : Evidence) :
    applyRule check_c9f258317277_46 e = result check_c9f258317277_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c9f258317277_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c9f258317277_46.response = .yes :=
  triggered_iff check_c9f258317277_46 e
example : tests check_c9f258317277_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第五条（节选）　法律、行政法规对森林、草原的消防工作另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_7de84bb45287_5 : Rule :=
  ⟨"法律、行政法规对森林、草原的消防工作另有规定的", "从其规定", .referral⟩
theorem rule_7de84bb45287_5 (e : Evidence) :
    applyRule check_7de84bb45287_5 e = result check_7de84bb45287_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7de84bb45287_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7de84bb45287_5.response = .yes :=
  triggered_iff check_7de84bb45287_5 e
example : tests check_7de84bb45287_5 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第四十四条（节选）　符合烈士条件的，依照国务院《烈士褒扬条例》等规定执行。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_7de84bb45287_44 : Rule :=
  ⟨"符合烈士条件的", "依照国务院《烈士褒扬条例》等规定执行", .referral⟩
theorem rule_7de84bb45287_44 (e : Evidence) :
    applyRule check_7de84bb45287_44 e = result check_7de84bb45287_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7de84bb45287_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7de84bb45287_44.response = .yes :=
  triggered_iff check_7de84bb45287_44 e
example : tests check_7de84bb45287_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第四十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4b4d8eff6f11_49 : Rule :=
  ⟨"构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_4b4d8eff6f11_49 (e : Evidence) :
    applyRule check_4b4d8eff6f11_49 e = result check_4b4d8eff6f11_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b4d8eff6f11_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b4d8eff6f11_49.response = .yes :=
  triggered_iff check_4b4d8eff6f11_49 e
example : tests check_4b4d8eff6f11_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第五十九条（节选）　双方合同另有约定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_c717c743a0b1_59 : Rule :=
  ⟨"双方合同另有约定的", "从其规定", .referral⟩
theorem rule_c717c743a0b1_59 (e : Evidence) :
    applyRule check_c717c743a0b1_59 e = result check_c717c743a0b1_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c717c743a0b1_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c717c743a0b1_59.response = .yes :=
  triggered_iff check_c717c743a0b1_59 e
example : tests check_c717c743a0b1_59 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第四十六条（节选）　买卖、出租或者以其他形式转让矿产资源的，买卖、出租采矿权的，由县以上自然资源主管部门对卖方、出租方、出让方处以违法所得1倍以下的罚款，没收违法所得，并吊销其勘查、采矿许可证。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4d35f96b8c0c_46 : Rule :=
  ⟨"买卖、出租或者以其他形式转让矿产资源的，买卖、出租采矿权的", "由县以上自然资源主管部门对卖方、出租方、出让方处以违法所得1倍以下的罚款，没收违法所得，并吊销其勘查、采矿许可证", .assignment⟩
theorem rule_4d35f96b8c0c_46 (e : Evidence) :
    applyRule check_4d35f96b8c0c_46 e = result check_4d35f96b8c0c_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d35f96b8c0c_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d35f96b8c0c_46.response = .yes :=
  triggered_iff check_4d35f96b8c0c_46 e
example : tests check_4d35f96b8c0c_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第三十一条（节选）　在市区内或者跨县行政区域的，由市相应的专项应急指挥部决定；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d8ce8b1f2201_31 : Rule :=
  ⟨"在市区内或者跨县行政区域的", "由市相应的专项应急指挥部决定", .assignment⟩
theorem rule_d8ce8b1f2201_31 (e : Evidence) :
    applyRule check_d8ce8b1f2201_31 e = result check_d8ce8b1f2201_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d8ce8b1f2201_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d8ce8b1f2201_31.response = .yes :=
  triggered_iff check_d8ce8b1f2201_31 e
example : tests check_d8ce8b1f2201_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第二十九条（节选）　违反本条例规定，非法生产、销售不符合国家机动车安全技术标准有关车辆外廓尺寸、轴荷、质量限值等规定的货运车辆的，或者拼装、擅自改装货运车辆的，由市场监督管理部门依照《中华人民共和国产品质量法》、《中华人民共和国道路交通安全法》有关规定进行处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1d06e046d1dc_29 : Rule :=
  ⟨"违反本条例规定，非法生产、销售不符合国家机动车安全技术标准有关车辆外廓尺寸、轴荷、质量限值等规定的货运车辆的，或者拼装、擅自改装货运车辆的", "由市场监督管理部门依照《中华人民共和国产品质量法》、《中华人民共和国道路交通安全法》有关规定进行处罚", .assignment⟩
theorem rule_1d06e046d1dc_29 (e : Evidence) :
    applyRule check_1d06e046d1dc_29 e = result check_1d06e046d1dc_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d06e046d1dc_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d06e046d1dc_29.response = .yes :=
  triggered_iff check_1d06e046d1dc_29 e
example : tests check_1d06e046d1dc_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第三十四条（节选）　道路运输企业一年内违法超限超载运输的货运车辆超过本单位货运车辆总数百分之十的，由道路运输管理机构责令道路运输企业停业整顿；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1d06e046d1dc_34 : Rule :=
  ⟨"道路运输企业一年内违法超限超载运输的货运车辆超过本单位货运车辆总数百分之十的", "由道路运输管理机构责令道路运输企业停业整顿", .assignment⟩
theorem rule_1d06e046d1dc_34 (e : Evidence) :
    applyRule check_1d06e046d1dc_34 e = result check_1d06e046d1dc_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d06e046d1dc_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d06e046d1dc_34.response = .yes :=
  triggered_iff check_1d06e046d1dc_34 e
example : tests check_1d06e046d1dc_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第三十九条（节选）　违反本条例规定，有危害地震观测环境、破坏地震监测设施、未依法进行地震安全性评价、未按照抗震设防要求进行设计和施工、未依法履行职责以及制造、传播地震谣言等行为的，依照《中华人民共和国防震减灾法》等有关法律、法规的规定处理。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_9b485d3d8e26_39 : Rule :=
  ⟨"违反本条例规定，有危害地震观测环境、破坏地震监测设施、未依法进行地震安全性评价、未按照抗震设防要求进行设计和施工、未依法履行职责以及制造、传播地震谣言等行为的", "依照《中华人民共和国防震减灾法》等有关法律、法规的规定处理", .referral⟩
theorem rule_9b485d3d8e26_39 (e : Evidence) :
    applyRule check_9b485d3d8e26_39 e = result check_9b485d3d8e26_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b485d3d8e26_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b485d3d8e26_39.response = .yes :=
  triggered_iff check_9b485d3d8e26_39 e
example : tests check_9b485d3d8e26_39 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
