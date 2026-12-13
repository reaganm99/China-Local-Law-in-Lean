import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第二十一条（节选）　省人民代表大会举行会议的时候，省人民代表大会代表应当出席，因病或者其他特殊原因不能出席的，会前必须向省人民代表大会常务委员会主任会议书面请假；
按条内指引核对完整前件与应办分支
-/
def check_54d1c01650ec_21 : Rule :=
  ⟨"省人民代表大会举行会议的时候，省人民代表大会代表应当出席，因病或者其他特殊原因不能出席的", "会前必须向省人民代表大会常务委员会主任会议书面请假", .duty⟩
theorem rule_54d1c01650ec_21 (e : Evidence) :
    applyRule check_54d1c01650ec_21 e = result check_54d1c01650ec_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_54d1c01650ec_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_54d1c01650ec_21.response = .yes :=
  triggered_iff check_54d1c01650ec_21 e
example : tests check_54d1c01650ec_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第四十二条（节选）　国民经济和社会发展计划、财政预算经省人民代表大会批准后，在执行过程中，必须作部分调整的，省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_54d1c01650ec_42 : Rule :=
  ⟨"国民经济和社会发展计划、财政预算经省人民代表大会批准后，在执行过程中，必须作部分调整的", "省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_54d1c01650ec_42 (e : Evidence) :
    applyRule check_54d1c01650ec_42 e = result check_54d1c01650ec_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_54d1c01650ec_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_54d1c01650ec_42.response = .yes :=
  triggered_iff check_54d1c01650ec_42 e
example : tests check_54d1c01650ec_42 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第十八条（节选）　国家出资企业发行债券、投资等事项，法律、行政法规规定应当报经人民政府或者人民政府有关部门、机构批准、核准或者备案的，依照其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_d4ffc7ba2a70_18 : Rule :=
  ⟨"国家出资企业发行债券、投资等事项，法律、行政法规规定应当报经人民政府或者人民政府有关部门、机构批准、核准或者备案的", "依照其规定", .referral⟩
theorem rule_d4ffc7ba2a70_18 (e : Evidence) :
    applyRule check_d4ffc7ba2a70_18 e = result check_d4ffc7ba2a70_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d4ffc7ba2a70_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d4ffc7ba2a70_18.response = .yes :=
  triggered_iff check_d4ffc7ba2a70_18 e
example : tests check_d4ffc7ba2a70_18 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第五十八条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_1e09e07284c3_58 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_1e09e07284c3_58 (e : Evidence) :
    applyRule check_1e09e07284c3_58 e = result check_1e09e07284c3_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e09e07284c3_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e09e07284c3_58.response = .yes :=
  triggered_iff check_1e09e07284c3_58 e
example : tests check_1e09e07284c3_58 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第二十八条（节选）　违反本条例规定，有下列情形之一的，由上一级人民政府责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_8b9c7bb76098_28 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的", "由上一级人民政府责令限期改正", .assignment⟩
theorem rule_8b9c7bb76098_28 (e : Evidence) :
    applyRule check_8b9c7bb76098_28 e = result check_8b9c7bb76098_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8b9c7bb76098_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8b9c7bb76098_28.response = .yes :=
  triggered_iff check_8b9c7bb76098_28 e
example : tests check_8b9c7bb76098_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第四十条（节选）　其中，涉及占用农用地的，依照土地管理法第四十四条的规定，办理农用地转用审批手续。
按条内指引核对完整前件与适用依据分支
-/
def check_feb9c044a4c4_40 : Rule :=
  ⟨"其中，涉及占用农用地的", "依照土地管理法第四十四条的规定，办理农用地转用审批手续", .referral⟩
theorem rule_feb9c044a4c4_40 (e : Evidence) :
    applyRule check_feb9c044a4c4_40 e = result check_feb9c044a4c4_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_feb9c044a4c4_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_feb9c044a4c4_40.response = .yes :=
  triggered_iff check_feb9c044a4c4_40 e
example : tests check_feb9c044a4c4_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第二十五条（节选）　依法必须进行招标的项目，在招标文件要求的提交投标文件的截止时间届满后，提交投标文件的投标人少于三个的，招标人应当重新招标。
按条内指引核对完整前件与应办分支
-/
def check_6abcebca8cd5_25 : Rule :=
  ⟨"依法必须进行招标的项目，在招标文件要求的提交投标文件的截止时间届满后，提交投标文件的投标人少于三个的", "招标人应当重新招标", .duty⟩
