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

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第七条（节选）　劝阻、制止无效的，应当及时报告公安机关，并配合查处。
条件下的两项义务
-/
def check_f7977615917f_7 : Branch := ⟨.dd, "劝阻、制止无效的", "", "及时报告公安机关", "配合查处"⟩
theorem rule_f7977615917f_7 (e) :
    evaluate check_f7977615917f_7 e = .opposed ↔ Violated check_f7977615917f_7 e :=
  conflict_iff _ _
example : tests check_f7977615917f_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第二十四条（节选）　在一个记分周期内分值达到十分以上的，公安机关应当提醒养犬人；
分句条件义务
-/
def check_f7977615917f_24 : Branch := ⟨.d, "在一个记分周期内分值达到十分以上的", "公安机关", "提醒养犬人", ""⟩
theorem rule_f7977615917f_24 (e) :
    evaluate check_f7977615917f_24 e = .opposed ↔ Violated check_f7977615917f_24 e :=
  conflict_iff _ _
example : tests check_f7977615917f_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市出租屋治安与消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a
原文节选
第二十一条（节选）　出租人拒不消除的，应当报告所在地公安机关或者消防救援机构；
分句条件义务
-/
def check_571dfc43995f_21 : Branch := ⟨.d, "出租人拒不消除的", "", "报告所在地公安机关或者消防救援机构", ""⟩
theorem rule_571dfc43995f_21 (e) :
    evaluate check_571dfc43995f_21 e = .opposed ↔ Violated check_571dfc43995f_21 e :=
  conflict_iff _ _
example : tests check_571dfc43995f_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第二十五条（节选）　城中村改造涉及企业搬迁安置的，应当根据企业类型和规模分类制定个性化企业安置方案，合理配置工业厂房用于安置。
分句条件义务
-/
def check_6f9e7ad19338_25 : Branch := ⟨.d, "城中村改造涉及企业搬迁安置的", "", "根据企业类型和规模分类制定个性化企业安置方案，合理配置工业厂房用于安置", ""⟩
theorem rule_6f9e7ad19338_25 (e) :
    evaluate check_6f9e7ad19338_25 e = .opposed ↔ Violated check_6f9e7ad19338_25 e :=
  conflict_iff _ _
example : tests check_6f9e7ad19338_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第三十条（节选）　整治提升类城中村改造项目改造实施前，镇人民政府应当根据城中村改造项目体检评估结果制定改造方案，确定整治内容、项目实施主体和资金筹措等事项。
分句条件义务
-/
def check_6f9e7ad19338_30 : Branch := ⟨.d, "整治提升类城中村改造项目改造实施前", "镇人民政府", "根据城中村改造项目体检评估结果制定改造方案，确定整治内容、项目实施主体和资金筹措等事项", ""⟩
theorem rule_6f9e7ad19338_30 (e) :
    evaluate check_6f9e7ad19338_30 e = .opposed ↔ Violated check_6f9e7ad19338_30 e :=
  conflict_iff _ _
example : tests check_6f9e7ad19338_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第二十四条（节选）　任何单位和个人不得擅自在建筑物、构筑物、城市道路、树木以及其他户外设施或者公共场所涂写、刻画，不得擅自张挂、张贴、设置横幅、标语等宣传品。
两项禁止
-/
def check_fa0e74f8f417_24 : Branch := ⟨.bb, "", "任何单位和个人", "擅自在建筑物、构筑物、城市道路、树木以及其他户外设施或者公共场所涂写、刻画", "擅自张挂、张贴、设置横幅、标语等宣传品"⟩
theorem rule_fa0e74f8f417_24 (e) :
    evaluate check_fa0e74f8f417_24 e = .opposed ↔ Violated check_fa0e74f8f417_24 e :=
  conflict_iff _ _
