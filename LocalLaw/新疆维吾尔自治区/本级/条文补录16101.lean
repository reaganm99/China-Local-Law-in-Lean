import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第二十条（节选）　开发区区域内使用荒地、荒滩开发建设、引进产业项目的，按《喀什经济开发区总体发展规划》规定的期限，免交土地出让金和新增建设用地土地有偿使用费。
分句明示条件·完整前件与适用依据分支
-/
def check_71aceb39468a_20 : Rule :=
  ⟨"开发区区域内使用荒地、荒滩开发建设、引进产业项目的", "按《喀什经济开发区总体发展规划》规定的期限，免交土地出让金和新增建设用地土地有偿使用费", .referral⟩
theorem rule_71aceb39468a_20 (e : Evidence) :
    applyRule check_71aceb39468a_20 e = result check_71aceb39468a_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_71aceb39468a_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_71aceb39468a_20.response = .yes :=
  triggered_iff check_71aceb39468a_20 e
example : tests check_71aceb39468a_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第六十条（节选）　报请批准的地方性法规、自治条例和单行条例，在交付自治区人民代表大会常务委员会表决前，报请机关要求撤回的，应当说明理由，经主任会议同意，并向常务委员会会议报告后，审查即行终止。
分句明示条件·完整前件与应办分支
-/
def check_a43a4efdddf9_60 : Rule :=
  ⟨"报请批准的地方性法规、自治条例和单行条例，在交付自治区人民代表大会常务委员会表决前，报请机关要求撤回的", "应当说明理由，经主任会议同意，并向常务委员会会议报告后，审查即行终止", .duty⟩
theorem rule_a43a4efdddf9_60 (e : Evidence) :
    applyRule check_a43a4efdddf9_60 e = result check_a43a4efdddf9_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a43a4efdddf9_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a43a4efdddf9_60.response = .yes :=
  triggered_iff check_a43a4efdddf9_60 e
example : tests check_a43a4efdddf9_60 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第七十四条（节选）　自治区人民代表大会及其常务委员会制定的地方性法规之间，特别规定与一般规定不一致的，适用特别规定；
分句明示条件·完整前件与适用依据分支
-/
def check_a43a4efdddf9_74 : Rule :=
  ⟨"自治区人民代表大会及其常务委员会制定的地方性法规之间，特别规定与一般规定不一致的", "适用特别规定", .referral⟩
theorem rule_a43a4efdddf9_74 (e : Evidence) :
    applyRule check_a43a4efdddf9_74 e = result check_a43a4efdddf9_74.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a43a4efdddf9_74.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a43a4efdddf9_74.response = .yes :=
  triggered_iff check_a43a4efdddf9_74 e
example : tests check_a43a4efdddf9_74 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区便民警务站条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
原文节选
第十九条（节选）　拒绝或者阻碍便民警务站工作人员依法履行职责，构成违法犯罪的，依法追究相应的法律责任。
分句明示条件·完整前件与适用依据分支
-/
def check_9b4a4ddc488d_19 : Rule :=
  ⟨"拒绝或者阻碍便民警务站工作人员依法履行职责，构成违法犯罪的", "依法追究相应的法律责任", .referral⟩
theorem rule_9b4a4ddc488d_19 (e : Evidence) :
    applyRule check_9b4a4ddc488d_19 e = result check_9b4a4ddc488d_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b4a4ddc488d_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b4a4ddc488d_19.response = .yes :=
  triggered_iff check_9b4a4ddc488d_19 e
example : tests check_9b4a4ddc488d_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第三十条（节选）　备案审查工作机构、人大有关专门委员会或者常务委员会有关工作机构审查认为规范性文件有本条例第二十一条所列情形之一的，可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况。
分句明示条件·完整前件与可选分支
-/
def check_b10fe4d451d5_30 : Rule :=
  ⟨"备案审查工作机构、人大有关专门委员会或者常务委员会有关工作机构审查认为规范性文件有本条例第二十一条所列情形之一的", "可以采取召开座谈会、情况通报会等方式与制定机关交换意见，或者采取书面形式向制定机关询问有关情况", .option⟩
