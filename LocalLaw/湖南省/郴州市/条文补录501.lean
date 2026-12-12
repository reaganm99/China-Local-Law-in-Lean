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

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第二十六条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_a4f0c10d137c_26 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_a4f0c10d137c_26 (f : Key → Fact) :
    evaluate check_a4f0c10d137c_26 f = .opposed ↔ Opposed check_a4f0c10d137c_26 f :=
  opposed_iff _ _
example : probes check_a4f0c10d137c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第十六条（节选）　历史文化名城批准公布后，历史文化名城人民政府应当组织编制历史文化名城保护规划。
阶段义务
-/
def check_4b5aa0d8d87f_16 : Clause := .duty "历史文化名城批准公布后" "历史文化名城人民政府" "组织编制历史文化名城保护规划"
theorem rule_4b5aa0d8d87f_16 (f : Key → Fact) :
    evaluate check_4b5aa0d8d87f_16 f = .opposed ↔ Opposed check_4b5aa0d8d87f_16 f :=
  opposed_iff _ _
example : probes check_4b5aa0d8d87f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第六条（节选）　市、县（市、区）人民政府在实施新城区建设和旧城区改造时，应当将农贸市场作为公共服务设施一并规划、建设。
阶段义务
-/
def check_c4557adc36ee_6 : Clause := .duty "市、县（市、区）人民政府在实施新城区建设和旧城区改造时" "" "将农贸市场作为公共服务设施一并规划、建设"
theorem rule_c4557adc36ee_6 (f : Key → Fact) :
    evaluate check_c4557adc36ee_6 f = .opposed ↔ Opposed check_c4557adc36ee_6 f :=
  opposed_iff _ _
example : probes check_c4557adc36ee_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第十一条（节选）　城区新建住宅区配建的居家养老服务用房经验收合格后，建设单位应当按照国有土地使用权出让合同等约定移交街道办事处、乡镇人民政府。
阶段义务
-/
def check_422c45febc0c_11 : Clause := .duty "城区新建住宅区配建的居家养老服务用房经验收合格后" "建设单位" "按照国有土地使用权出让合同等约定移交街道办事处、乡镇人民政府"
theorem rule_422c45febc0c_11 (f : Key → Fact) :
    evaluate check_422c45febc0c_11 f = .opposed ↔ Opposed check_422c45febc0c_11 f :=
  opposed_iff _ _
example : probes check_422c45febc0c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第十四条（节选）　调整社会公共服务设施、城乡社区配套设施用途时，应当优先用于居家养老服务。
阶段义务
-/
def check_422c45febc0c_14 : Clause := .duty "调整社会公共服务设施、城乡社区配套设施用途时" "" "优先用于居家养老服务"
theorem rule_422c45febc0c_14 (f : Key → Fact) :
    evaluate check_422c45febc0c_14 f = .opposed ↔ Opposed check_422c45febc0c_14 f :=
  opposed_iff _ _
example : probes check_422c45febc0c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第十八条（节选）　白蚁危害在一定区域集中发生且影响房屋安全时，房产主管部门应当组织白蚁防治单位进行灭治。
阶段义务
-/
def check_f75dcba1fc6f_18 : Clause := .duty "白蚁危害在一定区域集中发生且影响房屋安全时" "房产主管部门" "组织白蚁防治单位进行灭治"
theorem rule_f75dcba1fc6f_18 (f : Key → Fact) :
    evaluate check_f75dcba1fc6f_18 f = .opposed ↔ Opposed check_f75dcba1fc6f_18 f :=
  opposed_iff _ _
example : probes check_f75dcba1fc6f_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《郴州市翠江保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b880b4b8c70d7
原文节选
第四条（节选）　翠江国土空间专项规划经市人民政府批准后，应当报市人民代表大会常务委员会备案并向社会公布。
阶段义务
-/
def check_9e0419f1ab68_4 : Clause := .duty "翠江国土空间专项规划经市人民政府批准后" "" "报市人民代表大会常务委员会备案并向社会公布"
theorem rule_9e0419f1ab68_4 (f : Key → Fact) :
    evaluate check_9e0419f1ab68_4 f = .opposed ↔ Opposed check_9e0419f1ab68_4 f :=
  opposed_iff _ _
example : probes check_9e0419f1ab68_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
