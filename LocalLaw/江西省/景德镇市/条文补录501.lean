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

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第十四条（节选）　有关主管部门在制定城市道路年度建设、改造、维修计划时，应当提前以书面形式告知地下管线管理机构和地下管线权属单位。
阶段义务
-/
def check_cb9c55c4cc90_14 : Clause := .duty "有关主管部门在制定城市道路年度建设、改造、维修计划时" "" "提前以书面形式告知地下管线管理机构和地下管线权属单位"
theorem rule_cb9c55c4cc90_14 (f : Key → Fact) :
    evaluate check_cb9c55c4cc90_14 f = .opposed ↔ Opposed check_cb9c55c4cc90_14 f :=
  opposed_iff _ _
example : probes check_cb9c55c4cc90_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第三十六条（节选）　地下管线入廊前，地下管线权属单位应当依法向综合管廊运营单位及县级以上人民政府住房和城乡建设主管部门办理入廊手续。
阶段义务
-/
def check_cb9c55c4cc90_36 : Clause := .duty "地下管线入廊前" "地下管线权属单位" "依法向综合管廊运营单位及县级以上人民政府住房和城乡建设主管部门办理入廊手续"
theorem rule_cb9c55c4cc90_36 (f : Key → Fact) :
    evaluate check_cb9c55c4cc90_36 f = .opposed ↔ Opposed check_cb9c55c4cc90_36 f :=
  opposed_iff _ _
example : probes check_cb9c55c4cc90_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第二十二条（节选）　在城市山体修复治理过程中，应当防止对修复治理区域周边的生态环境造成新的破坏。
阶段义务
-/
def check_01a0ac92ed24_22 : Clause := .duty "在城市山体修复治理过程中" "" "防止对修复治理区域周边的生态环境造成新的破坏"
theorem rule_01a0ac92ed24_22 (f : Key → Fact) :
    evaluate check_01a0ac92ed24_22 f = .opposed ↔ Opposed check_01a0ac92ed24_22 f :=
  opposed_iff _ _
example : probes check_01a0ac92ed24_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第三十一条（节选）　专门委员会之间或者专门委员会与常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向常务委员会主任会议报告。
阶段义务
-/
def check_f5c889cb55a4_31 : Clause := .duty "专门委员会之间或者专门委员会与常务委员会工作机构之间对法规草案的重要问题意见不一致时" "" "向常务委员会主任会议报告"
theorem rule_f5c889cb55a4_31 (f : Key → Fact) :
    evaluate check_f5c889cb55a4_31 f = .opposed ↔ Opposed check_f5c889cb55a4_31 f :=
  opposed_iff _ _
example : probes check_f5c889cb55a4_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第九条（节选）　建设项目竣工后，自然资源和规划主管部门应当会同公安机关交通管理部门对交通影响评价落实情况进行核实、验收。
阶段义务
-/
def check_25e421d70eb8_9 : Clause := .duty "建设项目竣工后" "自然资源和规划主管部门" "会同公安机关交通管理部门对交通影响评价落实情况进行核实、验收"
theorem rule_25e421d70eb8_9 (f : Key → Fact) :
    evaluate check_25e421d70eb8_9 f = .opposed ↔ Opposed check_25e421d70eb8_9 f :=
  opposed_iff _ _
example : probes check_25e421d70eb8_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
