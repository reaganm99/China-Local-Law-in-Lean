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

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第七条（节选）　需要进行分割、合并的，应当符合国家和本市相关规定。
分句条件义务
-/
def check_bf55877ae53a_7 : Branch := ⟨.d, "需要进行分割、合并的", "", "符合国家和本市相关规定", ""⟩
theorem rule_bf55877ae53a_7 (e) :
    evaluate check_bf55877ae53a_7 e = .opposed ↔ Violated check_bf55877ae53a_7 e :=
  conflict_iff _ _
example : tests check_bf55877ae53a_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第十八条（节选）　因不动产权利设立、变更、转让、消灭等申请首次登记、变更登记、转移登记、注销登记的，应当按照国家和本市法律法规相关规定，持相关材料申请登记。
分句条件义务
-/
def check_bf55877ae53a_18 : Branch := ⟨.d, "因不动产权利设立、变更、转让、消灭等申请首次登记、变更登记、转移登记、注销登记的", "", "按照国家和本市法律法规相关规定，持相关材料申请登记", ""⟩
theorem rule_bf55877ae53a_18 (e) :
    evaluate check_bf55877ae53a_18 e = .opposed ↔ Violated check_bf55877ae53a_18 e :=
  conflict_iff _ _
example : tests check_bf55877ae53a_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第十条（节选）　自行实施专利或者许可他人实施专利的，应当依照法律、法规的规定，给予职务发明创造的发明人或者设计人报酬；
分句条件义务
-/
def check_2bfa62861a85_10 : Branch := ⟨.d, "自行实施专利或者许可他人实施专利的", "", "依照法律、法规的规定，给予职务发明创造的发明人或者设计人报酬", ""⟩
theorem rule_2bfa62861a85_10 (e) :
    evaluate check_2bfa62861a85_10 e = .opposed ↔ Violated check_2bfa62861a85_10 e :=
  conflict_iff _ _
example : tests check_2bfa62861a85_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第二十七条（节选）　专利行政执法人员在调查取证时，应当通知当事人及有关人员到场，并对涉及当事人的商业秘密予以保密。
条件下的两项义务
-/
def check_2bfa62861a85_27 : Branch := ⟨.dd, "专利行政执法人员在调查取证时", "", "通知当事人及有关人员到场", "对涉及当事人的商业秘密予以保密"⟩
theorem rule_2bfa62861a85_27 (e) :
    evaluate check_2bfa62861a85_27 e = .opposed ↔ Violated check_2bfa62861a85_27 e :=
  conflict_iff _ _
example : tests check_2bfa62861a85_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第二十九条（节选）　国家药品标准没有规定的，应当按照市药品监管部门制定的规范炮制和生产。
分句条件义务
-/
def check_081afdb5775d_29 : Branch := ⟨.d, "国家药品标准没有规定的", "", "按照市药品监管部门制定的规范炮制和生产", ""⟩
theorem rule_081afdb5775d_29 (e) :
    evaluate check_081afdb5775d_29 e = .opposed ↔ Violated check_081afdb5775d_29 e :=
  conflict_iff _ _
example : tests check_081afdb5775d_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第四十五条（节选）　任何组织或者个人不得对中医药作虚假、夸大宣传，不得冒用中医药名义牟取不正当利益。
两项禁止
-/
def check_081afdb5775d_45 : Branch := ⟨.bb, "", "任何组织或者个人", "对中医药作虚假、夸大宣传", "冒用中医药名义牟取不正当利益"⟩
theorem rule_081afdb5775d_45 (e) :
    evaluate check_081afdb5775d_45 e = .opposed ↔ Violated check_081afdb5775d_45 e :=
  conflict_iff _ _
example : tests check_081afdb5775d_45 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第十二条（节选）　学生伤害事故发生后，学校应当根据现有条件和能力及时采取措施救护受伤害学生，及时通知受伤害学生的父母或者其他监护人。
分句条件义务
-/
def check_911c981b2ee7_12 : Branch := ⟨.d, "学生伤害事故发生后", "学校", "根据现有条件和能力及时采取措施救护受伤害学生，及时通知受伤害学生的父母或者其他监护人", ""⟩
theorem rule_911c981b2ee7_12 (e) :
    evaluate check_911c981b2ee7_12 e = .opposed ↔ Violated check_911c981b2ee7_12 e :=
  conflict_iff _ _
example : tests check_911c981b2ee7_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第二十一条（节选）　承办单位为行政机关的，应当同时将答复抄送市人民政府办公厅。
分句条件义务
-/
def check_51bcb0cf8e0a_21 : Branch := ⟨.d, "承办单位为行政机关的", "", "同时将答复抄送市人民政府办公厅", ""⟩
theorem rule_51bcb0cf8e0a_21 (e) :
    evaluate check_51bcb0cf8e0a_21 e = .opposed ↔ Violated check_51bcb0cf8e0a_21 e :=
  conflict_iff _ _
example : tests check_51bcb0cf8e0a_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第二十三条（节选）　承办单位将办理结果答复代表后，应当对代表建议、批评和意见进行跟踪办理，落实办理结果。
分句条件义务
-/
def check_51bcb0cf8e0a_23 : Branch := ⟨.d, "承办单位将办理结果答复代表后", "", "对代表建议、批评和意见进行跟踪办理，落实办理结果", ""⟩
theorem rule_51bcb0cf8e0a_23 (e) :
    evaluate check_51bcb0cf8e0a_23 e = .opposed ↔ Violated check_51bcb0cf8e0a_23 e :=
  conflict_iff _ _
example : tests check_51bcb0cf8e0a_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955f2f17835a6b
原文节选
第十二条（节选）　主任会议成员不能出席会议的，必须事先向常务委员会主任或者受委托的副主任请假；
分句条件义务
-/
def check_b6d160302ee2_12 : Branch := ⟨.d, "主任会议成员不能出席会议的", "", "事先向常务委员会主任或者受委托的副主任请假", ""⟩
theorem rule_b6d160302ee2_12 (e) :
    evaluate check_b6d160302ee2_12 e = .opposed ↔ Violated check_b6d160302ee2_12 e :=
  conflict_iff _ _
example : tests check_b6d160302ee2_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文节选
第十八条（节选）　确定监督项目、开展监督工作时，应当认真听取代表和人民群众的意见，应当将代表建议、批评和意见中普遍关注的问题列为重点监督项目。
条件下的两项义务
-/
def check_e21a86e8a194_18 : Branch := ⟨.dd, "确定监督项目、开展监督工作时", "", "认真听取代表和人民群众的意见", "将代表建议、批评和意见中普遍关注的问题列为重点监督项目"⟩
theorem rule_e21a86e8a194_18 (e) :
    evaluate check_e21a86e8a194_18 e = .opposed ↔ Violated check_e21a86e8a194_18 e :=
  conflict_iff _ _
example : tests check_e21a86e8a194_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483
原文节选
第十一条（节选）　市人大常委会审议重大事项议案或者报告时，提请机关的主要负责人应当向市人大常委会会议作说明、听取意见，回答市人大常委会组成人员提出的问题。
分句条件义务
-/
def check_d5224918ca12_11 : Branch := ⟨.d, "市人大常委会审议重大事项议案或者报告时", "提请机关的主要负责人", "向市人大常委会会议作说明、听取意见，回答市人大常委会组成人员提出的问题", ""⟩
theorem rule_d5224918ca12_11 (e) :
    evaluate check_d5224918ca12_11 e = .opposed ↔ Violated check_d5224918ca12_11 e :=
  conflict_iff _ _
example : tests check_d5224918ca12_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第十八条（节选）　不提请常务委员会会议审议的，应当向提议案人说明，并向常务委员会会议报告。
条件下的两项义务
-/
def check_38835c5162f5_18 : Branch := ⟨.dd, "不提请常务委员会会议审议的", "", "向提议案人说明", "向常务委员会会议报告"⟩
theorem rule_38835c5162f5_18 (e) :
    evaluate check_38835c5162f5_18 e = .opposed ↔ Violated check_38835c5162f5_18 e :=
  conflict_iff _ _
example : tests check_38835c5162f5_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第三十二条（节选）　在正式报告常务委员会之前，应当先由其办事机构送交市人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见。
分句条件义务
-/
def check_38835c5162f5_32 : Branch := ⟨.d, "在正式报告常务委员会之前", "", "先由其办事机构送交市人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见", ""⟩
theorem rule_38835c5162f5_32 (e) :
    evaluate check_38835c5162f5_32 e = .opposed ↔ Violated check_38835c5162f5_32 e :=
  conflict_iff _ _
example : tests check_38835c5162f5_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第二十一条（节选）　因病或者其他特殊原因不能出席的，应当向大会秘书处书面请假。
分句条件义务
-/
def check_7de648ef3620_21 : Branch := ⟨.d, "因病或者其他特殊原因不能出席的", "", "向大会秘书处书面请假", ""⟩
theorem rule_7de648ef3620_21 (e) :
    evaluate check_7de648ef3620_21 e = .opposed ↔ Violated check_7de648ef3620_21 e :=
  conflict_iff _ _
example : tests check_7de648ef3620_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第十三条（节选）　市、区人民政府及其部门应当平等对待企业等经营主体，不得制定和实施歧视性政策。
义务与禁止
-/
def check_9f983cac7d49_13 : Branch := ⟨.db, "", "市、区人民政府及其部门", "平等对待企业等经营主体", "制定和实施歧视性政策"⟩
theorem rule_9f983cac7d49_13 (e) :
    evaluate check_9f983cac7d49_13 e = .opposed ↔ Violated check_9f983cac7d49_13 e :=
  conflict_iff _ _
example : tests check_9f983cac7d49_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第二十一条（节选）　本市各级人民政府及其有关部门、事业单位不得违反合同约定拖欠货物、工程、服务等账款，也不得在约定付款方式之外变相延长付款期限。
两项禁止
-/
def check_9f983cac7d49_21 : Branch := ⟨.bb, "", "本市各级人民政府及其有关部门、事业单位", "违反合同约定拖欠货物、工程、服务等账款", "在约定付款方式之外变相延长付款期限"⟩
theorem rule_9f983cac7d49_21 (e) :
    evaluate check_9f983cac7d49_21 e = .opposed ↔ Violated check_9f983cac7d49_21 e :=
  conflict_iff _ _
example : tests check_9f983cac7d49_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第三十一条（节选）　各区、各部门应当加强证明的互认共享，不得重复索要证明。
义务与禁止
-/
def check_9f983cac7d49_31 : Branch := ⟨.db, "", "各区、各部门", "加强证明的互认共享", "重复索要证明"⟩
theorem rule_9f983cac7d49_31 (e) :
    evaluate check_9f983cac7d49_31 e = .opposed ↔ Violated check_9f983cac7d49_31 e :=
  conflict_iff _ _
