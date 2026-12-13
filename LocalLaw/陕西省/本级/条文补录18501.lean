import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第三十九条（节选）　乡镇人民代表大会代表在执行代表职务时，根据需要应当给予必要的物质上的便利或补贴，所需费用由乡镇财政列支。
按条内指引核对完整前件与应办分支
-/
def check_3a51a5bc3d4f_39 : Rule :=
  ⟨"乡镇人民代表大会代表在执行代表职务时", "根据需要应当给予必要的物质上的便利或补贴，所需费用由乡镇财政列支", .duty⟩
theorem rule_3a51a5bc3d4f_39 (e : Evidence) :
    applyRule check_3a51a5bc3d4f_39 e = result check_3a51a5bc3d4f_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a51a5bc3d4f_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a51a5bc3d4f_39.response = .yes :=
  triggered_iff check_3a51a5bc3d4f_39 e
example : tests check_3a51a5bc3d4f_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第三十一条（节选）　国民经济和社会发展计划、财政预算经省人民代表大会批准后，在执行过程中必须作部分调整的，省人民政府应当将调整方案提请常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_39dd36ea59f5_31 : Rule :=
  ⟨"国民经济和社会发展计划、财政预算经省人民代表大会批准后，在执行过程中必须作部分调整的", "省人民政府应当将调整方案提请常务委员会审查和批准", .duty⟩
theorem rule_39dd36ea59f5_31 (e : Evidence) :
    applyRule check_39dd36ea59f5_31 e = result check_39dd36ea59f5_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_39dd36ea59f5_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_39dd36ea59f5_31.response = .yes :=
  triggered_iff check_39dd36ea59f5_31 e
example : tests check_39dd36ea59f5_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第四十五条（节选）　违反本条例规定，企业、区域性行业性企业代表组织有下列行为之一的，由县级以上人力资源和社会保障行政主管部门责令改正。
按条内指引核对完整前件与指定办理分支
-/
def check_99a20e2e8c05_45 : Rule :=
  ⟨"违反本条例规定，企业、区域性行业性企业代表组织有下列行为之一的", "由县级以上人力资源和社会保障行政主管部门责令改正", .assignment⟩
theorem rule_99a20e2e8c05_45 (e : Evidence) :
    applyRule check_99a20e2e8c05_45 e = result check_99a20e2e8c05_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99a20e2e8c05_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99a20e2e8c05_45.response = .yes :=
  triggered_iff check_99a20e2e8c05_45 e
example : tests check_99a20e2e8c05_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第三十三条（节选）　〔异议申请〕公民、企业事业单位和社会组织认为公共信用信息工作机构披露的公共信用信息与事实不符，或者依照有关法律、法规规定不得披露的，可以向公共信用信息工作机构提出书面异议申请，并提交证据。
按条内指引核对完整前件与可选分支
-/
def check_dc5012fa6e24_33 : Rule :=
  ⟨"〔异议申请〕公民、企业事业单位和社会组织认为公共信用信息工作机构披露的公共信用信息与事实不符，或者依照有关法律、法规规定不得披露的", "可以向公共信用信息工作机构提出书面异议申请，并提交证据", .option⟩
theorem rule_dc5012fa6e24_33 (e : Evidence) :
    applyRule check_dc5012fa6e24_33 e = result check_dc5012fa6e24_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dc5012fa6e24_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dc5012fa6e24_33.response = .yes :=
  triggered_iff check_dc5012fa6e24_33 e
example : tests check_dc5012fa6e24_33 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第三十九条（节选）　乘客不予配合的，驾驶员有权拒绝提供运送服务。
按条内指引核对完整前件与行权分支
-/
def check_10a1aa0ae19d_39 : Rule :=
  ⟨"乘客不予配合的", "驾驶员有权拒绝提供运送服务", .right⟩
theorem rule_10a1aa0ae19d_39 (e : Evidence) :
    applyRule check_10a1aa0ae19d_39 e = result check_10a1aa0ae19d_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_10a1aa0ae19d_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_10a1aa0ae19d_39.response = .yes :=
  triggered_iff check_10a1aa0ae19d_39 e
