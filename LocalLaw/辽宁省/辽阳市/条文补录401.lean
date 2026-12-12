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

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第十一条（节选）　不可移动文物保护管理责任人发生变更的，应当重新签订文物保护管理责任书。
条件义务
-/
def check_43395950b01d_11 : Clause := .duty "不可移动文物保护管理责任人发生变更的" "" "重新签订文物保护管理责任书"
theorem rule_43395950b01d_11 (f : Key → Fact) :
    evaluate check_43395950b01d_11 f = .opposed ↔ Opposed check_43395950b01d_11 f :=
  opposed_iff _ _
example : probes check_43395950b01d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第十九条（节选）　修缮方案变更的，应当重新报原批准机关批准。
条件义务
-/
def check_43395950b01d_19 : Clause := .duty "修缮方案变更的" "" "重新报原批准机关批准"
theorem rule_43395950b01d_19 (f : Key → Fact) :
    evaluate check_43395950b01d_19 f = .opposed ↔ Opposed check_43395950b01d_19 f :=
  opposed_iff _ _
example : probes check_43395950b01d_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第二十四条（节选）　因特殊情况无法避开的，应当按照有关法律、法规规定对不可移动文物进行原址保护或者异地迁移保护。
条件义务
-/
def check_43395950b01d_24 : Clause := .duty "因特殊情况无法避开的" "" "按照有关法律、法规规定对不可移动文物进行原址保护或者异地迁移保护"
theorem rule_43395950b01d_24 (f : Key → Fact) :
    evaluate check_43395950b01d_24 f = .opposed ↔ Opposed check_43395950b01d_24 f :=
  opposed_iff _ _
example : probes check_43395950b01d_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第二十七条（节选）　公民、法人和其他组织因依法采取不可移动文物保护措施或者配合政府进行不可移动文物保护而遭受损失的，市、县（市）区人民政府应当对其损失予以补偿。
条件义务
-/
def check_43395950b01d_27 : Clause := .duty "公民、法人和其他组织因依法采取不可移动文物保护措施或者配合政府进行不可移动文物保护而遭受损失的" "市、县（市）区人民政府" "对其损失予以补偿"
theorem rule_43395950b01d_27 (f : Key → Fact) :
    evaluate check_43395950b01d_27 f = .opposed ↔ Opposed check_43395950b01d_27 f :=
  opposed_iff _ _
example : probes check_43395950b01d_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第二十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_4aa6790e2e10_27 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_4aa6790e2e10_27 (f : Key → Fact) :
    evaluate check_4aa6790e2e10_27 f = .opposed ↔ Opposed check_4aa6790e2e10_27 f :=
  opposed_iff _ _
example : probes check_4aa6790e2e10_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第七十一条（节选）　有关单位未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_4aa6790e2e10_71 : Clause := .duty "有关单位未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_4aa6790e2e10_71 (f : Key → Fact) :
    evaluate check_4aa6790e2e10_71 f = .opposed ↔ Opposed check_4aa6790e2e10_71 f :=
  opposed_iff _ _
example : probes check_4aa6790e2e10_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第五条（节选）　市、县（市）区人民政府应当组织历史文化名城保护的评估工作，并每年向同级人民代表大会常务委员会报告本行政区域内历史文化名城保护工作情况。
并列义务
-/
def check_645ab9e87136_5 : Clause := .both "市、县（市）区人民政府" "组织历史文化名城保护的评估工作" "每年向同级人民代表大会常务委员会报告本行政区域内历史文化名城保护工作情况"
theorem rule_645ab9e87136_5 (f : Key → Fact) :
    evaluate check_645ab9e87136_5 f = .opposed ↔ Opposed check_645ab9e87136_5 f :=
  opposed_iff _ _
example : probes check_645ab9e87136_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第二十九条（节选）　确需修改的，应当按照规划技术规范的要求拟定修改方案并向城乡规划主管部门重新报送审查。
条件义务
-/
def check_bfe44ea86808_29 : Clause := .duty "确需修改的" "" "按照规划技术规范的要求拟定修改方案并向城乡规划主管部门重新报送审查"
theorem rule_bfe44ea86808_29 (f : Key → Fact) :
    evaluate check_bfe44ea86808_29 f = .opposed ↔ Opposed check_bfe44ea86808_29 f :=
  opposed_iff _ _
example : probes check_bfe44ea86808_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第三十四条（节选）　申请变更建设单位(个人)名称的，应当提供相关合同和发展和改革、土地管理、工商行政管理等部门或者单位出具的证明文件。
条件义务
-/
def check_bfe44ea86808_34 : Clause := .duty "申请变更建设单位(个人)名称的" "" "提供相关合同和发展和改革、土地管理、工商行政管理等部门或者单位出具的证明文件"
theorem rule_bfe44ea86808_34 (f : Key → Fact) :
    evaluate check_bfe44ea86808_34 f = .opposed ↔ Opposed check_bfe44ea86808_34 f :=
  opposed_iff _ _