example : tests check_9f983cac7d49_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第四十九条（节选）　各区、各部门应当对企业跨区域变更住所提供便利，不得对企业变更住所设置障碍。
义务与禁止
-/
def check_9f983cac7d49_49 : Branch := ⟨.db, "", "各区、各部门", "对企业跨区域变更住所提供便利", "对企业变更住所设置障碍"⟩
theorem rule_9f983cac7d49_49 (e) :
    evaluate check_9f983cac7d49_49 e = .opposed ↔ Violated check_9f983cac7d49_49 e :=
  conflict_iff _ _
example : tests check_9f983cac7d49_49 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第三十八条（节选）　参展单位不得展示假冒伪劣、侵犯他人知识产权以及其他违反法律、法规的展品，不得违反合同约定在会展活动中展示与主题不符的展品或者从事其他与主题不符的活动。
两项禁止
-/
def check_56181f5cf451_38 : Branch := ⟨.bb, "", "参展单位", "展示假冒伪劣、侵犯他人知识产权以及其他违反法律、法规的展品", "违反合同约定在会展活动中展示与主题不符的展品或者从事其他与主题不符的活动"⟩
theorem rule_56181f5cf451_38 (e) :
    evaluate check_56181f5cf451_38 e = .opposed ↔ Violated check_56181f5cf451_38 e :=
  conflict_iff _ _
example : tests check_56181f5cf451_38 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第三十九条（节选）　举办单位、场馆单位和会展服务单位收集参展单位和观众信息的，应当明示收集和使用信息的目的、方式和范围，并征得被收集者同意。
条件下的两项义务
-/
def check_56181f5cf451_39 : Branch := ⟨.dd, "举办单位、场馆单位和会展服务单位收集参展单位和观众信息的", "", "明示收集和使用信息的目的、方式和范围", "征得被收集者同意"⟩
theorem rule_56181f5cf451_39 (e) :
    evaluate check_56181f5cf451_39 e = .opposed ↔ Violated check_56181f5cf451_39 e :=
  conflict_iff _ _
example : tests check_56181f5cf451_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第四十九条（节选）　业主逾期不支付物业服务费的，业主委员会应当督促其支付；
分句条件义务
-/
def check_8951bc663b8b_49 : Branch := ⟨.d, "业主逾期不支付物业服务费的", "业主委员会", "督促其支付", ""⟩
theorem rule_8951bc663b8b_49 (e) :
    evaluate check_8951bc663b8b_49 e = .opposed ↔ Violated check_8951bc663b8b_49 e :=
  conflict_iff _ _
example : tests check_8951bc663b8b_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第五十八条（节选）　业主、使用人应当按照规划资源行政管理部门批准或者不动产权属证书载明的用途使用物业，不得擅自改变物业使用性质。
义务与禁止
-/
def check_8951bc663b8b_58 : Branch := ⟨.db, "", "业主、使用人", "按照规划资源行政管理部门批准或者不动产权属证书载明的用途使用物业", "擅自改变物业使用性质"⟩
theorem rule_8951bc663b8b_58 (e) :
    evaluate check_8951bc663b8b_58 e = .opposed ↔ Violated check_8951bc663b8b_58 e :=
  conflict_iff _ _
example : tests check_8951bc663b8b_58 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第七十九条（节选）　对违反管理规约的，业主委员会应当予以劝阻、制止；
分句条件义务
-/
def check_8951bc663b8b_79 : Branch := ⟨.d, "对违反管理规约的", "业主委员会", "予以劝阻、制止", ""⟩
theorem rule_8951bc663b8b_79 (e) :
    evaluate check_8951bc663b8b_79 e = .opposed ↔ Violated check_8951bc663b8b_79 e :=
  conflict_iff _ _
example : tests check_8951bc663b8b_79 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第二十九条（节选）　住房租赁企业出租房屋的，应当通过住房租赁平台，完成网上签约和合同备案。
分句条件义务
-/
def check_c9246deba8e8_29 : Branch := ⟨.d, "住房租赁企业出租房屋的", "", "通过住房租赁平台，完成网上签约和合同备案", ""⟩
theorem rule_c9246deba8e8_29 (e) :
    evaluate check_c9246deba8e8_29 e = .opposed ↔ Violated check_c9246deba8e8_29 e :=
  conflict_iff _ _
example : tests check_c9246deba8e8_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第五十一条（节选）　发生自然灾害、事故灾难或者公共卫生事件等突发事件时，街道办事处、乡镇人民政府应当将承租人及共同居住人员纳入基本生活必需品的供应范围，保障其基本生活。
分句条件义务
-/
def check_c9246deba8e8_51 : Branch := ⟨.d, "发生自然灾害、事故灾难或者公共卫生事件等突发事件时", "街道办事处、乡镇人民政府", "将承租人及共同居住人员纳入基本生活必需品的供应范围，保障其基本生活", ""⟩
theorem rule_c9246deba8e8_51 (e) :
    evaluate check_c9246deba8e8_51 e = .opposed ↔ Violated check_c9246deba8e8_51 e :=
  conflict_iff _ _
example : tests check_c9246deba8e8_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第四十六条（节选）　任何单位和个人不得擅自拆除公共体育设施，不得擅自改变公共体育设施的功能、用途或者妨碍其正常使用。
两项禁止
-/
def check_5ebc768aea75_46 : Branch := ⟨.bb, "", "任何单位和个人", "擅自拆除公共体育设施", "擅自改变公共体育设施的功能、用途或者妨碍其正常使用"⟩
theorem rule_5ebc768aea75_46 (e) :
    evaluate check_5ebc768aea75_46 e = .opposed ↔ Violated check_5ebc768aea75_46 e :=
  conflict_iff _ _
example : tests check_5ebc768aea75_46 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第十一条（节选）　以地表水作为供水水源的，应当向水务部门办理取水许可；
分句条件义务
-/
def check_40a5d7374c2c_11 : Branch := ⟨.d, "以地表水作为供水水源的", "", "向水务部门办理取水许可", ""⟩
theorem rule_40a5d7374c2c_11 (e) :
    evaluate check_40a5d7374c2c_11 e = .opposed ↔ Violated check_40a5d7374c2c_11 e :=
  conflict_iff _ _
example : tests check_40a5d7374c2c_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第十九条（节选）　在供水输配管道及其附属设施的上下或者两侧埋设其他地下管线的，应当符合国家和本市的有关技术标准和规范，并遵守管线工程规划和施工管理的有关规定。
条件下的两项义务
-/
def check_40a5d7374c2c_19 : Branch := ⟨.dd, "在供水输配管道及其附属设施的上下或者两侧埋设其他地下管线的", "", "符合国家和本市的有关技术标准和规范", "遵守管线工程规划和施工管理的有关规定"⟩
theorem rule_40a5d7374c2c_19 (e) :
    evaluate check_40a5d7374c2c_19 e = .opposed ↔ Violated check_40a5d7374c2c_19 e :=
  conflict_iff _ _
example : tests check_40a5d7374c2c_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第二十六条（节选）　供水设施抢修时，有关单位和个人应当给予支持和配合，不得阻挠或者干扰抢修工作的进行。
条件下的义务与禁止
-/
def check_40a5d7374c2c_26 : Branch := ⟨.db, "供水设施抢修时", "有关单位和个人", "给予支持和配合", "阻挠或者干扰抢修工作的进行"⟩
theorem rule_40a5d7374c2c_26 (e) :
    evaluate check_40a5d7374c2c_26 e = .opposed ↔ Violated check_40a5d7374c2c_26 e :=
  conflict_iff _ _
example : tests check_40a5d7374c2c_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第四十二条（节选）　有关部门在办理中小企业申请的登记注册、行政审批、年检等事项时，不得在法律、法规规定之外增设条件，不得违反规定逾期办理。
条件下的两项禁止
-/
def check_475433db1909_42 : Branch := ⟨.bb, "有关部门在办理中小企业申请的登记注册、行政审批、年检等事项时", "", "在法律、法规规定之外增设条件", "违反规定逾期办理"⟩
theorem rule_475433db1909_42 (e) :
    evaluate check_475433db1909_42 e = .opposed ↔ Violated check_475433db1909_42 e :=
  conflict_iff _ _
example : tests check_475433db1909_42 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第二十八条（节选）　经调解达成协议的，行政复议机关应当制作行政复议调解书；
分句条件义务
-/
def check_6fc2556db1f8_28 : Branch := ⟨.d, "经调解达成协议的", "行政复议机关", "制作行政复议调解书", ""⟩
theorem rule_6fc2556db1f8_28 (e) :
    evaluate check_6fc2556db1f8_28 e = .opposed ↔ Violated check_6fc2556db1f8_28 e :=
  conflict_iff _ _
example : tests check_6fc2556db1f8_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第五十六条（节选）　重大行政决策的实施可能对社会稳定、公共安全等造成不利影响的，决策承办单位或者负责风险评估工作的其他单位应当组织开展风险评估，并提出预防引发矛盾纠纷风险的具体措施和处置预案。
条件下的两项义务
-/
def check_6fc2556db1f8_56 : Branch := ⟨.dd, "重大行政决策的实施可能对社会稳定、公共安全等造成不利影响的", "决策承办单位或者负责风险评估工作的其他单位", "组织开展风险评估", "提出预防引发矛盾纠纷风险的具体措施和处置预案"⟩
theorem rule_6fc2556db1f8_56 (e) :
    evaluate check_6fc2556db1f8_56 e = .opposed ↔ Violated check_6fc2556db1f8_56 e :=
  conflict_iff _ _
example : tests check_6fc2556db1f8_56 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第五十九条（节选）　市、区非诉讼争议解决中心和多元化解矛盾纠纷信息化平台接到申请后，应当引导当事人优先通过适宜的非诉讼方式化解矛盾纠纷；
分句条件义务
-/
def check_6fc2556db1f8_59 : Branch := ⟨.d, "市、区非诉讼争议解决中心和多元化解矛盾纠纷信息化平台接到申请后", "", "引导当事人优先通过适宜的非诉讼方式化解矛盾纠纷", ""⟩
theorem rule_6fc2556db1f8_59 (e) :
    evaluate check_6fc2556db1f8_59 e = .opposed ↔ Violated check_6fc2556db1f8_59 e :=
  conflict_iff _ _
example : tests check_6fc2556db1f8_59 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第二十一条（节选）　对经评审认定为示范家庭农场的，市、区农业农村部门应当进行定期监测，并给予相关政策扶持。
条件下的两项义务
-/
def check_b4a32d80851a_21 : Branch := ⟨.dd, "对经评审认定为示范家庭农场的", "市、区农业农村部门", "进行定期监测", "给予相关政策扶持"⟩
theorem rule_b4a32d80851a_21 (e) :
    evaluate check_b4a32d80851a_21 e = .opposed ↔ Violated check_b4a32d80851a_21 e :=
  conflict_iff _ _
