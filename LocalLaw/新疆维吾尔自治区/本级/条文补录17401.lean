import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第六十条（节选）　本条例施行后，自治区出台的相关政策措施有利于促进自贸试验区发展的，自贸试验区可以直接适用。
条件或办理时点对应的完整前件与可选分支
-/
def check_c8ed213a6287_60 : Rule :=
  ⟨"本条例施行后，自治区出台的相关政策措施有利于促进自贸试验区发展的", "自贸试验区可以直接适用", .option⟩
theorem rule_c8ed213a6287_60 (e : Evidence) :
    applyRule check_c8ed213a6287_60 e = result check_c8ed213a6287_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c8ed213a6287_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c8ed213a6287_60.response = .yes :=
  triggered_iff check_c8ed213a6287_60 e
example : tests check_c8ed213a6287_60 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第二十三条（节选）　试验区范围内使用国有未利用地开发建设、引进产业项目的，可以享受国家和自治区的相关优惠政策。
条件或办理时点对应的完整前件与可选分支
-/
def check_8f1bbb8eef54_23 : Rule :=
  ⟨"试验区范围内使用国有未利用地开发建设、引进产业项目的", "可以享受国家和自治区的相关优惠政策", .option⟩
theorem rule_8f1bbb8eef54_23 (e : Evidence) :
    applyRule check_8f1bbb8eef54_23 e = result check_8f1bbb8eef54_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8f1bbb8eef54_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8f1bbb8eef54_23.response = .yes :=
  triggered_iff check_8f1bbb8eef54_23 e
example : tests check_8f1bbb8eef54_23 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第十五条（节选）　请求辞职的，由本人向常委会提出书面请求；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0a61a79d654c_15 : Rule :=
  ⟨"请求辞职的", "由本人向常委会提出书面请求", .assignment⟩
theorem rule_0a61a79d654c_15 (e : Evidence) :
    applyRule check_0a61a79d654c_15 e = result check_0a61a79d654c_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0a61a79d654c_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0a61a79d654c_15.response = .yes :=
  triggered_iff check_0a61a79d654c_15 e
example : tests check_0a61a79d654c_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第十条（节选）　拖拉机、联合收割机应每年接受农业机械安全技术检验，未经检验或检验不合格的，不得继续使用。
条件或办理时点对应的完整前件与禁止分支
-/
def check_b1ab13f06661_10 : Rule :=
  ⟨"拖拉机、联合收割机应每年接受农业机械安全技术检验，未经检验或检验不合格的", "不得继续使用", .ban⟩
theorem rule_b1ab13f06661_10 (e : Evidence) :
    applyRule check_b1ab13f06661_10 e = result check_b1ab13f06661_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b1ab13f06661_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b1ab13f06661_10.response = .yes :=
  triggered_iff check_b1ab13f06661_10 e
example : tests check_b1ab13f06661_10 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第二十六条（节选）　农机事故造成人身伤害需要抢救治疗的，由肇事者和机主先行垫付医疗费，结案后按照事故的责任承担。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_b1ab13f06661_26 : Rule :=
  ⟨"农机事故造成人身伤害需要抢救治疗的", "由肇事者和机主先行垫付医疗费，结案后按照事故的责任承担", .assignment⟩
theorem rule_b1ab13f06661_26 (e : Evidence) :
    applyRule check_b1ab13f06661_26 e = result check_b1ab13f06661_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b1ab13f06661_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b1ab13f06661_26.response = .yes :=
  triggered_iff check_b1ab13f06661_26 e
example : tests check_b1ab13f06661_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第十九条（节选）　情节严重的，可以暂停其经营业务或者予以撤销；
条件或办理时点对应的完整前件与可选分支
-/
def check_4d7b8990ed61_19 : Rule :=
  ⟨"情节严重的", "可以暂停其经营业务或者予以撤销", .option⟩
theorem rule_4d7b8990ed61_19 (e : Evidence) :
    applyRule check_4d7b8990ed61_19 e = result check_4d7b8990ed61_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d7b8990ed61_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d7b8990ed61_19.response = .yes :=
  triggered_iff check_4d7b8990ed61_19 e
example : tests check_4d7b8990ed61_19 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第六十三条（节选）　有违法房屋、构筑物或者违反用地管理规定的，由人民政府有关部门依法处理；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_bffa01816302_63 : Rule :=
  ⟨"有违法房屋、构筑物或者违反用地管理规定的", "由人民政府有关部门依法处理", .assignment⟩
