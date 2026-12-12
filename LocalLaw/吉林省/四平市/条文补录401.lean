import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第十五条（节选）　未列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_3315e9bdf69c_15 : Clause := .duty "未列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_3315e9bdf69c_15 (f : Key → Fact) :
    evaluate check_3315e9bdf69c_15 f = .opposed ↔ Opposed check_3315e9bdf69c_15 f :=
  opposed_iff _ _
example : probes check_3315e9bdf69c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第二十五条（节选）　对有关的专门委员会审议意见没有采纳的，应当向其反馈。
条件义务
-/
def check_3315e9bdf69c_25 : Clause := .duty "对有关的专门委员会审议意见没有采纳的" "" "向其反馈"
theorem rule_3315e9bdf69c_25 (f : Key → Fact) :
    evaluate check_3315e9bdf69c_25 f = .opposed ↔ Opposed check_3315e9bdf69c_25 f :=
  opposed_iff _ _
example : probes check_3315e9bdf69c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第三十九条（节选）　地方性法规明确要求有关行政机关对专门事项作出具体实施办法的，有关行政机关应当按照规定期限作出规定。
条件义务
-/
def check_3315e9bdf69c_39 : Clause := .duty "地方性法规明确要求有关行政机关对专门事项作出具体实施办法的" "有关行政机关" "按照规定期限作出规定"
theorem rule_3315e9bdf69c_39 (f : Key → Fact) :
    evaluate check_3315e9bdf69c_39 f = .opposed ↔ Opposed check_3315e9bdf69c_39 f :=
  opposed_iff _ _
example : probes check_3315e9bdf69c_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第四十一条（节选）　地方性法规实施满一年的，有关机关、组织应当向常务委员会报告地方性法规的实施情况。
条件义务
-/
def check_3315e9bdf69c_41 : Clause := .duty "地方性法规实施满一年的" "有关机关、组织" "向常务委员会报告地方性法规的实施情况"
theorem rule_3315e9bdf69c_41 (f : Key → Fact) :
    evaluate check_3315e9bdf69c_41 f = .opposed ↔ Opposed check_3315e9bdf69c_41 f :=
  opposed_iff _ _
example : probes check_3315e9bdf69c_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市农田水网条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601636452174a
原文节选
第五条（节选）　造成农田水网损毁的，应当及时修复或者采取其他有效替代措施。
条件义务
-/
def check_ce6e5b1b7f3e_5 : Clause := .duty "造成农田水网损毁的" "" "及时修复或者采取其他有效替代措施"
theorem rule_ce6e5b1b7f3e_5 (f : Key → Fact) :
    evaluate check_ce6e5b1b7f3e_5 f = .opposed ↔ Opposed check_ce6e5b1b7f3e_5 f :=
  opposed_iff _ _
example : probes check_ce6e5b1b7f3e_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市城乡规划监察条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad
原文节选
第十条（节选）　建设单位或者个人未依法办理建设工程规划许可证的，住房和城乡建设主管部门不得为其办理施工许可证。
条件禁止
-/
def check_238cbec332b4_10 : Clause := .ban "建设单位或者个人未依法办理建设工程规划许可证的" "住房和城乡建设主管部门" "为其办理施工许可证"
theorem rule_238cbec332b4_10 (f : Key → Fact) :
    evaluate check_238cbec332b4_10 f = .opposed ↔ Opposed check_238cbec332b4_10 f :=
  opposed_iff _ _
example : probes check_238cbec332b4_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四平市城乡规划监察条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad
原文节选
第十三条（节选）　市自然资源部门发现涉嫌违法建设、违法建筑或者接到有关部门、单位举报的，应当进行调查核实。
条件义务
-/
def check_238cbec332b4_13 : Clause := .duty "市自然资源部门发现涉嫌违法建设、违法建筑或者接到有关部门、单位举报的" "" "进行调查核实"
theorem rule_238cbec332b4_13 (f : Key → Fact) :
    evaluate check_238cbec332b4_13 f = .opposed ↔ Opposed check_238cbec332b4_13 f :=
  opposed_iff _ _
example : probes check_238cbec332b4_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第十一条（节选）　供热工程和设施未经验收或者验收不合格的，不得接入城市集中供热管网。
条件禁止
-/
def check_efd72403a056_11 : Clause := .ban "供热工程和设施未经验收或者验收不合格的" "" "接入城市集中供热管网"
theorem rule_efd72403a056_11 (f : Key → Fact) :
    evaluate check_efd72403a056_11 f = .opposed ↔ Opposed check_efd72403a056_11 f :=
  opposed_iff _ _
example : probes check_efd72403a056_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第十三条（节选）　因调整供热起止期致使热经营企业超期供热的，市、县（市）人民政府应当给予热经营企业适当补偿。
条件义务
-/
def check_efd72403a056_13 : Clause := .duty "因调整供热起止期致使热经营企业超期供热的" "市、县（市）人民政府" "给予热经营企业适当补偿"
theorem rule_efd72403a056_13 (f : Key → Fact) :
    evaluate check_efd72403a056_13 f = .opposed ↔ Opposed check_efd72403a056_13 f :=
  opposed_iff _ _
