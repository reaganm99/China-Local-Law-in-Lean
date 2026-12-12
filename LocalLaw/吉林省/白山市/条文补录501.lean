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

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第二十条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当由秘书长协调并向主任会议报告。
阶段义务
-/
def check_443cceb2e3e1_20 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "由秘书长协调并向主任会议报告"
theorem rule_443cceb2e3e1_20 (f : Key → Fact) :
    evaluate check_443cceb2e3e1_20 f = .opposed ↔ Opposed check_443cceb2e3e1_20 f :=
  opposed_iff _ _
example : probes check_443cceb2e3e1_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第三十六条（节选）　立法规划和年度立法计划确定前，应当征求省人民代表大会常务委员会法制工作机构的意见。
阶段义务
-/
def check_443cceb2e3e1_36 : Clause := .duty "立法规划和年度立法计划确定前" "" "征求省人民代表大会常务委员会法制工作机构的意见"
theorem rule_443cceb2e3e1_36 (f : Key → Fact) :
    evaluate check_443cceb2e3e1_36 f = .opposed ↔ Opposed check_443cceb2e3e1_36 f :=
  opposed_iff _ _
example : probes check_443cceb2e3e1_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第十条（节选）　涉及城市公共供水设施的建设工程开工前，建设单位或者施工单位应当向城市公共供水企业查明地下供水管网情况。
阶段义务
-/
def check_7c72b167ed04_10 : Clause := .duty "涉及城市公共供水设施的建设工程开工前" "建设单位或者施工单位" "向城市公共供水企业查明地下供水管网情况"
theorem rule_7c72b167ed04_10 (f : Key → Fact) :
    evaluate check_7c72b167ed04_10 f = .opposed ↔ Opposed check_7c72b167ed04_10 f :=
  opposed_iff _ _
example : probes check_7c72b167ed04_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
原文节选
第四条（节选）　城市建筑外立面风貌标准实施前，各相关部门应当依照国家和省有关规定执行。
阶段义务
-/
def check_d2c355d8f302_4 : Clause := .duty "城市建筑外立面风貌标准实施前" "各相关部门" "依照国家和省有关规定执行"
theorem rule_d2c355d8f302_4 (f : Key → Fact) :
    evaluate check_d2c355d8f302_4 f = .opposed ↔ Opposed check_d2c355d8f302_4 f :=
  opposed_iff _ _
example : probes check_d2c355d8f302_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文节选
第十五条（节选）　相关行政执法部门接到投诉举报后，应当及时依法处理。
阶段义务
-/
def check_807655db570e_15 : Clause := .duty "相关行政执法部门接到投诉举报后" "" "及时依法处理"
theorem rule_807655db570e_15 (f : Key → Fact) :
    evaluate check_807655db570e_15 f = .opposed ↔ Opposed check_807655db570e_15 f :=
  opposed_iff _ _
example : probes check_807655db570e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
