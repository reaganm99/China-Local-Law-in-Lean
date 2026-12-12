import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第九条（节选）　因城市公共基础设施建设确需调整的，应当依法办理审批手续，并向社会公布。
条件下的两项义务
-/
def check_61063d1d4b35_9 : Branch := ⟨.dd, "因城市公共基础设施建设确需调整的", "", "依法办理审批手续", "向社会公布"⟩
theorem rule_61063d1d4b35_9 (e) :
    evaluate check_61063d1d4b35_9 e = .opposed ↔ Violated check_61063d1d4b35_9 e :=
  conflict_iff _ _
example : tests check_61063d1d4b35_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第十二条（节选）　确需用于其他城市公共基础设施建设的，应当报经同级人民政府批准。
分句条件义务
-/
def check_61063d1d4b35_12 : Branch := ⟨.d, "确需用于其他城市公共基础设施建设的", "", "报经同级人民政府批准", ""⟩
theorem rule_61063d1d4b35_12 (e) :
    evaluate check_61063d1d4b35_12 e = .opposed ↔ Violated check_61063d1d4b35_12 e :=
  conflict_iff _ _
example : tests check_61063d1d4b35_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第十八条（节选）　建设工程施工涉及燃气设施的，应当按照有关规定采取相应的安全保护措施，不得破坏燃气管道及其附属设施。
条件下的义务与禁止
-/
def check_6bddf5aebdfd_18 : Branch := ⟨.db, "建设工程施工涉及燃气设施的", "", "按照有关规定采取相应的安全保护措施", "破坏燃气管道及其附属设施"⟩
theorem rule_6bddf5aebdfd_18 (e) :
    evaluate check_6bddf5aebdfd_18 e = .opposed ↔ Violated check_6bddf5aebdfd_18 e :=
  conflict_iff _ _
example : tests check_6bddf5aebdfd_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第十五条（节选）　寄件人交寄贵重物品的，应当事先声明；
分句条件义务
-/
def check_8b7e3df0e11c_15 : Branch := ⟨.d, "寄件人交寄贵重物品的", "", "事先声明", ""⟩
theorem rule_8b7e3df0e11c_15 (e) :
    evaluate check_8b7e3df0e11c_15 e = .opposed ↔ Violated check_8b7e3df0e11c_15 e :=
  conflict_iff _ _
example : tests check_8b7e3df0e11c_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第二十一条（节选）　快递企业不得经营邮政企业专营的信件寄递业务，不得寄递国家机关公文。
两项禁止
-/
def check_8b7e3df0e11c_21 : Branch := ⟨.bb, "", "快递企业", "经营邮政企业专营的信件寄递业务", "寄递国家机关公文"⟩
theorem rule_8b7e3df0e11c_21 (e) :
    evaluate check_8b7e3df0e11c_21 e = .opposed ↔ Violated check_8b7e3df0e11c_21 e :=
  conflict_iff _ _
example : tests check_8b7e3df0e11c_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文节选
第十二条（节选）　设计单位在进行建设工程设计时，应当按无障碍设计规范的要求，设计配套的无障碍设施。
分句条件义务
-/
def check_6d97ed1f1c34_12 : Branch := ⟨.d, "设计单位在进行建设工程设计时", "", "按无障碍设计规范的要求，设计配套的无障碍设施", ""⟩
theorem rule_6d97ed1f1c34_12 (e) :
    evaluate check_6d97ed1f1c34_12 e = .opposed ↔ Violated check_6d97ed1f1c34_12 e :=
  conflict_iff _ _
example : tests check_6d97ed1f1c34_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第十三条（节选）　停车场建设单位应当按照停车场设计图纸组织施工，不得擅自改动；
义务与禁止
-/
def check_7ffe1730425c_13 : Branch := ⟨.db, "", "停车场建设单位", "按照停车场设计图纸组织施工", "擅自改动"⟩
theorem rule_7ffe1730425c_13 (e) :
    evaluate check_7ffe1730425c_13 e = .opposed ↔ Violated check_7ffe1730425c_13 e :=
  conflict_iff _ _
example : tests check_7ffe1730425c_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第三十条（节选）　有关单位和个人应当配合监督检查，不得妨碍与阻挠监督检查人员依法执行公务。
义务与禁止
-/
def check_7ffe1730425c_30 : Branch := ⟨.db, "", "有关单位和个人", "配合监督检查", "妨碍与阻挠监督检查人员依法执行公务"⟩
theorem rule_7ffe1730425c_30 (e) :
    evaluate check_7ffe1730425c_30 e = .opposed ↔ Violated check_7ffe1730425c_30 e :=
  conflict_iff _ _
example : tests check_7ffe1730425c_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第三十三条（节选）　任何单位和个人不得擅自设置或者撤除道路临时停车泊位，不得设置车位锁、专用牌等障碍物妨碍道路临时停车泊位的使用。
两项禁止
-/
def check_7ffe1730425c_33 : Branch := ⟨.bb, "", "任何单位和个人", "擅自设置或者撤除道路临时停车泊位", "设置车位锁、专用牌等障碍物妨碍道路临时停车泊位的使用"⟩
theorem rule_7ffe1730425c_33 (e) :
    evaluate check_7ffe1730425c_33 e = .opposed ↔ Violated check_7ffe1730425c_33 e :=
  conflict_iff _ _
