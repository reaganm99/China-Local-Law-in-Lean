import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第四十七条（节选）　经常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定的，可以按照本章规定的程序重新提出。
按条内指引核对完整前件与可选分支
-/
def check_a43a4efdddf9_47 : Rule :=
  ⟨"经常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定的", "可以按照本章规定的程序重新提出", .option⟩
theorem rule_a43a4efdddf9_47 (e : Evidence) :
    applyRule check_a43a4efdddf9_47 e = result check_a43a4efdddf9_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a43a4efdddf9_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a43a4efdddf9_47.response = .yes :=
  triggered_iff check_a43a4efdddf9_47 e
example : tests check_a43a4efdddf9_47 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第三十七条（节选）　自治区国民经济和社会发展计划、自治区预算经自治区人民代表大会批准后，在执行过程中必须作部分调整的，自治区人民政府应当将调整方案提请自治区人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_f8fbae7d799a_37 : Rule :=
  ⟨"自治区国民经济和社会发展计划、自治区预算经自治区人民代表大会批准后，在执行过程中必须作部分调整的", "自治区人民政府应当将调整方案提请自治区人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_f8fbae7d799a_37 (e : Evidence) :
    applyRule check_f8fbae7d799a_37 e = result check_f8fbae7d799a_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f8fbae7d799a_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f8fbae7d799a_37.response = .yes :=
  triggered_iff check_f8fbae7d799a_37 e
example : tests check_f8fbae7d799a_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第四十一条（节选）　机关、单位违反本条例规定，有下列情形之一的，由保密行政管理部门责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_9e7a6b658a8c_41 : Rule :=
  ⟨"机关、单位违反本条例规定，有下列情形之一的", "由保密行政管理部门责令限期改正", .assignment⟩
theorem rule_9e7a6b658a8c_41 (e : Evidence) :
    applyRule check_9e7a6b658a8c_41 e = result check_9e7a6b658a8c_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9e7a6b658a8c_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9e7a6b658a8c_41.response = .yes :=
  triggered_iff check_9e7a6b658a8c_41 e
example : tests check_9e7a6b658a8c_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第三十七条（节选）　县（市、区）人民政府应当组织应急管理、交通运输、公安等有关部门结合公路等级、交通流量、交通安全配套设施、交通事故、通行秩序特点等具体情况，对农村公路安全隐患进行动态排查，发现未按照国家和自治区有关技术标准和规范设置农村公路交通标志、标线、减速丘等安全设施以及其他安全隐患的，应当及时治理。
按条内指引核对完整前件与应办分支
-/
def check_2cee74f49287_37 : Rule :=
  ⟨"县（市、区）人民政府应当组织应急管理、交通运输、公安等有关部门结合公路等级、交通流量、交通安全配套设施、交通事故、通行秩序特点等具体情况，对农村公路安全隐患进行动态排查，发现未按照国家和自治区有关技术标准和规范设置农村公路交通标志、标线、减速丘等安全设施以及其他安全隐患的", "应当及时治理", .duty⟩
theorem rule_2cee74f49287_37 (e : Evidence) :
    applyRule check_2cee74f49287_37 e = result check_2cee74f49287_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2cee74f49287_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2cee74f49287_37.response = .yes :=
  triggered_iff check_2cee74f49287_37 e
example : tests check_2cee74f49287_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第三十四条（节选）　违反本条例第十七条第三款、第二十四条第一款规定，编造、传播虚假地质灾害信息或者干涉、阻碍、抗拒依法强行组织的避灾疏散工作的，构成违反治安管理行为的，由县（市、区）公安机关依法给予处罚。
按条内指引核对完整前件与指定办理分支
-/
def check_0f91cdb3f4e2_34 : Rule :=
  ⟨"违反本条例第十七条第三款、第二十四条第一款规定，编造、传播虚假地质灾害信息或者干涉、阻碍、抗拒依法强行组织的避灾疏散工作的，构成违反治安管理行为的", "由县（市、区）公安机关依法给予处罚", .assignment⟩
theorem rule_0f91cdb3f4e2_34 (e : Evidence) :
    applyRule check_0f91cdb3f4e2_34 e = result check_0f91cdb3f4e2_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0f91cdb3f4e2_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0f91cdb3f4e2_34.response = .yes :=
  triggered_iff check_0f91cdb3f4e2_34 e
