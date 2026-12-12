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

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第十三条（节选）　有关主管部门对涉及环城水带的施工作业、设置安装公共设施等活动作出准予行政许可决定前，应当征求市人民政府园林建设主管部门、水行政主管部门的意见。
阶段义务
-/
def check_40258fe1ead0_13 : Clause := .duty "有关主管部门对涉及环城水带的施工作业、设置安装公共设施等活动作出准予行政许可决定前" "" "征求市人民政府园林建设主管部门、水行政主管部门的意见"
theorem rule_40258fe1ead0_13 (f : Key → Fact) :
    evaluate check_40258fe1ead0_13 f = .opposed ↔ Opposed check_40258fe1ead0_13 f :=
  opposed_iff _ _
example : probes check_40258fe1ead0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第十五条（节选）　代表视察和专题调研结束后，应当向市人民代表大会常务委员会提交视察报告和专题调研报告。
阶段义务
-/
def check_271db2382d6f_15 : Clause := .duty "代表视察和专题调研结束后" "" "向市人民代表大会常务委员会提交视察报告和专题调研报告"
theorem rule_271db2382d6f_15 (f : Key → Fact) :
    evaluate check_271db2382d6f_15 f = .opposed ↔ Opposed check_271db2382d6f_15 f :=
  opposed_iff _ _
example : probes check_271db2382d6f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第十六条（节选）　代表视察和专题调研结束后，应当及时将视察和专题调研情况向市人民代表大会常务委员会报告。
阶段义务
-/
def check_271db2382d6f_16 : Clause := .duty "代表视察和专题调研结束后" "" "及时将视察和专题调研情况向市人民代表大会常务委员会报告"
theorem rule_271db2382d6f_16 (f : Key → Fact) :
    evaluate check_271db2382d6f_16 f = .opposed ↔ Opposed check_271db2382d6f_16 f :=
  opposed_iff _ _
example : probes check_271db2382d6f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第十二条（节选）　各有关机关或者部门提出立法建议项目时，应当同时提出建议项目草案及其说明。
阶段义务
-/
def check_6d9f1df4566d_12 : Clause := .duty "各有关机关或者部门提出立法建议项目时" "" "同时提出建议项目草案及其说明"
theorem rule_6d9f1df4566d_12 (f : Key → Fact) :
    evaluate check_6d9f1df4566d_12 f = .opposed ↔ Opposed check_6d9f1df4566d_12 f :=
  opposed_iff _ _
example : probes check_6d9f1df4566d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第二十八条（节选）　常务委员会举行会议时，应当保证常务委员会组成人员充分发表意见的权利。
阶段义务
-/
def check_1e6d29cf4ee6_28 : Clause := .duty "常务委员会举行会议时" "" "保证常务委员会组成人员充分发表意见的权利"
theorem rule_1e6d29cf4ee6_28 (f : Key → Fact) :
    evaluate check_1e6d29cf4ee6_28 f = .opposed ↔ Opposed check_1e6d29cf4ee6_28 f :=
  opposed_iff _ _
example : probes check_1e6d29cf4ee6_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第十八条（节选）　常务委员会会议审议任免案时，提请任免的机关应当介绍被任命人员德、能、勤、绩、廉的基本情况和任免理由。
阶段义务
-/
def check_225dcff0277c_18 : Clause := .duty "常务委员会会议审议任免案时" "提请任免的机关" "介绍被任命人员德、能、勤、绩、廉的基本情况和任免理由"
theorem rule_225dcff0277c_18 (f : Key → Fact) :
    evaluate check_225dcff0277c_18 f = .opposed ↔ Opposed check_225dcff0277c_18 f :=
  opposed_iff _ _
example : probes check_225dcff0277c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第四十条（节选）　财政经济委员会进行初步审查时，应当邀请市人民代表大会有关代表参加。
阶段义务
-/
def check_c55ad1cb84af_40 : Clause := .duty "财政经济委员会进行初步审查时" "" "邀请市人民代表大会有关代表参加"
theorem rule_c55ad1cb84af_40 (f : Key → Fact) :
    evaluate check_c55ad1cb84af_40 f = .opposed ↔ Opposed check_c55ad1cb84af_40 f :=
  opposed_iff _ _