example : tests check_fa0e74f8f417_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第三十九条（节选）　任何单位和个人不得损坏或者擅自拆除、迁移环境卫生设施，不得擅自改变环境卫生设施的使用性质。
两项禁止
-/
def check_fa0e74f8f417_39 : Branch := ⟨.bb, "", "任何单位和个人", "损坏或者擅自拆除、迁移环境卫生设施", "擅自改变环境卫生设施的使用性质"⟩
theorem rule_fa0e74f8f417_39 (e) :
    evaluate check_fa0e74f8f417_39 e = .opposed ↔ Violated check_fa0e74f8f417_39 e :=
  conflict_iff _ _
example : tests check_fa0e74f8f417_39 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第十条（节选）　确需调整的，应当按照原审批程序批准。
分句条件义务
-/
def check_4e484efeb2e1_10 : Branch := ⟨.d, "确需调整的", "", "按照原审批程序批准", ""⟩
theorem rule_4e484efeb2e1_10 (e) :
    evaluate check_4e484efeb2e1_10 e = .opposed ↔ Violated check_4e484efeb2e1_10 e :=
  conflict_iff _ _
example : tests check_4e484efeb2e1_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第三十二条（节选）　户外广告设施和招牌出现画面污损或者不完整、严重褪色、字体残缺、照明设施损坏等影响城市容貌情形的，应当及时维修、更新，并在修复前停止使用。
条件下的两项义务
-/
def check_4e484efeb2e1_32 : Branch := ⟨.dd, "户外广告设施和招牌出现画面污损或者不完整、严重褪色、字体残缺、照明设施损坏等影响城市容貌情形的", "", "及时维修、更新", "在修复前停止使用"⟩
theorem rule_4e484efeb2e1_32 (e) :
    evaluate check_4e484efeb2e1_32 e = .opposed ↔ Violated check_4e484efeb2e1_32 e :=
  conflict_iff _ _
example : tests check_4e484efeb2e1_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第十条（节选）　依法实行排污登记管理的，应当在全国排污许可证管理信息平台进行排污登记，并对填报信息的真实性、准确性、完整性负责。
条件下的两项义务
-/
def check_f323c20a92b8_10 : Branch := ⟨.dd, "依法实行排污登记管理的", "", "在全国排污许可证管理信息平台进行排污登记", "对填报信息的真实性、准确性、完整性负责"⟩
theorem rule_f323c20a92b8_10 (e) :
    evaluate check_f323c20a92b8_10 e = .opposed ↔ Violated check_f323c20a92b8_10 e :=
  conflict_iff _ _
example : tests check_f323c20a92b8_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a4eaf7254520
原文节选
第二十三条（节选）　气象灾害应急预案启动后，镇人民政府（街道办事处）以及有关部门应当根据气象灾害发生情况和气象灾害应急预案的要求，做好相应的气象灾害应急处置工作。
分句条件义务
-/
def check_5b537ffb3585_23 : Branch := ⟨.d, "气象灾害应急预案启动后", "镇人民政府（街道办事处）以及有关部门", "根据气象灾害发生情况和气象灾害应急预案的要求，做好相应的气象灾害应急处置工作", ""⟩
theorem rule_5b537ffb3585_23 (e) :
    evaluate check_5b537ffb3585_23 e = .opposed ↔ Violated check_5b537ffb3585_23 e :=
  conflict_iff _ _
example : tests check_5b537ffb3585_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第五条（节选）　有关基础设施建设、土地开发利用、产业园区建设、矿产资源和旅游开发、城乡建设、公共服务设施建设等方面的规划,在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划制定时针对水土流失的预防和治理提出相应对策和措施，并在规划报请审批前书面征求本级水行政主管部门的意见。
条件下的两项义务
-/
def check_de37a1221e66_5 : Branch := ⟨.dd, "有关基础设施建设、土地开发利用、产业园区建设、矿产资源和旅游开发、城乡建设、公共服务设施建设等方面的规划,在实施过程中可能造成水土流失的", "规划的组织编制机关", "在规划制定时针对水土流失的预防和治理提出相应对策和措施", "在规划报请审批前书面征求本级水行政主管部门的意见"⟩
theorem rule_de37a1221e66_5 (e) :
    evaluate check_de37a1221e66_5 e = .opposed ↔ Violated check_de37a1221e66_5 e :=
  conflict_iff _ _
