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

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第十五条（节选）　物业使用人违反物业管理相关法律法规、管理规约规定的，有关业主应当承担连带责任。
条件义务
-/
def check_59faf37ad97a_15 : Clause := .duty "物业使用人违反物业管理相关法律法规、管理规约规定的" "有关业主" "承担连带责任"
theorem rule_59faf37ad97a_15 (f : Key → Fact) :
    evaluate check_59faf37ad97a_15 f = .opposed ↔ Opposed check_59faf37ad97a_15 f :=
  opposed_iff _ _
example : probes check_59faf37ad97a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第三十八条（节选）　业主委员会向银行申请开户时需要提供备案证明等材料的，物业所在地住房和城乡建设主管部门应当出具。
条件义务
-/
def check_59faf37ad97a_38 : Clause := .duty "业主委员会向银行申请开户时需要提供备案证明等材料的" "物业所在地住房和城乡建设主管部门" "出具"
theorem rule_59faf37ad97a_38 (f : Key → Fact) :
    evaluate check_59faf37ad97a_38 f = .opposed ↔ Opposed check_59faf37ad97a_38 f :=
  opposed_iff _ _
example : probes check_59faf37ad97a_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第三十九条（节选）　管理规约规定或者业主（代表）大会决定委托有资质的中介机构对共有部分经营收益的收支情况进行审计的，业主委员会不得拒绝。
条件禁止
-/
def check_59faf37ad97a_39 : Clause := .ban "管理规约规定或者业主（代表）大会决定委托有资质的中介机构对共有部分经营收益的收支情况进行审计的" "业主委员会" "拒绝"
theorem rule_59faf37ad97a_39 (f : Key → Fact) :
    evaluate check_59faf37ad97a_39 f = .opposed ↔ Opposed check_59faf37ad97a_39 f :=
  opposed_iff _ _
example : probes check_59faf37ad97a_39 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第四十条（节选）　街道办事处（乡镇人民政府）和居（村）民委员会应当加强对业主自行管理物业的监督和指导，并给予必要的支持和协助。
并列义务
-/
def check_59faf37ad97a_40 : Clause := .both "街道办事处（乡镇人民政府）和居（村）民委员会" "加强对业主自行管理物业的监督和指导" "给予必要的支持和协助"
theorem rule_59faf37ad97a_40 (f : Key → Fact) :
    evaluate check_59faf37ad97a_40 f = .opposed ↔ Opposed check_59faf37ad97a_40 f :=
  opposed_iff _ _
example : probes check_59faf37ad97a_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第四十三条（节选）　物业服务企业根据物业服务合同的约定将物业管理区域内的专项服务业务委托给专业性服务机构的，应当告知业主委员会并向全体业主公示。
条件义务
-/
def check_59faf37ad97a_43 : Clause := .duty "物业服务企业根据物业服务合同的约定将物业管理区域内的专项服务业务委托给专业性服务机构的" "" "告知业主委员会并向全体业主公示"
theorem rule_59faf37ad97a_43 (f : Key → Fact) :
    evaluate check_59faf37ad97a_43 f = .opposed ↔ Opposed check_59faf37ad97a_43 f :=
  opposed_iff _ _
example : probes check_59faf37ad97a_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第五十条（节选）　物业服务企业提供的服务未达到合同约定标准的，应当承担相应违约责任。
条件义务
-/
def check_59faf37ad97a_50 : Clause := .duty "物业服务企业提供的服务未达到合同约定标准的" "" "承担相应违约责任"
theorem rule_59faf37ad97a_50 (f : Key → Fact) :
    evaluate check_59faf37ad97a_50 f = .opposed ↔ Opposed check_59faf37ad97a_50 f :=
  opposed_iff _ _
example : probes check_59faf37ad97a_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第五十一条（节选）　物业服务企业要求业主委员会协助收取业主欠缴物业费的，业主委员会应当给予协助。
条件义务
-/
def check_59faf37ad97a_51 : Clause := .duty "物业服务企业要求业主委员会协助收取业主欠缴物业费的" "业主委员会" "给予协助"
theorem rule_59faf37ad97a_51 (f : Key → Fact) :
    evaluate check_59faf37ad97a_51 f = .opposed ↔ Opposed check_59faf37ad97a_51 f :=
  opposed_iff _ _
example : probes check_59faf37ad97a_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第五十六条（节选）　未配置专用烟道的，不得用于餐饮经营。
条件禁止
-/
def check_59faf37ad97a_56 : Clause := .ban "未配置专用烟道的" "" "用于餐饮经营"
theorem rule_59faf37ad97a_56 (f : Key → Fact) :
    evaluate check_59faf37ad97a_56 f = .opposed ↔ Opposed check_59faf37ad97a_56 f :=
  opposed_iff _ _
