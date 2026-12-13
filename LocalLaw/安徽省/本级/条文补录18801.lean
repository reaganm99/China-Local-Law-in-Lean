import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第二十四条（节选）　主席、副主席，乡长、副乡长，镇长、副镇长由乡镇人民代表大会会议选举产生。
事项与原文指定办理方
-/
def check_c2c6ff74b783_24 : Rule :=
  ⟨"主席、副主席，乡长、副乡长，镇长、副镇长", "由乡镇人民代表大会会议选举产生", .assignment⟩
theorem rule_c2c6ff74b783_24 (e : Evidence) :
    applyRule check_c2c6ff74b783_24 e = result check_c2c6ff74b783_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c2c6ff74b783_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c2c6ff74b783_24.response = .yes :=
  triggered_iff check_c2c6ff74b783_24 e
example : tests check_c2c6ff74b783_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第二十五条（节选）　常务委员会会议第二次审议时，法制委员会在全体会议上作关于法规草案修改情况的说明，由分组会议对法规草案修改稿进行审议；
事项与原文指定办理方
-/
def check_f6f074ff7291_25 : Rule :=
  ⟨"常务委员会会议第二次审议时，法制委员会在全体会议上作关于法规草案修改情况的说明，", "由分组会议对法规草案修改稿进行审议", .assignment⟩
theorem rule_f6f074ff7291_25 (e : Evidence) :
    applyRule check_f6f074ff7291_25 e = result check_f6f074ff7291_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f6f074ff7291_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f6f074ff7291_25.response = .yes :=
  triggered_iff check_f6f074ff7291_25 e
example : tests check_f6f074ff7291_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第四十二条（节选）　审判机关、检察机关、司法行政部门辅警的招聘、监督和保障，参照本条例执行，具体职责和权利、义务由省高级人民法院、省人民检察院和省司法行政部门参照本条例确定的原则另行规定。
事项与原文指定办理方
-/
def check_ef64308d471f_42 : Rule :=
  ⟨"审判机关、检察机关、司法行政部门辅警的招聘、监督和保障，参照本条例执行，具体职责和权利、义务", "由省高级人民法院、省人民检察院和省司法行政部门参照本条例确定的原则另行规定", .assignment⟩
theorem rule_ef64308d471f_42 (e : Evidence) :
    applyRule check_ef64308d471f_42 e = result check_ef64308d471f_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ef64308d471f_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ef64308d471f_42.response = .yes :=
  triggered_iff check_ef64308d471f_42 e
example : tests check_ef64308d471f_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第十四条（节选）　省级审定通过的农作物品种出现不可克服的严重缺陷等情形不宜继续推广、销售的，经省农作物品种审定委员会审核确认后，撤销审定，由省农业行政主管部门发布公告，停止推广、销售。
事项与原文指定办理方
-/
def check_13d312b14424_14 : Rule :=
  ⟨"省级审定通过的农作物品种出现不可克服的严重缺陷等情形不宜继续推广、销售的，经省农作物品种审定委员会审核确认后，撤销审定，", "由省农业行政主管部门发布公告，停止推广、销售", .assignment⟩
theorem rule_13d312b14424_14 (e : Evidence) :
    applyRule check_13d312b14424_14 e = result check_13d312b14424_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_13d312b14424_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_13d312b14424_14.response = .yes :=
  triggered_iff check_13d312b14424_14 e
example : tests check_13d312b14424_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第四十一条（节选）　省、设区的市的人民代表大会代表有《代表法》第四十九条所列情形之一的，其代表资格终止，由该代表原选举单位的人民代表大会常务委员会及时报告上一级人民代表大会常务委员会备案。
事项与原文指定办理方
-/
def check_18ed021294cb_41 : Rule :=
  ⟨"省、设区的市的人民代表大会代表有《代表法》第四十九条所列情形之一的，其代表资格终止，", "由该代表原选举单位的人民代表大会常务委员会及时报告上一级人民代表大会常务委员会备案", .assignment⟩
theorem rule_18ed021294cb_41 (e : Evidence) :
    applyRule check_18ed021294cb_41 e = result check_18ed021294cb_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_18ed021294cb_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_18ed021294cb_41.response = .yes :=
  triggered_iff check_18ed021294cb_41 e
example : tests check_18ed021294cb_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第九条（节选）　各级工会经费审查委员会由工会会员大会或会员代表大会民主选举产生。
事项与原文指定办理方
-/
def check_62a0a78be093_9 : Rule :=
  ⟨"各级工会经费审查委员会", "由工会会员大会或会员代表大会民主选举产生", .assignment⟩
