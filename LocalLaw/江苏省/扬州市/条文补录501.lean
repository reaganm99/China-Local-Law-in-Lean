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

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第三十条（节选）　依法出租国有历史建筑时，应当在合同中载明保护和修缮义务。
阶段义务
-/
def check_234192e19514_30 : Clause := .duty "依法出租国有历史建筑时" "" "在合同中载明保护和修缮义务"
theorem rule_234192e19514_30 (f : Key → Fact) :
    evaluate check_234192e19514_30 f = .opposed ↔ Opposed check_234192e19514_30 f :=
  opposed_iff _ _
example : probes check_234192e19514_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第三十一条（节选）　依法出租非国有的文物保护单位、尚未核定公布为文物保护单位的不可移动文物、历史建筑时，双方当事人应当在合同中约定保护和修缮义务。
阶段义务
-/
def check_234192e19514_31 : Clause := .duty "依法出租非国有的文物保护单位、尚未核定公布为文物保护单位的不可移动文物、历史建筑时" "双方当事人" "在合同中约定保护和修缮义务"
theorem rule_234192e19514_31 (f : Key → Fact) :
    evaluate check_234192e19514_31 f = .opposed ↔ Opposed check_234192e19514_31 f :=
  opposed_iff _ _
example : probes check_234192e19514_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第二十五条（节选）　前期物业服务企业承接新建住宅物业前，应当会同建设单位对物业共有部分、共用设施设备进行检查和验收。
阶段义务
-/
def check_e2d6534afc19_25 : Clause := .duty "前期物业服务企业承接新建住宅物业前" "" "会同建设单位对物业共有部分、共用设施设备进行检查和验收"
theorem rule_e2d6534afc19_25 (f : Key → Fact) :
    evaluate check_e2d6534afc19_25 f = .opposed ↔ Opposed check_e2d6534afc19_25 f :=
  opposed_iff _ _
example : probes check_e2d6534afc19_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第三十五条（节选）　物业服务合同终止前，物业服务企业不得擅自撤离物业管理区域、停止物业服务。
阶段禁止
-/
def check_e2d6534afc19_35 : Clause := .ban "物业服务合同终止前" "物业服务企业" "擅自撤离物业管理区域、停止物业服务"
theorem rule_e2d6534afc19_35 (f : Key → Fact) :
    evaluate check_e2d6534afc19_35 f = .opposed ↔ Opposed check_e2d6534afc19_35 f :=
  opposed_iff _ _
example : probes check_e2d6534afc19_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第九条（节选）　市、县（市）人民政府制定国土空间总体规划时，应当合理布局儿童友好空间。
阶段义务
-/
def check_f52c6c48e12c_9 : Clause := .duty "市、县（市）人民政府制定国土空间总体规划时" "" "合理布局儿童友好空间"
theorem rule_f52c6c48e12c_9 (f : Key → Fact) :
    evaluate check_f52c6c48e12c_9 f = .opposed ↔ Opposed check_f52c6c48e12c_9 f :=
  opposed_iff _ _
example : probes check_f52c6c48e12c_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第十五条（节选）　新建、改建、扩建公园竣工后，建设单位应当依法组织验收。
阶段义务
-/
def check_8f2a63b7cb35_15 : Clause := .duty "新建、改建、扩建公园竣工后" "建设单位" "依法组织验收"
theorem rule_8f2a63b7cb35_15 (f : Key → Fact) :
    evaluate check_8f2a63b7cb35_15 f = .opposed ↔ Opposed check_8f2a63b7cb35_15 f :=
  opposed_iff _ _
example : probes check_8f2a63b7cb35_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第三十九条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的代表列席会议。
阶段义务
-/
def check_3416fc61315e_39 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的代表列席会议"
theorem rule_3416fc61315e_39 (f : Key → Fact) :
    evaluate check_3416fc61315e_39 f = .opposed ↔ Opposed check_3416fc61315e_39 f :=
  opposed_iff _ _