example : probes check_59faf37ad97a_56 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第六十一条（节选）　因日常管理或者维护保养不当等原因导致电梯无法正常使用的，物业服务企业应当依法承担相应的责任。
条件义务
-/
def check_59faf37ad97a_61 : Clause := .duty "因日常管理或者维护保养不当等原因导致电梯无法正常使用的" "物业服务企业" "依法承担相应的责任"
theorem rule_59faf37ad97a_61 (f : Key → Fact) :
    evaluate check_59faf37ad97a_61 f = .opposed ↔ Opposed check_59faf37ad97a_61 f :=
  opposed_iff _ _
example : probes check_59faf37ad97a_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第六十七条（节选）　业主分户账面住宅专项维修资金余额不足首期交存额百分之三十的，应当及时续交。
条件义务
-/
def check_59faf37ad97a_67 : Clause := .duty "业主分户账面住宅专项维修资金余额不足首期交存额百分之三十的" "" "及时续交"
theorem rule_59faf37ad97a_67 (f : Key → Fact) :
    evaluate check_59faf37ad97a_67 f = .opposed ↔ Opposed check_59faf37ad97a_67 f :=
  opposed_iff _ _
example : probes check_59faf37ad97a_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第十五条（节选）　移出保护名录的，应当报市人民政府备案。
条件义务
-/
def check_1df13cb0f7ea_15 : Clause := .duty "移出保护名录的" "" "报市人民政府备案"
theorem rule_1df13cb0f7ea_15 (f : Key → Fact) :
    evaluate check_1df13cb0f7ea_15 f = .opposed ↔ Opposed check_1df13cb0f7ea_15 f :=
  opposed_iff _ _
example : probes check_1df13cb0f7ea_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第二十一条（节选）　历史建筑因损坏需要维修的，保护管理责任人应当制定维修方案并向县级人民政府住房和城乡建设主管部门报告。
条件义务
-/
def check_1df13cb0f7ea_21 : Clause := .duty "历史建筑因损坏需要维修的" "保护管理责任人" "制定维修方案并向县级人民政府住房和城乡建设主管部门报告"
theorem rule_1df13cb0f7ea_21 (f : Key → Fact) :
    evaluate check_1df13cb0f7ea_21 f = .opposed ↔ Opposed check_1df13cb0f7ea_21 f :=
  opposed_iff _ _
example : probes check_1df13cb0f7ea_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第二十二条（节选）　保护管理责任人不具备维修能力的，县级人民政府住房和城乡建设主管部门应当给予帮助。
条件义务
-/
def check_1df13cb0f7ea_22 : Clause := .duty "保护管理责任人不具备维修能力的" "县级人民政府住房和城乡建设主管部门" "给予帮助"
theorem rule_1df13cb0f7ea_22 (f : Key → Fact) :
    evaluate check_1df13cb0f7ea_22 f = .opposed ↔ Opposed check_1df13cb0f7ea_22 f :=
  opposed_iff _ _
example : probes check_1df13cb0f7ea_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第二十八条（节选）　农村居民住房被列入历史建筑保护名录的，不得擅自拆除。
条件禁止
-/
def check_1df13cb0f7ea_28 : Clause := .ban "农村居民住房被列入历史建筑保护名录的" "" "擅自拆除"
theorem rule_1df13cb0f7ea_28 (f : Key → Fact) :
    evaluate check_1df13cb0f7ea_28 f = .opposed ↔ Opposed check_1df13cb0f7ea_28 f :=
  opposed_iff _ _
example : probes check_1df13cb0f7ea_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第十四条（节选）　商场超市、餐饮服务等商业经营场所和游艺、歌舞等营业性文化娱乐场所使用设备、设施产生噪声的，不得超过噪声排放标准。
条件禁止
-/
def check_8a2ee72a6d2a_14 : Clause := .ban "商场超市、餐饮服务等商业经营场所和游艺、歌舞等营业性文化娱乐场所使用设备、设施产生噪声的" "" "超过噪声排放标准"
theorem rule_8a2ee72a6d2a_14 (f : Key → Fact) :
    evaluate check_8a2ee72a6d2a_14 f = .opposed ↔ Opposed check_8a2ee72a6d2a_14 f :=
  opposed_iff _ _