example : tests check_10a1aa0ae19d_39 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第八十五条（节选）　设区的市地方性法规与省人民政府规章之间对同一事项的规定不一致，不能确定如何适用时，由省人民政府提出意见，省人民政府认为应当适用设区的市地方性法规的，可以决定在该设区的市行政区域内适用地方性法规的规定；
按条内指引核对完整前件与可选分支
-/
def check_83bf6fcfef56_85 : Rule :=
  ⟨"设区的市地方性法规与省人民政府规章之间对同一事项的规定不一致，不能确定如何适用时，由省人民政府提出意见，省人民政府认为应当适用设区的市地方性法规的", "可以决定在该设区的市行政区域内适用地方性法规的规定", .option⟩
theorem rule_83bf6fcfef56_85 (e : Evidence) :
    applyRule check_83bf6fcfef56_85 e = result check_83bf6fcfef56_85.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_83bf6fcfef56_85.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_83bf6fcfef56_85.response = .yes :=
  triggered_iff check_83bf6fcfef56_85 e
example : tests check_83bf6fcfef56_85 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第三十条（节选）　政务部门受理自然人、法人和非法人组织的申请事项，可以通过数据共享交换平台获取数据的，不得要求申请人重复提交。
按条内指引核对完整前件与禁止分支
-/
def check_81c10b79a073_30 : Rule :=
  ⟨"政务部门受理自然人、法人和非法人组织的申请事项，可以通过数据共享交换平台获取数据的", "不得要求申请人重复提交", .ban⟩
theorem rule_81c10b79a073_30 (e : Evidence) :
    applyRule check_81c10b79a073_30 e = result check_81c10b79a073_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_81c10b79a073_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_81c10b79a073_30.response = .yes :=
  triggered_iff check_81c10b79a073_30 e
example : tests check_81c10b79a073_30 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第十九条（节选）　慈善组织在其登记的民政部门管辖区域外，以在公共场所设置募捐箱，举办面向社会公众的义演、义赛、义卖、义展、义拍、慈善晚会等方式，开展公开募捐的，除向其登记的民政部门备案外，还应当在开展公开募捐十日前，向其开展募捐活动所在地的县级民政部门备案，提交募捐方案、公开募捐资格证书复印件、确有必要在当地开展公开募捐的情况说明。
按条内指引核对完整前件与应办分支
-/
def check_ede803ddb212_19 : Rule :=
  ⟨"慈善组织在其登记的民政部门管辖区域外，以在公共场所设置募捐箱，举办面向社会公众的义演、义赛、义卖、义展、义拍、慈善晚会等方式，开展公开募捐的", "除向其登记的民政部门备案外，还应当在开展公开募捐十日前，向其开展募捐活动所在地的县级民政部门备案，提交募捐方案、公开募捐资格证书复印件、确有必要在当地开展公开募捐的情况说明", .duty⟩
theorem rule_ede803ddb212_19 (e : Evidence) :
    applyRule check_ede803ddb212_19 e = result check_ede803ddb212_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ede803ddb212_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ede803ddb212_19.response = .yes :=
  triggered_iff check_ede803ddb212_19 e
example : tests check_ede803ddb212_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第二十一条（节选）　市场监督管理部门对食品进行抽样检测或者检验中，发现前款情形的，应当及时通报公安机关。
按条内指引核对完整前件与应办分支
-/
def check_22c99d627fbe_21 : Rule :=
  ⟨"市场监督管理部门对食品进行抽样检测或者检验中，发现前款情形的", "应当及时通报公安机关", .duty⟩
theorem rule_22c99d627fbe_21 (e : Evidence) :
    applyRule check_22c99d627fbe_21 e = result check_22c99d627fbe_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_22c99d627fbe_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_22c99d627fbe_21.response = .yes :=
  triggered_iff check_22c99d627fbe_21 e
example : tests check_22c99d627fbe_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第二十一条（节选）　应当审定的农作物品种未经审定的，不得发布广告、推广、销售。
按条内指引核对完整前件与禁止分支
-/
def check_ca61f025824a_21 : Rule :=
  ⟨"应当审定的农作物品种未经审定的", "不得发布广告、推广、销售", .ban⟩
theorem rule_ca61f025824a_21 (e : Evidence) :
    applyRule check_ca61f025824a_21 e = result check_ca61f025824a_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ca61f025824a_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ca61f025824a_21.response = .yes :=
  triggered_iff check_ca61f025824a_21 e
