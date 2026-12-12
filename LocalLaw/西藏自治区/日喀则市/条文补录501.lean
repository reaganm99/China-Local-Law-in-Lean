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

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第二十四条（节选）　市人民政府、市监察委员会、市中级人民法院和市人民检察院收到审议意见和执法检查报告后，应当及时研究处理。
阶段义务
-/
def check_a497df2b440f_24 : Clause := .duty "市人民政府、市监察委员会、市中级人民法院和市人民检察院收到审议意见和执法检查报告后" "" "及时研究处理"
theorem rule_a497df2b440f_24 (f : Key → Fact) :
    evaluate check_a497df2b440f_24 f = .opposed ↔ Opposed check_a497df2b440f_24 f :=
  opposed_iff _ _
example : probes check_a497df2b440f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第三十七条（节选）　财政经济委员会进行初步审查时，应当邀请市人民代表大会代表参加。
阶段义务
-/
def check_64f67de40245_37 : Clause := .duty "财政经济委员会进行初步审查时" "" "邀请市人民代表大会代表参加"
theorem rule_64f67de40245_37 (f : Key → Fact) :
    evaluate check_64f67de40245_37 f = .opposed ↔ Opposed check_64f67de40245_37 f :=
  opposed_iff _ _
example : probes check_64f67de40245_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第四十条（节选）　市人民代表大会举行会议时，市人民代表大会各专门委员会应当向会议报告工作情况。
阶段义务
-/
def check_64f67de40245_40 : Clause := .duty "市人民代表大会举行会议时" "市人民代表大会各专门委员会" "向会议报告工作情况"
theorem rule_64f67de40245_40 (f : Key → Fact) :
    evaluate check_64f67de40245_40 f = .opposed ↔ Opposed check_64f67de40245_40 f :=
  opposed_iff _ _
example : probes check_64f67de40245_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第十三条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_0ad143170747_13 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_0ad143170747_13 (f : Key → Fact) :
    evaluate check_0ad143170747_13 f = .opposed ↔ Opposed check_0ad143170747_13 f :=
  opposed_iff _ _
example : probes check_0ad143170747_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第二十九条（节选）　自然资源主管部门在签订国有土地使用权出让合同以及城乡规划主管部门在核发建设用地规划许可证时，不得擅自改变国有土地使用权出让合同的规划条件。
阶段禁止
-/
def check_0ad143170747_29 : Clause := .ban "自然资源主管部门在签订国有土地使用权出让合同以及城乡规划主管部门在核发建设用地规划许可证时" "" "擅自改变国有土地使用权出让合同的规划条件"
theorem rule_0ad143170747_29 (f : Key → Fact) :
    evaluate check_0ad143170747_29 f = .opposed ↔ Opposed check_0ad143170747_29 f :=
  opposed_iff _ _
example : probes check_0ad143170747_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第四十一条（节选）　建设单位或者个人在取得乡村建设规划许可证后，应当在一年内开工建设。
阶段义务
-/
def check_0ad143170747_41 : Clause := .duty "建设单位或者个人在取得乡村建设规划许可证后" "" "在一年内开工建设"
theorem rule_0ad143170747_41 (f : Key → Fact) :
    evaluate check_0ad143170747_41 f = .opposed ↔ Opposed check_0ad143170747_41 f :=
  opposed_iff _ _
example : probes check_0ad143170747_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第十一条（节选）　涉及城镇公共供水设施的建设工程开工前，建设单位或者施工单位应当向城镇供水企业查明地下供水管网情况。
阶段义务
-/
def check_ce05725505c1_11 : Clause := .duty "涉及城镇公共供水设施的建设工程开工前" "建设单位或者施工单位" "向城镇供水企业查明地下供水管网情况"
theorem rule_ce05725505c1_11 (f : Key → Fact) :
    evaluate check_ce05725505c1_11 f = .opposed ↔ Opposed check_ce05725505c1_11 f :=
  opposed_iff _ _
example : probes check_ce05725505c1_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第十四条（节选）　城镇供水工程竣工验收后，建设单位应当将城镇供水工程建设资料和竣工验收资料及时移交档案管理机构。
阶段义务
-/
def check_ce05725505c1_14 : Clause := .duty "城镇供水工程竣工验收后" "建设单位" "将城镇供水工程建设资料和竣工验收资料及时移交档案管理机构"
theorem rule_ce05725505c1_14 (f : Key → Fact) :
    evaluate check_ce05725505c1_14 f = .opposed ↔ Opposed check_ce05725505c1_14 f :=
  opposed_iff _ _
example : probes check_ce05725505c1_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第二十条（节选）　供水设施发生故障时，城镇供水企业应当限时抢修。
阶段义务
-/
def check_ce05725505c1_20 : Clause := .duty "供水设施发生故障时" "城镇供水企业" "限时抢修"
theorem rule_ce05725505c1_20 (f : Key → Fact) :
    evaluate check_ce05725505c1_20 f = .opposed ↔ Opposed check_ce05725505c1_20 f :=
  opposed_iff _ _
example : probes check_ce05725505c1_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第十三条（节选）　雨水、污水分流改造过程中，涉及的单位和个人应当配合。
阶段义务
-/
def check_923ae85274b8_13 : Clause := .duty "雨水、污水分流改造过程中" "涉及的单位和个人" "配合"
theorem rule_923ae85274b8_13 (f : Key → Fact) :
    evaluate check_923ae85274b8_13 f = .opposed ↔ Opposed check_923ae85274b8_13 f :=
  opposed_iff _ _
example : probes check_923ae85274b8_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第九条（节选）　市、雅鲁藏布江流域县（区）人民政府每年向本级人民代表大会常务委员会报告环境状况和环境保护目标完成情况时，应当包含雅鲁藏布江生态保护工作情况。
阶段义务
-/
def check_9b3688ca4533_9 : Clause := .duty "市、雅鲁藏布江流域县（区）人民政府每年向本级人民代表大会常务委员会报告环境状况和环境保护目标完成情况时" "" "包含雅鲁藏布江生态保护工作情况"
theorem rule_9b3688ca4533_9 (f : Key → Fact) :
    evaluate check_9b3688ca4533_9 f = .opposed ↔ Opposed check_9b3688ca4533_9 f :=
  opposed_iff _ _
example : probes check_9b3688ca4533_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