example : tests check_b4a32d80851a_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文节选
第十六条（节选）　未经信息提供人同意，不得将所获得的个人信息向第三方转让。
分句条件禁止
-/
def check_22cbefb63cac_16 : Branch := ⟨.b, "未经信息提供人同意", "", "将所获得的个人信息向第三方转让", ""⟩
theorem rule_22cbefb63cac_16 (e) :
    evaluate check_22cbefb63cac_16 e = .opposed ↔ Violated check_22cbefb63cac_16 e :=
  conflict_iff _ _
example : tests check_22cbefb63cac_16 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文节选
第十八条（节选）　在互联网上建立电子商务平台的企业发现在其电子商务平台内从事各类违法行为的，应当予以制止，并立即向有关部门报告。
条件下的两项义务
-/
def check_22cbefb63cac_18 : Branch := ⟨.dd, "在互联网上建立电子商务平台的企业发现在其电子商务平台内从事各类违法行为的", "", "予以制止", "立即向有关部门报告"⟩
theorem rule_22cbefb63cac_18 (e) :
    evaluate check_22cbefb63cac_18 e = .opposed ↔ Violated check_22cbefb63cac_18 e :=
  conflict_iff _ _
example : tests check_22cbefb63cac_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第五条（节选）　职务科技成果完成人在完成科技成果后，应当向所在单位报告，并对科技成果后续试验、开发、应用、推广等工作予以配合。
条件下的两项义务
-/
def check_b064a02fb8d5_5 : Branch := ⟨.dd, "职务科技成果完成人在完成科技成果后", "", "向所在单位报告", "对科技成果后续试验、开发、应用、推广等工作予以配合"⟩
theorem rule_b064a02fb8d5_5 (e) :
    evaluate check_b064a02fb8d5_5 e = .opposed ↔ Violated check_b064a02fb8d5_5 e :=
  conflict_iff _ _
example : tests check_b064a02fb8d5_5 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第二十五条（节选）　研发机构、高等院校、国有企业制定相关规章制度时，应当充分听取单位科技人员的意见，并经单位职工代表大会审议通过。
条件下的两项义务
-/
def check_b064a02fb8d5_25 : Branch := ⟨.dd, "研发机构、高等院校、国有企业制定相关规章制度时", "", "充分听取单位科技人员的意见", "经单位职工代表大会审议通过"⟩
theorem rule_b064a02fb8d5_25 (e) :
    evaluate check_b064a02fb8d5_25 e = .opposed ↔ Violated check_b064a02fb8d5_25 e :=
  conflict_iff _ _
example : tests check_b064a02fb8d5_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第三十一条（节选）　项目管理部门组织项目验收时，应当将科技成果转化情况纳入项目验收范围；
分句条件义务
-/
def check_b064a02fb8d5_31 : Branch := ⟨.d, "项目管理部门组织项目验收时", "", "将科技成果转化情况纳入项目验收范围", ""⟩
theorem rule_b064a02fb8d5_31 (e) :
    evaluate check_b064a02fb8d5_31 e = .opposed ↔ Violated check_b064a02fb8d5_31 e :=
  conflict_iff _ _
example : tests check_b064a02fb8d5_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第四十四条（节选）　各级人民法院、人民检察院收到信访事项的，应当予以登记；
分句条件义务
-/
def check_aed97cad5d74_44 : Branch := ⟨.d, "各级人民法院、人民检察院收到信访事项的", "", "予以登记", ""⟩
theorem rule_aed97cad5d74_44 (e) :
    evaluate check_aed97cad5d74_44 e = .opposed ↔ Violated check_aed97cad5d74_44 e :=
  conflict_iff _ _
example : tests check_aed97cad5d74_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第四十八条（节选）　信访人在信访接待场所自杀、自残的，信访工作人员和保安人员应当及时阻止，并通知公安机关和卫生部门、医疗机构。
条件下的两项义务
-/
def check_aed97cad5d74_48 : Branch := ⟨.dd, "信访人在信访接待场所自杀、自残的", "信访工作人员和保安人员", "及时阻止", "通知公安机关和卫生部门、医疗机构"⟩
theorem rule_aed97cad5d74_48 (e) :
    evaluate check_aed97cad5d74_48 e = .opposed ↔ Violated check_aed97cad5d74_48 e :=
  conflict_iff _ _
example : tests check_aed97cad5d74_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第八条（节选）　有多种措施可供选择的，应当选择有利于最大程度地保护公民、法人和其他组织权益的措施。
分句条件义务
-/
def check_ebc060a6c84f_8 : Branch := ⟨.d, "有多种措施可供选择的", "", "选择有利于最大程度地保护公民、法人和其他组织权益的措施", ""⟩
theorem rule_ebc060a6c84f_8 (e) :
    evaluate check_ebc060a6c84f_8 e = .opposed ↔ Violated check_ebc060a6c84f_8 e :=
  conflict_iff _ _
example : tests check_ebc060a6c84f_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第四十九条（节选）　公共卫生事件发生时，学校、托幼机构和培训机构应当按照规定落实相关防控措施，不得在停学期间组织学生返校、组织线下教学和集体活动。
条件下的义务与禁止
-/
def check_ebc060a6c84f_49 : Branch := ⟨.db, "公共卫生事件发生时", "学校、托幼机构和培训机构", "按照规定落实相关防控措施", "在停学期间组织学生返校、组织线下教学和集体活动"⟩
theorem rule_ebc060a6c84f_49 (e) :
    evaluate check_ebc060a6c84f_49 e = .opposed ↔ Violated check_ebc060a6c84f_49 e :=
  conflict_iff _ _
example : tests check_ebc060a6c84f_49 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第五十一条（节选）　根据公共卫生事件应急处置需要对社区实施封闭式管理的，应当遵守有关法律、法规的规定，不得损害居（村）民的合法权益。
条件下的义务与禁止
-/
def check_ebc060a6c84f_51 : Branch := ⟨.db, "根据公共卫生事件应急处置需要对社区实施封闭式管理的", "", "遵守有关法律、法规的规定", "损害居（村）民的合法权益"⟩
theorem rule_ebc060a6c84f_51 (e) :
    evaluate check_ebc060a6c84f_51 e = .opposed ↔ Violated check_ebc060a6c84f_51 e :=
  conflict_iff _ _
example : tests check_ebc060a6c84f_51 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第六十条（节选）　医疗机构不具备相应救治能力的，应当在确保安全的前提下，按照转诊流程及时将患者转诊至具备救治能力的医疗机构。
分句条件义务
-/
def check_ebc060a6c84f_60 : Branch := ⟨.d, "医疗机构不具备相应救治能力的", "", "在确保安全的前提下，按照转诊流程及时将患者转诊至具备救治能力的医疗机构", ""⟩
theorem rule_ebc060a6c84f_60 (e) :
    evaluate check_ebc060a6c84f_60 e = .opposed ↔ Violated check_ebc060a6c84f_60 e :=
  conflict_iff _ _
example : tests check_ebc060a6c84f_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第二十条（节选）　确需处置的，应当符合国家和本市有关文献处置的规定。
分句条件义务
-/
def check_c502f98652d6_20 : Branch := ⟨.d, "确需处置的", "", "符合国家和本市有关文献处置的规定", ""⟩
theorem rule_c502f98652d6_20 (e) :
    evaluate check_c502f98652d6_20 e = .opposed ↔ Violated check_c502f98652d6_20 e :=
  conflict_iff _ _
example : tests check_c502f98652d6_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第二十四条（节选）　经营者因解散、破产等原因在线路经营权期限内需要终止营运的，应当在终止营运之日的三个月前，书面告知市或者区交通行政管理部门。
分句条件义务
-/
def check_af824487afce_24 : Branch := ⟨.d, "经营者因解散、破产等原因在线路经营权期限内需要终止营运的", "", "在终止营运之日的三个月前，书面告知市或者区交通行政管理部门", ""⟩
theorem rule_af824487afce_24 (e) :
    evaluate check_af824487afce_24 e = .opposed ↔ Violated check_af824487afce_24 e :=
  conflict_iff _ _
example : tests check_af824487afce_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第十一条（节选）　公园建设项目的建设单位和施工单位应当按备案的设计进行施工，不得任意改变。
义务与禁止
-/
def check_90f9289fdf52_11 : Branch := ⟨.db, "", "公园建设项目的建设单位和施工单位", "按备案的设计进行施工", "任意改变"⟩
theorem rule_90f9289fdf52_11 (e) :
    evaluate check_90f9289fdf52_11 e = .opposed ↔ Violated check_90f9289fdf52_11 e :=
  conflict_iff _ _
example : tests check_90f9289fdf52_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文节选
第二十二条（节选）　辅警协助人民警察开展执法执勤工作时，应当按照国家和本市有关规定进行记录，并归档保存。
条件下的两项义务
-/
def check_69c4d6e20a33_22 : Branch := ⟨.dd, "辅警协助人民警察开展执法执勤工作时", "", "按照国家和本市有关规定进行记录", "归档保存"⟩
theorem rule_69c4d6e20a33_22 (e) :
    evaluate check_69c4d6e20a33_22 e = .opposed ↔ Violated check_69c4d6e20a33_22 e :=
  conflict_iff _ _
example : tests check_69c4d6e20a33_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第二十三条（节选）　未经验收或者验收不合格的，不得交付使用。
分句条件禁止
-/
def check_a738fb39af4d_23 : Branch := ⟨.b, "未经验收或者验收不合格的", "", "交付使用", ""⟩
theorem rule_a738fb39af4d_23 (e) :
    evaluate check_a738fb39af4d_23 e = .opposed ↔ Violated check_a738fb39af4d_23 e :=
  conflict_iff _ _
example : tests check_a738fb39af4d_23 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第二十五条（节选）　因建设公路影响铁路、水利、电力、邮电设施和其他公用设施正常使用的，公路建设单位应当事先征得有关部门的同意；
分句条件义务
-/
def check_a738fb39af4d_25 : Branch := ⟨.d, "因建设公路影响铁路、水利、电力、邮电设施和其他公用设施正常使用的", "公路建设单位", "事先征得有关部门的同意", ""⟩
theorem rule_a738fb39af4d_25 (e) :
    evaluate check_a738fb39af4d_25 e = .opposed ↔ Violated check_a738fb39af4d_25 e :=
  conflict_iff _ _
example : tests check_a738fb39af4d_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第四十四条（节选）　公路、公路桥梁、公路隧道限载、限高、限宽、限长标准调整的，应当及时变更限载、限高、限宽、限长标志；
分句条件义务
-/
def check_a738fb39af4d_44 : Branch := ⟨.d, "公路、公路桥梁、公路隧道限载、限高、限宽、限长标准调整的", "", "及时变更限载、限高、限宽、限长标志", ""⟩
theorem rule_a738fb39af4d_44 (e) :
    evaluate check_a738fb39af4d_44 e = .opposed ↔ Violated check_a738fb39af4d_44 e :=
  conflict_iff _ _