theorem rule_62a0a78be093_9 (e : Evidence) :
    applyRule check_62a0a78be093_9 e = result check_62a0a78be093_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_62a0a78be093_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_62a0a78be093_9.response = .yes :=
  triggered_iff check_62a0a78be093_9 e
example : tests check_62a0a78be093_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第十六条（节选）　开标由招标人或者招标人委托的招标代理机构主持，邀请所有投标人参加。
事项与原文指定办理方
-/
def check_a387c888d0f2_16 : Rule :=
  ⟨"开标", "由招标人或者招标人委托的招标代理机构主持，邀请所有投标人参加", .assignment⟩
theorem rule_a387c888d0f2_16 (e : Evidence) :
    applyRule check_a387c888d0f2_16 e = result check_a387c888d0f2_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a387c888d0f2_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a387c888d0f2_16.response = .yes :=
  triggered_iff check_a387c888d0f2_16 e
example : tests check_a387c888d0f2_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第十八条（节选）　母婴保健医学技术鉴定委员会成员由县级以上卫生健康主管部门按照国家规定的条件提出人选，报本级人民政府聘任。
事项与原文指定办理方
-/
def check_69b69d4a2061_18 : Rule :=
  ⟨"母婴保健医学技术鉴定委员会成员", "由县级以上卫生健康主管部门按照国家规定的条件提出人选，报本级人民政府聘任", .assignment⟩
theorem rule_69b69d4a2061_18 (e : Evidence) :
    applyRule check_69b69d4a2061_18 e = result check_69b69d4a2061_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_69b69d4a2061_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_69b69d4a2061_18.response = .yes :=
  triggered_iff check_69b69d4a2061_18 e
example : tests check_69b69d4a2061_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第四十三条（节选）　对事故责任人员作出行政处分决定后，按人事管理权限，由有关单位根据事故处理批复文件在１５日内办理手续，并报批复部门备案。
事项与原文指定办理方
-/
def check_f641ea2e23fc_43 : Rule :=
  ⟨"对事故责任人员作出行政处分决定后，按人事管理权限，", "由有关单位根据事故处理批复文件在１５日内办理手续，并报批复部门备案", .assignment⟩
theorem rule_f641ea2e23fc_43 (e : Evidence) :
    applyRule check_f641ea2e23fc_43 e = result check_f641ea2e23fc_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f641ea2e23fc_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f641ea2e23fc_43.response = .yes :=
  triggered_iff check_f641ea2e23fc_43 e
example : tests check_f641ea2e23fc_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第七条（节选）　审计机关履行职责所必需的经费，由本级人民政府在年初预算中安排；
事项与原文指定办理方
-/
def check_21f3867fc71d_7 : Rule :=
  ⟨"审计机关履行职责所必需的经费，", "由本级人民政府在年初预算中安排", .assignment⟩
theorem rule_21f3867fc71d_7 (e : Evidence) :
    applyRule check_21f3867fc71d_7 e = result check_21f3867fc71d_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_21f3867fc71d_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_21f3867fc71d_7.response = .yes :=
  triggered_iff check_21f3867fc71d_7 e
example : tests check_21f3867fc71d_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第二十一条（节选）　市政设施主管部门管理的市政设施，由其委托的市政设施养护、维修专业单位负责巡查、检测、养护、维修；
事项与原文指定办理方
-/
def check_e721475e534e_21 : Rule :=
  ⟨"市政设施主管部门管理的市政设施，", "由其委托的市政设施养护、维修专业单位负责巡查、检测、养护、维修", .assignment⟩
theorem rule_e721475e534e_21 (e : Evidence) :
    applyRule check_e721475e534e_21 e = result check_e721475e534e_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e721475e534e_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e721475e534e_21.response = .yes :=
  triggered_iff check_e721475e534e_21 e
example : tests check_e721475e534e_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第十四条（节选）　家庭贫困的6岁以上残疾儿童的抢救性治疗和康复费用，按照省有关规定由县级以上人民政府给予全额或者部分补助。
事项与原文指定办理方
-/
def check_37b92f9c4313_14 : Rule :=
  ⟨"家庭贫困的6岁以上残疾儿童的抢救性治疗和康复费用，按照省有关规定", "由县级以上人民政府给予全额或者部分补助", .assignment⟩