example : probes check_efd72403a056_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第二十二条（节选）　热用户要求停止供热的，应当到热经营企业办理停止供热手续。
条件义务
-/
def check_efd72403a056_22 : Clause := .duty "热用户要求停止供热的" "" "到热经营企业办理停止供热手续"
theorem rule_efd72403a056_22 (f : Key → Fact) :
    evaluate check_efd72403a056_22 f = .opposed ↔ Opposed check_efd72403a056_22 f :=
  opposed_iff _ _
example : probes check_efd72403a056_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市城市环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017739699ac95a92
原文节选
第九条（节选）　单位、个人应当将房屋装修装饰过程中产生的建筑垃圾单独收集，并堆放至区环境卫生主管部门指定的地点。
并列义务
-/
def check_9322af48ef0a_9 : Clause := .both "单位、个人" "将房屋装修装饰过程中产生的建筑垃圾单独收集" "堆放至区环境卫生主管部门指定的地点"
theorem rule_9322af48ef0a_9 (f : Key → Fact) :
    evaluate check_9322af48ef0a_9 f = .opposed ↔ Opposed check_9322af48ef0a_9 f :=
  opposed_iff _ _
example : probes check_9322af48ef0a_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四平市城市环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017739699ac95a92
原文节选
第十二条（节选）　单位、个人在维修、抢修等施工或者接卸水体过程中造成城市道路大面积结冰的，应当及时进行清理。
条件义务
-/
def check_9322af48ef0a_12 : Clause := .duty "单位、个人在维修、抢修等施工或者接卸水体过程中造成城市道路大面积结冰的" "" "及时进行清理"
theorem rule_9322af48ef0a_12 (f : Key → Fact) :
    evaluate check_9322af48ef0a_12 f = .opposed ↔ Opposed check_9322af48ef0a_12 f :=
  opposed_iff _ _
example : probes check_9322af48ef0a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第十三条（节选）　城市高架道路等市政公用设施具备立体绿化条件的，应当实行立体绿化。
条件义务
-/
def check_3161adc50523_13 : Clause := .duty "城市高架道路等市政公用设施具备立体绿化条件的" "" "实行立体绿化"
theorem rule_3161adc50523_13 (f : Key → Fact) :
    evaluate check_3161adc50523_13 f = .opposed ↔ Opposed check_3161adc50523_13 f :=
  opposed_iff _ _
example : probes check_3161adc50523_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市小广告发布管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410a6ba7748ec
原文节选
第九条（节选）　违法行为人接受处理的，城市管理行政执法部门应当及时通知电信部门予以恢复使用。
条件义务
-/
def check_c4fd5cca57f8_9 : Clause := .duty "违法行为人接受处理的" "城市管理行政执法部门" "及时通知电信部门予以恢复使用"
theorem rule_c4fd5cca57f8_9 (f : Key → Fact) :
    evaluate check_c4fd5cca57f8_9 f = .opposed ↔ Opposed check_c4fd5cca57f8_9 f :=
  opposed_iff _ _
example : probes check_c4fd5cca57f8_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文节选
第七条（节选）　确需移动位置、扩大面积、延长时间的，应当提前申请变更许可。
条件义务
-/
def check_8fee130c769f_7 : Clause := .duty "确需移动位置、扩大面积、延长时间的" "" "提前申请变更许可"
theorem rule_8fee130c769f_7 (f : Key → Fact) :
    evaluate check_8fee130c769f_7 f = .opposed ↔ Opposed check_8fee130c769f_7 f :=
  opposed_iff _ _
example : probes check_8fee130c769f_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文节选
第十条（节选）　没有业主委员会或者物业服务企业的，应当提前报所在社区同意。
条件义务
-/
def check_8fee130c769f_10 : Clause := .duty "没有业主委员会或者物业服务企业的" "" "提前报所在社区同意"
theorem rule_8fee130c769f_10 (f : Key → Fact) :
    evaluate check_8fee130c769f_10 f = .opposed ↔ Opposed check_8fee130c769f_10 f :=
  opposed_iff _ _
example : probes check_8fee130c769f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文节选
第十三条（节选）　因挖掘施工需要封闭城市道路的，公安机关交通管理部门应当在挖掘施工前三个工作日内发布通告。
条件义务
-/
def check_8fee130c769f_13 : Clause := .duty "因挖掘施工需要封闭城市道路的" "公安机关交通管理部门" "在挖掘施工前三个工作日内发布通告"
theorem rule_8fee130c769f_13 (f : Key → Fact) :
    evaluate check_8fee130c769f_13 f = .opposed ↔ Opposed check_8fee130c769f_13 f :=
  opposed_iff _ _