theorem rule_6abcebca8cd5_25 (e : Evidence) :
    applyRule check_6abcebca8cd5_25 e = result check_6abcebca8cd5_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6abcebca8cd5_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6abcebca8cd5_25.response = .yes :=
  triggered_iff check_6abcebca8cd5_25 e
example : tests check_6abcebca8cd5_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第三十六条（节选）　依法必须进行招标项目的所有投标被否决的，招标人应当重新进行招标。
按条内指引核对完整前件与应办分支
-/
def check_6abcebca8cd5_36 : Rule :=
  ⟨"依法必须进行招标项目的所有投标被否决的", "招标人应当重新进行招标", .duty⟩
theorem rule_6abcebca8cd5_36 (e : Evidence) :
    applyRule check_6abcebca8cd5_36 e = result check_6abcebca8cd5_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6abcebca8cd5_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6abcebca8cd5_36.response = .yes :=
  triggered_iff check_6abcebca8cd5_36 e
example : tests check_6abcebca8cd5_36 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第五十条（节选）　违反本办法规定，招标人、招标代理机构有下列行为之一的，由有关行政监督部门给予警告，没收违法所得，并处违法所得一倍以上五倍以下罚款；
按条内指引核对完整前件与指定办理分支
-/
def check_6abcebca8cd5_50 : Rule :=
  ⟨"违反本办法规定，招标人、招标代理机构有下列行为之一的", "由有关行政监督部门给予警告，没收违法所得，并处违法所得一倍以上五倍以下罚款", .assignment⟩
theorem rule_6abcebca8cd5_50 (e : Evidence) :
    applyRule check_6abcebca8cd5_50 e = result check_6abcebca8cd5_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6abcebca8cd5_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6abcebca8cd5_50.response = .yes :=
  triggered_iff check_6abcebca8cd5_50 e
example : tests check_6abcebca8cd5_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第七十七条（节选）　驾驶动力驱动三轮车、四轮车等车辆违反限制通行、禁止通行的区域和时段通行规定的，驾驶运输砂石、渣土、土方、建筑废弃物等散装物料车辆违反行驶线路、时段和限速标准的，由公安机关交通管理部门依照道路交通安全管理有关法律法规予以处罚。
按条内指引核对完整前件与指定办理分支
-/
def check_f8d99323e4e3_77 : Rule :=
  ⟨"驾驶动力驱动三轮车、四轮车等车辆违反限制通行、禁止通行的区域和时段通行规定的，驾驶运输砂石、渣土、土方、建筑废弃物等散装物料车辆违反行驶线路、时段和限速标准的", "由公安机关交通管理部门依照道路交通安全管理有关法律法规予以处罚", .assignment⟩
theorem rule_f8d99323e4e3_77 (e : Evidence) :
    applyRule check_f8d99323e4e3_77 e = result check_f8d99323e4e3_77.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f8d99323e4e3_77.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f8d99323e4e3_77.response = .yes :=
  triggered_iff check_f8d99323e4e3_77 e
example : tests check_f8d99323e4e3_77 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第十二条（节选）　有关部门和单位为常住户口在本省的男性适龄公民办理招生、用工、录用公务员、劳务输出、申请出境以及办理营业执照手续时，应当查验其兵役登记情况，对没有进行兵役登记的，不予办理。
按条内指引核对完整前件与排除分支
-/
def check_75da99fbd1ba_12 : Rule :=
  ⟨"有关部门和单位为常住户口在本省的男性适龄公民办理招生、用工、录用公务员、劳务输出、申请出境以及办理营业执照手续时，应当查验其兵役登记情况，对没有进行兵役登记的", "不予办理", .exclusion⟩
theorem rule_75da99fbd1ba_12 (e : Evidence) :
    applyRule check_75da99fbd1ba_12 e = result check_75da99fbd1ba_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_75da99fbd1ba_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_75da99fbd1ba_12.response = .yes :=
  triggered_iff check_75da99fbd1ba_12 e
example : tests check_75da99fbd1ba_12 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第四十三条（节选）　县级以上人民政府民政部门和其他有关部门及其工作人员，有下列行为之一的，由有关机关责令改正；
按条内指引核对完整前件与指定办理分支
-/
def check_bc1e5508ad48_43 : Rule :=
  ⟨"县级以上人民政府民政部门和其他有关部门及其工作人员，有下列行为之一的", "由有关机关责令改正", .assignment⟩