theorem rule_b10fe4d451d5_30 (e : Evidence) :
    applyRule check_b10fe4d451d5_30 e = result check_b10fe4d451d5_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b10fe4d451d5_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b10fe4d451d5_30.response = .yes :=
  triggered_iff check_b10fe4d451d5_30 e
example : tests check_b10fe4d451d5_30 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第十五条（节选）　确因保护需要，无法按照相关标准和规范设置的，由喀什市消防救援机构会同同级住房和城乡建设主管部门制定相应消防安全保障方案。
分句明示条件·完整前件与指定办理分支
-/
def check_57cd084872b5_15 : Rule :=
  ⟨"确因保护需要，无法按照相关标准和规范设置的", "由喀什市消防救援机构会同同级住房和城乡建设主管部门制定相应消防安全保障方案", .assignment⟩
theorem rule_57cd084872b5_15 (e : Evidence) :
    applyRule check_57cd084872b5_15 e = result check_57cd084872b5_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_57cd084872b5_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_57cd084872b5_15.response = .yes :=
  triggered_iff check_57cd084872b5_15 e
example : tests check_57cd084872b5_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第五十六条（节选）　有关国家机关依法对房屋采取查封、轮候查封、预查封等财产保全限制措施、强制执行措施或者作出没收决定的，应当告知登记机构进行限制处分登记。
分句明示条件·完整前件与应办分支
-/
def check_9305dbd0e8f0_56 : Rule :=
  ⟨"有关国家机关依法对房屋采取查封、轮候查封、预查封等财产保全限制措施、强制执行措施或者作出没收决定的", "应当告知登记机构进行限制处分登记", .duty⟩
theorem rule_9305dbd0e8f0_56 (e : Evidence) :
    applyRule check_9305dbd0e8f0_56 e = result check_9305dbd0e8f0_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9305dbd0e8f0_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9305dbd0e8f0_56.response = .yes :=
  triggered_iff check_9305dbd0e8f0_56 e
example : tests check_9305dbd0e8f0_56 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第二十五条（节选）　天山自然遗产地内的原生生态系统、濒危特有物种栖息地、自然遗迹生态失衡或者受到威胁，需要采取人为干预措施的，天山自然遗产管理机构应当报告自治区林业和草原行政主管部门，经其组织专家进行论证、制定工作方案后，方可实施。
分句明示条件·完整前件与应办分支
-/
def check_9ad033b7f82c_25 : Rule :=
  ⟨"天山自然遗产地内的原生生态系统、濒危特有物种栖息地、自然遗迹生态失衡或者受到威胁，需要采取人为干预措施的", "天山自然遗产管理机构应当报告自治区林业和草原行政主管部门，经其组织专家进行论证、制定工作方案后，方可实施", .duty⟩
theorem rule_9ad033b7f82c_25 (e : Evidence) :
    applyRule check_9ad033b7f82c_25 e = result check_9ad033b7f82c_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ad033b7f82c_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ad033b7f82c_25.response = .yes :=
  triggered_iff check_9ad033b7f82c_25 e
example : tests check_9ad033b7f82c_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第三十二条（节选）　违反本条例规定，有关部门已经处罚的，天山自然遗产管理机构不得重复处罚。
分句明示条件·完整前件与禁止分支
-/
def check_9ad033b7f82c_32 : Rule :=
  ⟨"违反本条例规定，有关部门已经处罚的", "天山自然遗产管理机构不得重复处罚", .ban⟩
theorem rule_9ad033b7f82c_32 (e : Evidence) :
    applyRule check_9ad033b7f82c_32 e = result check_9ad033b7f82c_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ad033b7f82c_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ad033b7f82c_32.response = .yes :=
  triggered_iff check_9ad033b7f82c_32 e
example : tests check_9ad033b7f82c_32 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第四十四条（节选）　信仰伊斯兰教的公民前往国外朝觐的，按照国家和自治区有关规定办理；
分句明示条件·完整前件与适用依据分支
-/
def check_bffa01816302_44 : Rule :=
  ⟨"信仰伊斯兰教的公民前往国外朝觐的", "按照国家和自治区有关规定办理", .referral⟩