example : probes check_c55ad1cb84af_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第四十二条（节选）　建设单位在竣工验收前，应当到市人民政府物业行政主管部门办理住宅专项维修资金备案。
阶段义务
-/
def check_09efb66b2d87_42 : Clause := .duty "建设单位在竣工验收前" "" "到市人民政府物业行政主管部门办理住宅专项维修资金备案"
theorem rule_09efb66b2d87_42 (f : Key → Fact) :
    evaluate check_09efb66b2d87_42 f = .opposed ↔ Opposed check_09efb66b2d87_42 f :=
  opposed_iff _ _
example : probes check_09efb66b2d87_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市促进中医药发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a
原文节选
第十条（节选）　市、旗县区人民政府在实施新区建设、旧区改造时，应当按照规划要求建设中医医疗机构。
阶段义务
-/
def check_12f800b63261_10 : Clause := .duty "市、旗县区人民政府在实施新区建设、旧区改造时" "" "按照规划要求建设中医医疗机构"
theorem rule_12f800b63261_10 (f : Key → Fact) :
    evaluate check_12f800b63261_10 f = .opposed ↔ Opposed check_12f800b63261_10 f :=
  opposed_iff _ _
example : probes check_12f800b63261_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文节选
第十一条（节选）　再生水利用设施的建设工程竣工后，建设单位应当依法组织验收。
阶段义务
-/
def check_f939f8f6d0f4_11 : Clause := .duty "再生水利用设施的建设工程竣工后" "建设单位" "依法组织验收"
theorem rule_f939f8f6d0f4_11 (f : Key → Fact) :
    evaluate check_f939f8f6d0f4_11 f = .opposed ↔ Opposed check_f939f8f6d0f4_11 f :=
  opposed_iff _ _
example : probes check_f939f8f6d0f4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第十二条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_24cb41f81f3e_12 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_24cb41f81f3e_12 (f : Key → Fact) :
    evaluate check_24cb41f81f3e_12 f = .opposed ↔ Opposed check_24cb41f81f3e_12 f :=
  opposed_iff _ _
example : probes check_24cb41f81f3e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第十七条（节选）　在制定或者修改城市总体规划时，城乡规划主管部门应当围绕整体城市形态和特色、自然和历史文化保护、建筑风格、新区开发、社区环境、交通等内容组织编制城市设计。
阶段义务
-/
def check_24cb41f81f3e_17 : Clause := .duty "在制定或者修改城市总体规划时" "城乡规划主管部门" "围绕整体城市形态和特色、自然和历史文化保护、建筑风格、新区开发、社区环境、交通等内容组织编制城市设计"
theorem rule_24cb41f81f3e_17 (f : Key → Fact) :
    evaluate check_24cb41f81f3e_17 f = .opposed ↔ Opposed check_24cb41f81f3e_17 f :=
  opposed_iff _ _
example : probes check_24cb41f81f3e_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第十八条（节选）　城乡规划主管部门在审查时，应当征求市人民政府发展改革、土地主管部门的意见。
阶段义务
-/
def check_24cb41f81f3e_18 : Clause := .duty "城乡规划主管部门在审查时" "" "征求市人民政府发展改革、土地主管部门的意见"
theorem rule_24cb41f81f3e_18 (f : Key → Fact) :
    evaluate check_24cb41f81f3e_18 f = .opposed ↔ Opposed check_24cb41f81f3e_18 f :=
  opposed_iff _ _
example : probes check_24cb41f81f3e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第四十四条（节选）　建设单位或者个人在申请核发建设工程规划许可证前，应当拆除建设用地范围内的原有建筑物、构筑物和临时设施。
阶段义务
-/
def check_24cb41f81f3e_44 : Clause := .duty "建设单位或者个人在申请核发建设工程规划许可证前" "" "拆除建设用地范围内的原有建筑物、构筑物和临时设施"
theorem rule_24cb41f81f3e_44 (f : Key → Fact) :
    evaluate check_24cb41f81f3e_44 f = .opposed ↔ Opposed check_24cb41f81f3e_44 f :=
  opposed_iff _ _