example : probes check_8a2ee72a6d2a_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第十八条（节选）　已经安装使用的空调器外机等室外设备发出的噪声干扰他人正常生活、工作和学习的，应当停止使用、重新安装或者采取隔音等措施防止、减轻噪声污染。
条件义务
-/
def check_8a2ee72a6d2a_18 : Clause := .duty "已经安装使用的空调器外机等室外设备发出的噪声干扰他人正常生活、工作和学习的" "" "停止使用、重新安装或者采取隔音等措施防止、减轻噪声污染"
theorem rule_8a2ee72a6d2a_18 (f : Key → Fact) :
    evaluate check_8a2ee72a6d2a_18 f = .opposed ↔ Opposed check_8a2ee72a6d2a_18 f :=
  opposed_iff _ _
example : probes check_8a2ee72a6d2a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第二十条（节选）　区域功能发生变化的，应当适时调整声环境功能区。
条件义务
-/
def check_8a2ee72a6d2a_20 : Clause := .duty "区域功能发生变化的" "" "适时调整声环境功能区"
theorem rule_8a2ee72a6d2a_20 (f : Key → Fact) :
    evaluate check_8a2ee72a6d2a_20 f = .opposed ↔ Opposed check_8a2ee72a6d2a_20 f :=
  opposed_iff _ _
example : probes check_8a2ee72a6d2a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第二十四条（节选）　接到投诉、举报的部门应当及时处理，并反馈处理结果。
并列义务
-/
def check_8a2ee72a6d2a_24 : Clause := .both "接到投诉、举报的部门" "及时处理" "反馈处理结果"
theorem rule_8a2ee72a6d2a_24 (f : Key → Fact) :
    evaluate check_8a2ee72a6d2a_24 f = .opposed ↔ Opposed check_8a2ee72a6d2a_24 f :=
  opposed_iff _ _
example : probes check_8a2ee72a6d2a_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第十八条（节选）　城市新建、改建、扩建公共设施项目的，应当在规划设计和竣工验收阶段征求城市管理主管部门的意见。
条件义务
-/
def check_b173d151d448_18 : Clause := .duty "城市新建、改建、扩建公共设施项目的" "" "在规划设计和竣工验收阶段征求城市管理主管部门的意见"
theorem rule_b173d151d448_18 (f : Key → Fact) :
    evaluate check_b173d151d448_18 f = .opposed ↔ Opposed check_b173d151d448_18 f :=
  opposed_iff _ _
example : probes check_b173d151d448_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第三十八条（节选）　出现污浊、损坏、脱落的，管理单位应当及时清洗、修复。
条件义务
-/
def check_b173d151d448_38 : Clause := .duty "出现污浊、损坏、脱落的" "管理单位" "及时清洗、修复"
theorem rule_b173d151d448_38 (f : Key → Fact) :
    evaluate check_b173d151d448_38 f = .opposed ↔ Opposed check_b173d151d448_38 f :=
  opposed_iff _ _
example : probes check_b173d151d448_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文节选
第十八条（节选）　建设工程施工范围内有地下燃气管道等重要燃气设施的，建设单位应当会同施工单位与管道燃气经营者共同制定燃气设施保护方案。
条件义务
-/
def check_b5f1390bb0a3_18 : Clause := .duty "建设工程施工范围内有地下燃气管道等重要燃气设施的" "建设单位" "会同施工单位与管道燃气经营者共同制定燃气设施保护方案"
theorem rule_b5f1390bb0a3_18 (f : Key → Fact) :
    evaluate check_b5f1390bb0a3_18 f = .opposed ↔ Opposed check_b5f1390bb0a3_18 f :=
  opposed_iff _ _
example : probes check_b5f1390bb0a3_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市矿区生态修复与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
原文节选
第十一条（节选）　分区、分期进行生态修复的，应当分区、分期提出验收申请。
条件义务
-/
def check_b3860ac16f17_11 : Clause := .duty "分区、分期进行生态修复的" "" "分区、分期提出验收申请"
theorem rule_b3860ac16f17_11 (f : Key → Fact) :
    evaluate check_b3860ac16f17_11 f = .opposed ↔ Opposed check_b3860ac16f17_11 f :=
  opposed_iff _ _
example : probes check_b3860ac16f17_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市矿区生态修复与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
原文节选
第十六条（节选）　发现未按照矿区生态修复方案进行生态修复的，应当及时督促采矿权人、历史遗留的废弃矿区生态修复项目承担单位整改。
条件义务
-/
def check_b3860ac16f17_16 : Clause := .duty "发现未按照矿区生态修复方案进行生态修复的" "" "及时督促采矿权人、历史遗留的废弃矿区生态修复项目承担单位整改"
theorem rule_b3860ac16f17_16 (f : Key → Fact) :
    evaluate check_b3860ac16f17_16 f = .opposed ↔ Opposed check_b3860ac16f17_16 f :=
  opposed_iff _ _
