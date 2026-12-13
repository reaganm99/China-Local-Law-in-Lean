import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第十条（节选）　建筑物区分所有权的不动产单元登记时，不动产权证书可以只记载宗地面积，不记载分摊土地面积。
按条内指引核对完整前件与可选分支
-/
def check_4b6702646b86_10 : Rule :=
  ⟨"建筑物区分所有权的不动产单元登记时", "不动产权证书可以只记载宗地面积，不记载分摊土地面积", .option⟩
theorem rule_4b6702646b86_10 (e : Evidence) :
    applyRule check_4b6702646b86_10 e = result check_4b6702646b86_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b6702646b86_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b6702646b86_10.response = .yes :=
  triggered_iff check_4b6702646b86_10 e
example : tests check_4b6702646b86_10 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第二十六条（节选）　不动产登记机构对房屋等建筑物、构筑物所有权首次登记，在建建筑物抵押权登记，因不动产灭失导致的注销登记和认为需要实地查看的其他情形的，可以进行实地查看。
按条内指引核对完整前件与可选分支
-/
def check_4b6702646b86_26 : Rule :=
  ⟨"不动产登记机构对房屋等建筑物、构筑物所有权首次登记，在建建筑物抵押权登记，因不动产灭失导致的注销登记和认为需要实地查看的其他情形的", "可以进行实地查看", .option⟩
theorem rule_4b6702646b86_26 (e : Evidence) :
    applyRule check_4b6702646b86_26 e = result check_4b6702646b86_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b6702646b86_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b6702646b86_26.response = .yes :=
  triggered_iff check_4b6702646b86_26 e
example : tests check_4b6702646b86_26 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第三十一条（节选）　建筑物区分所有权的房屋首次登记的，登记事项可以只记载于不动产登记簿，不核发不动产权证书或者不动产登记证明。
按条内指引核对完整前件与可选分支
-/
def check_4b6702646b86_31 : Rule :=
  ⟨"建筑物区分所有权的房屋首次登记的", "登记事项可以只记载于不动产登记簿，不核发不动产权证书或者不动产登记证明", .option⟩
theorem rule_4b6702646b86_31 (e : Evidence) :
    applyRule check_4b6702646b86_31 e = result check_4b6702646b86_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b6702646b86_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b6702646b86_31.response = .yes :=
  triggered_iff check_4b6702646b86_31 e
example : tests check_4b6702646b86_31 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第三十五条（节选）　因名称变更或者土地坐落、界址、面积等发生变化，申请集体土地所有权变更登记的，应当提交变更证明材料。
按条内指引核对完整前件与应办分支
-/
def check_4b6702646b86_35 : Rule :=
  ⟨"因名称变更或者土地坐落、界址、面积等发生变化，申请集体土地所有权变更登记的", "应当提交变更证明材料", .duty⟩
theorem rule_4b6702646b86_35 (e : Evidence) :
    applyRule check_4b6702646b86_35 e = result check_4b6702646b86_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b6702646b86_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b6702646b86_35.response = .yes :=
  triggered_iff check_4b6702646b86_35 e
example : tests check_4b6702646b86_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第九十四条（节选）　监察委员会、人民检察院、公安机关等其他国家有权机关依法要求不动产登记机构办理查封登记的，参照本节规定办理。
按条内指引核对完整前件与适用依据分支
-/
def check_4b6702646b86_94 : Rule :=
  ⟨"监察委员会、人民检察院、公安机关等其他国家有权机关依法要求不动产登记机构办理查封登记的", "参照本节规定办理", .referral⟩
theorem rule_4b6702646b86_94 (e : Evidence) :
    applyRule check_4b6702646b86_94 e = result check_4b6702646b86_94.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b6702646b86_94.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b6702646b86_94.response = .yes :=
  triggered_iff check_4b6702646b86_94 e
example : tests check_4b6702646b86_94 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第四十二条（节选）　有下列行为之一的，由县级以上卫生健康主管部门依法予以处罚；
按条内指引核对完整前件与指定办理分支
-/
def check_eb2e8e50a99c_42 : Rule :=
  ⟨"有下列行为之一的", "由县级以上卫生健康主管部门依法予以处罚", .assignment⟩