theorem rule_bffa01816302_63 (e : Evidence) :
    applyRule check_bffa01816302_63 e = result check_bffa01816302_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bffa01816302_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bffa01816302_63.response = .yes :=
  triggered_iff check_bffa01816302_63 e
example : tests check_bffa01816302_63 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第三十八条（节选）　违反本办法二十七条第二款规定，用于屠宰的动物变更用途的，由农业农村主管部门责令改正、采取补救措施，处一千元以上三千元以下罚款；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_63e1be03f22c_38 : Rule :=
  ⟨"违反本办法二十七条第二款规定，用于屠宰的动物变更用途的", "由农业农村主管部门责令改正、采取补救措施，处一千元以上三千元以下罚款", .assignment⟩
theorem rule_63e1be03f22c_38 (e : Evidence) :
    applyRule check_63e1be03f22c_38 e = result check_63e1be03f22c_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_63e1be03f22c_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_63e1be03f22c_38.response = .yes :=
  triggered_iff check_63e1be03f22c_38 e
example : tests check_63e1be03f22c_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第二十八条（节选）　农民个人在其承包的责任田上自繁自用常规种子有剩余的，可以在其承包责任田所在地的乡（镇）区域集贸市场上出售、串换，不需要办理种子生产经营许可证。
条件或办理时点对应的完整前件与可选分支
-/
def check_4d2536d2ddb1_28 : Rule :=
  ⟨"农民个人在其承包的责任田上自繁自用常规种子有剩余的", "可以在其承包责任田所在地的乡（镇）区域集贸市场上出售、串换，不需要办理种子生产经营许可证", .option⟩
theorem rule_4d2536d2ddb1_28 (e : Evidence) :
    applyRule check_4d2536d2ddb1_28 e = result check_4d2536d2ddb1_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d2536d2ddb1_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d2536d2ddb1_28.response = .yes :=
  triggered_iff check_4d2536d2ddb1_28 e
example : tests check_4d2536d2ddb1_28 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第十条（节选）　已经注册登记的机动车进行安全技术检验时，对车用燃气气瓶超过定期检验周期的，不予通过检验。
条件或办理时点对应的完整前件与排除分支
-/
def check_bed1f4886268_10 : Rule :=
  ⟨"已经注册登记的机动车进行安全技术检验时，对车用燃气气瓶超过定期检验周期的", "不予通过检验", .exclusion⟩
theorem rule_bed1f4886268_10 (e : Evidence) :
    applyRule check_bed1f4886268_10 e = result check_bed1f4886268_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bed1f4886268_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bed1f4886268_10.response = .yes :=
  triggered_iff check_bed1f4886268_10 e
example : tests check_bed1f4886268_10 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第三十条（节选）　没有停止线的，应当停在距最外钢股轨外侧五米以外；
条件或办理时点对应的完整前件与应办分支
-/
def check_bed1f4886268_30 : Rule :=
  ⟨"没有停止线的", "应当停在距最外钢股轨外侧五米以外", .duty⟩
theorem rule_bed1f4886268_30 (e : Evidence) :
    applyRule check_bed1f4886268_30 e = result check_bed1f4886268_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bed1f4886268_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bed1f4886268_30.response = .yes :=
  triggered_iff check_bed1f4886268_30 e
example : tests check_bed1f4886268_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第五十七条（节选）　违反本条例第三十二条第三款规定，向沙漠、滩涂、盐碱地、沼泽地等非法排污、倾倒有毒有害物质的，由县级以上人民政府环境保护主管部门责令改正，处十万元以上五十万元以下罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_b58c4cce1097_57 : Rule :=
  ⟨"违反本条例第三十二条第三款规定，向沙漠、滩涂、盐碱地、沼泽地等非法排污、倾倒有毒有害物质的", "由县级以上人民政府环境保护主管部门责令改正，处十万元以上五十万元以下罚款", .assignment⟩
theorem rule_b58c4cce1097_57 (e : Evidence) :
    applyRule check_b58c4cce1097_57 e = result check_b58c4cce1097_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b58c4cce1097_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b58c4cce1097_57.response = .yes :=
  triggered_iff check_b58c4cce1097_57 e
example : tests check_b58c4cce1097_57 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第十四条（节选）　屠宰场所依法撤销的，或者屠宰场所不再从事畜禽屠宰活动的，发证机关应当办理注销手续，收回畜禽定点屠宰证书和畜禽定点屠宰标志牌，并向社会公布。
条件或办理时点对应的完整前件与应办分支
-/
def check_fa1568400a61_14 : Rule :=
  ⟨"屠宰场所依法撤销的，或者屠宰场所不再从事畜禽屠宰活动的", "发证机关应当办理注销手续，收回畜禽定点屠宰证书和畜禽定点屠宰标志牌，并向社会公布", .duty⟩