example : probes check_24cb41f81f3e_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第四十七条（节选）　建设工程竣工后，建设单位或者个人应当向城乡规划主管部门申请核发建设工程竣工规划核实合格证。
阶段义务
-/
def check_24cb41f81f3e_47 : Clause := .duty "建设工程竣工后" "建设单位或者个人" "向城乡规划主管部门申请核发建设工程竣工规划核实合格证"
theorem rule_24cb41f81f3e_47 (f : Key → Fact) :
    evaluate check_24cb41f81f3e_47 f = .opposed ↔ Opposed check_24cb41f81f3e_47 f :=
  opposed_iff _ _
example : probes check_24cb41f81f3e_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第四十九条（节选）　市政基础设施在竣工后、投入使用前，建设单位或者个人应当向城乡规划主管部门申请建设工程竣工规划核实合格证。
阶段义务
-/
def check_24cb41f81f3e_49 : Clause := .duty "市政基础设施在竣工后、投入使用前" "建设单位或者个人" "向城乡规划主管部门申请建设工程竣工规划核实合格证"
theorem rule_24cb41f81f3e_49 (f : Key → Fact) :
    evaluate check_24cb41f81f3e_49 f = .opposed ↔ Opposed check_24cb41f81f3e_49 f :=
  opposed_iff _ _
example : probes check_24cb41f81f3e_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第六十五条（节选）　在建设工程竣工前，建设单位应当保持公示内容的完整。
阶段义务
-/
def check_24cb41f81f3e_65 : Clause := .duty "在建设工程竣工前" "建设单位" "保持公示内容的完整"
theorem rule_24cb41f81f3e_65 (f : Key → Fact) :
    evaluate check_24cb41f81f3e_65 f = .opposed ↔ Opposed check_24cb41f81f3e_65 f :=
  opposed_iff _ _
example : probes check_24cb41f81f3e_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第七条（节选）　规划行政主管部门在编制和审批新区开发、住宅小区规划、城市旧区改造方案时，应当按照中小学、幼儿园布局规划预留中小学、幼儿园建设用地。
阶段义务
-/
def check_c2c3829f3f39_7 : Clause := .duty "规划行政主管部门在编制和审批新区开发、住宅小区规划、城市旧区改造方案时" "" "按照中小学、幼儿园布局规划预留中小学、幼儿园建设用地"
theorem rule_c2c3829f3f39_7 (f : Key → Fact) :
    evaluate check_c2c3829f3f39_7 f = .opposed ↔ Opposed check_c2c3829f3f39_7 f :=
  opposed_iff _ _
example : probes check_c2c3829f3f39_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第十三条（节选）　供热工程竣工验收时，建设单位应当邀请供热单位参加。
阶段义务
-/
def check_56ef24c27cfe_13 : Clause := .duty "供热工程竣工验收时" "建设单位" "邀请供热单位参加"
theorem rule_56ef24c27cfe_13 (f : Key → Fact) :
    evaluate check_56ef24c27cfe_13 f = .opposed ↔ Opposed check_56ef24c27cfe_13 f :=
  opposed_iff _ _
example : probes check_56ef24c27cfe_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第十七条（节选）　建设工程开工前，建设单位应当向热源单位或者供热单位查询有关供热设施的情况。
阶段义务
-/
def check_56ef24c27cfe_17 : Clause := .duty "建设工程开工前" "建设单位" "向热源单位或者供热单位查询有关供热设施的情况"
theorem rule_56ef24c27cfe_17 (f : Key → Fact) :
    evaluate check_56ef24c27cfe_17 f = .opposed ↔ Opposed check_56ef24c27cfe_17 f :=
  opposed_iff _ _