example : tests check_a738fb39af4d_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第四十五条（节选）　市交通行政管理部门或者区交通行政管理部门批准超限运输申请的，应当告知公安交通管理部门，并加强对超限运输沿线公路设施的安全监测和通行安全管理。
条件下的两项义务
-/
def check_a738fb39af4d_45 : Branch := ⟨.dd, "市交通行政管理部门或者区交通行政管理部门批准超限运输申请的", "", "告知公安交通管理部门", "加强对超限运输沿线公路设施的安全监测和通行安全管理"⟩
theorem rule_a738fb39af4d_45 (e) :
    evaluate check_a738fb39af4d_45 e = .opposed ↔ Violated check_a738fb39af4d_45 e :=
  conflict_iff _ _
example : tests check_a738fb39af4d_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第五十条（节选）　因施工作业和养护作业确需封路、封桥的，市交通行政管理部门或者区交通行政管理部门和公安交通管理部门应当在正式实施封路、封桥措施三日前，通过新闻媒体联合发布封路、封桥通告。
分句条件义务
-/
def check_a738fb39af4d_50 : Branch := ⟨.d, "因施工作业和养护作业确需封路、封桥的", "市交通行政管理部门或者区交通行政管理部门和公安交通管理部门", "在正式实施封路、封桥措施三日前，通过新闻媒体联合发布封路、封桥通告", ""⟩
theorem rule_a738fb39af4d_50 (e) :
    evaluate check_a738fb39af4d_50 e = .opposed ↔ Violated check_a738fb39af4d_50 e :=
  conflict_iff _ _
example : tests check_a738fb39af4d_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第七十四条（节选）　造成当事人直接经济损失的，作出违法审批或者其他错误决定的市、区交通行政管理部门应当依法予以赔偿。
分句条件义务
-/
def check_a738fb39af4d_74 : Branch := ⟨.d, "造成当事人直接经济损失的", "作出违法审批或者其他错误决定的市、区交通行政管理部门", "依法予以赔偿", ""⟩
theorem rule_a738fb39af4d_74 (e) :
    evaluate check_a738fb39af4d_74 e = .opposed ↔ Violated check_a738fb39af4d_74 e :=
  conflict_iff _ _
example : tests check_a738fb39af4d_74 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第十八条（节选）　经法定程序批准改变养老服务设施建设用地用途、养老服务设施使用性质或者拆除养老服务设施的，应当按照不低于原有养老服务设施规模和标准建设或者置换；
分句条件义务
-/
def check_47edc0560861_18 : Branch := ⟨.d, "经法定程序批准改变养老服务设施建设用地用途、养老服务设施使用性质或者拆除养老服务设施的", "", "按照不低于原有养老服务设施规模和标准建设或者置换", ""⟩
theorem rule_47edc0560861_18 (e) :
    evaluate check_47edc0560861_18 e = .opposed ↔ Violated check_47edc0560861_18 e :=
  conflict_iff _ _
example : tests check_47edc0560861_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第六十三条（节选）　备案信息发生变化的，应当及时办理变更手续。
分句条件义务
-/
def check_47edc0560861_63 : Branch := ⟨.d, "备案信息发生变化的", "", "及时办理变更手续", ""⟩
theorem rule_47edc0560861_63 (e) :
    evaluate check_47edc0560861_63 e = .opposed ↔ Violated check_47edc0560861_63 e :=
  conflict_iff _ _
example : tests check_47edc0560861_63 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第三十条（节选）　十户或者二十人以上联名询问或者涉及重要问题的，应当记录在册。
分句条件义务
-/
def check_9bb66f7a66d1_30 : Branch := ⟨.d, "十户或者二十人以上联名询问或者涉及重要问题的", "", "记录在册", ""⟩
theorem rule_9bb66f7a66d1_30 (e) :
    evaluate check_9bb66f7a66d1_30 e = .opposed ↔ Violated check_9bb66f7a66d1_30 e :=
  conflict_iff _ _
example : tests check_9bb66f7a66d1_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第三十五条（节选）　农村集体经济组织收到申请后，应当调查核实，并及时作出答复；
条件下的两项义务
-/
def check_9bb66f7a66d1_35 : Branch := ⟨.dd, "农村集体经济组织收到申请后", "", "调查核实", "及时作出答复"⟩
theorem rule_9bb66f7a66d1_35 (e) :
    evaluate check_9bb66f7a66d1_35 e = .opposed ↔ Violated check_9bb66f7a66d1_35 e :=
  conflict_iff _ _
example : tests check_9bb66f7a66d1_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第二十九条（节选）　无法归还的，应当及时上交所在企业。
分句条件义务
-/
def check_b73823c17155_29 : Branch := ⟨.d, "无法归还的", "", "及时上交所在企业", ""⟩
theorem rule_b73823c17155_29 (e) :
    evaluate check_b73823c17155_29 e = .opposed ↔ Violated check_b73823c17155_29 e :=
  conflict_iff _ _
example : tests check_b73823c17155_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第四十一条（节选）　乘客投诉计价器失准的，市运输管理处或者区运输管理机构应当当即封存计价器及其附设装置，并且将其送技术监督部门校验。
条件下的两项义务
-/
def check_b73823c17155_41 : Branch := ⟨.dd, "乘客投诉计价器失准的", "市运输管理处或者区运输管理机构", "当即封存计价器及其附设装置", "将其送技术监督部门校验"⟩
theorem rule_b73823c17155_41 (e) :
    evaluate check_b73823c17155_41 e = .opposed ↔ Violated check_b73823c17155_41 e :=
  conflict_iff _ _
example : tests check_b73823c17155_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第二十六条（节选）　建议将法规案列入常务委员会会议议程的，应当提出审议意见报告。
分句条件义务
-/
def check_46784262d050_26 : Branch := ⟨.d, "建议将法规案列入常务委员会会议议程的", "", "提出审议意见报告", ""⟩
theorem rule_46784262d050_26 (e) :
    evaluate check_46784262d050_26 e = .opposed ↔ Violated check_46784262d050_26 e :=
  conflict_iff _ _
example : tests check_46784262d050_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第六十九条（节选）　地方性法规草案由有关方面起草的，应当邀请市人民代表大会有关的专门委员会、常务委员会工作机构提前参与法规草案起草工作；
分句条件义务
-/
def check_46784262d050_69 : Branch := ⟨.d, "地方性法规草案由有关方面起草的", "", "邀请市人民代表大会有关的专门委员会、常务委员会工作机构提前参与法规草案起草工作", ""⟩
theorem rule_46784262d050_69 (e) :
    evaluate check_46784262d050_69 e = .opposed ↔ Violated check_46784262d050_69 e :=
  conflict_iff _ _
example : tests check_46784262d050_69 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第二十八条（节选）　劳动合同的部分内容不符合法定劳动标准的，用人单位应当按照法定劳动标准承担义务，并依法对劳动合同中不符合法定劳动标准部分予以修改。
条件下的两项义务
-/
def check_0c5515efa38c_28 : Branch := ⟨.dd, "劳动合同的部分内容不符合法定劳动标准的", "用人单位", "按照法定劳动标准承担义务", "依法对劳动合同中不符合法定劳动标准部分予以修改"⟩
theorem rule_0c5515efa38c_28 (e) :
    evaluate check_0c5515efa38c_28 e = .opposed ↔ Violated check_0c5515efa38c_28 e :=
  conflict_iff _ _
example : tests check_0c5515efa38c_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第十四条（节选）　不属于街道职权范围内的，应当向区人大常委会报告并按照有关规定处理。
分句条件义务
-/
def check_6922a75821e5_14 : Branch := ⟨.d, "不属于街道职权范围内的", "", "向区人大常委会报告并按照有关规定处理", ""⟩
theorem rule_6922a75821e5_14 (e) :
    evaluate check_6922a75821e5_14 e = .opposed ↔ Violated check_6922a75821e5_14 e :=
  conflict_iff _ _
example : tests check_6922a75821e5_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第三十六条（节选）　在选民选举人民代表大会代表时，选举委员会应当根据各选区选民分布状况，按照方便选民投票的原则分设若干投票站或者召开选举大会进行选举。
分句条件义务
-/
def check_c4eb1675a11e_36 : Branch := ⟨.d, "在选民选举人民代表大会代表时", "选举委员会", "根据各选区选民分布状况，按照方便选民投票的原则分设若干投票站或者召开选举大会进行选举", ""⟩
theorem rule_c4eb1675a11e_36 (e) :
    evaluate check_c4eb1675a11e_36 e = .opposed ↔ Violated check_c4eb1675a11e_36 e :=
  conflict_iff _ _
example : tests check_c4eb1675a11e_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第四十三条（节选）　各选区在计票结束后，应当向选民或者选民小组长公布选举结果，报告本选区选民数、参加投票人数、有效票数、废票数、当选代表得票数和未当选者得票数。
分句条件义务
-/
def check_c4eb1675a11e_43 : Branch := ⟨.d, "各选区在计票结束后", "", "向选民或者选民小组长公布选举结果，报告本选区选民数、参加投票人数、有效票数、废票数、当选代表得票数和未当选者得票数", ""⟩
theorem rule_c4eb1675a11e_43 (e) :
    evaluate check_c4eb1675a11e_43 e = .opposed ↔ Violated check_c4eb1675a11e_43 e :=
  conflict_iff _ _
example : tests check_c4eb1675a11e_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第十二条（节选）　参保人员不得重复参加基本医疗保险，不得重复享受基本医疗保险待遇。
两项禁止
-/
def check_ce5b2d44e722_12 : Branch := ⟨.bb, "", "参保人员", "重复参加基本医疗保险", "重复享受基本医疗保险待遇"⟩
theorem rule_ce5b2d44e722_12 (e) :
    evaluate check_ce5b2d44e722_12 e = .opposed ↔ Violated check_ce5b2d44e722_12 e :=
  conflict_iff _ _
example : tests check_ce5b2d44e722_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第五十三条（节选）　未发现参保人员有违反法律法规情形的，医疗保障部门应当及时要求医疗保障经办机构恢复联网结算并按照规定结算垫付的医疗费用。
分句条件义务
-/
def check_ce5b2d44e722_53 : Branch := ⟨.d, "未发现参保人员有违反法律法规情形的", "医疗保障部门", "及时要求医疗保障经办机构恢复联网结算并按照规定结算垫付的医疗费用", ""⟩
theorem rule_ce5b2d44e722_53 (e) :
    evaluate check_ce5b2d44e722_53 e = .opposed ↔ Violated check_ce5b2d44e722_53 e :=
  conflict_iff _ _
example : tests check_ce5b2d44e722_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第十七条（节选）　华侨回国来本市继承遗产、接受遗赠和赠与的，有关部门应当根据华侨的合理请求，提供必要的协助。
分句条件义务
-/
def check_16b1c498444e_17 : Branch := ⟨.d, "华侨回国来本市继承遗产、接受遗赠和赠与的", "有关部门", "根据华侨的合理请求，提供必要的协助", ""⟩
theorem rule_16b1c498444e_17 (e) :
    evaluate check_16b1c498444e_17 e = .opposed ↔ Violated check_16b1c498444e_17 e :=
  conflict_iff _ _