theorem rule_bffa01816302_44 (e : Evidence) :
    applyRule check_bffa01816302_44 e = result check_bffa01816302_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bffa01816302_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bffa01816302_44.response = .yes :=
  triggered_iff check_bffa01816302_44 e
example : tests check_bffa01816302_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第十二条（节选）　承包期内，因土地承包内容发生变化需要变更土地承包经营权证或者林权证等证书的，承包方应当征得发包方同意并变更承包合同后，依法向不动产登记机构办理变更手续。
分句明示条件·完整前件与应办分支
-/
def check_1a0bd231b1a7_12 : Rule :=
  ⟨"承包期内，因土地承包内容发生变化需要变更土地承包经营权证或者林权证等证书的", "承包方应当征得发包方同意并变更承包合同后，依法向不动产登记机构办理变更手续", .duty⟩
theorem rule_1a0bd231b1a7_12 (e : Evidence) :
    applyRule check_1a0bd231b1a7_12 e = result check_1a0bd231b1a7_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a0bd231b1a7_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a0bd231b1a7_12.response = .yes :=
  triggered_iff check_1a0bd231b1a7_12 e
example : tests check_1a0bd231b1a7_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第二十七条（节选）　动物到达目的地后，需要继续调运的，按照国务院农业农村主管部门的规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_63e1be03f22c_27 : Rule :=
  ⟨"动物到达目的地后，需要继续调运的", "按照国务院农业农村主管部门的规定执行", .referral⟩
theorem rule_63e1be03f22c_27 (e : Evidence) :
    applyRule check_63e1be03f22c_27 e = result check_63e1be03f22c_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_63e1be03f22c_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_63e1be03f22c_27.response = .yes :=
  triggered_iff check_63e1be03f22c_27 e
example : tests check_63e1be03f22c_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第五十九条（节选）　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织特定问题的调查委员会进行调查。
分句明示条件·完整前件与可选分支
-/
def check_6b08f83b555a_59 : Rule :=
  ⟨"常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织特定问题的调查委员会进行调查", .option⟩
theorem rule_6b08f83b555a_59 (e : Evidence) :
    applyRule check_6b08f83b555a_59 e = result check_6b08f83b555a_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6b08f83b555a_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6b08f83b555a_59.response = .yes :=
  triggered_iff check_6b08f83b555a_59 e
example : tests check_6b08f83b555a_59 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第三十四条（节选）　侵占、挪用或者擅自处分、任意调拨工会资产和经费拒不返还的，工会可以向人民法院提起诉讼，要求返还并赔偿损失。
分句明示条件·完整前件与可选分支
-/
def check_f78c1d920c4d_34 : Rule :=
  ⟨"侵占、挪用或者擅自处分、任意调拨工会资产和经费拒不返还的", "工会可以向人民法院提起诉讼，要求返还并赔偿损失", .option⟩
theorem rule_f78c1d920c4d_34 (e : Evidence) :
    applyRule check_f78c1d920c4d_34 e = result check_f78c1d920c4d_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f78c1d920c4d_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f78c1d920c4d_34.response = .yes :=
  triggered_iff check_f78c1d920c4d_34 e
example : tests check_f78c1d920c4d_34 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第二条（节选）　法律、行政法规和国务院决定对食品、药品等标准另有规定的，依照其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_6faa9a96f8e2_2 : Rule :=
  ⟨"法律、行政法规和国务院决定对食品、药品等标准另有规定的", "依照其规定执行", .referral⟩
theorem rule_6faa9a96f8e2_2 (e : Evidence) :
    applyRule check_6faa9a96f8e2_2 e = result check_6faa9a96f8e2_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6faa9a96f8e2_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6faa9a96f8e2_2.response = .yes :=
  triggered_iff check_6faa9a96f8e2_2 e
example : tests check_6faa9a96f8e2_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第六十六条（节选）　物业需要使用共有部分增设电梯等进行二次开发、改造的，应当符合规划、土地、建设、环境保护、消防、特种设备安全管理等法律、法规的规定和技术标准，按照本条例第二十四条第一款第八项表决程序，经业主大会同意后，依法办理相关手续。
分句明示条件·完整前件与应办分支
-/
def check_4ff48313a194_66 : Rule :=
  ⟨"物业需要使用共有部分增设电梯等进行二次开发、改造的", "应当符合规划、土地、建设、环境保护、消防、特种设备安全管理等法律、法规的规定和技术标准，按照本条例第二十四条第一款第八项表决程序，经业主大会同意后，依法办理相关手续", .duty⟩
