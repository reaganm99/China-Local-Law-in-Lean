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

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第十二条（节选）　市场监管、税务、海关、商务等有关部门应当共享市场主体年度报告有关信息，不得要求市场主体重复提交。
义务与禁止
-/
def check_b18b82cdcd80_12 : Branch := ⟨.db, "", "市场监管、税务、海关、商务等有关部门", "共享市场主体年度报告有关信息", "要求市场主体重复提交"⟩
theorem rule_b18b82cdcd80_12 (e) :
    evaluate check_b18b82cdcd80_12 e = .opposed ↔ Violated check_b18b82cdcd80_12 e :=
  conflict_iff _ _
example : tests check_b18b82cdcd80_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第十四条（节选）　已建成但未配建全民健身场地设施的，应当因地制宜予以补建。
分句条件义务
-/
def check_213cdfb1590b_14 : Branch := ⟨.d, "已建成但未配建全民健身场地设施的", "", "因地制宜予以补建", ""⟩
theorem rule_213cdfb1590b_14 (e) :
    evaluate check_213cdfb1590b_14 e = .opposed ↔ Violated check_213cdfb1590b_14 e :=
  conflict_iff _ _
example : tests check_213cdfb1590b_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第十五条（节选）　自然资源和规划部门在审查居民住宅区建设工程设计方案时，应当同步审查其体育场地设施工程的建设规划，并征求体育主管部门的意见。
条件下的两项义务
-/
def check_213cdfb1590b_15 : Branch := ⟨.dd, "自然资源和规划部门在审查居民住宅区建设工程设计方案时", "", "同步审查其体育场地设施工程的建设规划", "征求体育主管部门的意见"⟩
theorem rule_213cdfb1590b_15 (e) :
    evaluate check_213cdfb1590b_15 e = .opposed ↔ Violated check_213cdfb1590b_15 e :=
  conflict_iff _ _
example : tests check_213cdfb1590b_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第九条（节选）　设置在建筑二层以上的，应当配置电梯或者无障碍坡道等设施。
分句条件义务
-/
def check_7ba8c41acfe3_9 : Branch := ⟨.d, "设置在建筑二层以上的", "", "配置电梯或者无障碍坡道等设施", ""⟩
theorem rule_7ba8c41acfe3_9 (e) :
    evaluate check_7ba8c41acfe3_9 e = .opposed ↔ Violated check_7ba8c41acfe3_9 e :=
  conflict_iff _ _
example : tests check_7ba8c41acfe3_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第二十四条（节选）　医疗卫生机构设立养老机构的，应当依法登记，并向民政部门备案。
条件下的两项义务
-/
def check_7ba8c41acfe3_24 : Branch := ⟨.dd, "医疗卫生机构设立养老机构的", "", "依法登记", "向民政部门备案"⟩
theorem rule_7ba8c41acfe3_24 (e) :
    evaluate check_7ba8c41acfe3_24 e = .opposed ↔ Violated check_7ba8c41acfe3_24 e :=
  conflict_iff _ _
example : tests check_7ba8c41acfe3_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第十五条（节选）　提出立法计划项目建议的，应当报送项目建议书和地方性法规建议稿。
分句条件义务
-/
def check_d069e9d7b926_15 : Branch := ⟨.d, "提出立法计划项目建议的", "", "报送项目建议书和地方性法规建议稿", ""⟩
theorem rule_d069e9d7b926_15 (e) :
    evaluate check_d069e9d7b926_15 e = .opposed ↔ Violated check_d069e9d7b926_15 e :=
  conflict_iff _ _
example : tests check_d069e9d7b926_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第四十八条（节选）　涉及老年人、妇女、未成年人和残疾人等法律特殊保护群体权益的，应当专门听取有关群体和组织的意见。
分句条件义务
-/
def check_d069e9d7b926_48 : Branch := ⟨.d, "涉及老年人、妇女、未成年人和残疾人等法律特殊保护群体权益的", "", "专门听取有关群体和组织的意见", ""⟩
theorem rule_d069e9d7b926_48 (e) :
    evaluate check_d069e9d7b926_48 e = .opposed ↔ Violated check_d069e9d7b926_48 e :=
  conflict_iff _ _
example : tests check_d069e9d7b926_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第六十三条（节选）　作出解释前，应当征求法制工作委员会和有关专门委员会、常务委员会工作机构的意见。
分句条件义务
-/
def check_d069e9d7b926_63 : Branch := ⟨.d, "作出解释前", "", "征求法制工作委员会和有关专门委员会、常务委员会工作机构的意见", ""⟩
theorem rule_d069e9d7b926_63 (e) :
    evaluate check_d069e9d7b926_63 e = .opposed ↔ Violated check_d069e9d7b926_63 e :=
  conflict_iff _ _
example : tests check_d069e9d7b926_63 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第三十二条（节选）　不予调整的，应当书面说明理由。
分句条件义务
-/
def check_906544868dc1_32 : Branch := ⟨.d, "不予调整的", "", "书面说明理由", ""⟩
theorem rule_906544868dc1_32 (e) :
    evaluate check_906544868dc1_32 e = .opposed ↔ Violated check_906544868dc1_32 e :=
  conflict_iff _ _