theorem rule_fa1568400a61_14 (e : Evidence) :
    applyRule check_fa1568400a61_14 e = result check_fa1568400a61_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa1568400a61_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa1568400a61_14.response = .yes :=
  triggered_iff check_fa1568400a61_14 e
example : tests check_fa1568400a61_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第三十六条（节选）　违反本条例规定，未经定点屠宰的，或者迁址新建、原址重建未重新申请办理畜禽定点屠宰证书的，由县级以上人民政府农业农村主管部门责令关闭，没收畜禽、畜禽产品、屠宰工具和设备以及违法所得；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_fa1568400a61_36 : Rule :=
  ⟨"违反本条例规定，未经定点屠宰的，或者迁址新建、原址重建未重新申请办理畜禽定点屠宰证书的", "由县级以上人民政府农业农村主管部门责令关闭，没收畜禽、畜禽产品、屠宰工具和设备以及违法所得", .assignment⟩
theorem rule_fa1568400a61_36 (e : Evidence) :
    applyRule check_fa1568400a61_36 e = result check_fa1568400a61_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa1568400a61_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa1568400a61_36.response = .yes :=
  triggered_iff check_fa1568400a61_36 e
example : tests check_fa1568400a61_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第四十条（节选）　屠宰场所出场未经肉品品质检验或者经肉品品质检验不合格的畜禽产品的，由县级以上人民政府农业农村主管部门责令停业整顿，没收畜禽产品和违法所得；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_fa1568400a61_40 : Rule :=
  ⟨"屠宰场所出场未经肉品品质检验或者经肉品品质检验不合格的畜禽产品的", "由县级以上人民政府农业农村主管部门责令停业整顿，没收畜禽产品和违法所得", .assignment⟩
theorem rule_fa1568400a61_40 (e : Evidence) :
    applyRule check_fa1568400a61_40 e = result check_fa1568400a61_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa1568400a61_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa1568400a61_40.response = .yes :=
  triggered_iff check_fa1568400a61_40 e
example : tests check_fa1568400a61_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第四十一条（节选）　屠宰场所以及其他单位和个人对畜禽、畜禽产品注水或者注入其他物质的，由县级以上人民政府农业农村主管部门没收注水或者注入其他物质的畜禽、畜禽产品、注水工具和设备以及违法所得；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_fa1568400a61_41 : Rule :=
  ⟨"屠宰场所以及其他单位和个人对畜禽、畜禽产品注水或者注入其他物质的", "由县级以上人民政府农业农村主管部门没收注水或者注入其他物质的畜禽、畜禽产品、注水工具和设备以及违法所得", .assignment⟩
theorem rule_fa1568400a61_41 (e : Evidence) :
    applyRule check_fa1568400a61_41 e = result check_fa1568400a61_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa1568400a61_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa1568400a61_41.response = .yes :=
  triggered_iff check_fa1568400a61_41 e
example : tests check_fa1568400a61_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第四十二条（节选）　情节严重的，由发证机关吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_fa1568400a61_42 : Rule :=
  ⟨"情节严重的", "由发证机关吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌", .assignment⟩
theorem rule_fa1568400a61_42 (e : Evidence) :
    applyRule check_fa1568400a61_42 e = result check_fa1568400a61_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa1568400a61_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa1568400a61_42.response = .yes :=
  triggered_iff check_fa1568400a61_42 e
example : tests check_fa1568400a61_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第四十三条（节选）　为违法畜禽屠宰活动提供场所或者设施，或者为对畜禽、畜禽产品注水或者注入其他物质的单位和个人提供场所、工具和设备的，由县级以上人民政府农业农村主管部门责令改正，没收违法所得，并处五万元以上十万元以下的罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_fa1568400a61_43 : Rule :=
  ⟨"为违法畜禽屠宰活动提供场所或者设施，或者为对畜禽、畜禽产品注水或者注入其他物质的单位和个人提供场所、工具和设备的", "由县级以上人民政府农业农村主管部门责令改正，没收违法所得，并处五万元以上十万元以下的罚款", .assignment⟩
theorem rule_fa1568400a61_43 (e : Evidence) :
    applyRule check_fa1568400a61_43 e = result check_fa1568400a61_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa1568400a61_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa1568400a61_43.response = .yes :=
  triggered_iff check_fa1568400a61_43 e