theorem rule_4ff48313a194_66 (e : Evidence) :
    applyRule check_4ff48313a194_66 e = result check_4ff48313a194_66.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ff48313a194_66.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ff48313a194_66.response = .yes :=
  triggered_iff check_4ff48313a194_66 e
example : tests check_4ff48313a194_66 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第二十八条（节选）　辅警因公（工）受伤、致残、死亡的，依照工伤保险、社会救助等有关法律、法规享受相关待遇。
分句明示条件·完整前件与适用依据分支
-/
def check_9287342dd5f6_28 : Rule :=
  ⟨"辅警因公（工）受伤、致残、死亡的", "依照工伤保险、社会救助等有关法律、法规享受相关待遇", .referral⟩
theorem rule_9287342dd5f6_28 (e : Evidence) :
    applyRule check_9287342dd5f6_28 e = result check_9287342dd5f6_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9287342dd5f6_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9287342dd5f6_28.response = .yes :=
  triggered_iff check_9287342dd5f6_28 e
example : tests check_9287342dd5f6_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第三十条（节选）　县级以上人民政府公安机关面向优秀辅警招录人民警察或者招聘事业编制人员的，按照国家和自治区有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_9287342dd5f6_30 : Rule :=
  ⟨"县级以上人民政府公安机关面向优秀辅警招录人民警察或者招聘事业编制人员的", "按照国家和自治区有关规定执行", .referral⟩
theorem rule_9287342dd5f6_30 (e : Evidence) :
    applyRule check_9287342dd5f6_30 e = result check_9287342dd5f6_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9287342dd5f6_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9287342dd5f6_30.response = .yes :=
  triggered_iff check_9287342dd5f6_30 e
example : tests check_9287342dd5f6_30 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第三十二条（节选）　违反本条例第二十八条规定的，由公安、工商或者商务部门按照各自职责依法予以查处。
分句明示条件·完整前件与指定办理分支
-/
def check_3afcb192b6e7_32 : Rule :=
  ⟨"违反本条例第二十八条规定的", "由公安、工商或者商务部门按照各自职责依法予以查处", .assignment⟩
theorem rule_3afcb192b6e7_32 (e : Evidence) :
    applyRule check_3afcb192b6e7_32 e = result check_3afcb192b6e7_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3afcb192b6e7_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3afcb192b6e7_32.response = .yes :=
  triggered_iff check_3afcb192b6e7_32 e
example : tests check_3afcb192b6e7_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第四十二条（节选）　邮政企业、快递企业发现寄件人交寄禁止寄递物品的，应当拒绝收寄；
分句明示条件·完整前件与应办分支
-/
def check_2a37d639f7de_42 : Rule :=
  ⟨"邮政企业、快递企业发现寄件人交寄禁止寄递物品的", "应当拒绝收寄", .duty⟩
theorem rule_2a37d639f7de_42 (e : Evidence) :
    applyRule check_2a37d639f7de_42 e = result check_2a37d639f7de_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2a37d639f7de_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2a37d639f7de_42.response = .yes :=
  triggered_iff check_2a37d639f7de_42 e
example : tests check_2a37d639f7de_42 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第四十九条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩在一年内累计两次受到责令停产停业处罚的，其负责人和直接责任人员三年内不得从事食品生产经营活动。
分句明示条件·完整前件与禁止分支
-/
def check_60dd0b435128_49 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩在一年内累计两次受到责令停产停业处罚的", "其负责人和直接责任人员三年内不得从事食品生产经营活动", .ban⟩
theorem rule_60dd0b435128_49 (e : Evidence) :
    applyRule check_60dd0b435128_49 e = result check_60dd0b435128_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_60dd0b435128_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_60dd0b435128_49.response = .yes :=
  triggered_iff check_60dd0b435128_49 e
example : tests check_60dd0b435128_49 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