example : probes check_56ef24c27cfe_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第二十五条（节选）　检测居民室内温度时，应当以房屋对角线中心点距地面高1.2米至1.5米处为检测点。
阶段义务
-/
def check_56ef24c27cfe_25 : Clause := .duty "检测居民室内温度时" "" "以房屋对角线中心点距地面高1.2米至1.5米处为检测点"
theorem rule_56ef24c27cfe_25 (f : Key → Fact) :
    evaluate check_56ef24c27cfe_25 f = .opposed ↔ Opposed check_56ef24c27cfe_25 f :=
  opposed_iff _ _
example : probes check_56ef24c27cfe_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第三十八条（节选）　抢修期间，供热单位应当保障供热设施的安全。
阶段义务
-/
def check_56ef24c27cfe_38 : Clause := .duty "抢修期间" "供热单位" "保障供热设施的安全"
theorem rule_56ef24c27cfe_38 (f : Key → Fact) :
    evaluate check_56ef24c27cfe_38 f = .opposed ↔ Opposed check_56ef24c27cfe_38 f :=
  opposed_iff _ _
example : probes check_56ef24c27cfe_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第三十九条（节选）　供热设施发生迸裂、漏水等危及公共安全或者影响系统供热的故障时，供热单位必须紧急抢修。
阶段义务
-/
def check_56ef24c27cfe_39 : Clause := .duty "供热设施发生迸裂、漏水等危及公共安全或者影响系统供热的故障时" "供热单位" "紧急抢修"
theorem rule_56ef24c27cfe_39 (f : Key → Fact) :
    evaluate check_56ef24c27cfe_39 f = .opposed ↔ Opposed check_56ef24c27cfe_39 f :=
  opposed_iff _ _
example : probes check_56ef24c27cfe_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第八条（节选）　房地产权利人转让租赁期限未满的房地产时，应当在出卖之前的合理期限内通知承租人。
阶段义务
-/
def check_fc7e751185bc_8 : Clause := .duty "房地产权利人转让租赁期限未满的房地产时" "" "在出卖之前的合理期限内通知承租人"
theorem rule_fc7e751185bc_8 (f : Key → Fact) :
    evaluate check_fc7e751185bc_8 f = .opposed ↔ Opposed check_fc7e751185bc_8 f :=
  opposed_iff _ _
example : probes check_fc7e751185bc_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第十三条（节选）　城市道路设施建设单位在项目开工前，应当按国家有关规定到市城乡建设行政主管部门办理接收管理界定、登记手续。
阶段义务
-/
def check_096d2dc21377_13 : Clause := .duty "城市道路设施建设单位在项目开工前" "" "按国家有关规定到市城乡建设行政主管部门办理接收管理界定、登记手续"
theorem rule_096d2dc21377_13 (f : Key → Fact) :
    evaluate check_096d2dc21377_13 f = .opposed ↔ Opposed check_096d2dc21377_13 f :=
  opposed_iff _ _
example : probes check_096d2dc21377_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第十八条（节选）　因缺损或者沉降影响交通安全时，有关产权单位应当及时补缺或者修复。
阶段义务
-/
def check_096d2dc21377_18 : Clause := .duty "因缺损或者沉降影响交通安全时" "有关产权单位" "及时补缺或者修复"
theorem rule_096d2dc21377_18 (f : Key → Fact) :
    evaluate check_096d2dc21377_18 f = .opposed ↔ Opposed check_096d2dc21377_18 f :=
  opposed_iff _ _
example : probes check_096d2dc21377_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第十四条（节选）　本市各级国家机关在组织起草或者修改直接涉及职工切身利益的法规、规章时，应当听取同级工会的意见。
阶段义务
-/
def check_267bdf562330_14 : Clause := .duty "本市各级国家机关在组织起草或者修改直接涉及职工切身利益的法规、规章时" "" "听取同级工会的意见"
theorem rule_267bdf562330_14 (f : Key → Fact) :
    evaluate check_267bdf562330_14 f = .opposed ↔ Opposed check_267bdf562330_14 f :=
  opposed_iff _ _