example : tests check_fa1568400a61_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第四十四条（节选）　情节严重的，由发证机关吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_fa1568400a61_44 : Rule :=
  ⟨"情节严重的", "由发证机关吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌", .assignment⟩
theorem rule_fa1568400a61_44 (e : Evidence) :
    applyRule check_fa1568400a61_44 e = result check_fa1568400a61_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa1568400a61_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa1568400a61_44.response = .yes :=
  triggered_iff check_fa1568400a61_44 e
example : tests check_fa1568400a61_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第四十五条（节选）　因食品安全犯罪被判处有期徒刑以上刑罚的，终身不得从事畜禽屠宰管理活动。
条件或办理时点对应的完整前件与禁止分支
-/
def check_fa1568400a61_45 : Rule :=
  ⟨"因食品安全犯罪被判处有期徒刑以上刑罚的", "终身不得从事畜禽屠宰管理活动", .ban⟩
theorem rule_fa1568400a61_45 (e : Evidence) :
    applyRule check_fa1568400a61_45 e = result check_fa1568400a61_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa1568400a61_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa1568400a61_45.response = .yes :=
  triggered_iff check_fa1568400a61_45 e
example : tests check_fa1568400a61_45 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第四十四条（节选）　法律、法规、规章另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_e1a22fb29741_44 : Rule :=
  ⟨"法律、法规、规章另有规定的", "从其规定", .referral⟩
theorem rule_e1a22fb29741_44 (e : Evidence) :
    applyRule check_e1a22fb29741_44 e = result check_e1a22fb29741_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e1a22fb29741_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e1a22fb29741_44.response = .yes :=
  triggered_iff check_e1a22fb29741_44 e
example : tests check_e1a22fb29741_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第八条（节选）　鼓励和支持企业事业单位、社会团体、其他组织和个人对禁毒工作进行捐赠，符合条件的，依法享受有关税收优惠政策。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_2931ddd6b3a4_8 : Rule :=
  ⟨"鼓励和支持企业事业单位、社会团体、其他组织和个人对禁毒工作进行捐赠，符合条件的", "依法享受有关税收优惠政策", .referral⟩
theorem rule_2931ddd6b3a4_8 (e : Evidence) :
    applyRule check_2931ddd6b3a4_8 e = result check_2931ddd6b3a4_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2931ddd6b3a4_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2931ddd6b3a4_8.response = .yes :=
  triggered_iff check_2931ddd6b3a4_8 e
example : tests check_2931ddd6b3a4_8 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第二十条（节选）　执行统计法律、法规成绩显著的，与违反统计法律、法规的行为做斗争表现突出的，由县级以上人民政府统计机构表彰和奖励。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_411e0661be46_20 : Rule :=
  ⟨"执行统计法律、法规成绩显著的，与违反统计法律、法规的行为做斗争表现突出的", "由县级以上人民政府统计机构表彰和奖励", .assignment⟩
theorem rule_411e0661be46_20 (e : Evidence) :
    applyRule check_411e0661be46_20 e = result check_411e0661be46_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_411e0661be46_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_411e0661be46_20.response = .yes :=
  triggered_iff check_411e0661be46_20 e
example : tests check_411e0661be46_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第三十六条（节选）　构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_a1852eeacfb2_36 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .assignment⟩
theorem rule_a1852eeacfb2_36 (e : Evidence) :
    applyRule check_a1852eeacfb2_36 e = result check_a1852eeacfb2_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a1852eeacfb2_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a1852eeacfb2_36.response = .yes :=
  triggered_iff check_a1852eeacfb2_36 e
example : tests check_a1852eeacfb2_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第三十三条（节选）　违反本条例规定，拒绝、逃避边境检查站、执勤点（卡）检查的，由边境检查站或者执勤点（卡）所属边境派出所给予警告，或者处二百元以下罚款；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_a83d2f297a4a_33 : Rule :=
  ⟨"违反本条例规定，拒绝、逃避边境检查站、执勤点（卡）检查的", "由边境检查站或者执勤点（卡）所属边境派出所给予警告，或者处二百元以下罚款", .assignment⟩
theorem rule_a83d2f297a4a_33 (e : Evidence) :
    applyRule check_a83d2f297a4a_33 e = result check_a83d2f297a4a_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a83d2f297a4a_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a83d2f297a4a_33.response = .yes :=
  triggered_iff check_a83d2f297a4a_33 e
example : tests check_a83d2f297a4a_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
