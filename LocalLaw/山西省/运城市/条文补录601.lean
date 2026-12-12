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

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第二十条（节选）　不能如期完成起草任务的，应当向主任会议提出书面报告。
分句条件义务
-/
def check_5da7cfe53458_20 : Branch := ⟨.d, "不能如期完成起草任务的", "", "向主任会议提出书面报告", ""⟩
theorem rule_5da7cfe53458_20 (e) :
    evaluate check_5da7cfe53458_20 e = .opposed ↔ Violated check_5da7cfe53458_20 e :=
  conflict_iff _ _
example : tests check_5da7cfe53458_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第五十六条（节选）　不提请常务委员会会议审议的，应当向提出修正案的组成人员说明，并向常务委员会会议报告。
条件下的两项义务
-/
def check_5da7cfe53458_56 : Branch := ⟨.dd, "不提请常务委员会会议审议的", "", "向提出修正案的组成人员说明", "向常务委员会会议报告"⟩
theorem rule_5da7cfe53458_56 (e) :
    evaluate check_5da7cfe53458_56 e = .opposed ↔ Violated check_5da7cfe53458_56 e :=
  conflict_iff _ _
example : tests check_5da7cfe53458_56 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第六十二条（节选）　法规表决前，市人民代表大会常务委员会应当将法规草案送省人民代表大会常务委员会组成人员征求意见，并反馈采纳情况。
条件下的两项义务
-/
def check_5da7cfe53458_62 : Branch := ⟨.dd, "法规表决前", "市人民代表大会常务委员会", "将法规草案送省人民代表大会常务委员会组成人员征求意见", "反馈采纳情况"⟩
theorem rule_5da7cfe53458_62 (e) :
    evaluate check_5da7cfe53458_62 e = .opposed ↔ Violated check_5da7cfe53458_62 e :=
  conflict_iff _ _
example : tests check_5da7cfe53458_62 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《运城市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
原文节选
第十条（节选）　确需对水体、水面进行利用的，应当征求林业草原主管部门的意见，并依法申请办理有关手续。
条件下的两项义务
-/
def check_e4ea228da7ef_10 : Branch := ⟨.dd, "确需对水体、水面进行利用的", "", "征求林业草原主管部门的意见", "依法申请办理有关手续"⟩
theorem rule_e4ea228da7ef_10 (e) :
    evaluate check_e4ea228da7ef_10 e = .opposed ↔ Violated check_e4ea228da7ef_10 e :=
  conflict_iff _ _
example : tests check_e4ea228da7ef_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文节选
第二十二条（节选）　建筑垃圾运输过程中泄漏、遗撒造成道路污染的，运输单位应当立即组织清除；
分句条件义务
-/
def check_0896c1ab7523_22 : Branch := ⟨.d, "建筑垃圾运输过程中泄漏、遗撒造成道路污染的", "运输单位", "立即组织清除", ""⟩
theorem rule_0896c1ab7523_22 (e) :
    evaluate check_0896c1ab7523_22 e = .opposed ↔ Violated check_0896c1ab7523_22 e :=
  conflict_iff _ _
example : tests check_0896c1ab7523_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《运城市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5
原文节选
第二十一条（节选）　居民住宅区按照规定设置消防控制室的，应当按照国家标准配备值班操作人员，实行二十四小时值班制度。
分句条件义务
-/
def check_f236c8fc8fb0_21 : Branch := ⟨.d, "居民住宅区按照规定设置消防控制室的", "", "按照国家标准配备值班操作人员，实行二十四小时值班制度", ""⟩
theorem rule_f236c8fc8fb0_21 (e) :
    evaluate check_f236c8fc8fb0_21 e = .opposed ↔ Violated check_f236c8fc8fb0_21 e :=
  conflict_iff _ _
example : tests check_f236c8fc8fb0_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《运城市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5
原文节选
第二十二条（节选）　房地产开发企业交付房屋时，应当配置、摆放上述灭火器材和逃生疏散设施器材；
分句条件义务
-/
def check_f236c8fc8fb0_22 : Branch := ⟨.d, "房地产开发企业交付房屋时", "", "配置、摆放上述灭火器材和逃生疏散设施器材", ""⟩
theorem rule_f236c8fc8fb0_22 (e) :
    evaluate check_f236c8fc8fb0_22 e = .opposed ↔ Violated check_f236c8fc8fb0_22 e :=
  conflict_iff _ _