theorem rule_eb2e8e50a99c_42 (e : Evidence) :
    applyRule check_eb2e8e50a99c_42 e = result check_eb2e8e50a99c_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb2e8e50a99c_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb2e8e50a99c_42.response = .yes :=
  triggered_iff check_eb2e8e50a99c_42 e
example : tests check_eb2e8e50a99c_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第四十一条（节选）　国民经济和社会发展计划、省级预算经省人民代表大会批准后，在执行过程中必须作出部分调整的，省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_294b2a91c307_41 : Rule :=
  ⟨"国民经济和社会发展计划、省级预算经省人民代表大会批准后，在执行过程中必须作出部分调整的", "省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_294b2a91c307_41 (e : Evidence) :
    applyRule check_294b2a91c307_41 e = result check_294b2a91c307_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_294b2a91c307_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_294b2a91c307_41.response = .yes :=
  triggered_iff check_294b2a91c307_41 e
example : tests check_294b2a91c307_41 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第四十五条（节选）　农民专业合作社的理事长、理事和管理人员等有下列行为之一的，由有关机关、单位依法处理；
按条内指引核对完整前件与指定办理分支
-/
def check_fdf7ffda665f_45 : Rule :=
  ⟨"农民专业合作社的理事长、理事和管理人员等有下列行为之一的", "由有关机关、单位依法处理", .assignment⟩
theorem rule_fdf7ffda665f_45 (e : Evidence) :
    applyRule check_fdf7ffda665f_45 e = result check_fdf7ffda665f_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fdf7ffda665f_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fdf7ffda665f_45.response = .yes :=
  triggered_iff check_fdf7ffda665f_45 e
example : tests check_fdf7ffda665f_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第六十七条（节选）　对不予批准或者退回报请批准的机关修改后另行报请批准的，由常务委员会在七日内书面通知报请批准的机关。
按条内指引核对完整前件与指定办理分支
-/
def check_b6c8d2f959a6_67 : Rule :=
  ⟨"对不予批准或者退回报请批准的机关修改后另行报请批准的", "由常务委员会在七日内书面通知报请批准的机关", .assignment⟩
theorem rule_b6c8d2f959a6_67 (e : Evidence) :
    applyRule check_b6c8d2f959a6_67 e = result check_b6c8d2f959a6_67.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b6c8d2f959a6_67.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b6c8d2f959a6_67.response = .yes :=
  triggered_iff check_b6c8d2f959a6_67 e
example : tests check_b6c8d2f959a6_67 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第三条（节选）　华侨捐赠应当是自愿和无偿的，任何单位和个人不得强迫捐赠。
按条内指引核对完整前件与禁止分支
-/
def check_920ea95cbe14_3 : Rule :=
  ⟨"华侨捐赠应当是自愿和无偿的", "任何单位和个人不得强迫捐赠", .ban⟩
theorem rule_920ea95cbe14_3 (e : Evidence) :
    applyRule check_920ea95cbe14_3 e = result check_920ea95cbe14_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_920ea95cbe14_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_920ea95cbe14_3.response = .yes :=
  triggered_iff check_920ea95cbe14_3 e
example : tests check_920ea95cbe14_3 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第四十七条（节选）　随机抽取难以保证专家数量或者评标质量的，可以由招标人直接确定，按照国家规定需要经招标投标行政监督部门同意的，应当报经同意。
按条内指引核对完整前件与应办分支
-/
def check_1f012bf1d8d5_47 : Rule :=
  ⟨"随机抽取难以保证专家数量或者评标质量的，可以由招标人直接确定，按照国家规定需要经招标投标行政监督部门同意的", "应当报经同意", .duty⟩
theorem rule_1f012bf1d8d5_47 (e : Evidence) :
    applyRule check_1f012bf1d8d5_47 e = result check_1f012bf1d8d5_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1f012bf1d8d5_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1f012bf1d8d5_47.response = .yes :=
  triggered_iff check_1f012bf1d8d5_47 e
example : tests check_1f012bf1d8d5_47 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第二十条（节选）　应当编制水土保持方案的生产建设项目，生产建设单位未编制水土保持方案或者水土保持方案未经水行政主管部门批准的，生产建设单位不得开工建设项目主体工程、附属配套工程和前期工程。
按条内指引核对完整前件与禁止分支
-/
def check_b711265250c9_20 : Rule :=
  ⟨"应当编制水土保持方案的生产建设项目，生产建设单位未编制水土保持方案或者水土保持方案未经水行政主管部门批准的", "生产建设单位不得开工建设项目主体工程、附属配套工程和前期工程", .ban⟩