example : probes check_267bdf562330_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第四十三条（节选）　事业单位、国有企业公开招录招聘时，应当严格执行招录招聘退役军人相关政策。
阶段义务
-/
def check_b867e2a67988_43 : Clause := .duty "事业单位、国有企业公开招录招聘时" "" "严格执行招录招聘退役军人相关政策"
theorem rule_b867e2a67988_43 (f : Key → Fact) :
    evaluate check_b867e2a67988_43 f = .opposed ↔ Opposed check_b867e2a67988_43 f :=
  opposed_iff _ _
example : probes check_b867e2a67988_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第三十三条（节选）　评标委员会在评标过程中发现招标文件内容违反有关强制性规定或者招标文件存在歧义、重大缺陷导致评标无法进行时，应当停止评标并向招标人说明情况。
阶段义务
-/
def check_ec59706402f5_33 : Clause := .duty "评标委员会在评标过程中发现招标文件内容违反有关强制性规定或者招标文件存在歧义、重大缺陷导致评标无法进行时" "" "停止评标并向招标人说明情况"
theorem rule_ec59706402f5_33 (f : Key → Fact) :
    evaluate check_ec59706402f5_33 f = .opposed ↔ Opposed check_ec59706402f5_33 f :=
  opposed_iff _ _
example : probes check_ec59706402f5_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第二十条（节选）　房屋安全鉴定机构和其他符合条件的单位接受申请材料后，应当与申请人签订房屋安全鉴定委托书。
阶段义务
-/
def check_c6254c05db57_20 : Clause := .duty "房屋安全鉴定机构和其他符合条件的单位接受申请材料后" "" "与申请人签订房屋安全鉴定委托书"
theorem rule_c6254c05db57_20 (f : Key → Fact) :
    evaluate check_c6254c05db57_20 f = .opposed ↔ Opposed check_c6254c05db57_20 f :=
  opposed_iff _ _
example : probes check_c6254c05db57_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第二十一条（节选）　房屋安全鉴定机构和其他符合条件的单位进行鉴定时，应当有两名以上鉴定人员参加。
阶段义务
-/
def check_c6254c05db57_21 : Clause := .duty "房屋安全鉴定机构和其他符合条件的单位进行鉴定时" "" "有两名以上鉴定人员参加"
theorem rule_c6254c05db57_21 (f : Key → Fact) :
    evaluate check_c6254c05db57_21 f = .opposed ↔ Opposed check_c6254c05db57_21 f :=
  opposed_iff _ _
example : probes check_c6254c05db57_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第二十一条（节选）　旗县区人民政府在承办诉求事项时，应当根据所属部门权责清单确定主办单位。
阶段义务
-/
def check_31938b23826a_21 : Clause := .duty "旗县区人民政府在承办诉求事项时" "" "根据所属部门权责清单确定主办单位"
theorem rule_31938b23826a_21 (f : Key → Fact) :
    evaluate check_31938b23826a_21 f = .opposed ↔ Opposed check_31938b23826a_21 f :=
  opposed_iff _ _
example : probes check_31938b23826a_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第三十一条（节选）　殡葬服务机构在存放和运送遗体、骨灰时，不得对遗体和骨灰造成损毁、遗失。
阶段禁止
-/
def check_8804e5c6d0ff_31 : Clause := .ban "殡葬服务机构在存放和运送遗体、骨灰时" "" "对遗体和骨灰造成损毁、遗失"
theorem rule_8804e5c6d0ff_31 (f : Key → Fact) :
    evaluate check_8804e5c6d0ff_31 f = .opposed ↔ Opposed check_8804e5c6d0ff_31 f :=
  opposed_iff _ _
example : probes check_8804e5c6d0ff_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第三十七条（节选）　未经批准，不得兴建和变相兴建经营性公墓。
批准或同意等前提
-/
def check_8804e5c6d0ff_37 : Clause := .ban "未经批准" "" "兴建和变相兴建经营性公墓"
theorem rule_8804e5c6d0ff_37 (f : Key → Fact) :
    evaluate check_8804e5c6d0ff_37 f = .opposed ↔ Opposed check_8804e5c6d0ff_37 f :=
  opposed_iff _ _