example : tests check_ca61f025824a_21 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第二十二条（节选）　已经领取牌证的非机动车所有权发生转移的，车辆所有人应当到县级以上公安机关交通管理部门申请转移登记。
按条内指引核对完整前件与应办分支
-/
def check_d4eb0b0ee6bd_22 : Rule :=
  ⟨"已经领取牌证的非机动车所有权发生转移的", "车辆所有人应当到县级以上公安机关交通管理部门申请转移登记", .duty⟩
theorem rule_d4eb0b0ee6bd_22 (e : Evidence) :
    applyRule check_d4eb0b0ee6bd_22 e = result check_d4eb0b0ee6bd_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d4eb0b0ee6bd_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d4eb0b0ee6bd_22.response = .yes :=
  triggered_iff check_d4eb0b0ee6bd_22 e
example : tests check_d4eb0b0ee6bd_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第二十一条（节选）　林检机构在行使前款规定职责时，任何单位或者个人不得阻挠。
按条内指引核对完整前件与禁止分支
-/
def check_c71534bd0c83_21 : Rule :=
  ⟨"林检机构在行使前款规定职责时", "任何单位或者个人不得阻挠", .ban⟩
theorem rule_c71534bd0c83_21 (e : Evidence) :
    applyRule check_c71534bd0c83_21 e = result check_c71534bd0c83_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c71534bd0c83_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c71534bd0c83_21.response = .yes :=
  triggered_iff check_c71534bd0c83_21 e
example : tests check_c71534bd0c83_21 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第二十三条（节选）　不属于档案馆接收范围，但对国家和社会具有保存价值或者应当保密的，由县级以上档案行政管理部门督促档案所有者改善保管条件，或者征得其同意后由综合档案馆代为保管，必要时可以收购或者征购。
按条内指引核对完整前件与可选分支
-/
def check_39788490fa08_23 : Rule :=
  ⟨"不属于档案馆接收范围，但对国家和社会具有保存价值或者应当保密的", "由县级以上档案行政管理部门督促档案所有者改善保管条件，或者征得其同意后由综合档案馆代为保管，必要时可以收购或者征购", .option⟩
theorem rule_39788490fa08_23 (e : Evidence) :
    applyRule check_39788490fa08_23 e = result check_39788490fa08_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_39788490fa08_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_39788490fa08_23.response = .yes :=
  triggered_iff check_39788490fa08_23 e
example : tests check_39788490fa08_23 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第十七条（节选）　森林公园有下列情形之一的，由省林业行政主管部门予以撤销，并予以公布。
按条内指引核对完整前件与指定办理分支
-/
def check_47c4715ba7f8_17 : Rule :=
  ⟨"森林公园有下列情形之一的", "由省林业行政主管部门予以撤销，并予以公布", .assignment⟩
theorem rule_47c4715ba7f8_17 (e : Evidence) :
    applyRule check_47c4715ba7f8_17 e = result check_47c4715ba7f8_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_47c4715ba7f8_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_47c4715ba7f8_17.response = .yes :=
  triggered_iff check_47c4715ba7f8_17 e
example : tests check_47c4715ba7f8_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第三十一条（节选）　进行前款所列作业或者活动，依照法律、行政法规的规定，需经其他有关部门审批的，还应当依法办理有关审批手续。
按条内指引核对完整前件与应办分支
-/
def check_6a6d80b280cc_31 : Rule :=
  ⟨"进行前款所列作业或者活动，依照法律、行政法规的规定，需经其他有关部门审批的", "还应当依法办理有关审批手续", .duty⟩
theorem rule_6a6d80b280cc_31 (e : Evidence) :
    applyRule check_6a6d80b280cc_31 e = result check_6a6d80b280cc_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6a6d80b280cc_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6a6d80b280cc_31.response = .yes :=
  triggered_iff check_6a6d80b280cc_31 e
example : tests check_6a6d80b280cc_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第十六条（节选）　畜禽定点屠宰证书依法应当注销的，以及畜禽定点屠宰厂（场）报告不再从事畜禽屠宰活动的，原审批机关应当办理注销手续，收回畜禽定点屠宰证书和畜禽定点屠宰标志牌，并向社会公布。
按条内指引核对完整前件与应办分支
-/
def check_68a00af2e0b4_16 : Rule :=
  ⟨"畜禽定点屠宰证书依法应当注销的，以及畜禽定点屠宰厂（场）报告不再从事畜禽屠宰活动的", "原审批机关应当办理注销手续，收回畜禽定点屠宰证书和畜禽定点屠宰标志牌，并向社会公布", .duty⟩
