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

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第四十九条（节选）　常务委员会会议审议地方性法规案时，常务委员会组成人员应当围绕地方性法规案提出审议意见。
阶段义务
-/
def check_b2cfa1cf6481_49 : Clause := .duty "常务委员会会议审议地方性法规案时" "常务委员会组成人员" "围绕地方性法规案提出审议意见"
theorem rule_b2cfa1cf6481_49 (f : Key → Fact) :
    evaluate check_b2cfa1cf6481_49 f = .opposed ↔ Opposed check_b2cfa1cf6481_49 f :=
  opposed_iff _ _
example : probes check_b2cfa1cf6481_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第二十三条（节选）　经监测噪声值超过规定限值时，应当立即减小音量或者停止使用音响器材。
阶段义务
-/
def check_2908e4d3bf54_23 : Clause := .duty "经监测噪声值超过规定限值时" "" "立即减小音量或者停止使用音响器材"
theorem rule_2908e4d3bf54_23 (f : Key → Fact) :
    evaluate check_2908e4d3bf54_23 f = .opposed ↔ Opposed check_2908e4d3bf54_23 f :=
  opposed_iff _ _
example : probes check_2908e4d3bf54_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第二十一条（节选）　乡规划在报送审批前，应当经乡人民代表大会审议。
阶段义务
-/
def check_f83da281729f_21 : Clause := .duty "乡规划在报送审批前" "" "经乡人民代表大会审议"
theorem rule_f83da281729f_21 (f : Key → Fact) :
    evaluate check_f83da281729f_21 f = .opposed ↔ Opposed check_f83da281729f_21 f :=
  opposed_iff _ _
example : probes check_f83da281729f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第二十三条（节选）　修改城市、镇总体规划或者制定新一轮近期建设规划前，组织编制机关应当先对城市、镇总体规划的实施情况进行评估。
阶段义务
-/
def check_f83da281729f_23 : Clause := .duty "修改城市、镇总体规划或者制定新一轮近期建设规划前" "组织编制机关" "先对城市、镇总体规划的实施情况进行评估"
theorem rule_f83da281729f_23 (f : Key → Fact) :
    evaluate check_f83da281729f_23 f = .opposed ↔ Opposed check_f83da281729f_23 f :=
  opposed_iff _ _
example : probes check_f83da281729f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市城市供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e3406da017e41945d170a65
原文节选
第六条（节选）　未经市、县人民政府批准，供热单位不得推迟供热或者提前停热。
批准或同意等前提
-/
def check_1231b0edbeaa_6 : Clause := .ban "未经市、县人民政府批准" "供热单位" "推迟供热或者提前停热"
theorem rule_1231b0edbeaa_6 (f : Key → Fact) :
    evaluate check_1231b0edbeaa_6 f = .opposed ↔ Opposed check_1231b0edbeaa_6 f :=
  opposed_iff _ _
example : probes check_1231b0edbeaa_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文节选
第十三条（节选）　市、县（区）人民政府及其相关部门组织实施老旧小区改造时，应当同步改善老旧小区消防安全条件。
阶段义务
-/
def check_c95a34ffa890_13 : Clause := .duty "市、县（区）人民政府及其相关部门组织实施老旧小区改造时" "" "同步改善老旧小区消防安全条件"
theorem rule_c95a34ffa890_13 (f : Key → Fact) :
    evaluate check_c95a34ffa890_13 f = .opposed ↔ Opposed check_c95a34ffa890_13 f :=
  opposed_iff _ _
example : probes check_c95a34ffa890_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第十四条（节选）　工程设施竣工后，建设单位应当及时组织清理施工便道、围堰、施工废弃物及其他阻水障碍物。
阶段义务
-/
def check_b1c99735ff53_14 : Clause := .duty "工程设施竣工后" "建设单位" "及时组织清理施工便道、围堰、施工废弃物及其他阻水障碍物"
theorem rule_b1c99735ff53_14 (f : Key → Fact) :
    evaluate check_b1c99735ff53_14 f = .opposed ↔ Opposed check_b1c99735ff53_14 f :=
  opposed_iff _ _
example : probes check_b1c99735ff53_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