example : probes check_3416fc61315e_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第七十一条（节选）　法制工作委员会进行研究时，应当征求有关专门委员会、常务委员会有关工作机构、市人民政府法制机构、有关部门等方面的意见。
阶段义务
-/
def check_3416fc61315e_71 : Clause := .duty "法制工作委员会进行研究时" "" "征求有关专门委员会、常务委员会有关工作机构、市人民政府法制机构、有关部门等方面的意见"
theorem rule_3416fc61315e_71 (f : Key → Fact) :
    evaluate check_3416fc61315e_71 f = .opposed ↔ Opposed check_3416fc61315e_71 f :=
  opposed_iff _ _
example : probes check_3416fc61315e_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第十条（节选）　编制、调整与旅游业发展或者涉及具有明显旅游功能区域相关规划时，有关部门应当征求本级旅游主管部门的意见。
阶段义务
-/
def check_b96a6069c042_10 : Clause := .duty "编制、调整与旅游业发展或者涉及具有明显旅游功能区域相关规划时" "有关部门" "征求本级旅游主管部门的意见"
theorem rule_b96a6069c042_10 (f : Key → Fact) :
    evaluate check_b96a6069c042_10 f = .opposed ↔ Opposed check_b96a6069c042_10 f :=
  opposed_iff _ _
example : probes check_b96a6069c042_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第十二条（节选）　依法审批或者核准旅游资源开发项目时，有关部门应当征求本级旅游主管部门的意见。
阶段义务
-/
def check_b96a6069c042_12 : Clause := .duty "依法审批或者核准旅游资源开发项目时" "有关部门" "征求本级旅游主管部门的意见"
theorem rule_b96a6069c042_12 (f : Key → Fact) :
    evaluate check_b96a6069c042_12 f = .opposed ↔ Opposed check_b96a6069c042_12 f :=
  opposed_iff _ _
example : probes check_b96a6069c042_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第二十六条（节选）　补偿工程完工后，应当报请水行政主管部门进行验收。
阶段义务
-/
def check_dbd6dfd775c8_26 : Clause := .duty "补偿工程完工后" "" "报请水行政主管部门进行验收"
theorem rule_dbd6dfd775c8_26 (f : Key → Fact) :
    evaluate check_dbd6dfd775c8_26 f = .opposed ↔ Opposed check_dbd6dfd775c8_26 f :=
  opposed_iff _ _
example : probes check_dbd6dfd775c8_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文节选
第十二条（节选）　项目审查部门在建设项目审批、核准时，应当按照规定核实海绵城市建设有关内容或者要求。
阶段义务
-/
def check_1085ac98ba93_12 : Clause := .duty "项目审查部门在建设项目审批、核准时" "" "按照规定核实海绵城市建设有关内容或者要求"
theorem rule_1085ac98ba93_12 (f : Key → Fact) :
    evaluate check_1085ac98ba93_12 f = .opposed ↔ Opposed check_1085ac98ba93_12 f :=
  opposed_iff _ _
example : probes check_1085ac98ba93_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第三十一条（节选）　金融机构在老年人办理转账、汇款、购买金融产品等业务时，应当提示相应风险。
阶段义务
-/
def check_cf29c02bb1a5_31 : Clause := .duty "金融机构在老年人办理转账、汇款、购买金融产品等业务时" "" "提示相应风险"
theorem rule_cf29c02bb1a5_31 (f : Key → Fact) :
    evaluate check_cf29c02bb1a5_31 f = .opposed ↔ Opposed check_cf29c02bb1a5_31 f :=
  opposed_iff _ _
example : probes check_cf29c02bb1a5_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第三十七条（节选）　村民委员会、居民委员会在决策涉及村民、居民的重大事项时，应当听取老年人代表的意见和建议。
阶段义务
-/
def check_cf29c02bb1a5_37 : Clause := .duty "村民委员会、居民委员会在决策涉及村民、居民的重大事项时" "" "听取老年人代表的意见和建议"
theorem rule_cf29c02bb1a5_37 (f : Key → Fact) :
    evaluate check_cf29c02bb1a5_37 f = .opposed ↔ Opposed check_cf29c02bb1a5_37 f :=
  opposed_iff _ _
example : probes check_cf29c02bb1a5_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