example : tests check_de37a1221e66_5 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第十三条（节选）　林业行政主管部门批准采伐后，应当将采伐方案或者采伐作业设计及其批准文件抄送同级水行政主管部门，共同监督实施。
分句条件义务
-/
def check_de37a1221e66_13 : Branch := ⟨.d, "林业行政主管部门批准采伐后", "", "将采伐方案或者采伐作业设计及其批准文件抄送同级水行政主管部门，共同监督实施", ""⟩
theorem rule_de37a1221e66_13 (e) :
    evaluate check_de37a1221e66_13 e = .opposed ↔ Violated check_de37a1221e66_13 e :=
  conflict_iff _ _
example : tests check_de37a1221e66_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第十八条（节选）　在山区、丘陵区和水土保持规划确定的容易发生水土流失的其他区域开办生产建设项目的，生产建设单位应当依法编制水土保持方案，并依法由水行政主管部门审批。
条件下的两项义务
-/
def check_de37a1221e66_18 : Branch := ⟨.dd, "在山区、丘陵区和水土保持规划确定的容易发生水土流失的其他区域开办生产建设项目的", "生产建设单位", "依法编制水土保持方案", "依法由水行政主管部门审批"⟩
theorem rule_de37a1221e66_18 (e) :
    evaluate check_de37a1221e66_18 e = .opposed ↔ Violated check_de37a1221e66_18 e :=
  conflict_iff _ _
example : tests check_de37a1221e66_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第二十三条（节选）　水土保持设施验收合格的，生产建设单位应当在生产建设项目投入使用前，将水土保持设施验收报告、依法编制的水土保持监测总结报告等资料报市水行政主管部门备案。
分句条件义务
-/
def check_de37a1221e66_23 : Branch := ⟨.d, "水土保持设施验收合格的", "生产建设单位", "在生产建设项目投入使用前，将水土保持设施验收报告、依法编制的水土保持监测总结报告等资料报市水行政主管部门备案", ""⟩
theorem rule_de37a1221e66_23 (e) :
    evaluate check_de37a1221e66_23 e = .opposed ↔ Violated check_de37a1221e66_23 e :=
  conflict_iff _ _
example : tests check_de37a1221e66_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第二十四条（节选）　镇人民政府（街道办事处）发现生产建设单位有未依法编制水土保持方案或者水土保持方案未获得批准擅自开工建设等违法行为的，应当当场要求当事人停止违法行为，并及时向市水行政主管部门报告。
条件下的两项义务
-/
def check_de37a1221e66_24 : Branch := ⟨.dd, "镇人民政府（街道办事处）发现生产建设单位有未依法编制水土保持方案或者水土保持方案未获得批准擅自开工建设等违法行为的", "", "当场要求当事人停止违法行为", "及时向市水行政主管部门报告"⟩
theorem rule_de37a1221e66_24 (e) :
    evaluate check_de37a1221e66_24 e = .opposed ↔ Violated check_de37a1221e66_24 e :=
  conflict_iff _ _
example : tests check_de37a1221e66_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第二十六条（节选）　发现生产建设项目造成河道堵塞影响防洪排涝需要立即处理的，应当责令责任人当场整改；
分句条件义务
-/
def check_de37a1221e66_26 : Branch := ⟨.d, "发现生产建设项目造成河道堵塞影响防洪排涝需要立即处理的", "", "责令责任人当场整改", ""⟩
theorem rule_de37a1221e66_26 (e) :
    evaluate check_de37a1221e66_26 e = .opposed ↔ Violated check_de37a1221e66_26 e :=
  conflict_iff _ _