example : probes check_8804e5c6d0ff_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第十条（节选）　经批准的规划需要修改时，应当履行原审批程序。
阶段义务
-/
def check_254c8a2a0995_10 : Clause := .duty "经批准的规划需要修改时" "" "履行原审批程序"
theorem rule_254c8a2a0995_10 (f : Key → Fact) :
    evaluate check_254c8a2a0995_10 f = .opposed ↔ Opposed check_254c8a2a0995_10 f :=
  opposed_iff _ _
example : probes check_254c8a2a0995_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第十二条（节选）　市、旗县区人民政府发展改革部门在建设项目的审批过程中，应当按照海绵城市建设要求进行审核。
阶段义务
-/
def check_ca3361116b48_12 : Clause := .duty "市、旗县区人民政府发展改革部门在建设项目的审批过程中" "" "按照海绵城市建设要求进行审核"
theorem rule_ca3361116b48_12 (f : Key → Fact) :
    evaluate check_ca3361116b48_12 f = .opposed ↔ Opposed check_ca3361116b48_12 f :=
  opposed_iff _ _
example : probes check_ca3361116b48_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第十三条（节选）　林业草原主管部门在批准修复方案前，应当征求自然资源、生态环境、水行政、农牧、住房和城乡建设等有关部门的意见。
阶段义务
-/
def check_73999f8dd6fe_13 : Clause := .duty "林业草原主管部门在批准修复方案前" "" "征求自然资源、生态环境、水行政、农牧、住房和城乡建设等有关部门的意见"
theorem rule_73999f8dd6fe_13 (f : Key → Fact) :
    evaluate check_73999f8dd6fe_13 f = .opposed ↔ Opposed check_73999f8dd6fe_13 f :=
  opposed_iff _ _
example : probes check_73999f8dd6fe_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第十六条（节选）　临时使用湿地期满后，用地单位或者个人应当恢复湿地面积和生态条件。
阶段义务
-/
def check_73999f8dd6fe_16 : Clause := .duty "临时使用湿地期满后" "用地单位或者个人" "恢复湿地面积和生态条件"
theorem rule_73999f8dd6fe_16 (f : Key → Fact) :
    evaluate check_73999f8dd6fe_16 f = .opposed ↔ Opposed check_73999f8dd6fe_16 f :=
  opposed_iff _ _
example : probes check_73999f8dd6fe_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第三十二条（节选）　燃气燃烧器具与燃气管道、燃气气瓶减压阀采用软管连接时，应当采用专用燃具连接软管。
阶段义务
-/
def check_88d370355f8e_32 : Clause := .duty "燃气燃烧器具与燃气管道、燃气气瓶减压阀采用软管连接时" "" "采用专用燃具连接软管"
theorem rule_88d370355f8e_32 (f : Key → Fact) :
    evaluate check_88d370355f8e_32 f = .opposed ↔ Opposed check_88d370355f8e_32 f :=
  opposed_iff _ _
example : probes check_88d370355f8e_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第十四条（节选）　企业产品结构或者工艺发生变化时，应当及时复测。
阶段义务
-/
def check_f1a076bad943_14 : Clause := .duty "企业产品结构或者工艺发生变化时" "" "及时复测"
theorem rule_f1a076bad943_14 (f : Key → Fact) :
    evaluate check_f1a076bad943_14 f = .opposed ↔ Opposed check_f1a076bad943_14 f :=
  opposed_iff _ _
example : probes check_f1a076bad943_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第二十七条（节选）　市、长城所在地旗县区人民政府文物主管部门接到举报后，应当及时进行调查处理。
阶段义务
-/
def check_c3a324e72b22_27 : Clause := .duty "市、长城所在地旗县区人民政府文物主管部门接到举报后" "" "及时进行调查处理"
theorem rule_c3a324e72b22_27 (f : Key → Fact) :
    evaluate check_c3a324e72b22_27 f = .opposed ↔ Opposed check_c3a324e72b22_27 f :=
  opposed_iff _ _
example : probes check_c3a324e72b22_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
