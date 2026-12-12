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

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第七条（节选）　自然资源和规划主管部门在审查住宅建设工程设计方案时，应当听取物业所在地县（区）物业管理主管部门和街道办事处（镇人民政府）对住宅物业管理区域划分的意见。
阶段义务
-/
def check_103ab5ba880e_7 : Clause := .duty "自然资源和规划主管部门在审查住宅建设工程设计方案时" "" "听取物业所在地县（区）物业管理主管部门和街道办事处（镇人民政府）对住宅物业管理区域划分的意见"
theorem rule_103ab5ba880e_7 (f : Key → Fact) :
    evaluate check_103ab5ba880e_7 f = .opposed ↔ Opposed check_103ab5ba880e_7 f :=
  opposed_iff _ _
example : probes check_103ab5ba880e_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第十一条（节选）　自然资源和规划主管部门在核发建设工程规划许可证时，应当对规划图纸中标注的物业服务用房的位置和面积进行审核。
阶段义务
-/
def check_103ab5ba880e_11 : Clause := .duty "自然资源和规划主管部门在核发建设工程规划许可证时" "" "对规划图纸中标注的物业服务用房的位置和面积进行审核"
theorem rule_103ab5ba880e_11 (f : Key → Fact) :
    evaluate check_103ab5ba880e_11 f = .opposed ↔ Opposed check_103ab5ba880e_11 f :=
  opposed_iff _ _
example : probes check_103ab5ba880e_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文节选
第二十条（节选）　接到电梯困人报告后，应当立即派出维护保养人员实施救援。
阶段义务
-/
def check_ff2e9311b668_20 : Clause := .duty "接到电梯困人报告后" "" "立即派出维护保养人员实施救援"
theorem rule_ff2e9311b668_20 (f : Key → Fact) :
    evaluate check_ff2e9311b668_20 f = .opposed ↔ Opposed check_ff2e9311b668_20 f :=
  opposed_iff _ _
example : probes check_ff2e9311b668_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第三十三条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_979ba8366144_33 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_979ba8366144_33 (f : Key → Fact) :
    evaluate check_979ba8366144_33 f = .opposed ↔ Opposed check_979ba8366144_33 f :=
  opposed_iff _ _
example : probes check_979ba8366144_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第五十一条（节选）　常务委员会作出解释前，应当征求省人民代表大会常务委员会法制工作委员会的意见。
阶段义务
-/
def check_979ba8366144_51 : Clause := .duty "常务委员会作出解释前" "" "征求省人民代表大会常务委员会法制工作委员会的意见"
theorem rule_979ba8366144_51 (f : Key → Fact) :
    evaluate check_979ba8366144_51 f = .opposed ↔ Opposed check_979ba8366144_51 f :=
  opposed_iff _ _
example : probes check_979ba8366144_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第十二条（节选）　市自然资源和规划部门在审定建设工程设计方案前，应当征求纪念地管理局、文物行政等相关单位意见。
阶段义务
-/
def check_82a6b1e7246f_12 : Clause := .duty "市自然资源和规划部门在审定建设工程设计方案前" "" "征求纪念地管理局、文物行政等相关单位意见"
theorem rule_82a6b1e7246f_12 (f : Key → Fact) :
    evaluate check_82a6b1e7246f_12 f = .opposed ↔ Opposed check_82a6b1e7246f_12 f :=
  opposed_iff _ _
example : probes check_82a6b1e7246f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第十八条（节选）　纪念地在游客数量可能达到最大承载量时，应当提前公告并同时向所在的区人民政府报告。
阶段义务
-/
def check_82a6b1e7246f_18 : Clause := .duty "纪念地在游客数量可能达到最大承载量时" "" "提前公告并同时向所在的区人民政府报告"
theorem rule_82a6b1e7246f_18 (f : Key → Fact) :
    evaluate check_82a6b1e7246f_18 f = .opposed ↔ Opposed check_82a6b1e7246f_18 f :=
  opposed_iff _ _
example : probes check_82a6b1e7246f_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第十条（节选）　地下管线综合规划经市、县人民政府批准后，自然资源和规划部门、镇人民政府应当将规划成果纳入城市和镇的控制性详细规划。
阶段义务
-/
def check_519bd1f33e7f_10 : Clause := .duty "地下管线综合规划经市、县人民政府批准后" "自然资源和规划部门、镇人民政府" "将规划成果纳入城市和镇的控制性详细规划"
theorem rule_519bd1f33e7f_10 (f : Key → Fact) :
    evaluate check_519bd1f33e7f_10 f = .opposed ↔ Opposed check_519bd1f33e7f_10 f :=
  opposed_iff _ _