theorem rule_b711265250c9_20 (e : Evidence) :
    applyRule check_b711265250c9_20 e = result check_b711265250c9_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b711265250c9_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b711265250c9_20.response = .yes :=
  triggered_iff check_b711265250c9_20 e
example : tests check_b711265250c9_20 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第七十三条（节选）　按照《中华人民共和国港口法》的规定，由管理港口的人民政府确定的部门具体实施港口行政管理的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_cea0c0e1bcaa_73 : Rule :=
  ⟨"按照《中华人民共和国港口法》的规定，由管理港口的人民政府确定的部门具体实施港口行政管理的", "从其规定", .referral⟩
theorem rule_cea0c0e1bcaa_73 (e : Evidence) :
    applyRule check_cea0c0e1bcaa_73 e = result check_cea0c0e1bcaa_73.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cea0c0e1bcaa_73.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cea0c0e1bcaa_73.response = .yes :=
  triggered_iff check_cea0c0e1bcaa_73 e
example : tests check_cea0c0e1bcaa_73 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第二十四条（节选）　前款规定的内容属于国家重要地理信息数据的，按照国家有关规定进行审核、公布。
按条内指引核对完整前件与适用依据分支
-/
def check_c6c452e0011e_24 : Rule :=
  ⟨"前款规定的内容属于国家重要地理信息数据的", "按照国家有关规定进行审核、公布", .referral⟩
theorem rule_c6c452e0011e_24 (e : Evidence) :
    applyRule check_c6c452e0011e_24 e = result check_c6c452e0011e_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c6c452e0011e_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c6c452e0011e_24.response = .yes :=
  triggered_iff check_c6c452e0011e_24 e
example : tests check_c6c452e0011e_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第三十七条（节选）　吸毒成瘾人员有《中华人民共和国禁毒法》第三十八条第一款所列情形之一的，由设区的市公安机关、县（市、区）公安机关作出强制隔离戒毒的决定。
按条内指引核对完整前件与指定办理分支
-/
def check_e3534dd3b7ce_37 : Rule :=
  ⟨"吸毒成瘾人员有《中华人民共和国禁毒法》第三十八条第一款所列情形之一的", "由设区的市公安机关、县（市、区）公安机关作出强制隔离戒毒的决定", .assignment⟩
theorem rule_e3534dd3b7ce_37 (e : Evidence) :
    applyRule check_e3534dd3b7ce_37 e = result check_e3534dd3b7ce_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e3534dd3b7ce_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e3534dd3b7ce_37.response = .yes :=
  triggered_iff check_e3534dd3b7ce_37 e
example : tests check_e3534dd3b7ce_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第三十五条（节选）　因救灾需要，必须使用未经审定或者引种备案的农作物品种的，应当经用种地县级以上地方人民政府批准。
按条内指引核对完整前件与应办分支
-/
def check_29db3561825c_35 : Rule :=
  ⟨"因救灾需要，必须使用未经审定或者引种备案的农作物品种的", "应当经用种地县级以上地方人民政府批准", .duty⟩
theorem rule_29db3561825c_35 (e : Evidence) :
    applyRule check_29db3561825c_35 e = result check_29db3561825c_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_29db3561825c_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_29db3561825c_35.response = .yes :=
  triggered_iff check_29db3561825c_35 e
example : tests check_29db3561825c_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第三十九条（节选）　拒不改正的，由原发证机关暂扣或者吊销许可证。
按条内指引核对完整前件与指定办理分支
-/
def check_b2882868ba6d_39 : Rule :=
  ⟨"拒不改正的", "由原发证机关暂扣或者吊销许可证", .assignment⟩
theorem rule_b2882868ba6d_39 (e : Evidence) :
    applyRule check_b2882868ba6d_39 e = result check_b2882868ba6d_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b2882868ba6d_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b2882868ba6d_39.response = .yes :=
  triggered_iff check_b2882868ba6d_39 e
example : tests check_b2882868ba6d_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
