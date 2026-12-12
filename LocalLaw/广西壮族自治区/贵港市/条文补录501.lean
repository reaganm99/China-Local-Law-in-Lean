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

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第二十八条（节选）　活动结束后，应当及时清除临时环境卫生设施及废弃物。
阶段义务
-/
def check_cb7414ef6d48_28 : Clause := .duty "活动结束后" "" "及时清除临时环境卫生设施及废弃物"
theorem rule_cb7414ef6d48_28 (f : Key → Fact) :
    evaluate check_cb7414ef6d48_28 f = .opposed ↔ Opposed check_cb7414ef6d48_28 f :=
  opposed_iff _ _
example : probes check_cb7414ef6d48_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第十条（节选）　城市道路建设单位在编制新建、改建、扩建城市道路设计文件时，应当征求住房建设、自然资源、城市管理、公安、交通运输、生态环境、水利、应急、供水、排水、供电、燃气、通信等相关单位和公众的意见。
阶段义务
-/
def check_64044345efd6_10 : Clause := .duty "城市道路建设单位在编制新建、改建、扩建城市道路设计文件时" "" "征求住房建设、自然资源、城市管理、公安、交通运输、生态环境、水利、应急、供水、排水、供电、燃气、通信等相关单位和公众的意见"
theorem rule_64044345efd6_10 (f : Key → Fact) :
    evaluate check_64044345efd6_10 f = .opposed ↔ Opposed check_64044345efd6_10 f :=
  opposed_iff _ _
example : probes check_64044345efd6_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第十二条（节选）　城市道路建设工程竣工后，建设单位应当组织勘察、设计、施工、工程监理等有关单位进行竣工验收。
阶段义务
-/
def check_64044345efd6_12 : Clause := .duty "城市道路建设工程竣工后" "建设单位" "组织勘察、设计、施工、工程监理等有关单位进行竣工验收"
theorem rule_64044345efd6_12 (f : Key → Fact) :
    evaluate check_64044345efd6_12 f = .opposed ↔ Opposed check_64044345efd6_12 f :=
  opposed_iff _ _
example : probes check_64044345efd6_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第三十三条（节选）　城市道路行政主管部门和公安机关交通管理部门接到通知后，应当派人前往监督、指导。
阶段义务
-/
def check_64044345efd6_33 : Clause := .duty "城市道路行政主管部门和公安机关交通管理部门接到通知后" "" "派人前往监督、指导"
theorem rule_64044345efd6_33 (f : Key → Fact) :
    evaluate check_64044345efd6_33 f = .opposed ↔ Opposed check_64044345efd6_33 f :=
  opposed_iff _ _
example : probes check_64044345efd6_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第九条（节选）　县人民政府在批准鹏山保护专项规划前，应当提请县人民代表大会常务委员会审议。
阶段义务
-/
def check_9010004980d3_9 : Clause := .duty "县人民政府在批准鹏山保护专项规划前" "" "提请县人民代表大会常务委员会审议"
theorem rule_9010004980d3_9 (f : Key → Fact) :
    evaluate check_9010004980d3_9 f = .opposed ↔ Opposed check_9010004980d3_9 f :=
  opposed_iff _ _
example : probes check_9010004980d3_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