example : tests check_0f91cdb3f4e2_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第二十四条（节选）　生产经营单位带班负责人、班组长和调度人员，应当掌握现场安全生产情况，及时发现并妥善处置事故隐患，发现直接危及人身安全的紧急情况时，应当责令从业人员停止作业或者及时组织采取可能的应急措施后撤离作业场所。
按条内指引核对完整前件与应办分支
-/
def check_f852ae56985f_24 : Rule :=
  ⟨"生产经营单位带班负责人、班组长和调度人员，应当掌握现场安全生产情况，及时发现并妥善处置事故隐患，发现直接危及人身安全的紧急情况时", "应当责令从业人员停止作业或者及时组织采取可能的应急措施后撤离作业场所", .duty⟩
theorem rule_f852ae56985f_24 (e : Evidence) :
    applyRule check_f852ae56985f_24 e = result check_f852ae56985f_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f852ae56985f_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f852ae56985f_24.response = .yes :=
  triggered_iff check_f852ae56985f_24 e
example : tests check_f852ae56985f_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第三十五条（节选）　违反本办法第二十四条第一款规定，从自治区外调入动物用于饲养、屠宰的单位或者个人未按规定进行调运前备案的，由农业农村主管部门责令改正，处一千元以上一万元以下罚款。
按条内指引核对完整前件与指定办理分支
-/
def check_63e1be03f22c_35 : Rule :=
  ⟨"违反本办法第二十四条第一款规定，从自治区外调入动物用于饲养、屠宰的单位或者个人未按规定进行调运前备案的", "由农业农村主管部门责令改正，处一千元以上一万元以下罚款", .assignment⟩
theorem rule_63e1be03f22c_35 (e : Evidence) :
    applyRule check_63e1be03f22c_35 e = result check_63e1be03f22c_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_63e1be03f22c_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_63e1be03f22c_35.response = .yes :=
  triggered_iff check_63e1be03f22c_35 e
example : tests check_63e1be03f22c_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第三十六条（节选）　违反本办法第二十四条第二款规定，从自治区外调入动物用于饲养、屠宰的，到达目的地后，调入动物的单位或者个人未按规定报告的，由农业农村主管部门责令改正；
按条内指引核对完整前件与指定办理分支
-/
def check_63e1be03f22c_36 : Rule :=
  ⟨"违反本办法第二十四条第二款规定，从自治区外调入动物用于饲养、屠宰的，到达目的地后，调入动物的单位或者个人未按规定报告的", "由农业农村主管部门责令改正", .assignment⟩
theorem rule_63e1be03f22c_36 (e : Evidence) :
    applyRule check_63e1be03f22c_36 e = result check_63e1be03f22c_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_63e1be03f22c_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_63e1be03f22c_36.response = .yes :=
  triggered_iff check_63e1be03f22c_36 e
example : tests check_63e1be03f22c_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第十八条（节选）　民政部门、公安机关、村民委员会、居民委员会、妇女联合会、工会、共产主义青年团、残疾人联合会、加害人或者受害人所在单位等应当告知受害人享有临时庇护的权利，受害人提出临时庇护请求的，应当协助安排至临时庇护场所。
按条内指引核对完整前件与应办分支
-/
def check_52977c5b15ff_18 : Rule :=
  ⟨"民政部门、公安机关、村民委员会、居民委员会、妇女联合会、工会、共产主义青年团、残疾人联合会、加害人或者受害人所在单位等应当告知受害人享有临时庇护的权利，受害人提出临时庇护请求的", "应当协助安排至临时庇护场所", .duty⟩
theorem rule_52977c5b15ff_18 (e : Evidence) :
    applyRule check_52977c5b15ff_18 e = result check_52977c5b15ff_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52977c5b15ff_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52977c5b15ff_18.response = .yes :=
  triggered_iff check_52977c5b15ff_18 e
example : tests check_52977c5b15ff_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第五十二条（节选）　具有上述情形，尚不够实施一票否决的，由上一级平安建设组织协调机构挂牌督办，限期整改。
按条内指引核对完整前件与指定办理分支
-/
def check_3daff42bd4b6_52 : Rule :=
  ⟨"具有上述情形，尚不够实施一票否决的", "由上一级平安建设组织协调机构挂牌督办，限期整改", .assignment⟩
