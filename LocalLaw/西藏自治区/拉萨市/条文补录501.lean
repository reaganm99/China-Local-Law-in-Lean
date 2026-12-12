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

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第二十二条（节选）　常务委员会会议通过人事任命事项后，应当举行颁发任命书仪式和宪法宣誓仪式。
阶段义务
-/
def check_53f650789672_22 : Clause := .duty "常务委员会会议通过人事任命事项后" "" "举行颁发任命书仪式和宪法宣誓仪式"
theorem rule_53f650789672_22 (f : Key → Fact) :
    evaluate check_53f650789672_22 f = .opposed ↔ Opposed check_53f650789672_22 f :=
  opposed_iff _ _
example : probes check_53f650789672_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第十二条（节选）　规划的组织编制机关报送城市总体规划或镇总体规划时，应当将本级人民代表大会常务委员会组成人员或者镇人民代表大会代表的审议意见和根据审议意见修改规划的情况一并报送。
阶段义务
-/
def check_e7117aa80d4e_12 : Clause := .duty "规划的组织编制机关报送城市总体规划或镇总体规划时" "" "将本级人民代表大会常务委员会组成人员或者镇人民代表大会代表的审议意见和根据审议意见修改规划的情况一并报送"
theorem rule_e7117aa80d4e_12 (f : Key → Fact) :
    evaluate check_e7117aa80d4e_12 f = .opposed ↔ Opposed check_e7117aa80d4e_12 f :=
  opposed_iff _ _
example : probes check_e7117aa80d4e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第十四条（节选）　村庄规划在报送审批前，应当经村民会议或村民代表会议讨论同意。
阶段义务
-/
def check_e7117aa80d4e_14 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或村民代表会议讨论同意"
theorem rule_e7117aa80d4e_14 (f : Key → Fact) :
    evaluate check_e7117aa80d4e_14 f = .opposed ↔ Opposed check_e7117aa80d4e_14 f :=
  opposed_iff _ _
example : probes check_e7117aa80d4e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第二十一条（节选）　镇总体规划批准前，审批机关应当组织专家和有关部门进行审查。
阶段义务
-/
def check_e7117aa80d4e_21 : Clause := .duty "镇总体规划批准前" "审批机关" "组织专家和有关部门进行审查"
theorem rule_e7117aa80d4e_21 (f : Key → Fact) :
    evaluate check_e7117aa80d4e_21 f = .opposed ↔ Opposed check_e7117aa80d4e_21 f :=
  opposed_iff _ _
example : probes check_e7117aa80d4e_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第二十七条（节选）　自然资源行政主管部门在签订国有土地使用权出让合同以及核发建设用地规划许可证时，不得变更作为国有土地使用权出让合同组成部分的规划条件。
阶段禁止
-/
def check_e7117aa80d4e_27 : Clause := .ban "自然资源行政主管部门在签订国有土地使用权出让合同以及核发建设用地规划许可证时" "" "变更作为国有土地使用权出让合同组成部分的规划条件"
theorem rule_e7117aa80d4e_27 (f : Key → Fact) :
    evaluate check_e7117aa80d4e_27 f = .opposed ↔ Opposed check_e7117aa80d4e_27 f :=
  opposed_iff _ _
example : probes check_e7117aa80d4e_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第三十四条（节选）　土地储备机构在实施土地招、拍、挂前，应当持土地储备授权批准文件向自然资源行政主管部门申请规划许可手续。
阶段义务
-/
def check_e7117aa80d4e_34 : Clause := .duty "土地储备机构在实施土地招、拍、挂前" "" "持土地储备授权批准文件向自然资源行政主管部门申请规划许可手续"
theorem rule_e7117aa80d4e_34 (f : Key → Fact) :
    evaluate check_e7117aa80d4e_34 f = .opposed ↔ Opposed check_e7117aa80d4e_34 f :=
  opposed_iff _ _
example : probes check_e7117aa80d4e_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第四十四条（节选）　建设单位在建设项目的工程放线前，必须在施工现场醒目位置设置工程公示牌。
阶段义务
-/
def check_e7117aa80d4e_44 : Clause := .duty "建设单位在建设项目的工程放线前" "" "在施工现场醒目位置设置工程公示牌"
theorem rule_e7117aa80d4e_44 (f : Key → Fact) :
    evaluate check_e7117aa80d4e_44 f = .opposed ↔ Opposed check_e7117aa80d4e_44 f :=
  opposed_iff _ _
example : probes check_e7117aa80d4e_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第五十条（节选）　有关机构在依法处置房屋、土地权益前，应当向自然资源行政主管部门核实有关规划情况。
阶段义务
-/
def check_e7117aa80d4e_50 : Clause := .duty "有关机构在依法处置房屋、土地权益前" "" "向自然资源行政主管部门核实有关规划情况"
theorem rule_e7117aa80d4e_50 (f : Key → Fact) :
    evaluate check_e7117aa80d4e_50 f = .opposed ↔ Opposed check_e7117aa80d4e_50 f :=
  opposed_iff _ _