example : tests check_7ffe1730425c_33 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第二十三条（节选）　气候资源保护和开发利用组织或者个人应当对监督检查工作予以配合，不得拒绝或者阻挠。
义务与禁止
-/
def check_cdee6ecf3ff7_23 : Branch := ⟨.db, "", "气候资源保护和开发利用组织或者个人", "对监督检查工作予以配合", "拒绝或者阻挠"⟩
theorem rule_cdee6ecf3ff7_23 (e) :
    evaluate check_cdee6ecf3ff7_23 e = .opposed ↔ Violated check_cdee6ecf3ff7_23 e :=
  conflict_iff _ _
example : tests check_cdee6ecf3ff7_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文节选
第七条（节选）　未经许可，任何单位和个人不得生产、经营、运输烟花爆竹，不得举办焰火晚会以及其他大型焰火燃放活动。
条件下的两项禁止
-/
def check_cadff61806c5_7 : Branch := ⟨.bb, "未经许可", "任何单位和个人", "生产、经营、运输烟花爆竹", "举办焰火晚会以及其他大型焰火燃放活动"⟩
theorem rule_cadff61806c5_7 (e) :
    evaluate check_cadff61806c5_7 e = .opposed ↔ Violated check_cadff61806c5_7 e :=
  conflict_iff _ _
example : tests check_cadff61806c5_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文节选
第二十二条（节选）　劝阻无效的，应当及时向公安部门报告。
分句条件义务
-/
def check_cadff61806c5_22 : Branch := ⟨.d, "劝阻无效的", "", "及时向公安部门报告", ""⟩
theorem rule_cadff61806c5_22 (e) :
    evaluate check_cadff61806c5_22 e = .opposed ↔ Violated check_cadff61806c5_22 e :=
  conflict_iff _ _
example : tests check_cadff61806c5_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第三十七条（节选）　在委员资格被罢免前，业主委员会应当停止该委员履行职责，并向业主公示。
条件下的两项义务
-/
def check_499e39475d2a_37 : Branch := ⟨.dd, "在委员资格被罢免前", "业主委员会", "停止该委员履行职责", "向业主公示"⟩
theorem rule_499e39475d2a_37 (e) :
    evaluate check_499e39475d2a_37 e = .opposed ↔ Violated check_499e39475d2a_37 e :=
  conflict_iff _ _
example : tests check_499e39475d2a_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第五十四条（节选）　原物业服务人不得以业主欠交物业服务费、对业主大会决定有异议等为由拒绝办理交接，不得以任何理由阻挠新物业服务人进场服务。
两项禁止
-/
def check_499e39475d2a_54 : Branch := ⟨.bb, "", "原物业服务人", "以业主欠交物业服务费、对业主大会决定有异议等为由拒绝办理交接", "以任何理由阻挠新物业服务人进场服务"⟩
theorem rule_499e39475d2a_54 (e) :
    evaluate check_499e39475d2a_54 e = .opposed ↔ Violated check_499e39475d2a_54 e :=
  conflict_iff _ _
example : tests check_499e39475d2a_54 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第五十七条（节选）　收益资金由业主委员会自行管理的，应当以业主委员会名义开设账户，接受居（村）民委员会的监督。
分句条件义务
-/
def check_499e39475d2a_57 : Branch := ⟨.d, "收益资金由业主委员会自行管理的", "", "以业主委员会名义开设账户，接受居（村）民委员会的监督", ""⟩
theorem rule_499e39475d2a_57 (e) :
    evaluate check_499e39475d2a_57 e = .opposed ↔ Violated check_499e39475d2a_57 e :=
  conflict_iff _ _
example : tests check_499e39475d2a_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第五十八条（节选）　装饰装修造成物业共有部位、共用设施设备损坏的，业主、物业使用人应当及时修复；
分句条件义务
-/
def check_499e39475d2a_58 : Branch := ⟨.d, "装饰装修造成物业共有部位、共用设施设备损坏的", "业主、物业使用人", "及时修复", ""⟩
theorem rule_499e39475d2a_58 (e) :
    evaluate check_499e39475d2a_58 e = .opposed ↔ Violated check_499e39475d2a_58 e :=
  conflict_iff _ _
example : tests check_499e39475d2a_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第六十一条（节选）　用于出售的，应当优先出售给本物业管理区域内的业主；
分句条件义务
-/
def check_499e39475d2a_61 : Branch := ⟨.d, "用于出售的", "", "优先出售给本物业管理区域内的业主", ""⟩
theorem rule_499e39475d2a_61 (e) :
    evaluate check_499e39475d2a_61 e = .opposed ↔ Violated check_499e39475d2a_61 e :=
  conflict_iff _ _
example : tests check_499e39475d2a_61 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第十二条（节选）　确有必要关闭、闲置或者拆除的，应当依法核准，并采取措施防止污染环境。
条件下的两项义务
-/
def check_1f51a4a674b7_12 : Branch := ⟨.dd, "确有必要关闭、闲置或者拆除的", "", "依法核准", "采取措施防止污染环境"⟩
theorem rule_1f51a4a674b7_12 (e) :
    evaluate check_1f51a4a674b7_12 e = .opposed ↔ Violated check_1f51a4a674b7_12 e :=
  conflict_iff _ _
example : tests check_1f51a4a674b7_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第十五条（节选）　有固定门店的餐饮服务经营者不得提供一次性木质筷子，不得主动向消费者提供一次性餐具。
两项禁止
-/
def check_1f51a4a674b7_15 : Branch := ⟨.bb, "", "有固定门店的餐饮服务经营者", "提供一次性木质筷子", "主动向消费者提供一次性餐具"⟩
theorem rule_1f51a4a674b7_15 (e) :
    evaluate check_1f51a4a674b7_15 e = .opposed ↔ Violated check_1f51a4a674b7_15 e :=
  conflict_iff _ _
example : tests check_1f51a4a674b7_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
