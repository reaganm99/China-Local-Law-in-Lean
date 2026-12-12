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

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第十八条（节选）　对不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_465b776b4f52_18 : Clause := .duty "对不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_465b776b4f52_18 (f : Key → Fact) :
    evaluate check_465b776b4f52_18 f = .opposed ↔ Opposed check_465b776b4f52_18 f :=
  opposed_iff _ _
example : probes check_465b776b4f52_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第二十五条（节选）　对有关专门委员会的重要意见没有采纳的，应当向有关委员会作出说明。
条件义务
-/
def check_465b776b4f52_25 : Clause := .duty "对有关专门委员会的重要意见没有采纳的" "" "向有关委员会作出说明"
theorem rule_465b776b4f52_25 (f : Key → Fact) :
    evaluate check_465b776b4f52_25 f = .opposed ↔ Opposed check_465b776b4f52_25 f :=
  opposed_iff _ _
example : probes check_465b776b4f52_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第四十八条（节选）　有关国家机关未能在期限内作出配套规定的，应当向常务委员会说明情况。
条件义务
-/
def check_465b776b4f52_48 : Clause := .duty "有关国家机关未能在期限内作出配套规定的" "" "向常务委员会说明情况"
theorem rule_465b776b4f52_48 (f : Key → Fact) :
    evaluate check_465b776b4f52_48 f = .opposed ↔ Opposed check_465b776b4f52_48 f :=
  opposed_iff _ _
example : probes check_465b776b4f52_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第十四条（节选）　利害关系人要求听证的，应当及时举行听证。
条件义务
-/
def check_082a4fa46c50_14 : Clause := .duty "利害关系人要求听证的" "" "及时举行听证"
theorem rule_082a4fa46c50_14 (f : Key → Fact) :
    evaluate check_082a4fa46c50_14 f = .opposed ↔ Opposed check_082a4fa46c50_14 f :=
  opposed_iff _ _
example : probes check_082a4fa46c50_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第十六条（节选）　利害关系人要求听证的，应当及时举行听证。
条件义务
-/
def check_082a4fa46c50_16 : Clause := .duty "利害关系人要求听证的" "" "及时举行听证"
theorem rule_082a4fa46c50_16 (f : Key → Fact) :
    evaluate check_082a4fa46c50_16 f = .opposed ↔ Opposed check_082a4fa46c50_16 f :=
  opposed_iff _ _
example : probes check_082a4fa46c50_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第二十八条（节选）　在历史文化街区核心保护范围和建设控制地带内进行新建、扩建、改建等活动的，建设单位或者个人应当申请办理规划许可。
条件义务
-/
def check_082a4fa46c50_28 : Clause := .duty "在历史文化街区核心保护范围和建设控制地带内进行新建、扩建、改建等活动的" "建设单位或者个人" "申请办理规划许可"
theorem rule_082a4fa46c50_28 (f : Key → Fact) :
    evaluate check_082a4fa46c50_28 f = .opposed ↔ Opposed check_082a4fa46c50_28 f :=
  opposed_iff _ _
example : probes check_082a4fa46c50_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第三十四条（节选）　历史建筑转让、出租或者委托代管的，转让人、出租人、委托人应当将有关保护要求告知受让人、承租人或者受委托代管人。
条件义务
-/
def check_082a4fa46c50_34 : Clause := .duty "历史建筑转让、出租或者委托代管的" "转让人、出租人、委托人" "将有关保护要求告知受让人、承租人或者受委托代管人"
theorem rule_082a4fa46c50_34 (f : Key → Fact) :
    evaluate check_082a4fa46c50_34 f = .opposed ↔ Opposed check_082a4fa46c50_34 f :=
  opposed_iff _ _
example : probes check_082a4fa46c50_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第二十五条（节选）　经批准的，应当就近易地补建不低于原绿地等级和面积的城市绿地。
条件义务
-/
def check_5ac078019551_25 : Clause := .duty "经批准的" "" "就近易地补建不低于原绿地等级和面积的城市绿地"
theorem rule_5ac078019551_25 (f : Key → Fact) :
    evaluate check_5ac078019551_25 f = .opposed ↔ Opposed check_5ac078019551_25 f :=
  opposed_iff _ _
example : probes check_5ac078019551_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第二十一条（节选）　寄件人或者其委托人拒绝验视或者安全检查的，寄递企业不得收寄。
条件禁止
-/
def check_12f1d109c61f_21 : Clause := .ban "寄件人或者其委托人拒绝验视或者安全检查的" "寄递企业" "收寄"
theorem rule_12f1d109c61f_21 (f : Key → Fact) :
    evaluate check_12f1d109c61f_21 f = .opposed ↔ Opposed check_12f1d109c61f_21 f :=
  opposed_iff _ _
example : probes check_12f1d109c61f_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第九条（节选）　见义勇为行为人及其配偶、直系亲属生活困难的，民政等部门应当依照规定提供生活保障。
条件义务
-/
def check_d06fbeb054ee_9 : Clause := .duty "见义勇为行为人及其配偶、直系亲属生活困难的" "民政等部门" "依照规定提供生活保障"
theorem rule_d06fbeb054ee_9 (f : Key → Fact) :
    evaluate check_d06fbeb054ee_9 f = .opposed ↔ Opposed check_d06fbeb054ee_9 f :=
  opposed_iff _ _
example : probes check_d06fbeb054ee_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第三十条（节选）　举报内容明确具体的，受理举报的行政执法部门应当依法及时处理并告知举报人处理结果。
条件义务
-/
def check_d06fbeb054ee_30 : Clause := .duty "举报内容明确具体的" "受理举报的行政执法部门" "依法及时处理并告知举报人处理结果"
theorem rule_d06fbeb054ee_30 (f : Key → Fact) :
    evaluate check_d06fbeb054ee_30 f = .opposed ↔ Opposed check_d06fbeb054ee_30 f :=
  opposed_iff _ _
example : probes check_d06fbeb054ee_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第十三条（节选）　根据经济社会发展需要确需修改的，应当按照法定程序报请原审批机关批准并重新公布。
条件义务
-/
def check_ff5879871bbb_13 : Clause := .duty "根据经济社会发展需要确需修改的" "" "按照法定程序报请原审批机关批准并重新公布"
theorem rule_ff5879871bbb_13 (f : Key → Fact) :
    evaluate check_ff5879871bbb_13 f = .opposed ↔ Opposed check_ff5879871bbb_13 f :=
  opposed_iff _ _
example : probes check_ff5879871bbb_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湘潭市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a441ba9d6c75
原文节选
第六条（节选）　涉及跨区域运输烟花爆竹的，县级以上公安部门应当建立联合监管和信息通报机制。
条件义务
-/
def check_cd34bf5e2784_6 : Clause := .duty "涉及跨区域运输烟花爆竹的" "县级以上公安部门" "建立联合监管和信息通报机制"
theorem rule_cd34bf5e2784_6 (f : Key → Fact) :
    evaluate check_cd34bf5e2784_6 f = .opposed ↔ Opposed check_cd34bf5e2784_6 f :=
  opposed_iff _ _
example : probes check_cd34bf5e2784_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