example : probes check_bfe44ea86808_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文节选
第五十一条（节选）　派驻地人民政府及其城乡规划主管部门拒不纠正城乡规划违法行为的，市人民政府及其城乡规划主管部门应当责令其改正。
条件义务
-/
def check_bfe44ea86808_51 : Clause := .duty "派驻地人民政府及其城乡规划主管部门拒不纠正城乡规划违法行为的" "市人民政府及其城乡规划主管部门" "责令其改正"
theorem rule_bfe44ea86808_51 (f : Key → Fact) :
    evaluate check_bfe44ea86808_51 f = .opposed ↔ Opposed check_bfe44ea86808_51 f :=
  opposed_iff _ _
example : probes check_bfe44ea86808_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文节选
第三十八条（节选）　经批准拆除、迁移、改建、关闭环境卫生设施的，应当按照施工质量标准和时限先建后拆或者补偿。
条件义务
-/
def check_3e34c64940f9_38 : Clause := .duty "经批准拆除、迁移、改建、关闭环境卫生设施的" "" "按照施工质量标准和时限先建后拆或者补偿"
theorem rule_3e34c64940f9_38 (f : Key → Fact) :
    evaluate check_3e34c64940f9_38 f = .opposed ↔ Opposed check_3e34c64940f9_38 f :=
  opposed_iff _ _
example : probes check_3e34c64940f9_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第二十三条（节选）　国家机关、企业事业单位、社会组织应当将文明行为规范纳入本单位职业规范要求，并将文明行为规范纳入本单位入职培训、岗位培训内容。
并列义务
-/
def check_94b247d91894_23 : Clause := .both "国家机关、企业事业单位、社会组织" "将文明行为规范纳入本单位职业规范要求" "将文明行为规范纳入本单位入职培训、岗位培训内容"
theorem rule_94b247d91894_23 (f : Key → Fact) :
    evaluate check_94b247d91894_23 f = .opposed ↔ Opposed check_94b247d91894_23 f :=
  opposed_iff _ _
example : probes check_94b247d91894_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第二十四条（节选）　未依法取得出境旅游或边境旅游业务许可的，不得经营出境旅游或边境旅游业务。
条件禁止
-/
def check_a1555adecda5_24 : Clause := .ban "未依法取得出境旅游或边境旅游业务许可的" "" "经营出境旅游或边境旅游业务"
theorem rule_a1555adecda5_24 (f : Key → Fact) :
    evaluate check_a1555adecda5_24 f = .opposed ↔ Opposed check_a1555adecda5_24 f :=
  opposed_iff _ _
example : probes check_a1555adecda5_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第二十五条（节选）　旅行社临时聘用导游为旅游者提供服务的，应当依法及时足额支付导游服务费用。
条件义务
-/
def check_a1555adecda5_25 : Clause := .duty "旅行社临时聘用导游为旅游者提供服务的" "" "依法及时足额支付导游服务费用"
theorem rule_a1555adecda5_25 (f : Key → Fact) :
    evaluate check_a1555adecda5_25 f = .opposed ↔ Opposed check_a1555adecda5_25 f :=
  opposed_iff _ _
example : probes check_a1555adecda5_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第二十六条（节选）　不符合安全标准的，不得投入使用。
条件禁止
-/
def check_a1555adecda5_26 : Clause := .ban "不符合安全标准的" "" "投入使用"
theorem rule_a1555adecda5_26 (f : Key → Fact) :
    evaluate check_a1555adecda5_26 f = .opposed ↔ Opposed check_a1555adecda5_26 f :=
  opposed_iff _ _
example : probes check_a1555adecda5_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第十九条（节选）　市生态环境、水利部门应当对水源水质、水量和水源保护情况定期进行综合评估，并将评估结果报告本级人民政府。
并列义务
-/
def check_474d8c5b5e06_19 : Clause := .both "市生态环境、水利部门" "对水源水质、水量和水源保护情况定期进行综合评估" "将评估结果报告本级人民政府"
theorem rule_474d8c5b5e06_19 (f : Key → Fact) :
    evaluate check_474d8c5b5e06_19 f = .opposed ↔ Opposed check_474d8c5b5e06_19 f :=
  opposed_iff _ _
example : probes check_474d8c5b5e06_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第三十七条（节选）　单位违反生活垃圾分类管理规定受到行政处罚的，作出行政处罚的部门应当将行政处罚相关信息共享到公共信用信息平台。
条件义务
-/
def check_83e6d764a761_37 : Clause := .duty "单位违反生活垃圾分类管理规定受到行政处罚的" "作出行政处罚的部门" "将行政处罚相关信息共享到公共信用信息平台"
theorem rule_83e6d764a761_37 (f : Key → Fact) :
    evaluate check_83e6d764a761_37 f = .opposed ↔ Opposed check_83e6d764a761_37 f :=
  opposed_iff _ _
example : probes check_83e6d764a761_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