theorem rule_37b92f9c4313_14 (e : Evidence) :
    applyRule check_37b92f9c4313_14 e = result check_37b92f9c4313_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_37b92f9c4313_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_37b92f9c4313_14.response = .yes :=
  triggered_iff check_37b92f9c4313_14 e
example : tests check_37b92f9c4313_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第三十三条（节选）　拒绝或者拖延播发气象预报或者灾害性天气警报，造成严重后果的，对直接负责的主管人员和其他直接责任人员，由其所在单位或者上级主管机关给予处分。
事项与原文指定办理方
-/
def check_76b96af48ee4_33 : Rule :=
  ⟨"拒绝或者拖延播发气象预报或者灾害性天气警报，造成严重后果的，对直接负责的主管人员和其他直接责任人员，", "由其所在单位或者上级主管机关给予处分", .assignment⟩
theorem rule_76b96af48ee4_33 (e : Evidence) :
    applyRule check_76b96af48ee4_33 e = result check_76b96af48ee4_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_76b96af48ee4_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_76b96af48ee4_33.response = .yes :=
  triggered_iff check_76b96af48ee4_33 e
example : tests check_76b96af48ee4_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第四十八条（节选）　在公园、风景名胜区等非通航水域从事水上餐饮、娱乐等活动的船舶、浮动设施，在港口作业区、锚地为旅客、船员提供服务的驳运船舶和拖轮，以及渔业船舶，由住房和城乡建设、旅游、渔业等有关部门做好监督管理工作，不适用本条例。
事项与原文指定办理方
-/
def check_ecdabc431c35_48 : Rule :=
  ⟨"在公园、风景名胜区等非通航水域从事水上餐饮、娱乐等活动的船舶、浮动设施，在港口作业区、锚地为旅客、船员提供服务的驳运船舶和拖轮，以及渔业船舶，", "由住房和城乡建设、旅游、渔业等有关部门做好监督管理工作，不适用本条例", .assignment⟩
theorem rule_ecdabc431c35_48 (e : Evidence) :
    applyRule check_ecdabc431c35_48 e = result check_ecdabc431c35_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ecdabc431c35_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ecdabc431c35_48.response = .yes :=
  triggered_iff check_ecdabc431c35_48 e
example : tests check_ecdabc431c35_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第十九条（节选）　电动自行车号牌、临时通行标识的式样，由省人民政府公安机关交通管理部门监制，市、县人民政府公安机关交通管理部门负责制作发放。
事项与原文指定办理方
-/
def check_8b0b2a698710_19 : Rule :=
  ⟨"电动自行车号牌、临时通行标识的式样，", "由省人民政府公安机关交通管理部门监制，市、县人民政府公安机关交通管理部门负责制作发放", .assignment⟩
theorem rule_8b0b2a698710_19 (e : Evidence) :
    applyRule check_8b0b2a698710_19 e = result check_8b0b2a698710_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8b0b2a698710_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8b0b2a698710_19.response = .yes :=
  triggered_iff check_8b0b2a698710_19 e
example : tests check_8b0b2a698710_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第二十三条（节选）　违法建设的自建房屋，由住房城乡建设、城市管理、自然资源、农业农村等相关部门或者乡镇人民政府、街道办事处依法查处。
事项与原文指定办理方
-/
def check_79468768a60d_23 : Rule :=
  ⟨"违法建设的自建房屋，", "由住房城乡建设、城市管理、自然资源、农业农村等相关部门或者乡镇人民政府、街道办事处依法查处", .assignment⟩
theorem rule_79468768a60d_23 (e : Evidence) :
    applyRule check_79468768a60d_23 e = result check_79468768a60d_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_79468768a60d_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_79468768a60d_23.response = .yes :=
  triggered_iff check_79468768a60d_23 e
example : tests check_79468768a60d_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第十五条（节选）　接种服务费的具体收费标准由省人民政府价格主管部门会同财政部门制定。
事项与原文指定办理方
-/
def check_03ed492b3fcc_15 : Rule :=
  ⟨"接种服务费的具体收费标准", "由省人民政府价格主管部门会同财政部门制定", .assignment⟩
theorem rule_03ed492b3fcc_15 (e : Evidence) :
    applyRule check_03ed492b3fcc_15 e = result check_03ed492b3fcc_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_03ed492b3fcc_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_03ed492b3fcc_15.response = .yes :=
  triggered_iff check_03ed492b3fcc_15 e
example : tests check_03ed492b3fcc_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
