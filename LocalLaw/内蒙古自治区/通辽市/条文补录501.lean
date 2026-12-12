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

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第十条（节选）　各有关机关或者部门提出立法建议项目时，应当同时提出立法建议项目草案及其说明。
阶段义务
-/
def check_a8ecf7dec67f_10 : Clause := .duty "各有关机关或者部门提出立法建议项目时" "" "同时提出立法建议项目草案及其说明"
theorem rule_a8ecf7dec67f_10 (f : Key → Fact) :
    evaluate check_a8ecf7dec67f_10 f = .opposed ↔ Opposed check_a8ecf7dec67f_10 f :=
  opposed_iff _ _
example : probes check_a8ecf7dec67f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第二十九条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_a8ecf7dec67f_29 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_a8ecf7dec67f_29 (f : Key → Fact) :
    evaluate check_a8ecf7dec67f_29 f = .opposed ↔ Opposed check_a8ecf7dec67f_29 f :=
  opposed_iff _ _
example : probes check_a8ecf7dec67f_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570269897ae9
原文节选
第十一条（节选）　市、旗县级人民政府及其主管部门收到举报和投诉后，应当依法及时处理。
阶段义务
-/
def check_148dcd7dba67_11 : Clause := .duty "市、旗县级人民政府及其主管部门收到举报和投诉后" "" "依法及时处理"
theorem rule_148dcd7dba67_11 (f : Key → Fact) :
    evaluate check_148dcd7dba67_11 f = .opposed ↔ Opposed check_148dcd7dba67_11 f :=
  opposed_iff _ _
example : probes check_148dcd7dba67_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第九条（节选）　责任区和责任人确定后，应当书面告知责任人。
阶段义务
-/
def check_a49dbf7bc2f6_9 : Clause := .duty "责任区和责任人确定后" "" "书面告知责任人"
theorem rule_a49dbf7bc2f6_9 (f : Key → Fact) :
    evaluate check_a49dbf7bc2f6_9 f = .opposed ↔ Opposed check_a49dbf7bc2f6_9 f :=
  opposed_iff _ _
example : probes check_a49dbf7bc2f6_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第十五条（节选）　未经批准，任何组织和个人不得擅自挖掘城市道路。
批准或同意等前提
-/
def check_a49dbf7bc2f6_15 : Clause := .ban "未经批准" "任何组织和个人" "擅自挖掘城市道路"
theorem rule_a49dbf7bc2f6_15 (f : Key → Fact) :
    evaluate check_a49dbf7bc2f6_15 f = .opposed ↔ Opposed check_a49dbf7bc2f6_15 f :=
  opposed_iff _ _
example : probes check_a49dbf7bc2f6_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第二十五条（节选）　未经有关部门批准，不得擅自将已建成的停车场挪作他用。
批准或同意等前提
-/
def check_a49dbf7bc2f6_25 : Clause := .ban "未经有关部门批准" "" "擅自将已建成的停车场挪作他用"
theorem rule_a49dbf7bc2f6_25 (f : Key → Fact) :
    evaluate check_a49dbf7bc2f6_25 f = .opposed ↔ Opposed check_a49dbf7bc2f6_25 f :=
  opposed_iff _ _
example : probes check_a49dbf7bc2f6_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第三十四条（节选）　排水主管部门和生态环境主管部门在接到报告后，应当立即核查处理。
阶段义务
-/
def check_b81ffa0b4bf9_34 : Clause := .duty "排水主管部门和生态环境主管部门在接到报告后" "" "立即核查处理"
theorem rule_b81ffa0b4bf9_34 (f : Key → Fact) :
    evaluate check_b81ffa0b4bf9_34 f = .opposed ↔ Opposed check_b81ffa0b4bf9_34 f :=
  opposed_iff _ _
example : probes check_b81ffa0b4bf9_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市罕山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02
原文节选
第十条（节选）　未经批准，任何单位和个人不得进入核心区。
批准或同意等前提
-/
def check_8b0ce4593f62_10 : Clause := .ban "未经批准" "任何单位和个人" "进入核心区"
theorem rule_8b0ce4593f62_10 (f : Key → Fact) :
    evaluate check_8b0ce4593f62_10 f = .opposed ↔ Opposed check_8b0ce4593f62_10 f :=
  opposed_iff _ _
example : probes check_8b0ce4593f62_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《通辽市肉牛种源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b
原文节选
第十一条（节选）　销售、运输肉牛种源时，应当附具种畜禽场出具的种畜禽合格证明及系谱档案、动物卫生监督机构出具的检疫证明等。
阶段义务
-/
def check_0c2dd2b2e6f6_11 : Clause := .duty "销售、运输肉牛种源时" "" "附具种畜禽场出具的种畜禽合格证明及系谱档案、动物卫生监督机构出具的检疫证明等"
theorem rule_0c2dd2b2e6f6_11 (f : Key → Fact) :
    evaluate check_0c2dd2b2e6f6_11 f = .opposed ↔ Opposed check_0c2dd2b2e6f6_11 f :=
  opposed_iff _ _
example : probes check_0c2dd2b2e6f6_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
