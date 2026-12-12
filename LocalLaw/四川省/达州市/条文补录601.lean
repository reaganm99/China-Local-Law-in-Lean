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

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第十三条（节选）　在制定立法规划时，应当与四川省人民代表大会常务委员会立法规划相衔接。
分句条件义务
-/
def check_3ff67212623f_13 : Branch := ⟨.d, "在制定立法规划时", "", "与四川省人民代表大会常务委员会立法规划相衔接", ""⟩
theorem rule_3ff67212623f_13 (e) :
    evaluate check_3ff67212623f_13 e = .opposed ↔ Violated check_3ff67212623f_13 e :=
  conflict_iff _ _
example : tests check_3ff67212623f_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第二十六条（节选）　公用企事业单位不得将工程规划审批和施工审批作为供水、供电、供气和通信报装的前置条件，不得设置与技术规范无关的非必要前置条件。
两项禁止
-/
def check_3940ffaaecd4_26 : Branch := ⟨.bb, "", "公用企事业单位", "将工程规划审批和施工审批作为供水、供电、供气和通信报装的前置条件", "设置与技术规范无关的非必要前置条件"⟩
theorem rule_3940ffaaecd4_26 (e) :
    evaluate check_3940ffaaecd4_26 e = .opposed ↔ Violated check_3940ffaaecd4_26 e :=
  conflict_iff _ _
example : tests check_3940ffaaecd4_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第十一条（节选）　新建、改建或者扩建城市道路时，应当按照规划建设城市公共汽车客运设施；
分句条件义务
-/
def check_a1349aab887a_11 : Branch := ⟨.d, "新建、改建或者扩建城市道路时", "", "按照规划建设城市公共汽车客运设施", ""⟩
theorem rule_a1349aab887a_11 (e) :
    evaluate check_a1349aab887a_11 e = .opposed ↔ Violated check_a1349aab887a_11 e :=
  conflict_iff _ _
example : tests check_a1349aab887a_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第十一条（节选）　确需变更的，应当按照原审批程序报送审批。
分句条件义务
-/
def check_0938bb995836_11 : Branch := ⟨.d, "确需变更的", "", "按照原审批程序报送审批", ""⟩
theorem rule_0938bb995836_11 (e) :
    evaluate check_0938bb995836_11 e = .opposed ↔ Violated check_0938bb995836_11 e :=
  conflict_iff _ _
example : tests check_0938bb995836_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第十七条（节选）　不听劝导的，应当及时报告有关部门，并配合有关部门处理。
条件下的两项义务
-/
def check_18b744163704_17 : Branch := ⟨.dd, "不听劝导的", "", "及时报告有关部门", "配合有关部门处理"⟩
theorem rule_18b744163704_17 (e) :
    evaluate check_18b744163704_17 e = .opposed ↔ Violated check_18b744163704_17 e :=
  conflict_iff _ _
example : tests check_18b744163704_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第十三条（节选）　发现违法建设行为的，应当采取合理措施劝阻、制止，并在二十四小时内向查处机关报告。
条件下的两项义务
-/
def check_6ac9d1651f08_13 : Branch := ⟨.dd, "发现违法建设行为的", "", "采取合理措施劝阻、制止", "在二十四小时内向查处机关报告"⟩
theorem rule_6ac9d1651f08_13 (e) :
    evaluate check_6ac9d1651f08_13 e = .opposed ↔ Violated check_6ac9d1651f08_13 e :=
  conflict_iff _ _
example : tests check_6ac9d1651f08_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第十六条（节选）　村（居）民委员会等组织在本片区区域内发现违法建设的，应当予以劝阻，并及时报告查处机关。
条件下的两项义务
-/
def check_6ac9d1651f08_16 : Branch := ⟨.dd, "村（居）民委员会等组织在本片区区域内发现违法建设的", "", "予以劝阻", "及时报告查处机关"⟩
theorem rule_6ac9d1651f08_16 (e) :
    evaluate check_6ac9d1651f08_16 e = .opposed ↔ Violated check_6ac9d1651f08_16 e :=
  conflict_iff _ _
example : tests check_6ac9d1651f08_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文节选
第十四条（节选）　采摘木本野生药用植物果实和嫩芽的，不得破坏木质部分；
分句条件禁止
-/
def check_545de03d9714_14 : Branch := ⟨.b, "采摘木本野生药用植物果实和嫩芽的", "", "破坏木质部分", ""⟩
theorem rule_545de03d9714_14 (e) :
    evaluate check_545de03d9714_14 e = .opposed ↔ Violated check_545de03d9714_14 e :=
  conflict_iff _ _
example : tests check_545de03d9714_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第十六条（节选）　保护区内有道路交通穿越的，应当建设防撞护栏、事故导流槽和应急池等设施；
分句条件义务
-/
def check_2e4ec1da35e5_16 : Branch := ⟨.d, "保护区内有道路交通穿越的", "", "建设防撞护栏、事故导流槽和应急池等设施", ""⟩
theorem rule_2e4ec1da35e5_16 (e) :
    evaluate check_2e4ec1da35e5_16 e = .opposed ↔ Violated check_2e4ec1da35e5_16 e :=
  conflict_iff _ _
example : tests check_2e4ec1da35e5_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第二十三条（节选）　导致供水停止的，应当启动供水保障预案；
分句条件义务
-/
def check_2e4ec1da35e5_23 : Branch := ⟨.d, "导致供水停止的", "", "启动供水保障预案", ""⟩
theorem rule_2e4ec1da35e5_23 (e) :
    evaluate check_2e4ec1da35e5_23 e = .opposed ↔ Violated check_2e4ec1da35e5_23 e :=
  conflict_iff _ _
example : tests check_2e4ec1da35e5_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