example : probes check_e7117aa80d4e_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第二十条（节选）　涉及城市公共供水设施的建设工程开工前，建设单位或者施工单位应当向城市公共供水单位查明地下供水管网情况。
阶段义务
-/
def check_5dca7e863091_20 : Clause := .duty "涉及城市公共供水设施的建设工程开工前" "建设单位或者施工单位" "向城市公共供水单位查明地下供水管网情况"
theorem rule_5dca7e863091_20 (f : Key → Fact) :
    evaluate check_5dca7e863091_20 f = .opposed ↔ Opposed check_5dca7e863091_20 f :=
  opposed_iff _ _
example : probes check_5dca7e863091_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第十一条（节选）　市政公用设施新建、改建、扩建时，建设单位应当在设计审查时征求有关主管部门意见。
阶段义务
-/
def check_4cba56d63f79_11 : Clause := .duty "市政公用设施新建、改建、扩建时" "建设单位" "在设计审查时征求有关主管部门意见"
theorem rule_4cba56d63f79_11 (f : Key → Fact) :
    evaluate check_4cba56d63f79_11 f = .opposed ↔ Opposed check_4cba56d63f79_11 f :=
  opposed_iff _ _
example : probes check_4cba56d63f79_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第三十四条（节选）　建设工程竣工后，施工单位或者建设单位应当及时清除弃物弃料和围挡、临时厕所、垃圾收集设施及其它临时建筑设施。
阶段义务
-/
def check_bd5b83cfad63_34 : Clause := .duty "建设工程竣工后" "施工单位或者建设单位" "及时清除弃物弃料和围挡、临时厕所、垃圾收集设施及其它临时建筑设施"
theorem rule_bd5b83cfad63_34 (f : Key → Fact) :
    evaluate check_bd5b83cfad63_34 f = .opposed ↔ Opposed check_bd5b83cfad63_34 f :=
  opposed_iff _ _
example : probes check_bd5b83cfad63_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第二十七条（节选）　志愿服务组织和志愿者开展志愿服务活动时，有关单位应当给予支持并提供便利和保障。
阶段义务
-/
def check_4f8c9b50beff_27 : Clause := .duty "志愿服务组织和志愿者开展志愿服务活动时" "有关单位" "给予支持并提供便利和保障"
theorem rule_4f8c9b50beff_27 (f : Key → Fact) :
    evaluate check_4f8c9b50beff_27 f = .opposed ↔ Opposed check_4f8c9b50beff_27 f :=
  opposed_iff _ _
example : probes check_4f8c9b50beff_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第二十二条（节选）　在新的防洪排涝工程系统建成之前，不得任意堵塞、填毁和改变原有的防洪排涝体系。
阶段禁止
-/
def check_f6f1d07f3e52_22 : Clause := .ban "在新的防洪排涝工程系统建成之前" "" "任意堵塞、填毁和改变原有的防洪排涝体系"
theorem rule_f6f1d07f3e52_22 (f : Key → Fact) :
    evaluate check_f6f1d07f3e52_22 f = .opposed ↔ Opposed check_f6f1d07f3e52_22 f :=
  opposed_iff _ _
example : probes check_f6f1d07f3e52_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第九条（节选）　新建物业出售时，建设单位应当将物业服务区域在商品房买卖合同中明示。
阶段义务
-/
def check_6ce3c5d2fad8_9 : Clause := .duty "新建物业出售时" "建设单位" "将物业服务区域在商品房买卖合同中明示"
theorem rule_6ce3c5d2fad8_9 (f : Key → Fact) :
    evaluate check_6ce3c5d2fad8_9 f = .opposed ↔ Opposed check_6ce3c5d2fad8_9 f :=
  opposed_iff _ _
example : probes check_6ce3c5d2fad8_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第四十一条（节选）　建设单位销售房屋前，应当制定临时管理规约。
阶段义务
-/
def check_6ce3c5d2fad8_41 : Clause := .duty "建设单位销售房屋前" "" "制定临时管理规约"
theorem rule_6ce3c5d2fad8_41 (f : Key → Fact) :
    evaluate check_6ce3c5d2fad8_41 f = .opposed ↔ Opposed check_6ce3c5d2fad8_41 f :=
  opposed_iff _ _
example : probes check_6ce3c5d2fad8_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第六十二条（节选）　有关行政管理部门在接到报告后，应当依法对违法行为予以制止或者依法处理。
阶段义务
-/
def check_6ce3c5d2fad8_62 : Clause := .duty "有关行政管理部门在接到报告后" "" "依法对违法行为予以制止或者依法处理"
theorem rule_6ce3c5d2fad8_62 (f : Key → Fact) :
    evaluate check_6ce3c5d2fad8_62 f = .opposed ↔ Opposed check_6ce3c5d2fad8_62 f :=
  opposed_iff _ _
example : probes check_6ce3c5d2fad8_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第十四条（节选）　未经老城区保护机构批准，不得擅自修缮、改造老城区内的建（构）筑物。
批准或同意等前提
-/
def check_f03be32c6508_14 : Clause := .ban "未经老城区保护机构批准" "" "擅自修缮、改造老城区内的建（构）筑物"
theorem rule_f03be32c6508_14 (f : Key → Fact) :
    evaluate check_f03be32c6508_14 f = .opposed ↔ Opposed check_f03be32c6508_14 f :=
  opposed_iff _ _
example : probes check_f03be32c6508_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