example : tests check_16b1c498444e_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第二十九条（节选）　市、区人民政府侨务部门或者其他有关部门接到华侨投诉后，应当及时处理，并将处理情况回复投诉人。
条件下的两项义务
-/
def check_16b1c498444e_29 : Branch := ⟨.dd, "市、区人民政府侨务部门或者其他有关部门接到华侨投诉后", "", "及时处理", "将处理情况回复投诉人"⟩
theorem rule_16b1c498444e_29 (e) :
    evaluate check_16b1c498444e_29 e = .opposed ↔ Violated check_16b1c498444e_29 e :=
  conflict_iff _ _
example : tests check_16b1c498444e_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第二十一条（节选）　经营者发行单用途卡的，应当依法与消费者签订书面合同，约定商品或者服务的具体内容、价款或者费用、预付款退还方式、违约责任等事项。
分句条件义务
-/
def check_99fe222c87bb_21 : Branch := ⟨.d, "经营者发行单用途卡的", "", "依法与消费者签订书面合同，约定商品或者服务的具体内容、价款或者费用、预付款退还方式、违约责任等事项", ""⟩
theorem rule_99fe222c87bb_21 (e) :
    evaluate check_99fe222c87bb_21 e = .opposed ↔ Violated check_99fe222c87bb_21 e :=
  conflict_iff _ _
example : tests check_99fe222c87bb_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第十七条（节选）　对有关历史环境要素开展修缮活动时，应当优先采用传统工艺、材料。
分句条件义务
-/
def check_7bb476508a3b_17 : Branch := ⟨.d, "对有关历史环境要素开展修缮活动时", "", "优先采用传统工艺、材料", ""⟩
theorem rule_7bb476508a3b_17 (e) :
    evaluate check_7bb476508a3b_17 e = .opposed ↔ Violated check_7bb476508a3b_17 e :=
  conflict_iff _ _
example : tests check_7bb476508a3b_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第三十八条（节选）　发现违法行为的，应当依法查处或者报告有关部门。
分句条件义务
-/
def check_7bb476508a3b_38 : Branch := ⟨.d, "发现违法行为的", "", "依法查处或者报告有关部门", ""⟩
theorem rule_7bb476508a3b_38 (e) :
    evaluate check_7bb476508a3b_38 e = .opposed ↔ Violated check_7bb476508a3b_38 e :=
  conflict_iff _ _
example : tests check_7bb476508a3b_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第三十二条（节选）　优秀历史建筑转让、出租的，转让人、出租人应当将有关的保护要求书面告知受让人、承租人，并报送区房屋管理部门。
条件下的两项义务
-/
def check_2fb566997ab1_32 : Branch := ⟨.dd, "优秀历史建筑转让、出租的", "转让人、出租人", "将有关的保护要求书面告知受让人、承租人", "报送区房屋管理部门"⟩
theorem rule_2fb566997ab1_32 (e) :
    evaluate check_2fb566997ab1_32 e = .opposed ↔ Violated check_2fb566997ab1_32 e :=
  conflict_iff _ _
example : tests check_2fb566997ab1_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第三十五条（节选）　优秀历史建筑的所有人和使用人不得在建筑内堆放易燃、易爆和腐蚀性的物品，不得从事损坏建筑主体承重结构或者其他危害建筑安全的活动。
两项禁止
-/
def check_2fb566997ab1_35 : Branch := ⟨.bb, "", "优秀历史建筑的所有人和使用人", "在建筑内堆放易燃、易爆和腐蚀性的物品", "从事损坏建筑主体承重结构或者其他危害建筑安全的活动"⟩
theorem rule_2fb566997ab1_35 (e) :
    evaluate check_2fb566997ab1_35 e = .opposed ↔ Violated check_2fb566997ab1_35 e :=
  conflict_iff _ _
example : tests check_2fb566997ab1_35 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第三十六条（节选）　涉及改变建设工程规划许可证核准的使用性质的，应当征得市规划资源管理部门的同意。
分句条件义务
-/
def check_2fb566997ab1_36 : Branch := ⟨.d, "涉及改变建设工程规划许可证核准的使用性质的", "", "征得市规划资源管理部门的同意", ""⟩
theorem rule_2fb566997ab1_36 (e) :
    evaluate check_2fb566997ab1_36 e = .opposed ↔ Violated check_2fb566997ab1_36 e :=
  conflict_iff _ _
example : tests check_2fb566997ab1_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第三十七条（节选）　涉及规划管理的，应当征得市规划资源管理部门的同意。
分句条件义务
-/
def check_2fb566997ab1_37 : Branch := ⟨.d, "涉及规划管理的", "", "征得市规划资源管理部门的同意", ""⟩
theorem rule_2fb566997ab1_37 (e) :
    evaluate check_2fb566997ab1_37 e = .opposed ↔ Violated check_2fb566997ab1_37 e :=
  conflict_iff _ _
example : tests check_2fb566997ab1_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第二十条（节选）　审判机关委托本市司法鉴定机构的，应当及时将相关信息向本市统一的司法鉴定管理平台归集，并纳入全流程管理；
条件下的两项义务
-/
def check_48d2c42b3aa9_20 : Branch := ⟨.dd, "审判机关委托本市司法鉴定机构的", "", "及时将相关信息向本市统一的司法鉴定管理平台归集", "纳入全流程管理"⟩
theorem rule_48d2c42b3aa9_20 (e) :
    evaluate check_48d2c42b3aa9_20 e = .opposed ↔ Violated check_48d2c42b3aa9_20 e :=
  conflict_iff _ _
example : tests check_48d2c42b3aa9_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第三十七条（节选）　司法鉴定机构应当在登记的执业场所开展司法鉴定活动，不得擅自在执业场所以外开展受理、代办、采样等活动。
义务与禁止
-/
def check_48d2c42b3aa9_37 : Branch := ⟨.db, "", "司法鉴定机构", "在登记的执业场所开展司法鉴定活动", "擅自在执业场所以外开展受理、代办、采样等活动"⟩
theorem rule_48d2c42b3aa9_37 (e) :
    evaluate check_48d2c42b3aa9_37 e = .opposed ↔ Violated check_48d2c42b3aa9_37 e :=
  conflict_iff _ _
example : tests check_48d2c42b3aa9_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第四十三条（节选）　执法检查组要求自查的，法律法规实施机关应当开展自查，并在规定的时间内向执法检查组提交自查报告。
条件下的两项义务
-/
def check_c63def2813fc_43 : Branch := ⟨.dd, "执法检查组要求自查的", "法律法规实施机关", "开展自查", "在规定的时间内向执法检查组提交自查报告"⟩
theorem rule_c63def2813fc_43 (e) :
    evaluate check_c63def2813fc_43 e = .opposed ↔ Violated check_c63def2813fc_43 e :=
  conflict_iff _ _
example : tests check_c63def2813fc_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第十三条（节选）　市场监督管理部门对格式条款举行听证的，应当在举行听证的七日前，将举行听证的时间、地点通知提供方和其他有关当事人。
分句条件义务
-/
def check_c6cf1b4271b6_13 : Branch := ⟨.d, "市场监督管理部门对格式条款举行听证的", "", "在举行听证的七日前，将举行听证的时间、地点通知提供方和其他有关当事人", ""⟩
theorem rule_c6cf1b4271b6_13 (e) :
    evaluate check_c6cf1b4271b6_13 e = .opposed ↔ Violated check_c6cf1b4271b6_13 e :=
  conflict_iff _ _
example : tests check_c6cf1b4271b6_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第七条（节选）　政府提供场所设置商品交易市场的，有关行政管理部门应当按照公开、公平、公正的原则，通过公开招标投标方式选择市场经营管理者。
分句条件义务
-/
def check_4f1af66b8aff_7 : Branch := ⟨.d, "政府提供场所设置商品交易市场的", "有关行政管理部门", "按照公开、公平、公正的原则，通过公开招标投标方式选择市场经营管理者", ""⟩
theorem rule_4f1af66b8aff_7 (e) :
    evaluate check_4f1af66b8aff_7 e = .opposed ↔ Violated check_4f1af66b8aff_7 e :=
  conflict_iff _ _
example : tests check_4f1af66b8aff_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第二十七条（节选）　采取粪肥还田等方式进行资源化利用的，应当符合国家和本市有关标准规范，并与土地消纳能力相适应。
条件下的两项义务
-/
def check_8b94bdea824c_27 : Branch := ⟨.dd, "采取粪肥还田等方式进行资源化利用的", "", "符合国家和本市有关标准规范", "与土地消纳能力相适应"⟩
theorem rule_8b94bdea824c_27 (e) :
    evaluate check_8b94bdea824c_27 e = .opposed ↔ Violated check_8b94bdea824c_27 e :=
  conflict_iff _ _
example : tests check_8b94bdea824c_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第十五条（节选）　造成损害的，应当给予赔偿。
分句条件义务
-/
def check_4e0a855a74b7_15 : Branch := ⟨.d, "造成损害的", "", "给予赔偿", ""⟩
theorem rule_4e0a855a74b7_15 (e) :
    evaluate check_4e0a855a74b7_15 e = .opposed ↔ Violated check_4e0a855a74b7_15 e :=
  conflict_iff _ _
example : tests check_4e0a855a74b7_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第十六条（节选）　地方金融组织解散的，应当依法成立清算组织进行清算，并对未到期债务及相关责任的承担作出安排。
条件下的两项义务
-/
def check_973b23b2ff80_16 : Branch := ⟨.dd, "地方金融组织解散的", "", "依法成立清算组织进行清算", "对未到期债务及相关责任的承担作出安排"⟩
theorem rule_973b23b2ff80_16 (e) :
    evaluate check_973b23b2ff80_16 e = .opposed ↔ Violated check_973b23b2ff80_16 e :=
  conflict_iff _ _
example : tests check_973b23b2ff80_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第十六条（节选）　因工程建设确需拆除的，应当就近迁建。
分句条件义务
-/
def check_655bb45f217c_16 : Branch := ⟨.d, "因工程建设确需拆除的", "", "就近迁建", ""⟩
theorem rule_655bb45f217c_16 (e) :
    evaluate check_655bb45f217c_16 e = .opposed ↔ Violated check_655bb45f217c_16 e :=
  conflict_iff _ _
example : tests check_655bb45f217c_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第二十三条（节选）　地面沉降重点防治区内经专家评审认为需要阻断降水目的含水层的，应当提出采取阻断降水目的含水层施工方法的建议。
分句条件义务
-/
def check_655bb45f217c_23 : Branch := ⟨.d, "地面沉降重点防治区内经专家评审认为需要阻断降水目的含水层的", "", "提出采取阻断降水目的含水层施工方法的建议", ""⟩
theorem rule_655bb45f217c_23 (e) :
    evaluate check_655bb45f217c_23 e = .opposed ↔ Violated check_655bb45f217c_23 e :=
  conflict_iff _ _
