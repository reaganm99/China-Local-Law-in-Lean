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

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文节选
第九条（节选）　未经农业农村主管部门同意，不得擅自以转让、遗弃、销毁等方式处理受保护的金华两头乌遗传资源。
批准或同意等前提
-/
def check_97f0a9cbc776_9 : Clause := .ban "未经农业农村主管部门同意" "" "擅自以转让、遗弃、销毁等方式处理受保护的金华两头乌遗传资源"
theorem rule_97f0a9cbc776_9 (f : Key → Fact) :
    evaluate check_97f0a9cbc776_9 f = .opposed ↔ Opposed check_97f0a9cbc776_9 f :=
  opposed_iff _ _
example : probes check_97f0a9cbc776_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第三十五条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_9b09218cc756_35 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_9b09218cc756_35 (f : Key → Fact) :
    evaluate check_9b09218cc756_35 f = .opposed ↔ Opposed check_9b09218cc756_35 f :=
  opposed_iff _ _
example : probes check_9b09218cc756_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第十六条（节选）　新建、改建、扩建城市道路时，应当种植行道树或者设置行道绿化。
阶段义务
-/
def check_76c62f684cd1_16 : Clause := .duty "新建、改建、扩建城市道路时" "" "种植行道树或者设置行道绿化"
theorem rule_76c62f684cd1_16 (f : Key → Fact) :
    evaluate check_76c62f684cd1_16 f = .opposed ↔ Opposed check_76c62f684cd1_16 f :=
  opposed_iff _ _
example : probes check_76c62f684cd1_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第十八条（节选）　工程建设项目的附属绿化工程设计方案按照基本建设程序审批时，应当有城市绿化行政主管部门参加审查。
阶段义务
-/
def check_76c62f684cd1_18 : Clause := .duty "工程建设项目的附属绿化工程设计方案按照基本建设程序审批时" "" "有城市绿化行政主管部门参加审查"
theorem rule_76c62f684cd1_18 (f : Key → Fact) :
    evaluate check_76c62f684cd1_18 f = .opposed ↔ Opposed check_76c62f684cd1_18 f :=
  opposed_iff _ _
example : probes check_76c62f684cd1_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文节选
第十三条（节选）　项目竣工验收后，建设单位应当将海绵城市建设工程档案资料与主体工程档案资料一并移交档案管理部门。
阶段义务
-/
def check_bc4afa78558e_13 : Clause := .duty "项目竣工验收后" "建设单位" "将海绵城市建设工程档案资料与主体工程档案资料一并移交档案管理部门"
theorem rule_bc4afa78558e_13 (f : Key → Fact) :
    evaluate check_bc4afa78558e_13 f = .opposed ↔ Opposed check_bc4afa78558e_13 f :=
  opposed_iff _ _
example : probes check_bc4afa78558e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第三十五条（节选）　应急物业服务期间，街道办事处或者乡（镇）人民政府应当组织业主共同选聘新物业服务人。
阶段义务
-/
def check_9d30557dfcb1_35 : Clause := .duty "应急物业服务期间" "街道办事处或者乡（镇）人民政府" "组织业主共同选聘新物业服务人"
theorem rule_9d30557dfcb1_35 (f : Key → Fact) :
    evaluate check_9d30557dfcb1_35 f = .opposed ↔ Opposed check_9d30557dfcb1_35 f :=
  opposed_iff _ _
example : probes check_9d30557dfcb1_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文节选
第九条（节选）　电梯出厂时，应当随附安全技术规范要求的设计文件、产品质量合格证明、安装及使用维护保养说明、监督检验证明等相关技术资料和文件。
阶段义务
-/
def check_d935fa7b2b65_9 : Clause := .duty "电梯出厂时" "" "随附安全技术规范要求的设计文件、产品质量合格证明、安装及使用维护保养说明、监督检验证明等相关技术资料和文件"
theorem rule_d935fa7b2b65_9 (f : Key → Fact) :
    evaluate check_d935fa7b2b65_9 f = .opposed ↔ Opposed check_d935fa7b2b65_9 f :=
  opposed_iff _ _
example : probes check_d935fa7b2b65_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