example : probes check_519bd1f33e7f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第十二条（节选）　在办理规划许可手续时，自然资源和规划部门应当向建设单位提供建设场地及其毗邻区域已有地下管线测绘资料。
阶段义务
-/
def check_519bd1f33e7f_12 : Clause := .duty "在办理规划许可手续时" "自然资源和规划部门" "向建设单位提供建设场地及其毗邻区域已有地下管线测绘资料"
theorem rule_519bd1f33e7f_12 (f : Key → Fact) :
    evaluate check_519bd1f33e7f_12 f = .opposed ↔ Opposed check_519bd1f33e7f_12 f :=
  opposed_iff _ _
example : probes check_519bd1f33e7f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第十四条（节选）　地下管线工程建设完工后，地下管线建设单位应当向自然资源和规划部门申请规划核实。
阶段义务
-/
def check_519bd1f33e7f_14 : Clause := .duty "地下管线工程建设完工后" "地下管线建设单位" "向自然资源和规划部门申请规划核实"
theorem rule_519bd1f33e7f_14 (f : Key → Fact) :
    evaluate check_519bd1f33e7f_14 f = .opposed ↔ Opposed check_519bd1f33e7f_14 f :=
  opposed_iff _ _
example : probes check_519bd1f33e7f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第十六条（节选）　住房和城乡建设主管部门在核发施工许可时，应当将建设场地及其毗邻区域地下管线保护技术措施列入审查范围。
阶段义务
-/
def check_519bd1f33e7f_16 : Clause := .duty "住房和城乡建设主管部门在核发施工许可时" "" "将建设场地及其毗邻区域地下管线保护技术措施列入审查范围"
theorem rule_519bd1f33e7f_16 (f : Key → Fact) :
    evaluate check_519bd1f33e7f_16 f = .opposed ↔ Opposed check_519bd1f33e7f_16 f :=
  opposed_iff _ _
example : probes check_519bd1f33e7f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第十七条（节选）　地下管线建设单位、其他工程建设单位在建设工程开工前，应当及时通知其他相关地下管线建设单位或者地下管线使用单位做好施工场地地下管线的监督、保护工作。
阶段义务
-/
def check_519bd1f33e7f_17 : Clause := .duty "地下管线建设单位、其他工程建设单位在建设工程开工前" "" "及时通知其他相关地下管线建设单位或者地下管线使用单位做好施工场地地下管线的监督、保护工作"
theorem rule_519bd1f33e7f_17 (f : Key → Fact) :
    evaluate check_519bd1f33e7f_17 f = .opposed ↔ Opposed check_519bd1f33e7f_17 f :=
  opposed_iff _ _
example : probes check_519bd1f33e7f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文节选
第九条（节选）　未经核准，任何单位和个人不得从事建筑垃圾处置活动。
批准或同意等前提
-/
def check_34dc7f8cd778_9 : Clause := .ban "未经核准" "任何单位和个人" "从事建筑垃圾处置活动"
theorem rule_34dc7f8cd778_9 (f : Key → Fact) :
    evaluate check_34dc7f8cd778_9 f = .opposed ↔ Opposed check_34dc7f8cd778_9 f :=
  opposed_iff _ _
example : probes check_34dc7f8cd778_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第二十二条（节选）　建设单位在取得建设项目选址意见书或者规划条件后，应当依法申请进行考古调查、勘探。
阶段义务
-/
def check_0cf3cf18efbb_22 : Clause := .duty "建设单位在取得建设项目选址意见书或者规划条件后" "" "依法申请进行考古调查、勘探"
theorem rule_0cf3cf18efbb_22 (f : Key → Fact) :
    evaluate check_0cf3cf18efbb_22 f = .opposed ↔ Opposed check_0cf3cf18efbb_22 f :=
  opposed_iff _ _
example : probes check_0cf3cf18efbb_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第二十九条（节选）　考古发掘单位在本市行政区域内从事考古调查、勘探、发掘工作前，应当将批准文件交市文物行政部门查验。
阶段义务
-/
def check_0cf3cf18efbb_29 : Clause := .duty "考古发掘单位在本市行政区域内从事考古调查、勘探、发掘工作前" "" "将批准文件交市文物行政部门查验"
theorem rule_0cf3cf18efbb_29 (f : Key → Fact) :
    evaluate check_0cf3cf18efbb_29 f = .opposed ↔ Opposed check_0cf3cf18efbb_29 f :=
  opposed_iff _ _
example : probes check_0cf3cf18efbb_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
