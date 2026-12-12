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

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第三十条（节选）　未经许可，不得开展犬只养殖、诊疗活动。
批准或同意等前提
-/
def check_9dc1ad2a1490_30 : Clause := .ban "未经许可" "" "开展犬只养殖、诊疗活动"
theorem rule_9dc1ad2a1490_30 (f : Key → Fact) :
    evaluate check_9dc1ad2a1490_30 f = .opposed ↔ Opposed check_9dc1ad2a1490_30 f :=
  opposed_iff _ _
example : probes check_9dc1ad2a1490_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第二十二条（节选）　法规案在提请市人民代表大会或者其常务委员会初次审议前，应当做好重大问题不同意见的协调工作。
阶段义务
-/
def check_ff67299ea24b_22 : Clause := .duty "法规案在提请市人民代表大会或者其常务委员会初次审议前" "" "做好重大问题不同意见的协调工作"
theorem rule_ff67299ea24b_22 (f : Key → Fact) :
    evaluate check_ff67299ea24b_22 f = .opposed ↔ Opposed check_ff67299ea24b_22 f :=
  opposed_iff _ _
example : probes check_ff67299ea24b_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第十三条（节选）　建设单位建设照明设施前，应当征求所在地城市照明主管部门的意见。
阶段义务
-/
def check_d4a65dce4aa6_13 : Clause := .duty "建设单位建设照明设施前" "" "征求所在地城市照明主管部门的意见"
theorem rule_d4a65dce4aa6_13 (f : Key → Fact) :
    evaluate check_d4a65dce4aa6_13 f = .opposed ↔ Opposed check_d4a65dce4aa6_13 f :=
  opposed_iff _ _
example : probes check_d4a65dce4aa6_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第四十四条（节选）　县（区）生活垃圾分类管理部门接到未按照规定分类收集、分类运输、分类处理生活垃圾的报告后，应当及时依法处理。
阶段义务
-/
def check_49cfae28f287_44 : Clause := .duty "县（区）生活垃圾分类管理部门接到未按照规定分类收集、分类运输、分类处理生活垃圾的报告后" "" "及时依法处理"
theorem rule_49cfae28f287_44 (f : Key → Fact) :
    evaluate check_49cfae28f287_44 f = .opposed ↔ Opposed check_49cfae28f287_44 f :=
  opposed_iff _ _
example : probes check_49cfae28f287_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第二十五条（节选）　电梯检验、检测机构首次开展业务前，应当书面告知市人民政府市场监督管理部门。
阶段义务
-/
def check_c8d1b7493e21_25 : Clause := .duty "电梯检验、检测机构首次开展业务前" "" "书面告知市人民政府市场监督管理部门"
theorem rule_c8d1b7493e21_25 (f : Key → Fact) :
    evaluate check_c8d1b7493e21_25 f = .opposed ↔ Opposed check_c8d1b7493e21_25 f :=
  opposed_iff _ _
example : probes check_c8d1b7493e21_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