example : tests check_655bb45f217c_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文节选
第二十六条（节选）　深基坑工程施工结束后，施工单位应当按照规定，进行封井作业。
分句条件义务
-/
def check_655bb45f217c_26 : Branch := ⟨.d, "深基坑工程施工结束后", "施工单位", "按照规定，进行封井作业", ""⟩
theorem rule_655bb45f217c_26 (e) :
    evaluate check_655bb45f217c_26 e = .opposed ↔ Violated check_655bb45f217c_26 e :=
  conflict_iff _ _
example : tests check_655bb45f217c_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第二十一条（节选）　法律、法规、规章规定由国务院有关部门审批的，应当先经市人民政府审核。
分句条件义务
-/
def check_f9563f9fdfd6_21 : Branch := ⟨.d, "法律、法规、规章规定由国务院有关部门审批的", "", "先经市人民政府审核", ""⟩
theorem rule_f9563f9fdfd6_21 (e) :
    evaluate check_f9563f9fdfd6_21 e = .opposed ↔ Violated check_f9563f9fdfd6_21 e :=
  conflict_iff _ _
example : tests check_f9563f9fdfd6_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第十六条（节选）　市人民政府指定的部门或者机构、区人民政府（以下统称编制部门）在编制更新行动计划的过程中，应当通过座谈会、论证会或者其他方式，广泛听取相关单位和个人的意见。
分句条件义务
-/
def check_6b4826a0ef79_16 : Branch := ⟨.d, "市人民政府指定的部门或者机构、区人民政府（以下统称编制部门）在编制更新行动计划的过程中", "", "通过座谈会、论证会或者其他方式，广泛听取相关单位和个人的意见", ""⟩
theorem rule_6b4826a0ef79_16 (e) :
    evaluate check_6b4826a0ef79_16 e = .opposed ↔ Violated check_6b4826a0ef79_16 e :=
  conflict_iff _ _
example : tests check_6b4826a0ef79_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第十八条（节选）　更新行动计划主要内容调整的，应当依照本章有关规定，履行听取意见、评审、审议和公布等程序。
分句条件义务
-/
def check_6b4826a0ef79_18 : Branch := ⟨.d, "更新行动计划主要内容调整的", "", "依照本章有关规定，履行听取意见、评审、审议和公布等程序", ""⟩
theorem rule_6b4826a0ef79_18 (e) :
    evaluate check_6b4826a0ef79_18 e = .opposed ↔ Violated check_6b4826a0ef79_18 e :=
  conflict_iff _ _
example : tests check_6b4826a0ef79_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第十九条（节选）　由更新区域内物业权利人实施的，应当在更新统筹主体的统筹组织下进行。
分句条件义务
-/
def check_6b4826a0ef79_19 : Branch := ⟨.d, "由更新区域内物业权利人实施的", "", "在更新统筹主体的统筹组织下进行", ""⟩
theorem rule_6b4826a0ef79_19 (e) :
    evaluate check_6b4826a0ef79_19 e = .opposed ↔ Violated check_6b4826a0ef79_19 e :=
  conflict_iff _ _
example : tests check_6b4826a0ef79_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第二十九条（节选）　涉及既有建筑结构改造或者改变建筑设计用途的，应当开展质量安全检测。
分句条件义务
-/
def check_6b4826a0ef79_29 : Branch := ⟨.d, "涉及既有建筑结构改造或者改变建筑设计用途的", "", "开展质量安全检测", ""⟩
theorem rule_6b4826a0ef79_29 (e) :
    evaluate check_6b4826a0ef79_29 e = .opposed ↔ Violated check_6b4826a0ef79_29 e :=
  conflict_iff _ _
example : tests check_6b4826a0ef79_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第十九条（节选）　当事人拒绝签名、盖章或者不在现场的，应当由无利害关系的见证人签名或者盖章；
分句条件义务
-/
def check_36f69333fd7f_19 : Branch := ⟨.d, "当事人拒绝签名、盖章或者不在现场的", "", "由无利害关系的见证人签名或者盖章", ""⟩
theorem rule_36f69333fd7f_19 (e) :
    evaluate check_36f69333fd7f_19 e = .opposed ↔ Violated check_36f69333fd7f_19 e :=
  conflict_iff _ _
example : tests check_36f69333fd7f_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第三十一条（节选）　有关行政管理部门需要城管执法部门以及街道办事处、乡镇人民政府协助的，城管执法部门以及街道办事处、乡镇人民政府应当在职责范围内依法协助。
分句条件义务
-/
def check_36f69333fd7f_31 : Branch := ⟨.d, "有关行政管理部门需要城管执法部门以及街道办事处、乡镇人民政府协助的", "城管执法部门以及街道办事处、乡镇人民政府", "在职责范围内依法协助", ""⟩
theorem rule_36f69333fd7f_31 (e) :
    evaluate check_36f69333fd7f_31 e = .opposed ↔ Violated check_36f69333fd7f_31 e :=
  conflict_iff _ _
example : tests check_36f69333fd7f_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第三十七条（节选）　城管执法部门以及街道办事处、乡镇人民政府收到书面建议后，应当及时调查核实；
分句条件义务
-/
def check_36f69333fd7f_37 : Branch := ⟨.d, "城管执法部门以及街道办事处、乡镇人民政府收到书面建议后", "", "及时调查核实", ""⟩
theorem rule_36f69333fd7f_37 (e) :
    evaluate check_36f69333fd7f_37 e = .opposed ↔ Violated check_36f69333fd7f_37 e :=
  conflict_iff _ _
example : tests check_36f69333fd7f_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第三十九条（节选）　有关部门对城管执法部门以及街道办事处、乡镇人民政府的行政执法情况组织社会评议的，城管执法部门以及街道办事处、乡镇人民政府应当予以配合。
分句条件义务
-/
def check_36f69333fd7f_39 : Branch := ⟨.d, "有关部门对城管执法部门以及街道办事处、乡镇人民政府的行政执法情况组织社会评议的", "城管执法部门以及街道办事处、乡镇人民政府", "予以配合", ""⟩
theorem rule_36f69333fd7f_39 (e) :
    evaluate check_36f69333fd7f_39 e = .opposed ↔ Violated check_36f69333fd7f_39 e :=
  conflict_iff _ _
example : tests check_36f69333fd7f_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第二十六条（节选）　挖掘城市道路施工前，建设单位应当查明被挖掘城市道路的地下管线情况，并组织管线产权单位向施工单位进行现场及技术资料的交底。
条件下的两项义务
-/
def check_228b198d9dc6_26 : Branch := ⟨.dd, "挖掘城市道路施工前", "建设单位", "查明被挖掘城市道路的地下管线情况", "组织管线产权单位向施工单位进行现场及技术资料的交底"⟩
theorem rule_228b198d9dc6_26 (e) :
    evaluate check_228b198d9dc6_26 e = .opposed ↔ Violated check_228b198d9dc6_26 e :=
  conflict_iff _ _
example : tests check_228b198d9dc6_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第八条（节选）　造成大气环境污染的，应当依法承担法律责任。
分句条件义务
-/
def check_8cf39f0bccc5_8 : Branch := ⟨.d, "造成大气环境污染的", "", "依法承担法律责任", ""⟩
theorem rule_8cf39f0bccc5_8 (e) :
    evaluate check_8cf39f0bccc5_8 e = .opposed ↔ Violated check_8cf39f0bccc5_8 e :=
  conflict_iff _ _
example : tests check_8cf39f0bccc5_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第十八条（节选）　无排污许可证的，不得排放重点大气污染物。
分句条件禁止
-/
def check_8cf39f0bccc5_18 : Branch := ⟨.b, "无排污许可证的", "", "排放重点大气污染物", ""⟩
theorem rule_8cf39f0bccc5_18 (e) :
    evaluate check_8cf39f0bccc5_18 e = .opposed ↔ Violated check_8cf39f0bccc5_18 e :=
  conflict_iff _ _
example : tests check_8cf39f0bccc5_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第二十一条（节选）　市经济信息化行政管理部门会同市发展改革等相关行政管理部门制定本市产业结构调整指导目录时，应当根据本市大气环境质量状况，将严重污染大气的产业列入淘汰类目录。
分句条件义务
-/
def check_8cf39f0bccc5_21 : Branch := ⟨.d, "市经济信息化行政管理部门会同市发展改革等相关行政管理部门制定本市产业结构调整指导目录时", "", "根据本市大气环境质量状况，将严重污染大气的产业列入淘汰类目录", ""⟩
theorem rule_8cf39f0bccc5_21 (e) :
    evaluate check_8cf39f0bccc5_21 e = .opposed ↔ Violated check_8cf39f0bccc5_21 e :=
  conflict_iff _ _
example : tests check_8cf39f0bccc5_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第四十六条（节选）　污染物排放超过规定标准的在用机动车无法修复的，应当及时向公安交通管理部门办理机动车报废手续，并不得上路行驶。
条件下的义务与禁止
-/
def check_8cf39f0bccc5_46 : Branch := ⟨.db, "污染物排放超过规定标准的在用机动车无法修复的", "", "及时向公安交通管理部门办理机动车报废手续", "上路行驶"⟩
theorem rule_8cf39f0bccc5_46 (e) :
    evaluate check_8cf39f0bccc5_46 e = .opposed ↔ Violated check_8cf39f0bccc5_46 e :=
  conflict_iff _ _
example : tests check_8cf39f0bccc5_46 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第六十三条（节选）　产生粉尘、废气的作业活动具备收集或者消除、减少污染物排放条件的，作业单位和个人应当按照规定采取相应的防治措施，不得无组织排放。
条件下的义务与禁止
-/
def check_8cf39f0bccc5_63 : Branch := ⟨.db, "产生粉尘、废气的作业活动具备收集或者消除、减少污染物排放条件的", "作业单位和个人", "按照规定采取相应的防治措施", "无组织排放"⟩
theorem rule_8cf39f0bccc5_63 (e) :
    evaluate check_8cf39f0bccc5_63 e = .opposed ↔ Violated check_8cf39f0bccc5_63 e :=
  conflict_iff _ _
example : tests check_8cf39f0bccc5_63 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第六十四条（节选）　有关部门或者单位接到投诉、举报后，应当及时予以处置。
分句条件义务
-/
def check_60170d42a2fb_64 : Branch := ⟨.d, "有关部门或者单位接到投诉、举报后", "", "及时予以处置", ""⟩
theorem rule_60170d42a2fb_64 (e) :
    evaluate check_60170d42a2fb_64 e = .opposed ↔ Violated check_60170d42a2fb_64 e :=
  conflict_iff _ _