example : probes check_8fee130c769f_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文节选
第十四条（节选）　因挖掘施工需要调整城市公共汽车运行路线或者站点的，住房和城乡建设部门应当在作出城市道路挖掘许可决定前告知交通运输部门。
条件义务
-/
def check_8fee130c769f_14 : Clause := .duty "因挖掘施工需要调整城市公共汽车运行路线或者站点的" "住房和城乡建设部门" "在作出城市道路挖掘许可决定前告知交通运输部门"
theorem rule_8fee130c769f_14 (f : Key → Fact) :
    evaluate check_8fee130c769f_14 f = .opposed ↔ Opposed check_8fee130c769f_14 f :=
  opposed_iff _ _
example : probes check_8fee130c769f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文节选
第十七条（节选）　因紧急抢修管线或者在当年十一月一日至翌年四月十五日期间挖掘而不能一次性修复的，应当及时进行第二次修复。
条件义务
-/
def check_8fee130c769f_17 : Clause := .duty "因紧急抢修管线或者在当年十一月一日至翌年四月十五日期间挖掘而不能一次性修复的" "" "及时进行第二次修复"
theorem rule_8fee130c769f_17 (f : Key → Fact) :
    evaluate check_8fee130c769f_17 f = .opposed ↔ Opposed check_8fee130c769f_17 f :=
  opposed_iff _ _
example : probes check_8fee130c769f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175e7d2b25595
原文节选
第十二条（节选）　因建设项目确需迁建、改建、拆除原有设施的，应当承担所需费用并补偿损失。
条件义务
-/
def check_88d1553d1381_12 : Clause := .duty "因建设项目确需迁建、改建、拆除原有设施的" "" "承担所需费用并补偿损失"
theorem rule_88d1553d1381_12 (f : Key → Fact) :
    evaluate check_88d1553d1381_12 f = .opposed ↔ Opposed check_88d1553d1381_12 f :=
  opposed_iff _ _
example : probes check_88d1553d1381_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175e7d2b25595
原文节选
第十五条（节选）　从事旅游、文化、体育项目的，应当采取有效的安全防护和环境保护措施。
条件义务
-/
def check_88d1553d1381_15 : Clause := .duty "从事旅游、文化、体育项目的" "" "采取有效的安全防护和环境保护措施"
theorem rule_88d1553d1381_15 (f : Key → Fact) :
    evaluate check_88d1553d1381_15 f = .opposed ↔ Opposed check_88d1553d1381_15 f :=
  opposed_iff _ _
example : probes check_88d1553d1381_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第三十五条（节选）　单位和个人应当配合爱国卫生监督员的监督检查，并对监督检查发现问题依法进行整改。
并列义务
-/
def check_c2289e226f3f_35 : Clause := .both "单位和个人" "配合爱国卫生监督员的监督检查" "对监督检查发现问题依法进行整改"
theorem rule_c2289e226f3f_35 (f : Key → Fact) :
    evaluate check_c2289e226f3f_35 f = .opposed ↔ Opposed check_c2289e226f3f_35 f :=
  opposed_iff _ _
example : probes check_c2289e226f3f_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四平市网络信息发布规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410a0583d4810
原文节选
第八条（节选）　网信、公安等部门发现网络信息发布平台传输的信息属于本规定第五条规定违法网络信息的，应当依职权要求其采取停止传输、消除等处置措施。
条件义务
-/
def check_2241d44201ff_8 : Clause := .duty "网信、公安等部门发现网络信息发布平台传输的信息属于本规定第五条规定违法网络信息的" "" "依职权要求其采取停止传输、消除等处置措施"
theorem rule_2241d44201ff_8 (f : Key → Fact) :
    evaluate check_2241d44201ff_8 f = .opposed ↔ Opposed check_2241d44201ff_8 f :=
  opposed_iff _ _
example : probes check_2241d44201ff_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市网络信息发布规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410a0583d4810
原文节选
第十四条（节选）　网络信息发布平台不属于本规定管辖的，应当及时移送有管辖权的部门依法予以处理。
条件义务
-/
def check_2241d44201ff_14 : Clause := .duty "网络信息发布平台不属于本规定管辖的" "" "及时移送有管辖权的部门依法予以处理"
theorem rule_2241d44201ff_14 (f : Key → Fact) :
    evaluate check_2241d44201ff_14 f = .opposed ↔ Opposed check_2241d44201ff_14 f :=
  opposed_iff _ _
example : probes check_2241d44201ff_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四平市黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666f2aff80354
原文节选
第十三条（节选）　建设项目占用黑土地的，应当按照规定的标准对耕作层的土壤进行剥离。
条件义务
-/
def check_fb7463be5e37_13 : Clause := .duty "建设项目占用黑土地的" "" "按照规定的标准对耕作层的土壤进行剥离"
theorem rule_fb7463be5e37_13 (f : Key → Fact) :
    evaluate check_fb7463be5e37_13 f = .opposed ↔ Opposed check_fb7463be5e37_13 f :=
  opposed_iff _ _
example : probes check_fb7463be5e37_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
