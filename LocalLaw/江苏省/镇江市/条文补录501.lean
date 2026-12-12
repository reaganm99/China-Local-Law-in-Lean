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

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第十一条（节选）　建设单位在未按照规划配置物业服务用房前，不得擅自变更、分割临时物业服务用房。
阶段禁止
-/
def check_d7f796a17a9e_11 : Clause := .ban "建设单位在未按照规划配置物业服务用房前" "" "擅自变更、分割临时物业服务用房"
theorem rule_d7f796a17a9e_11 (f : Key → Fact) :
    evaluate check_d7f796a17a9e_11 f = .opposed ↔ Opposed check_d7f796a17a9e_11 f :=
  opposed_iff _ _
example : probes check_d7f796a17a9e_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第六十二条（节选）　物业交付时，建设单位应当按照专有部分面积以及同一交存标准向业主收取。
阶段义务
-/
def check_d7f796a17a9e_62 : Clause := .duty "物业交付时" "建设单位" "按照专有部分面积以及同一交存标准向业主收取"
theorem rule_d7f796a17a9e_62 (f : Key → Fact) :
    evaluate check_d7f796a17a9e_62 f = .opposed ↔ Opposed check_d7f796a17a9e_62 f :=
  opposed_iff _ _
example : probes check_d7f796a17a9e_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第三十二条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_a006f5967c82_32 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_a006f5967c82_32 (f : Key → Fact) :
    evaluate check_a006f5967c82_32 f = .opposed ↔ Opposed check_a006f5967c82_32 f :=
  opposed_iff _ _
example : probes check_a006f5967c82_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第五十二条（节选）　作出解释前，应当征求省人民代表大会常务委员会法制工作委员会的意见。
阶段义务
-/
def check_a006f5967c82_52 : Clause := .duty "作出解释前" "" "征求省人民代表大会常务委员会法制工作委员会的意见"
theorem rule_a006f5967c82_52 (f : Key → Fact) :
    evaluate check_a006f5967c82_52 f = .opposed ↔ Opposed check_a006f5967c82_52 f :=
  opposed_iff _ _
example : probes check_a006f5967c82_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第六十三条（节选）　法制工作委员会进行研究时，应当征求有关专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门等方面的意见。
阶段义务
-/
def check_a006f5967c82_63 : Clause := .duty "法制工作委员会进行研究时" "" "征求有关专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门等方面的意见"
theorem rule_a006f5967c82_63 (f : Key → Fact) :
    evaluate check_a006f5967c82_63 f = .opposed ↔ Opposed check_a006f5967c82_63 f :=
  opposed_iff _ _
example : probes check_a006f5967c82_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第十五条（节选）　编制国土空间详细规划时，应当符合山体保护控制线的要求。
阶段义务
-/
def check_f497d4000a5c_15 : Clause := .duty "编制国土空间详细规划时" "" "符合山体保护控制线的要求"
theorem rule_f497d4000a5c_15 (f : Key → Fact) :
    evaluate check_f497d4000a5c_15 f = .opposed ↔ Opposed check_f497d4000a5c_15 f :=
  opposed_iff _ _
example : probes check_f497d4000a5c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第二十六条（节选）　山体修复治理前，应当编制包括地质环境监测、地质灾害治理、水土保持、生态修复及修复期限等内容的修复治理方案。
阶段义务
-/
def check_f497d4000a5c_26 : Clause := .duty "山体修复治理前" "" "编制包括地质环境监测、地质灾害治理、水土保持、生态修复及修复期限等内容的修复治理方案"
theorem rule_f497d4000a5c_26 (f : Key → Fact) :
    evaluate check_f497d4000a5c_26 f = .opposed ↔ Opposed check_f497d4000a5c_26 f :=
  opposed_iff _ _
example : probes check_f497d4000a5c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第二十七条（节选）　在山体修复过程中，不得对修复治理区域周边的生态环境造成新的破坏。
阶段禁止
-/
def check_f497d4000a5c_27 : Clause := .ban "在山体修复过程中" "" "对修复治理区域周边的生态环境造成新的破坏"
theorem rule_f497d4000a5c_27 (f : Key → Fact) :
    evaluate check_f497d4000a5c_27 f = .opposed ↔ Opposed check_f497d4000a5c_27 f :=
  opposed_iff _ _
example : probes check_f497d4000a5c_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第二十八条（节选）　山体修复治理竣工后，自然资源主管部门应当组织有关部门验收。
阶段义务
-/
def check_f497d4000a5c_28 : Clause := .duty "山体修复治理竣工后" "自然资源主管部门" "组织有关部门验收"
theorem rule_f497d4000a5c_28 (f : Key → Fact) :
    evaluate check_f497d4000a5c_28 f = .opposed ↔ Opposed check_f497d4000a5c_28 f :=
  opposed_iff _ _
example : probes check_f497d4000a5c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第十七条（节选）　新建、改建、扩建房屋施工前，建设单位应当到住房和城乡建设部门办理白蚁预防手续。
阶段义务
-/
def check_c5fafa6f8ab2_17 : Clause := .duty "新建、改建、扩建房屋施工前" "建设单位" "到住房和城乡建设部门办理白蚁预防手续"
theorem rule_c5fafa6f8ab2_17 (f : Key → Fact) :
    evaluate check_c5fafa6f8ab2_17 f = .opposed ↔ Opposed check_c5fafa6f8ab2_17 f :=
  opposed_iff _ _
example : probes check_c5fafa6f8ab2_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第二十五条（节选）　房屋安全责任人在装饰装修开工前，应当向物业服务企业办理登记手续。
阶段义务
-/
def check_c5fafa6f8ab2_25 : Clause := .duty "房屋安全责任人在装饰装修开工前" "" "向物业服务企业办理登记手续"
theorem rule_c5fafa6f8ab2_25 (f : Key → Fact) :
    evaluate check_c5fafa6f8ab2_25 f = .opposed ↔ Opposed check_c5fafa6f8ab2_25 f :=
  opposed_iff _ _
example : probes check_c5fafa6f8ab2_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第十九条（节选）　建设工程竣工验收后，建设单位应当将包括消防设计审查、竣工验收等文件在内的建设工程竣工档案移交城建档案管理机构保存。
阶段义务
-/
def check_5f98bc38da1f_19 : Clause := .duty "建设工程竣工验收后" "建设单位" "将包括消防设计审查、竣工验收等文件在内的建设工程竣工档案移交城建档案管理机构保存"
theorem rule_5f98bc38da1f_19 (f : Key → Fact) :
    evaluate check_5f98bc38da1f_19 f = .opposed ↔ Opposed check_5f98bc38da1f_19 f :=
  opposed_iff _ _
example : probes check_5f98bc38da1f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