example : tests check_60170d42a2fb_64 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第十五条（节选）　已建成居住区的幼儿园及其托班未达到规划要求或者建设标准的，所在地的区人民政府应当通过新建、扩建、改建以及支持社会力量参与等方式，予以补充和完善。
分句条件义务
-/
def check_c1af9d7fab8a_15 : Branch := ⟨.d, "已建成居住区的幼儿园及其托班未达到规划要求或者建设标准的", "所在地的区人民政府", "通过新建、扩建、改建以及支持社会力量参与等方式，予以补充和完善", ""⟩
theorem rule_c1af9d7fab8a_15 (e) :
    evaluate check_c1af9d7fab8a_15 e = .opposed ↔ Violated check_c1af9d7fab8a_15 e :=
  conflict_iff _ _
example : tests check_c1af9d7fab8a_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第三十六条（节选）　幼儿园和托育机构不得向儿童及家长组织征订教材和教辅材料，不得推销或者变相推销商品、服务等。
两项禁止
-/
def check_c1af9d7fab8a_36 : Branch := ⟨.bb, "", "幼儿园和托育机构", "向儿童及家长组织征订教材和教辅材料", "推销或者变相推销商品、服务等"⟩
theorem rule_c1af9d7fab8a_36 (e) :
    evaluate check_c1af9d7fab8a_36 e = .opposed ↔ Violated check_c1af9d7fab8a_36 e :=
  conflict_iff _ _
example : tests check_c1af9d7fab8a_36 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第四十四条（节选）　幼儿园和托育机构、社区托育点的从业人员不得体罚或者变相体罚儿童，不得实施歧视、侮辱、虐待、性侵害以及其他违反职业道德规范或者损害儿童身心健康的行为。
两项禁止
-/
def check_c1af9d7fab8a_44 : Branch := ⟨.bb, "", "幼儿园和托育机构、社区托育点的从业人员", "体罚或者变相体罚儿童", "实施歧视、侮辱、虐待、性侵害以及其他违反职业道德规范或者损害儿童身心健康的行为"⟩
theorem rule_c1af9d7fab8a_44 (e) :
    evaluate check_c1af9d7fab8a_44 e = .opposed ↔ Violated check_c1af9d7fab8a_44 e :=
  conflict_iff _ _
example : tests check_c1af9d7fab8a_44 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第五十七条（节选）　任何单位或者个人不得侵占、挪用学前教育与托育服务经费，不得向幼儿园和托育机构违规收取或者摊派费用。
两项禁止
-/
def check_c1af9d7fab8a_57 : Branch := ⟨.bb, "", "任何单位或者个人", "侵占、挪用学前教育与托育服务经费", "向幼儿园和托育机构违规收取或者摊派费用"⟩
theorem rule_c1af9d7fab8a_57 (e) :
    evaluate check_c1af9d7fab8a_57 e = .opposed ↔ Violated check_c1af9d7fab8a_57 e :=
  conflict_iff _ _
example : tests check_c1af9d7fab8a_57 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第四条（节选）　生产经营活动涉及多个生产经营单位的，各相关单位应当根据其在生产经营活动中的作用、与安全的关联以及相互间的约定，依法承担相应的安全生产责任。
分句条件义务
-/
def check_52431c4bad2c_4 : Branch := ⟨.d, "生产经营活动涉及多个生产经营单位的", "各相关单位", "根据其在生产经营活动中的作用、与安全的关联以及相互间的约定，依法承担相应的安全生产责任", ""⟩
theorem rule_52431c4bad2c_4 (e) :
    evaluate check_52431c4bad2c_4 e = .opposed ↔ Violated check_52431c4bad2c_4 e :=
  conflict_iff _ _
example : tests check_52431c4bad2c_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第四十一条（节选）　发生人员死亡事故的，其主要负责人和安全生产管理人员应当重新参加安全培训，并经考核合格。
条件下的两项义务
-/
def check_52431c4bad2c_41 : Branch := ⟨.dd, "发生人员死亡事故的", "其主要负责人和安全生产管理人员", "重新参加安全培训", "经考核合格"⟩
theorem rule_52431c4bad2c_41 (e) :
    evaluate check_52431c4bad2c_41 e = .opposed ↔ Violated check_52431c4bad2c_41 e :=
  conflict_iff _ _
example : tests check_52431c4bad2c_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第六十八条（节选）　发现安全生产违法行为、事故隐患的，应当责令改正、督促整改，并按规定向有关部门报告。
条件下的两项义务
-/
def check_52431c4bad2c_68 : Branch := ⟨.dd, "发现安全生产违法行为、事故隐患的", "", "责令改正、督促整改", "按规定向有关部门报告"⟩
theorem rule_52431c4bad2c_68 (e) :
    evaluate check_52431c4bad2c_68 e = .opposed ↔ Violated check_52431c4bad2c_68 e :=
  conflict_iff _ _
example : tests check_52431c4bad2c_68 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第七十条（节选）　负有安全生产监督管理职责的部门对生产经营单位作出处罚决定后，应当按照规定在七个工作日内予以公开，并及时将相关处罚信息向市公共信用信息服务平台归集。
条件下的两项义务
-/
def check_52431c4bad2c_70 : Branch := ⟨.dd, "负有安全生产监督管理职责的部门对生产经营单位作出处罚决定后", "", "按照规定在七个工作日内予以公开", "及时将相关处罚信息向市公共信用信息服务平台归集"⟩
theorem rule_52431c4bad2c_70 (e) :
    evaluate check_52431c4bad2c_70 e = .opposed ↔ Violated check_52431c4bad2c_70 e :=
  conflict_iff _ _
example : tests check_52431c4bad2c_70 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第二十五条（节选）　区宗教事务部门在指定临时活动地点前，应当征求宗教团体和所在地的乡镇人民政府或者街道办事处意见；
分句条件义务
-/
def check_d24e8c610dab_25 : Branch := ⟨.d, "区宗教事务部门在指定临时活动地点前", "", "征求宗教团体和所在地的乡镇人民政府或者街道办事处意见", ""⟩
theorem rule_d24e8c610dab_25 (e) :
    evaluate check_d24e8c610dab_25 e = .opposed ↔ Violated check_d24e8c610dab_25 e :=
  conflict_iff _ _
example : tests check_d24e8c610dab_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第三十五条（节选）　任何组织和个人不得利用宗教进行危害国家安全、破坏社会秩序、损害公民身体健康、妨碍国家教育制度以及其他损害国家利益、社会公共利益和公民合法权益等违法活动，也不得在宗教活动场所或者经批准的临时活动地点外传教。
两项禁止
-/
def check_d24e8c610dab_35 : Branch := ⟨.bb, "", "任何组织和个人", "利用宗教进行危害国家安全、破坏社会秩序、损害公民身体健康、妨碍国家教育制度以及其他损害国家利益、社会公共利益和公民合法权益等违法活动", "在宗教活动场所或者经批准的临时活动地点外传教"⟩
theorem rule_d24e8c610dab_35 (e) :
    evaluate check_d24e8c610dab_35 e = .opposed ↔ Violated check_d24e8c610dab_35 e :=
  conflict_iff _ _
example : tests check_d24e8c610dab_35 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第四十一条（节选）　宗教活动场所被征收房屋属于公有房屋租赁使用的，征收部门应当妥善安置，并按照规定给予补偿。
条件下的两项义务
-/
def check_d24e8c610dab_41 : Branch := ⟨.dd, "宗教活动场所被征收房屋属于公有房屋租赁使用的", "征收部门", "妥善安置", "按照规定给予补偿"⟩
theorem rule_d24e8c610dab_41 (e) :
    evaluate check_d24e8c610dab_41 e = .opposed ↔ Violated check_d24e8c610dab_41 e :=
  conflict_iff _ _
example : tests check_d24e8c610dab_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第十二条（节选）　学校不得举行或者变相举行与入学挂钩的选拔考试或者测试，不得将各种竞赛成绩和各类考级证书作为入学的条件和编班的依据。
两项禁止
-/
def check_3cfef4b3db1f_12 : Branch := ⟨.bb, "", "学校", "举行或者变相举行与入学挂钩的选拔考试或者测试", "将各种竞赛成绩和各类考级证书作为入学的条件和编班的依据"⟩
theorem rule_3cfef4b3db1f_12 (e) :
    evaluate check_3cfef4b3db1f_12 e = .opposed ↔ Violated check_3cfef4b3db1f_12 e :=
  conflict_iff _ _
example : tests check_3cfef4b3db1f_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第二十四条（节选）　任何组织和个人不得侵占、挪用义务教育经费，不得向学校非法收取或者摊派费用。
两项禁止
-/
def check_3cfef4b3db1f_24 : Branch := ⟨.bb, "", "任何组织和个人", "侵占、挪用义务教育经费", "向学校非法收取或者摊派费用"⟩
theorem rule_3cfef4b3db1f_24 (e) :
    evaluate check_3cfef4b3db1f_24 e = .opposed ↔ Violated check_3cfef4b3db1f_24 e :=
  conflict_iff _ _
example : tests check_3cfef4b3db1f_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第十八条（节选）　代表要求在大会全体会议上发言的，应当在大会前向大会秘书处报名；
分句条件义务
-/
def check_862463fa6200_18 : Branch := ⟨.d, "代表要求在大会全体会议上发言的", "", "在大会前向大会秘书处报名", ""⟩
theorem rule_862463fa6200_18 (e) :
    evaluate check_862463fa6200_18 e = .opposed ↔ Violated check_862463fa6200_18 e :=
  conflict_iff _ _
example : tests check_862463fa6200_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第二十八条（节选）　农业技术推广行政部门和农业科研单位及有关学校在评聘专业技术职务时，应当将从事农业技术推广工作的专业科技人员的实绩，作为专业技术职务申报、考评的重要内容。
分句条件义务
-/
def check_ddc7d9b8d56c_28 : Branch := ⟨.d, "农业技术推广行政部门和农业科研单位及有关学校在评聘专业技术职务时", "", "将从事农业技术推广工作的专业科技人员的实绩，作为专业技术职务申报、考评的重要内容", ""⟩
theorem rule_ddc7d9b8d56c_28 (e) :
    evaluate check_ddc7d9b8d56c_28 e = .opposed ↔ Violated check_ddc7d9b8d56c_28 e :=
  conflict_iff _ _
example : tests check_ddc7d9b8d56c_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f49fff84047ec
原文节选
第二十条（节选）　对客户身份不明或者拒绝身份查验的，不得提供服务。
分句条件禁止
-/
def check_aad980fae7a9_20 : Branch := ⟨.b, "对客户身份不明或者拒绝身份查验的", "", "提供服务", ""⟩
theorem rule_aad980fae7a9_20 (e) :
    evaluate check_aad980fae7a9_20 e = .opposed ↔ Violated check_aad980fae7a9_20 e :=
  conflict_iff _ _
