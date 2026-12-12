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

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第十四条（节选）　农贸市场服务管理人员履行职责时，不得采取暴力、威胁等手段强行驱赶入场销售者或者任意损毁公私财物。
阶段禁止
-/
def check_c6dcdc1f69a7_14 : Clause := .ban "农贸市场服务管理人员履行职责时" "" "采取暴力、威胁等手段强行驱赶入场销售者或者任意损毁公私财物"
theorem rule_c6dcdc1f69a7_14 (f : Key → Fact) :
    evaluate check_c6dcdc1f69a7_14 f = .opposed ↔ Opposed check_c6dcdc1f69a7_14 f :=
  opposed_iff _ _
example : probes check_c6dcdc1f69a7_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第四十四条（节选）　市人民代表大会及其常务委员会制定的地方性法规依法报请省人民代表大会常务委员会批准时，应当提交报请批准地方性法规的书面报告、地方性法规文本及其说明。
阶段义务
-/
def check_1a654801c6bd_44 : Clause := .duty "市人民代表大会及其常务委员会制定的地方性法规依法报请省人民代表大会常务委员会批准时" "" "提交报请批准地方性法规的书面报告、地方性法规文本及其说明"
theorem rule_1a654801c6bd_44 (f : Key → Fact) :
    evaluate check_1a654801c6bd_44 f = .opposed ↔ Opposed check_1a654801c6bd_44 f :=
  opposed_iff _ _
example : probes check_1a654801c6bd_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文节选
第二十九条（节选）　制定涉及本行业驾驶员权益的政策、标准等时，应当听取客运出租汽车行业工会联合会的意见。
阶段义务
-/
def check_7a0e1e066337_29 : Clause := .duty "制定涉及本行业驾驶员权益的政策、标准等时" "" "听取客运出租汽车行业工会联合会的意见"
theorem rule_7a0e1e066337_29 (f : Key → Fact) :
    evaluate check_7a0e1e066337_29 f = .opposed ↔ Opposed check_7a0e1e066337_29 f :=
  opposed_iff _ _
example : probes check_7a0e1e066337_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第十三条（节选）　自然资源和规划部门在审查建设项目设计方案时，应当征求民政部门的意见。
阶段义务
-/
def check_0f1d40b64078_13 : Clause := .duty "自然资源和规划部门在审查建设项目设计方案时" "" "征求民政部门的意见"
theorem rule_0f1d40b64078_13 (f : Key → Fact) :
    evaluate check_0f1d40b64078_13 f = .opposed ↔ Opposed check_0f1d40b64078_13 f :=
  opposed_iff _ _
example : probes check_0f1d40b64078_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第十六条（节选）　驾驶或者乘坐车辆时，不得向车外抛撒物品。
阶段禁止
-/
def check_e82a6e792077_16 : Clause := .ban "驾驶或者乘坐车辆时" "" "向车外抛撒物品"
theorem rule_e82a6e792077_16 (f : Key → Fact) :
    evaluate check_e82a6e792077_16 f = .opposed ↔ Opposed check_e82a6e792077_16 f :=
  opposed_iff _ _
example : probes check_e82a6e792077_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第十三条（节选）　市人民政府在组织制定产业布局、区域发展等经济、技术政策过程中，应当探索开展生态环境影响分析。
阶段义务
-/
def check_8e345b48dcf6_13 : Clause := .duty "市人民政府在组织制定产业布局、区域发展等经济、技术政策过程中" "" "探索开展生态环境影响分析"
theorem rule_8e345b48dcf6_13 (f : Key → Fact) :
    evaluate check_8e345b48dcf6_13 f = .opposed ↔ Opposed check_8e345b48dcf6_13 f :=
  opposed_iff _ _
example : probes check_8e345b48dcf6_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第十四条（节选）　各级人民政府及有关部门在行政决策时，应当严格遵守法定权限和法定程序。
阶段义务
-/
def check_eaa655a05615_14 : Clause := .duty "各级人民政府及有关部门在行政决策时" "" "严格遵守法定权限和法定程序"
theorem rule_eaa655a05615_14 (f : Key → Fact) :
    evaluate check_eaa655a05615_14 f = .opposed ↔ Opposed check_eaa655a05615_14 f :=
  opposed_iff _ _
example : probes check_eaa655a05615_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第十五条（节选）　各级人民政府及有关部门在作出可能引发社会稳定风险的重大决策前，应当依法组织公众参与、专家论证、风险评估、合法性审查和集体讨论决定。
阶段义务
-/
def check_eaa655a05615_15 : Clause := .duty "各级人民政府及有关部门在作出可能引发社会稳定风险的重大决策前" "" "依法组织公众参与、专家论证、风险评估、合法性审查和集体讨论决定"
theorem rule_eaa655a05615_15 (f : Key → Fact) :
    evaluate check_eaa655a05615_15 f = .opposed ↔ Opposed check_eaa655a05615_15 f :=
  opposed_iff _ _
example : probes check_eaa655a05615_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