theorem rule_3daff42bd4b6_52 (e : Evidence) :
    applyRule check_3daff42bd4b6_52 e = result check_3daff42bd4b6_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3daff42bd4b6_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3daff42bd4b6_52.response = .yes :=
  triggered_iff check_3daff42bd4b6_52 e
example : tests check_3daff42bd4b6_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第二十一条（节选）　违反本条例规定，有下列行为之一的，由县级以上人民政府民族事务主管部门给予警告，责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_570a15be391c_21 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的", "由县级以上人民政府民族事务主管部门给予警告，责令限期改正", .assignment⟩
theorem rule_570a15be391c_21 (e : Evidence) :
    applyRule check_570a15be391c_21 e = result check_570a15be391c_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_570a15be391c_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_570a15be391c_21.response = .yes :=
  triggered_iff check_570a15be391c_21 e
example : tests check_570a15be391c_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第五十条（节选）　铁路、公路、航空、城市轨道交通等站点，邮政、快递、物流等经营单位，洗浴、会所、茶馆、酒吧、歌舞厅、网吧等娱乐服务场所，旅馆、酒店等经营性住宿场所违反本条例规定，未在显著位置设立禁毒警示标识，公布举报方式，开展禁毒宣传的，由公安机关责令限期改正，予以警告。
按条内指引核对完整前件与指定办理分支
-/
def check_2931ddd6b3a4_50 : Rule :=
  ⟨"铁路、公路、航空、城市轨道交通等站点，邮政、快递、物流等经营单位，洗浴、会所、茶馆、酒吧、歌舞厅、网吧等娱乐服务场所，旅馆、酒店等经营性住宿场所违反本条例规定，未在显著位置设立禁毒警示标识，公布举报方式，开展禁毒宣传的", "由公安机关责令限期改正，予以警告", .assignment⟩
theorem rule_2931ddd6b3a4_50 (e : Evidence) :
    applyRule check_2931ddd6b3a4_50 e = result check_2931ddd6b3a4_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2931ddd6b3a4_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2931ddd6b3a4_50.response = .yes :=
  triggered_iff check_2931ddd6b3a4_50 e
example : tests check_2931ddd6b3a4_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第五十二条（节选）　拒不改正的，由原发证机关依法吊销许可证。
按条内指引核对完整前件与指定办理分支
-/
def check_2931ddd6b3a4_52 : Rule :=
  ⟨"拒不改正的", "由原发证机关依法吊销许可证", .assignment⟩
theorem rule_2931ddd6b3a4_52 (e : Evidence) :
    applyRule check_2931ddd6b3a4_52 e = result check_2931ddd6b3a4_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2931ddd6b3a4_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2931ddd6b3a4_52.response = .yes :=
  triggered_iff check_2931ddd6b3a4_52 e
example : tests check_2931ddd6b3a4_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第二十七条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起行政诉讼，逾期不申请复议，不起诉又不执行处罚决定的，作出处罚决定的机关可以申请人民法院强制执行。
按条内指引核对完整前件与可选分支
-/
def check_411e0661be46_27 : Rule :=
  ⟨"当事人对行政处罚决定不服的，可以依法申请复议或者提起行政诉讼，逾期不申请复议，不起诉又不执行处罚决定的", "作出处罚决定的机关可以申请人民法院强制执行", .option⟩
theorem rule_411e0661be46_27 (e : Evidence) :
    applyRule check_411e0661be46_27 e = result check_411e0661be46_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_411e0661be46_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_411e0661be46_27.response = .yes :=
  triggered_iff check_411e0661be46_27 e
example : tests check_411e0661be46_27 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第十九条（节选）　所有权人、管理人或者使用人发现前款设施有倾倒等风险危及铁路安全的，应当及时采取措施消除安全隐患。
按条内指引核对完整前件与应办分支
-/
def check_4dbc59060259_19 : Rule :=
  ⟨"所有权人、管理人或者使用人发现前款设施有倾倒等风险危及铁路安全的", "应当及时采取措施消除安全隐患", .duty⟩
theorem rule_4dbc59060259_19 (e : Evidence) :
    applyRule check_4dbc59060259_19 e = result check_4dbc59060259_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4dbc59060259_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4dbc59060259_19.response = .yes :=
  triggered_iff check_4dbc59060259_19 e
example : tests check_4dbc59060259_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