theorem rule_68a00af2e0b4_16 (e : Evidence) :
    applyRule check_68a00af2e0b4_16 e = result check_68a00af2e0b4_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_68a00af2e0b4_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_68a00af2e0b4_16.response = .yes :=
  triggered_iff check_68a00af2e0b4_16 e
example : tests check_68a00af2e0b4_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第二十二条（节选）　个人信用信息一般不予公开，《中华人民共和国个人信息保护法》等法律另有规定的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_4f2315f8572f_22 : Rule :=
  ⟨"个人信用信息一般不予公开，《中华人民共和国个人信息保护法》等法律另有规定的", "从其规定", .referral⟩
theorem rule_4f2315f8572f_22 (e : Evidence) :
    applyRule check_4f2315f8572f_22 e = result check_4f2315f8572f_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4f2315f8572f_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4f2315f8572f_22.response = .yes :=
  triggered_iff check_4f2315f8572f_22 e
example : tests check_4f2315f8572f_22 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第三十五条（节选）　在实行告知承诺制度的行政许可、行政确认、行政给付等服务事项中，申请人无不良信用记录，且自愿采取书面告知承诺的，根据国家规定可以免交部分证明材料。
按条内指引核对完整前件与适用依据分支
-/
def check_4f2315f8572f_35 : Rule :=
  ⟨"在实行告知承诺制度的行政许可、行政确认、行政给付等服务事项中，申请人无不良信用记录，且自愿采取书面告知承诺的", "根据国家规定可以免交部分证明材料", .referral⟩
theorem rule_4f2315f8572f_35 (e : Evidence) :
    applyRule check_4f2315f8572f_35 e = result check_4f2315f8572f_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4f2315f8572f_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4f2315f8572f_35.response = .yes :=
  triggered_iff check_4f2315f8572f_35 e
example : tests check_4f2315f8572f_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第十一条（节选）　前款规定的保护传承对象，属于文物的，适用文物保护相关法律、法规的规定。
按条内指引核对完整前件与适用依据分支
-/
def check_e4bf013a2fbe_11 : Rule :=
  ⟨"前款规定的保护传承对象，属于文物的", "适用文物保护相关法律、法规的规定", .referral⟩
theorem rule_e4bf013a2fbe_11 (e : Evidence) :
    applyRule check_e4bf013a2fbe_11 e = result check_e4bf013a2fbe_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e4bf013a2fbe_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e4bf013a2fbe_11.response = .yes :=
  triggered_iff check_e4bf013a2fbe_11 e
example : tests check_e4bf013a2fbe_11 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第二十条（节选）　公安机关安排人民警察带领辅警开展前款工作的，应当符合法律、法规和规章关于人民警察人数的要求。
按条内指引核对完整前件与应办分支
-/
def check_e4fbd3fe73ca_20 : Rule :=
  ⟨"公安机关安排人民警察带领辅警开展前款工作的", "应当符合法律、法规和规章关于人民警察人数的要求", .duty⟩
theorem rule_e4fbd3fe73ca_20 (e : Evidence) :
    applyRule check_e4fbd3fe73ca_20 e = result check_e4fbd3fe73ca_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e4fbd3fe73ca_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e4fbd3fe73ca_20.response = .yes :=
  triggered_iff check_e4fbd3fe73ca_20 e
example : tests check_e4fbd3fe73ca_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第五十四条（节选）　被吊销食品小作坊生产许可证、小餐饮经营许可证，或者因违反本条例规定被注销食品摊贩登记卡的，食品生产经营者、直接负责的主管人员和直接责任人员自处罚决定作出之日起五年内不得从事食品生产经营工作。
按条内指引核对完整前件与禁止分支
-/
def check_24bcf4fbd2f5_54 : Rule :=
  ⟨"被吊销食品小作坊生产许可证、小餐饮经营许可证，或者因违反本条例规定被注销食品摊贩登记卡的", "食品生产经营者、直接负责的主管人员和直接责任人员自处罚决定作出之日起五年内不得从事食品生产经营工作", .ban⟩
theorem rule_24bcf4fbd2f5_54 (e : Evidence) :
    applyRule check_24bcf4fbd2f5_54 e = result check_24bcf4fbd2f5_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_24bcf4fbd2f5_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_24bcf4fbd2f5_54.response = .yes :=
  triggered_iff check_24bcf4fbd2f5_54 e
example : tests check_24bcf4fbd2f5_54 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