example : probes check_b3860ac16f17_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第七条（节选）　向市人民代表大会及其常务委员会提出下一年度立法建议项目的，应当于每年第三季度向市人民代表大会常务委员会提出。
条件义务
-/
def check_fd807b6b9127_7 : Clause := .duty "向市人民代表大会及其常务委员会提出下一年度立法建议项目的" "" "于每年第三季度向市人民代表大会常务委员会提出"
theorem rule_fd807b6b9127_7 (f : Key → Fact) :
    evaluate check_fd807b6b9127_7 f = .opposed ↔ Opposed check_fd807b6b9127_7 f :=
  opposed_iff _ _
example : probes check_fd807b6b9127_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第二十九条（节选）　主任会议决定不列入市人民代表大会常务委员会会议议程的，应当向市人民代表大会常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_fd807b6b9127_29 : Clause := .duty "主任会议决定不列入市人民代表大会常务委员会会议议程的" "" "向市人民代表大会常务委员会会议报告或者向提案人说明"
theorem rule_fd807b6b9127_29 (f : Key → Fact) :
    evaluate check_fd807b6b9127_29 f = .opposed ↔ Opposed check_fd807b6b9127_29 f :=
  opposed_iff _ _
example : probes check_fd807b6b9127_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第三十五条（节选）　对市人民代表大会有关专门委员会或者市人民代表大会常务委员会有关工作机构的审议或者审查意见没有采纳的，应当向市人民代表大会有关专门委员会或者市人民代表大会常务委员会有关工作机构反馈。
条件义务
-/
def check_fd807b6b9127_35 : Clause := .duty "对市人民代表大会有关专门委员会或者市人民代表大会常务委员会有关工作机构的审议或者审查意见没有采纳的" "" "向市人民代表大会有关专门委员会或者市人民代表大会常务委员会有关工作机构反馈"
theorem rule_fd807b6b9127_35 (f : Key → Fact) :
    evaluate check_fd807b6b9127_35 f = .opposed ↔ Opposed check_fd807b6b9127_35 f :=
  opposed_iff _ _
example : probes check_fd807b6b9127_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第六十三条（节选）　法规施行后上位法制定、修改或者废止的，实施法规的主管部门应当及时提出修改或者废止法规的意见和建议。
条件义务
-/
def check_fd807b6b9127_63 : Clause := .duty "法规施行后上位法制定、修改或者废止的" "实施法规的主管部门" "及时提出修改或者废止法规的意见和建议"
theorem rule_fd807b6b9127_63 (f : Key → Fact) :
    evaluate check_fd807b6b9127_63 f = .opposed ↔ Opposed check_fd807b6b9127_63 f :=
  opposed_iff _ _
example : probes check_fd807b6b9127_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第六十四条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_fd807b6b9127_64 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_fd807b6b9127_64 (f : Key → Fact) :
    evaluate check_fd807b6b9127_64 f = .opposed ↔ Opposed check_fd807b6b9127_64 f :=
  opposed_iff _ _
example : probes check_fd807b6b9127_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第十一条（节选）　号牌或者登记证遗失、损毁的，车辆所有人应当及时向公安机关交通管理部门申请补发。
条件义务
-/
def check_5d7f81370d13_11 : Clause := .duty "号牌或者登记证遗失、损毁的" "车辆所有人" "及时向公安机关交通管理部门申请补发"
theorem rule_5d7f81370d13_11 (f : Key → Fact) :
    evaluate check_5d7f81370d13_11 f = .opposed ↔ Opposed check_5d7f81370d13_11 f :=
  opposed_iff _ _
example : probes check_5d7f81370d13_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第二十二条（节选）　已建成通车的道路增设或者封闭通道、出入口可能影响道路交通安全的，相关主管部门或者机构应当征求公安机关交通管理部门的意见。
条件义务
-/
def check_5d7f81370d13_22 : Clause := .duty "已建成通车的道路增设或者封闭通道、出入口可能影响道路交通安全的" "相关主管部门或者机构" "征求公安机关交通管理部门的意见"
theorem rule_5d7f81370d13_22 (f : Key → Fact) :
    evaluate check_5d7f81370d13_22 f = .opposed ↔ Opposed check_5d7f81370d13_22 f :=
  opposed_iff _ _
example : probes check_5d7f81370d13_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