example : tests check_de37a1221e66_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第十七条（节选）　采用电子投票方式的，应当使用电子投票系统。
分句条件义务
-/
def check_0c0536d35958_17 : Branch := ⟨.d, "采用电子投票方式的", "", "使用电子投票系统", ""⟩
theorem rule_0c0536d35958_17 (e) :
    evaluate check_0c0536d35958_17 e = .opposed ↔ Violated check_0c0536d35958_17 e :=
  conflict_iff _ _
example : tests check_0c0536d35958_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第三十九条（节选）　在承接新建物业前，物业服务人和建设单位应当按照有关规定共同现场查验物业共有部分，签订物业承接查验协议。
分句条件义务
-/
def check_0c0536d35958_39 : Branch := ⟨.d, "在承接新建物业前", "物业服务人和建设单位", "按照有关规定共同现场查验物业共有部分，签订物业承接查验协议", ""⟩
theorem rule_0c0536d35958_39 (e) :
    evaluate check_0c0536d35958_39 e = .opposed ↔ Violated check_0c0536d35958_39 e :=
  conflict_iff _ _
example : tests check_0c0536d35958_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第五十一条（节选）　住宅装饰装修行为造成物业共有部分损坏的，业主、物业使用人应当及时恢复原状；
分句条件义务
-/
def check_0c0536d35958_51 : Branch := ⟨.d, "住宅装饰装修行为造成物业共有部分损坏的", "业主、物业使用人", "及时恢复原状", ""⟩
theorem rule_0c0536d35958_51 (e) :
    evaluate check_0c0536d35958_51 e = .opposed ↔ Violated check_0c0536d35958_51 e :=
  conflict_iff _ _
example : tests check_0c0536d35958_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第三十三条（节选）　不能自行利用或者处置的，应当交由符合环境保护要求的企业利用或者处置。
分句条件义务
-/
def check_01c1ef5b7e52_33 : Branch := ⟨.d, "不能自行利用或者处置的", "", "交由符合环境保护要求的企业利用或者处置", ""⟩
theorem rule_01c1ef5b7e52_33 (e) :
    evaluate check_01c1ef5b7e52_33 e = .opposed ↔ Violated check_01c1ef5b7e52_33 e :=
  conflict_iff _ _
example : tests check_01c1ef5b7e52_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第十六条（节选）　电动自行车所有人、使用人或者管理人应当将电动自行车的废旧铅蓄电池送交电动自行车生产者、销售者或者有危险废物经营资质的单位回收，不得随意丢弃。
义务与禁止
-/
def check_005da758baf8_16 : Branch := ⟨.db, "", "电动自行车所有人、使用人或者管理人", "将电动自行车的废旧铅蓄电池送交电动自行车生产者、销售者或者有危险废物经营资质的单位回收", "随意丢弃"⟩
theorem rule_005da758baf8_16 (e) :
    evaluate check_005da758baf8_16 e = .opposed ↔ Violated check_005da758baf8_16 e :=
  conflict_iff _ _
example : tests check_005da758baf8_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第三十九条（节选）　物业服务人发现服务区域内有以下行为的，应当及时制止；
分句条件义务
-/
def check_005da758baf8_39 : Branch := ⟨.d, "物业服务人发现服务区域内有以下行为的", "", "及时制止", ""⟩
theorem rule_005da758baf8_39 (e) :
    evaluate check_005da758baf8_39 e = .opposed ↔ Violated check_005da758baf8_39 e :=
  conflict_iff _ _
example : tests check_005da758baf8_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第六条（节选）　市人民政府每年在向市人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时，应当报告饮用水源水质保护工作情况，并向社会公开。
条件下的两项义务
-/
def check_9e981f3d65a4_6 : Branch := ⟨.dd, "市人民政府每年在向市人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时", "", "报告饮用水源水质保护工作情况", "向社会公开"⟩
theorem rule_9e981f3d65a4_6 (e) :
    evaluate check_9e981f3d65a4_6 e = .opposed ↔ Violated check_9e981f3d65a4_6 e :=
  conflict_iff _ _
example : tests check_9e981f3d65a4_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
