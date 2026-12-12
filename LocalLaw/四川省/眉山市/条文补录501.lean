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

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第十七条（节选）　市、县城乡规划行政主管部门在对风貌协调区内的建设项目作出规划许可前，应当征求三苏遗址遗迹保护管理机构的意见。
阶段义务
-/
def check_75ab04cb9e41_17 : Clause := .duty "市、县城乡规划行政主管部门在对风貌协调区内的建设项目作出规划许可前" "" "征求三苏遗址遗迹保护管理机构的意见"
theorem rule_75ab04cb9e41_17 (f : Key → Fact) :
    evaluate check_75ab04cb9e41_17 f = .opposed ↔ Opposed check_75ab04cb9e41_17 f :=
  opposed_iff _ _
example : probes check_75ab04cb9e41_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第四十一条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_6fd0924362eb_41 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_6fd0924362eb_41 (f : Key → Fact) :
    evaluate check_6fd0924362eb_41 f = .opposed ↔ Opposed check_6fd0924362eb_41 f :=
  opposed_iff _ _
example : probes check_6fd0924362eb_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第十一条（节选）　编制市域城镇体系规划、县域村镇体系规划时，应当结合空间管制划定生态保护红线。
阶段义务
-/
def check_adfa622165bf_11 : Clause := .duty "编制市域城镇体系规划、县域村镇体系规划时" "" "结合空间管制划定生态保护红线"
theorem rule_adfa622165bf_11 (f : Key → Fact) :
    evaluate check_adfa622165bf_11 f = .opposed ↔ Opposed check_adfa622165bf_11 f :=
  opposed_iff _ _
example : probes check_adfa622165bf_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第十二条（节选）　编制城市、镇总体规划时，应当划定开发边界。
阶段义务
-/
def check_adfa622165bf_12 : Clause := .duty "编制城市、镇总体规划时" "" "划定开发边界"
theorem rule_adfa622165bf_12 (f : Key → Fact) :
    evaluate check_adfa622165bf_12 f = .opposed ↔ Opposed check_adfa622165bf_12 f :=
  opposed_iff _ _
example : probes check_adfa622165bf_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第十三条（节选）　各县中心城区的控制性详细规划审批前，应当报市人民政府城乡规划主管部门审查。
阶段义务
-/
def check_adfa622165bf_13 : Clause := .duty "各县中心城区的控制性详细规划审批前" "" "报市人民政府城乡规划主管部门审查"
theorem rule_adfa622165bf_13 (f : Key → Fact) :
    evaluate check_adfa622165bf_13 f = .opposed ↔ Opposed check_adfa622165bf_13 f :=
  opposed_iff _ _
example : probes check_adfa622165bf_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第十四条（节选）　市人民政府公布的重点镇（试点镇）的总体规划、控制性详细规划审批前，应当报市人民政府城乡规划主管部门审查。
阶段义务
-/
def check_adfa622165bf_14 : Clause := .duty "市人民政府公布的重点镇（试点镇）的总体规划、控制性详细规划审批前" "" "报市人民政府城乡规划主管部门审查"
theorem rule_adfa622165bf_14 (f : Key → Fact) :
    evaluate check_adfa622165bf_14 f = .opposed ↔ Opposed check_adfa622165bf_14 f :=
  opposed_iff _ _
example : probes check_adfa622165bf_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第二十一条（节选）　城乡规划和专业、专项规划、特定区域规划批准前，应当提交市、县（区）城乡规划委员会及其专门委员会审议。
阶段义务
-/
def check_adfa622165bf_21 : Clause := .duty "城乡规划和专业、专项规划、特定区域规划批准前" "" "提交市、县（区）城乡规划委员会及其专门委员会审议"
theorem rule_adfa622165bf_21 (f : Key → Fact) :
    evaluate check_adfa622165bf_21 f = .opposed ↔ Opposed check_adfa622165bf_21 f :=
  opposed_iff _ _
example : probes check_adfa622165bf_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第二十二条（节选）　城镇（村镇）体系规划、城市总体规划、绿地系统规划、历史文化名城名镇名村街区保护规划、控制性详细规划、乡镇规划编制技术规定、城镇规划技术管理规定批准后，应当报本级人民代表大会常务委员会备案。
阶段义务
-/
def check_adfa622165bf_22 : Clause := .duty "城镇（村镇）体系规划、城市总体规划、绿地系统规划、历史文化名城名镇名村街区保护规划、控制性详细规划、乡镇规划编制技术规定、城镇规划技术管理规定批准后" "" "报本级人民代表大会常务委员会备案"
theorem rule_adfa622165bf_22 (f : Key → Fact) :
    evaluate check_adfa622165bf_22 f = .opposed ↔ Opposed check_adfa622165bf_22 f :=
  opposed_iff _ _
example : probes check_adfa622165bf_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第三十四条（节选）　修建性详细规划、建设项目规划设计方案编制设计完成后，市、县人民政府城乡规划主管部门应当按照城乡规划主管部门初审、城乡规划委员会专门委员会评审、城乡规划委员会审议的程序组织审查。
阶段义务
-/
def check_adfa622165bf_34 : Clause := .duty "修建性详细规划、建设项目规划设计方案编制设计完成后" "市、县人民政府城乡规划主管部门" "按照城乡规划主管部门初审、城乡规划委员会专门委员会评审、城乡规划委员会审议的程序组织审查"
theorem rule_adfa622165bf_34 (f : Key → Fact) :
    evaluate check_adfa622165bf_34 f = .opposed ↔ Opposed check_adfa622165bf_34 f :=
  opposed_iff _ _
example : probes check_adfa622165bf_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第四十九条（节选）　当事件发生后，物业服务人应当积极配合有关机关调查核实。
阶段义务
-/
def check_f8d46ccd85fa_49 : Clause := .duty "当事件发生后" "物业服务人" "积极配合有关机关调查核实"
theorem rule_f8d46ccd85fa_49 (f : Key → Fact) :
    evaluate check_f8d46ccd85fa_49 f = .opposed ↔ Opposed check_f8d46ccd85fa_49 f :=
  opposed_iff _ _
example : probes check_f8d46ccd85fa_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