example : tests check_aad980fae7a9_20 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f49fff84047ec
原文节选
第二十一条（节选）　对客户身份不明或者拒绝身份查验的，不得提供服务。
分句条件禁止
-/
def check_aad980fae7a9_21 : Branch := ⟨.b, "对客户身份不明或者拒绝身份查验的", "", "提供服务", ""⟩
theorem rule_aad980fae7a9_21 (e) :
    evaluate check_aad980fae7a9_21 e = .opposed ↔ Violated check_aad980fae7a9_21 e :=
  conflict_iff _ _
example : tests check_aad980fae7a9_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f49fff84047ec
原文节选
第二十二条（节选）　对客户身份不明或者拒绝身份查验的，不得进行销售。
分句条件禁止
-/
def check_aad980fae7a9_22 : Branch := ⟨.b, "对客户身份不明或者拒绝身份查验的", "", "进行销售", ""⟩
theorem rule_aad980fae7a9_22 (e) :
    evaluate check_aad980fae7a9_22 e = .opposed ↔ Violated check_aad980fae7a9_22 e :=
  conflict_iff _ _
example : tests check_aad980fae7a9_22 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第十五条（节选）　永久基本农田以外的农用地转为建设用地的，区人民政府应当组织拟订农用地转用方案；
分句条件义务
-/
def check_0a5e96b40015_15 : Branch := ⟨.d, "永久基本农田以外的农用地转为建设用地的", "区人民政府", "组织拟订农用地转用方案", ""⟩
theorem rule_0a5e96b40015_15 (e) :
    evaluate check_0a5e96b40015_15 e = .opposed ↔ Violated check_0a5e96b40015_15 e :=
  conflict_iff _ _
example : tests check_0a5e96b40015_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第十六条（节选）　被征地的农村集体经济组织及其成员、村民委员会和其他利害关系人对公示内容有异议的，区人民政府应当组织进行核实；
分句条件义务
-/
def check_0a5e96b40015_16 : Branch := ⟨.d, "被征地的农村集体经济组织及其成员、村民委员会和其他利害关系人对公示内容有异议的", "区人民政府", "组织进行核实", ""⟩
theorem rule_0a5e96b40015_16 (e) :
    evaluate check_0a5e96b40015_16 e = .opposed ↔ Violated check_0a5e96b40015_16 e :=
  conflict_iff _ _
example : tests check_0a5e96b40015_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第二十一条（节选）　建设单位确需改变该幅土地建设用途的，应当依法经规划资源部门同意，报原批准用地的人民政府批准；
分句条件义务
-/
def check_0a5e96b40015_21 : Branch := ⟨.d, "建设单位确需改变该幅土地建设用途的", "", "依法经规划资源部门同意，报原批准用地的人民政府批准", ""⟩
theorem rule_0a5e96b40015_21 (e) :
    evaluate check_0a5e96b40015_21 e = .opposed ↔ Violated check_0a5e96b40015_21 e :=
  conflict_iff _ _
example : tests check_0a5e96b40015_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第七条（节选）　属本市紧缺人才的，有关部门应当优先办理。
分句条件义务
-/
def check_ddbce27c6e02_7 : Branch := ⟨.d, "属本市紧缺人才的", "有关部门", "优先办理", ""⟩
theorem rule_ddbce27c6e02_7 (e) :
    evaluate check_ddbce27c6e02_7 e = .opposed ↔ Violated check_ddbce27c6e02_7 e :=
  conflict_iff _ _
example : tests check_ddbce27c6e02_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第六条（节选）　村民委员会、村民小组撤销或者范围调整的，应当按照规定的程序先行对村、村民小组集体资产清产核资、明晰产权，并制定集体资产处置方案。
条件下的两项义务
-/
def check_0fb7a48fcc14_6 : Branch := ⟨.dd, "村民委员会、村民小组撤销或者范围调整的", "", "按照规定的程序先行对村、村民小组集体资产清产核资、明晰产权", "制定集体资产处置方案"⟩
theorem rule_0fb7a48fcc14_6 (e) :
    evaluate check_0fb7a48fcc14_6 e = .opposed ↔ Violated check_0fb7a48fcc14_6 e :=
  conflict_iff _ _
example : tests check_0fb7a48fcc14_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第三十三条（节选）　承担突发事件处置职责的部门和单位在制订现场处置方案时，应当优先考虑对受突发事件危害人员的救助，并注意保障参与应急救援人员的生命安全。
条件下的两项义务
-/
def check_65cd11a7a5ee_33 : Branch := ⟨.dd, "承担突发事件处置职责的部门和单位在制订现场处置方案时", "", "优先考虑对受突发事件危害人员的救助", "注意保障参与应急救援人员的生命安全"⟩
theorem rule_65cd11a7a5ee_33 (e) :
    evaluate check_65cd11a7a5ee_33 e = .opposed ↔ Violated check_65cd11a7a5ee_33 e :=
  conflict_iff _ _
example : tests check_65cd11a7a5ee_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第十五条（节选）　带有邮政专用标志并用于转趟、驳运的邮政货运车辆需要在本市城市快速路通行的，邮政企业应当按照转趟、驳运的频次和通行辆次的实际需要，向市公安交通行政管理部门提出城市快速路通行申请；
分句条件义务
-/
def check_363926a23f66_15 : Branch := ⟨.d, "带有邮政专用标志并用于转趟、驳运的邮政货运车辆需要在本市城市快速路通行的", "邮政企业", "按照转趟、驳运的频次和通行辆次的实际需要，向市公安交通行政管理部门提出城市快速路通行申请", ""⟩
theorem rule_363926a23f66_15 (e) :
    evaluate check_363926a23f66_15 e = .opposed ↔ Violated check_363926a23f66_15 e :=
  conflict_iff _ _
example : tests check_363926a23f66_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第二十七条（节选）　机关、企事业单位和住宅小区的物业服务单位应当为快递从业人员向收件人当面递送快件提供便利，不得收取任何费用。
义务与禁止
-/
def check_363926a23f66_27 : Branch := ⟨.db, "", "机关、企事业单位和住宅小区的物业服务单位", "为快递从业人员向收件人当面递送快件提供便利", "收取任何费用"⟩
theorem rule_363926a23f66_27 (e) :
    evaluate check_363926a23f66_27 e = .opposed ↔ Violated check_363926a23f66_27 e :=
  conflict_iff _ _
example : tests check_363926a23f66_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第十二条（节选）　任何单位和个人不得侵占、毁损、拆除或者擅自移动地震监测设施，不得危害地震观测环境。
两项禁止
-/
def check_5883591698f6_12 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、毁损、拆除或者擅自移动地震监测设施", "危害地震观测环境"⟩
theorem rule_5883591698f6_12 (e) :
    evaluate check_5883591698f6_12 e = .opposed ↔ Violated check_5883591698f6_12 e :=
  conflict_iff _ _
example : tests check_5883591698f6_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第二十条（节选）　未达到抗震设防要求的建筑物、构筑物扩建、改建时，其所有人或者管理单位应当按照国家有关规定进行抗震性能鉴定，并根据鉴定结果采取必要的抗震加固措施。
条件下的两项义务
-/
def check_5883591698f6_20 : Branch := ⟨.dd, "未达到抗震设防要求的建筑物、构筑物扩建、改建时", "其所有人或者管理单位", "按照国家有关规定进行抗震性能鉴定", "根据鉴定结果采取必要的抗震加固措施"⟩
theorem rule_5883591698f6_20 (e) :
    evaluate check_5883591698f6_20 e = .opposed ↔ Violated check_5883591698f6_20 e :=
  conflict_iff _ _
example : tests check_5883591698f6_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第四十一条（节选）　在规定期限内不予改正或者更换的，应当通报批评并建议有关主管部门予以处理。
分句条件义务
-/
def check_6bc15019d46f_41 : Branch := ⟨.d, "在规定期限内不予改正或者更换的", "", "通报批评并建议有关主管部门予以处理", ""⟩
theorem rule_6bc15019d46f_41 (e) :
    evaluate check_6bc15019d46f_41 e = .opposed ↔ Violated check_6bc15019d46f_41 e :=
  conflict_iff _ _
example : tests check_6bc15019d46f_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第十条（节选）　家政服务中介机构应当充分了解用户需求和家政服务人员基本情况，不得故意隐瞒与订立家政服务合同有关的重要事实或者提供虚假情况。
义务与禁止
-/
def check_473182527b7b_10 : Branch := ⟨.db, "", "家政服务中介机构", "充分了解用户需求和家政服务人员基本情况", "故意隐瞒与订立家政服务合同有关的重要事实或者提供虚假情况"⟩
theorem rule_473182527b7b_10 (e) :
    evaluate check_473182527b7b_10 e = .opposed ↔ Violated check_473182527b7b_10 e :=
  conflict_iff _ _
example : tests check_473182527b7b_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第三十七条（节选）　对涉嫌违反法律、法规的，应当向相关部门举报。
分句条件义务
-/
def check_473182527b7b_37 : Branch := ⟨.d, "对涉嫌违反法律、法规的", "", "向相关部门举报", ""⟩
theorem rule_473182527b7b_37 (e) :
    evaluate check_473182527b7b_37 e = .opposed ↔ Violated check_473182527b7b_37 e :=
  conflict_iff _ _
example : tests check_473182527b7b_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第三条（节选）　任何组织和个人应当尊重少数民族的风俗习惯，不得侵犯少数民族公民的合法权益。
义务与禁止
-/
def check_6ff44c957235_3 : Branch := ⟨.db, "", "任何组织和个人", "尊重少数民族的风俗习惯", "侵犯少数民族公民的合法权益"⟩
theorem rule_6ff44c957235_3 (e) :
    evaluate check_6ff44c957235_3 e = .opposed ↔ Violated check_6ff44c957235_3 e :=
  conflict_iff _ _
example : tests check_6ff44c957235_3 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51845cb04d59
原文节选
第二十九条（节选）　任何组织和个人不得强制少数民族公民信仰宗教或者不信仰宗教，不得歧视信仰宗教或者不信仰宗教的少数民族公民。
两项禁止
-/
def check_6ff44c957235_29 : Branch := ⟨.bb, "", "任何组织和个人", "强制少数民族公民信仰宗教或者不信仰宗教", "歧视信仰宗教或者不信仰宗教的少数民族公民"⟩
theorem rule_6ff44c957235_29 (e) :
    evaluate check_6ff44c957235_29 e = .opposed ↔ Violated check_6ff44c957235_29 e :=
  conflict_iff _ _
example : tests check_6ff44c957235_29 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第四十一条（节选）　用人单位和个人应当依法如实办理就业参保登记手续，不得虚构用工信息办理相关手续。
义务与禁止
-/
def check_cec54cbf2876_41 : Branch := ⟨.db, "", "用人单位和个人", "依法如实办理就业参保登记手续", "虚构用工信息办理相关手续"⟩
theorem rule_cec54cbf2876_41 (e) :
    evaluate check_cec54cbf2876_41 e = .opposed ↔ Violated check_cec54cbf2876_41 e :=
  conflict_iff _ _
example : tests check_cec54cbf2876_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