theorem rule_bc1e5508ad48_43 (e : Evidence) :
    applyRule check_bc1e5508ad48_43 e = result check_bc1e5508ad48_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bc1e5508ad48_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bc1e5508ad48_43.response = .yes :=
  triggered_iff check_bc1e5508ad48_43 e
example : tests check_bc1e5508ad48_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第四十条（节选）　已在禁止开垦的陡坡地开垦种植农作物的，由县级人民政府根据实际情况，规定期限，逐步退耕，因地制宜种植公益林、经济林，实施封育保护、自然修复等综合措施。
按条内指引核对完整前件与指定办理分支
-/
def check_30cb59a90895_40 : Rule :=
  ⟨"已在禁止开垦的陡坡地开垦种植农作物的", "由县级人民政府根据实际情况，规定期限，逐步退耕，因地制宜种植公益林、经济林，实施封育保护、自然修复等综合措施", .assignment⟩
theorem rule_30cb59a90895_40 (e : Evidence) :
    applyRule check_30cb59a90895_40 e = result check_30cb59a90895_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_30cb59a90895_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_30cb59a90895_40.response = .yes :=
  triggered_iff check_30cb59a90895_40 e
example : tests check_30cb59a90895_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第二十二条（节选）　经营者的服务承诺和宣传资料应当作为解决争议的依据，对其内容有两种以上解释的，应当作出有利于消费者的解释。
按条内指引核对完整前件与应办分支
-/
def check_4ff885f9e29d_22 : Rule :=
  ⟨"经营者的服务承诺和宣传资料应当作为解决争议的依据，对其内容有两种以上解释的", "应当作出有利于消费者的解释", .duty⟩
theorem rule_4ff885f9e29d_22 (e : Evidence) :
    applyRule check_4ff885f9e29d_22 e = result check_4ff885f9e29d_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ff885f9e29d_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ff885f9e29d_22.response = .yes :=
  triggered_iff check_4ff885f9e29d_22 e
example : tests check_4ff885f9e29d_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第三十五条（节选）　违反本条例规定，使用他人作品应当支付报酬而未支付的，著作权行政管理部门可以根据著作权人的申请，责令使用人支付报酬并赔偿损失。
按条内指引核对完整前件与可选分支
-/
def check_db26ec271489_35 : Rule :=
  ⟨"违反本条例规定，使用他人作品应当支付报酬而未支付的", "著作权行政管理部门可以根据著作权人的申请，责令使用人支付报酬并赔偿损失", .option⟩
theorem rule_db26ec271489_35 (e : Evidence) :
    applyRule check_db26ec271489_35 e = result check_db26ec271489_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db26ec271489_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db26ec271489_35.response = .yes :=
  triggered_iff check_db26ec271489_35 e
example : tests check_db26ec271489_35 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第三十八条（节选）　违反本条例，见义勇为确认机构及其工作人员对见义勇为不及时确认，或者对见义勇为确认申请、举荐应当受理而不予受理的，由同级人民政府责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_0e08a8f891a9_38 : Rule :=
  ⟨"违反本条例，见义勇为确认机构及其工作人员对见义勇为不及时确认，或者对见义勇为确认申请、举荐应当受理而不予受理的", "由同级人民政府责令限期改正", .assignment⟩
theorem rule_0e08a8f891a9_38 (e : Evidence) :
    applyRule check_0e08a8f891a9_38 e = result check_0e08a8f891a9_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0e08a8f891a9_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0e08a8f891a9_38.response = .yes :=
  triggered_iff check_0e08a8f891a9_38 e
example : tests check_0e08a8f891a9_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第三十九条（节选）　邮政管理部门的工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门给予行政处分；
按条内指引核对完整前件与指定办理分支
-/
def check_e6384622f691_39 : Rule :=
  ⟨"邮政管理部门的工作人员违反本条例规定，有下列行为之一的", "由其所在单位或者上级主管部门给予行政处分", .assignment⟩
theorem rule_e6384622f691_39 (e : Evidence) :
    applyRule check_e6384622f691_39 e = result check_e6384622f691_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e6384622f691_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e6384622f691_39.response = .yes :=
  triggered_iff check_e6384622f691_39 e
example : tests check_e6384622f691_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
