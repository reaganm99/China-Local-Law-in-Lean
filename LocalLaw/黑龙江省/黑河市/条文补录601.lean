import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第二十六条（节选）　新设行政许可、行政收费、行政处罚、行政强制措施和其他涉及行政管理部门与管理相对人之间重大利害关系的，起草单位应当组织立法听证，并将听证报告作为法规草案附件一并报送。
条件下的两项义务
-/
def check_d1e809aaf680_26 : Branch := ⟨.dd, "新设行政许可、行政收费、行政处罚、行政强制措施和其他涉及行政管理部门与管理相对人之间重大利害关系的", "起草单位", "组织立法听证", "将听证报告作为法规草案附件一并报送"⟩
theorem rule_d1e809aaf680_26 (e) :
    evaluate check_d1e809aaf680_26 e = .opposed ↔ Violated check_d1e809aaf680_26 e :=
  conflict_iff _ _
example : tests check_d1e809aaf680_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
分句条件义务
-/
def check_b1cd00625b3f_16 : Branch := ⟨.d, "不列入常务委员会会议议程的", "", "向常务委员会会议报告或者向提案人说明", ""⟩
theorem rule_b1cd00625b3f_16 (e) :
    evaluate check_b1cd00625b3f_16 e = .opposed ↔ Violated check_b1cd00625b3f_16 e :=
  conflict_iff _ _
example : tests check_b1cd00625b3f_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第三十一条（节选）　常务委员会听取和审议专项工作报告前，常务委员会工作机构、办事机构应当将各方面对该项工作的意见汇总，交由市人民政府、市监察委员会、市中级人民法院、市人民检察院研究并在专项工作报告中作出回应。
分句条件义务
-/
def check_b1cd00625b3f_31 : Branch := ⟨.d, "常务委员会听取和审议专项工作报告前", "常务委员会工作机构、办事机构", "将各方面对该项工作的意见汇总，交由市人民政府、市监察委员会、市中级人民法院、市人民检察院研究并在专项工作报告中作出回应", ""⟩
theorem rule_b1cd00625b3f_31 (e) :
    evaluate check_b1cd00625b3f_31 e = .opposed ↔ Violated check_b1cd00625b3f_31 e :=
  conflict_iff _ _
example : tests check_b1cd00625b3f_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第十八条（节选）　情节严重的，应当停止提供信息服务。
分句条件义务
-/
def check_4bab1cb1801d_18 : Branch := ⟨.d, "情节严重的", "", "停止提供信息服务", ""⟩
theorem rule_4bab1cb1801d_18 (e) :
    evaluate check_4bab1cb1801d_18 e = .opposed ↔ Violated check_4bab1cb1801d_18 e :=
  conflict_iff _ _
example : tests check_4bab1cb1801d_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第二十五条（节选）　机动车、非机动车驾驶人应当按照停车标识有序停放车辆，不得在城市道路和公共场地施划的停车泊位以外的区域停放车辆。
义务与禁止
-/
def check_0667f4dd3dec_25 : Branch := ⟨.db, "", "机动车、非机动车驾驶人", "按照停车标识有序停放车辆", "在城市道路和公共场地施划的停车泊位以外的区域停放车辆"⟩
theorem rule_0667f4dd3dec_25 (e) :
    evaluate check_0667f4dd3dec_25 e = .opposed ↔ Violated check_0667f4dd3dec_25 e :=
  conflict_iff _ _
example : tests check_0667f4dd3dec_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第二十八条（节选）　出现污损、断亮等情形的，应当及时清洗、修复或者更换；
分句条件义务
-/
def check_0667f4dd3dec_28 : Branch := ⟨.d, "出现污损、断亮等情形的", "", "及时清洗、修复或者更换", ""⟩
theorem rule_0667f4dd3dec_28 (e) :
    evaluate check_0667f4dd3dec_28 e = .opposed ↔ Violated check_0667f4dd3dec_28 e :=
  conflict_iff _ _
example : tests check_0667f4dd3dec_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第三十三条（节选）　不听劝阻或者制止无效的，应当及时报告有关部门。
分句条件义务
-/
def check_b6d9d8eb846f_33 : Branch := ⟨.d, "不听劝阻或者制止无效的", "", "及时报告有关部门", ""⟩
theorem rule_b6d9d8eb846f_33 (e) :
    evaluate check_b6d9d8eb846f_33 e = .opposed ↔ Violated check_b6d9d8eb846f_33 e :=
  conflict_iff _ _
example : tests check_b6d9d8eb846f_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第二十一条（节选）　能够解决的，应当及时解决，并将事项录入网格化管理服务信息平台备案；
条件下的两项义务
-/
def check_0b076f2f1946_21 : Branch := ⟨.dd, "能够解决的", "", "及时解决", "将事项录入网格化管理服务信息平台备案"⟩
theorem rule_0b076f2f1946_21 (e) :
    evaluate check_0b076f2f1946_21 e = .opposed ↔ Violated check_0b076f2f1946_21 e :=
  conflict_iff _ _
example : tests check_0b076f2f1946_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