example : tests check_906544868dc1_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第十七条（节选）　确实难以避让的，应当选择最有利于保护垛田的建设方案和施工工艺。
分句条件义务
-/
def check_3da8cfe813da_17 : Branch := ⟨.d, "确实难以避让的", "", "选择最有利于保护垛田的建设方案和施工工艺", ""⟩
theorem rule_3da8cfe813da_17 (e) :
    evaluate check_3da8cfe813da_17 e = .opposed ↔ Violated check_3da8cfe813da_17 e :=
  conflict_iff _ _
example : tests check_3da8cfe813da_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰州市市区烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a9935067f0a
原文节选
第十三条（节选）　村民委员会、居民委员会、物业服务人发现管理区域内违法燃放烟花爆竹的，应当及时进行劝阻；
分句条件义务
-/
def check_2141999e58a5_13 : Branch := ⟨.d, "村民委员会、居民委员会、物业服务人发现管理区域内违法燃放烟花爆竹的", "", "及时进行劝阻", ""⟩
theorem rule_2141999e58a5_13 (e) :
    evaluate check_2141999e58a5_13 e = .opposed ↔ Violated check_2141999e58a5_13 e :=
  conflict_iff _ _
example : tests check_2141999e58a5_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第十六条（节选）　劝阻、制止无效的，应当及时报告县级市（区）住房和城乡建设部门、相关行政管理部门。
分句条件义务
-/
def check_37e02e8eeca7_16 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时报告县级市（区）住房和城乡建设部门、相关行政管理部门", ""⟩
theorem rule_37e02e8eeca7_16 (e) :
    evaluate check_37e02e8eeca7_16 e = .opposed ↔ Violated check_37e02e8eeca7_16 e :=
  conflict_iff _ _
example : tests check_37e02e8eeca7_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第十八条（节选）　属于危险废物的，应当按照危险废物贮存、处置的相关规定进行贮存、处置。
分句条件义务
-/
def check_91529792f64c_18 : Branch := ⟨.d, "属于危险废物的", "", "按照危险废物贮存、处置的相关规定进行贮存、处置", ""⟩
theorem rule_91529792f64c_18 (e) :
    evaluate check_91529792f64c_18 e = .opposed ↔ Violated check_91529792f64c_18 e :=
  conflict_iff _ _
example : tests check_91529792f64c_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第八条（节选）　确需变更的，应当经过科学论证。
分句条件义务
-/
def check_60f694c8ea35_8 : Branch := ⟨.d, "确需变更的", "", "经过科学论证", ""⟩
theorem rule_60f694c8ea35_8 (e) :
    evaluate check_60f694c8ea35_8 e = .opposed ↔ Violated check_60f694c8ea35_8 e :=
  conflict_iff _ _
example : tests check_60f694c8ea35_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第十五条（节选）　居住区建设工程项目附属绿化工程开工前，建设单位应当在居住区的显著位置公示绿地规划平面图；
分句条件义务
-/
def check_737f61e9ffd7_15 : Branch := ⟨.d, "居住区建设工程项目附属绿化工程开工前", "建设单位", "在居住区的显著位置公示绿地规划平面图", ""⟩
theorem rule_737f61e9ffd7_15 (e) :
    evaluate check_737f61e9ffd7_15 e = .opposed ↔ Violated check_737f61e9ffd7_15 e :=
  conflict_iff _ _
example : tests check_737f61e9ffd7_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第二十六条（节选）　绿化保护和管理责任单位应当及时处置因修剪、移植、砍伐等产生的绿化废弃物，不得随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧。
义务与禁止
-/
def check_737f61e9ffd7_26 : Branch := ⟨.db, "", "绿化保护和管理责任单位", "及时处置因修剪、移植、砍伐等产生的绿化废弃物", "随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧"⟩
theorem rule_737f61e9ffd7_26 (e) :
    evaluate check_737f61e9ffd7_26 e = .opposed ↔ Violated check_737f61e9ffd7_26 e :=
  conflict_iff _ _
example : tests check_737f61e9ffd7_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第二十八条（节选）　劝阻、制止无效的，应当及时报告绿化行政主管部门依法处理。
分句条件义务
-/
def check_737f61e9ffd7_28 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时报告绿化行政主管部门依法处理", ""⟩
theorem rule_737f61e9ffd7_28 (e) :
    evaluate check_737f61e9ffd7_28 e = .opposed ↔ Violated check_737f61e9ffd7_28 e :=
  conflict_iff _ _
example : tests check_737f61e9ffd7_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第二十九条（节选）　劝阻、制止无效的，应当及时报告所在地城市管理部门依法处理。
分句条件义务
-/
def check_737f61e9ffd7_29 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时报告所在地城市管理部门依法处理", ""⟩
theorem rule_737f61e9ffd7_29 (e) :
    evaluate check_737f61e9ffd7_29 e = .opposed ↔ Violated check_737f61e9ffd7_29 e :=
  conflict_iff _ _
example : tests check_737f61e9ffd7_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第三十一条（节选）　经批准临时占用绿地的，占用单位或者个人应当按照省、市有关规定向园林绿化行政主管部门缴纳相关费用；
分句条件义务
-/
def check_737f61e9ffd7_31 : Branch := ⟨.d, "经批准临时占用绿地的", "占用单位或者个人", "按照省、市有关规定向园林绿化行政主管部门缴纳相关费用", ""⟩
theorem rule_737f61e9ffd7_31 (e) :
    evaluate check_737f61e9ffd7_31 e = .opposed ↔ Violated check_737f61e9ffd7_31 e :=
  conflict_iff _ _
example : tests check_737f61e9ffd7_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
