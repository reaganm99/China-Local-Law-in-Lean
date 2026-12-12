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

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第三十二条（节选）　配建中小学校、幼儿园的建设项目竣工验收时，验收组织单位应当通知教育主管部门参加。
阶段义务
-/
def check_190ef75e96d2_32 : Clause := .duty "配建中小学校、幼儿园的建设项目竣工验收时" "验收组织单位" "通知教育主管部门参加"
theorem rule_190ef75e96d2_32 (f : Key → Fact) :
    evaluate check_190ef75e96d2_32 f = .opposed ↔ Opposed check_190ef75e96d2_32 f :=
  opposed_iff _ _
example : probes check_190ef75e96d2_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第十四条（节选）　建设单位向市、县（市）城乡规划主管部门报送建设工程设计方案时，应当同时报送建设工程附属绿化工程设计方案。
阶段义务
-/
def check_2aa627e0ad32_14 : Clause := .duty "建设单位向市、县（市）城乡规划主管部门报送建设工程设计方案时" "" "同时报送建设工程附属绿化工程设计方案"
theorem rule_2aa627e0ad32_14 (f : Key → Fact) :
    evaluate check_2aa627e0ad32_14 f = .opposed ↔ Opposed check_2aa627e0ad32_14 f :=
  opposed_iff _ _
example : probes check_2aa627e0ad32_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第十九条（节选）　政府储备土地时，土地储备部门应当报请市、县（市、区）文物行政主管部门组织考古发掘单位进行考古调查、勘探。
阶段义务
-/
def check_c1b4f83ac9bc_19 : Clause := .duty "政府储备土地时" "土地储备部门" "报请市、县（市、区）文物行政主管部门组织考古发掘单位进行考古调查、勘探"
theorem rule_c1b4f83ac9bc_19 (f : Key → Fact) :
    evaluate check_c1b4f83ac9bc_19 f = .opposed ↔ Opposed check_c1b4f83ac9bc_19 f :=
  opposed_iff _ _
example : probes check_c1b4f83ac9bc_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第十七条（节选）　未经许可，任何单位和个人不得从事河道采砂活动。
批准或同意等前提
-/
def check_3ecf2e2ebba4_17 : Clause := .ban "未经许可" "任何单位和个人" "从事河道采砂活动"
theorem rule_3ecf2e2ebba4_17 (f : Key → Fact) :
    evaluate check_3ecf2e2ebba4_17 f = .opposed ↔ Opposed check_3ecf2e2ebba4_17 f :=
  opposed_iff _ _
example : probes check_3ecf2e2ebba4_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第二十七条（节选）　有关部门审批涉及河湖的建设项目时，应当征求水行政主管部门意见。
阶段义务
-/
def check_3ecf2e2ebba4_27 : Clause := .duty "有关部门审批涉及河湖的建设项目时" "" "征求水行政主管部门意见"
theorem rule_3ecf2e2ebba4_27 (f : Key → Fact) :
    evaluate check_3ecf2e2ebba4_27 f = .opposed ↔ Opposed check_3ecf2e2ebba4_27 f :=
  opposed_iff _ _
example : probes check_3ecf2e2ebba4_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第五十三条（节选）　审计机关在开展主要领导干部经济责任审计时，应当对县（市）、区人民政府主要领导干部执行环境保护法律法规和政策、落实环境保护目标责任制等情况进行审计。
阶段义务
-/
def check_1626f539fee1_53 : Clause := .duty "审计机关在开展主要领导干部经济责任审计时" "" "对县（市）、区人民政府主要领导干部执行环境保护法律法规和政策、落实环境保护目标责任制等情况进行审计"
theorem rule_1626f539fee1_53 (f : Key → Fact) :
    evaluate check_1626f539fee1_53 f = .opposed ↔ Opposed check_1626f539fee1_53 f :=
  opposed_iff _ _
example : probes check_1626f539fee1_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