example : tests check_f236c8fc8fb0_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第二十二条（节选）　劝阻、制止无效的，应当及时报告有关行政主管部门。
分句条件义务
-/
def check_731e89f3927c_22 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时报告有关行政主管部门", ""⟩
theorem rule_731e89f3927c_22 (e) :
    evaluate check_731e89f3927c_22 e = .opposed ↔ Violated check_731e89f3927c_22 e :=
  conflict_iff _ _
example : tests check_731e89f3927c_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第十九条（节选）　已经围垦或者占用、开发河道滩地的，应当按照国家规定的防洪标准进行治理，逐步退地还河。
分句条件义务
-/
def check_9e1b5bf1216a_19 : Branch := ⟨.d, "已经围垦或者占用、开发河道滩地的", "", "按照国家规定的防洪标准进行治理，逐步退地还河", ""⟩
theorem rule_9e1b5bf1216a_19 (e) :
    evaluate check_9e1b5bf1216a_19 e = .opposed ↔ Violated check_9e1b5bf1216a_19 e :=
  conflict_iff _ _
example : tests check_9e1b5bf1216a_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第二十九条（节选）　劝阻、制止无效的，应当及时向消防救援机构、公安派出所或者乡（镇）人民政府、街道办事处报告。
分句条件义务
-/
def check_d2a646298fb4_29 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时向消防救援机构、公安派出所或者乡（镇）人民政府、街道办事处报告", ""⟩
theorem rule_d2a646298fb4_29 (e) :
    evaluate check_d2a646298fb4_29 e = .opposed ↔ Violated check_d2a646298fb4_29 e :=
  conflict_iff _ _
example : tests check_d2a646298fb4_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第十五条（节选）　电梯进行改造的，施工单位应当按照相关技术规范的要求加贴电梯改造铭牌，注明改造后的电梯型号参数、设备编号、改造单位名称、改造日期等相关信息。
分句条件义务
-/
def check_06d3b005f081_15 : Branch := ⟨.d, "电梯进行改造的", "施工单位", "按照相关技术规范的要求加贴电梯改造铭牌，注明改造后的电梯型号参数、设备编号、改造单位名称、改造日期等相关信息", ""⟩
theorem rule_06d3b005f081_15 (e) :
    evaluate check_06d3b005f081_15 e = .opposed ↔ Violated check_06d3b005f081_15 e :=
  conflict_iff _ _
example : tests check_06d3b005f081_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第二十一条（节选）　使用单位发生变更的，应当及时移交；
分句条件义务
-/
def check_06d3b005f081_21 : Branch := ⟨.d, "使用单位发生变更的", "", "及时移交", ""⟩
theorem rule_06d3b005f081_21 (e) :
    evaluate check_06d3b005f081_21 e = .opposed ↔ Violated check_06d3b005f081_21 e :=
  conflict_iff _ _
example : tests check_06d3b005f081_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第二十六条（节选）　使用电梯运载装修材料、建筑垃圾以及易造成电梯损坏的家具、家用电器等物品的，应当遵守电梯使用规范，不得损坏电梯或者影响电梯安全运行。
条件下的义务与禁止
-/
def check_06d3b005f081_26 : Branch := ⟨.db, "使用电梯运载装修材料、建筑垃圾以及易造成电梯损坏的家具、家用电器等物品的", "", "遵守电梯使用规范", "损坏电梯或者影响电梯安全运行"⟩
theorem rule_06d3b005f081_26 (e) :
    evaluate check_06d3b005f081_26 e = .opposed ↔ Violated check_06d3b005f081_26 e :=
  conflict_iff _ _
example : tests check_06d3b005f081_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第二十九条（节选）　故障暂时难以排除的，应当告知电梯使用单位暂时停用电梯，并书面告知解决方案；
条件下的两项义务
-/
def check_06d3b005f081_29 : Branch := ⟨.dd, "故障暂时难以排除的", "", "告知电梯使用单位暂时停用电梯", "书面告知解决方案"⟩
theorem rule_06d3b005f081_29 (e) :
    evaluate check_06d3b005f081_29 e = .opposed ↔ Violated check_06d3b005f081_29 e :=
  conflict_iff _ _
example : tests check_06d3b005f081_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第三十四条（节选）　电梯检验、检测机构在检验、检测中发现电梯存在事故隐患的，应当书面告知电梯使用单位；
分句条件义务
-/
def check_06d3b005f081_34 : Branch := ⟨.d, "电梯检验、检测机构在检验、检测中发现电梯存在事故隐患的", "", "书面告知电梯使用单位", ""⟩
theorem rule_06d3b005f081_34 (e) :
    evaluate check_06d3b005f081_34 e = .opposed ↔ Violated check_06d3b005f081_34 e :=
  conflict_iff _ _
example : tests check_06d3b005f081_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
