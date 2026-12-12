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

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第二十七条（节选）　公用企事业单位不得以指定交易、拖延服务等方式强迫市场主体接受不合理的服务条件，不得以任何名义收取不合理费用。
两项禁止
-/
def check_6712f5221ae7_27 : Branch := ⟨.bb, "", "公用企事业单位", "以指定交易、拖延服务等方式强迫市场主体接受不合理的服务条件", "以任何名义收取不合理费用"⟩
theorem rule_6712f5221ae7_27 (e) :
    evaluate check_6712f5221ae7_27 e = .opposed ↔ Violated check_6712f5221ae7_27 e :=
  conflict_iff _ _
example : tests check_6712f5221ae7_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第四十一条（节选）　现场设置适老化智能终端的，应当为老年人提供引导和帮助。
分句条件义务
-/
def check_f491f052fffd_41 : Branch := ⟨.d, "现场设置适老化智能终端的", "", "为老年人提供引导和帮助", ""⟩
theorem rule_f491f052fffd_41 (e) :
    evaluate check_f491f052fffd_41 e = .opposed ↔ Violated check_f491f052fffd_41 e :=
  conflict_iff _ _
example : tests check_f491f052fffd_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第十二条（节选）　建设单位或者个人应当按照乡村建设规划许可证的规定进行建设，不得随意变更。
义务与禁止
-/
def check_2049b3595901_12 : Branch := ⟨.db, "", "建设单位或者个人", "按照乡村建设规划许可证的规定进行建设", "随意变更"⟩
theorem rule_2049b3595901_12 (e) :
    evaluate check_2049b3595901_12 e = .opposed ↔ Violated check_2049b3595901_12 e :=
  conflict_iff _ _
example : tests check_2049b3595901_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第二十条（节选）　拟设定行政许可、行政处罚、行政强制以及涉及社会公众切身利益等内容的，应当通过举行论证会、听证会等形式听取意见，并向制定机关作出书面说明。
条件下的两项义务
-/
def check_b2c79f8cedf7_20 : Branch := ⟨.dd, "拟设定行政许可、行政处罚、行政强制以及涉及社会公众切身利益等内容的", "", "通过举行论证会、听证会等形式听取意见", "向制定机关作出书面说明"⟩
theorem rule_b2c79f8cedf7_20 (e) :
    evaluate check_b2c79f8cedf7_20 e = .opposed ↔ Violated check_b2c79f8cedf7_20 e :=
  conflict_iff _ _
example : tests check_b2c79f8cedf7_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第十一条（节选）　因保护等级、类型发生变化等事由需要对保护名录进行调整的，应当及时进行动态调整，并向社会公布。
条件下的两项义务
-/
def check_89a2459f3a48_11 : Branch := ⟨.dd, "因保护等级、类型发生变化等事由需要对保护名录进行调整的", "", "及时进行动态调整", "向社会公布"⟩
theorem rule_89a2459f3a48_11 (e) :
    evaluate check_89a2459f3a48_11 e = .opposed ↔ Violated check_89a2459f3a48_11 e :=
  conflict_iff _ _
example : tests check_89a2459f3a48_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第二十三条（节选）　对需要传承的，应当采取有效措施支持传承。
分句条件义务
-/
def check_89a2459f3a48_23 : Branch := ⟨.d, "对需要传承的", "", "采取有效措施支持传承", ""⟩
theorem rule_89a2459f3a48_23 (e) :
    evaluate check_89a2459f3a48_23 e = .opposed ↔ Violated check_89a2459f3a48_23 e :=
  conflict_iff _ _
example : tests check_89a2459f3a48_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第七条（节选）　任何单位和个人应当尊重市容和环境卫生作业人员的劳动，不得妨碍、阻挠市容和环境卫生工作人员履行职责。
义务与禁止
-/
def check_6d9a4a2ff15a_7 : Branch := ⟨.db, "", "任何单位和个人", "尊重市容和环境卫生作业人员的劳动", "妨碍、阻挠市容和环境卫生工作人员履行职责"⟩
theorem rule_6d9a4a2ff15a_7 (e) :
    evaluate check_6d9a4a2ff15a_7 e = .opposed ↔ Violated check_6d9a4a2ff15a_7 e :=
  conflict_iff _ _
example : tests check_6d9a4a2ff15a_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第三十三条（节选）　单位和个人应当将产生的装修垃圾投放到物业服务人或者居（村）民委员会的指定地点，不得随意倾倒、抛洒、堆放。
义务与禁止
-/
def check_6d9a4a2ff15a_33 : Branch := ⟨.db, "", "单位和个人", "将产生的装修垃圾投放到物业服务人或者居（村）民委员会的指定地点", "随意倾倒、抛洒、堆放"⟩
theorem rule_6d9a4a2ff15a_33 (e) :
    evaluate check_6d9a4a2ff15a_33 e = .opposed ↔ Violated check_6d9a4a2ff15a_33 e :=
  conflict_iff _ _
example : tests check_6d9a4a2ff15a_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第三十五条（节选）　因教学、科研以及其他特殊需要饲养的，应当实行圈养，并不得影响环境卫生。
条件下的义务与禁止
-/
def check_6d9a4a2ff15a_35 : Branch := ⟨.db, "因教学、科研以及其他特殊需要饲养的", "", "实行圈养", "影响环境卫生"⟩
theorem rule_6d9a4a2ff15a_35 (e) :
    evaluate check_6d9a4a2ff15a_35 e = .opposed ↔ Violated check_6d9a4a2ff15a_35 e :=
  conflict_iff _ _
example : tests check_6d9a4a2ff15a_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第三十八条（节选）　社会监督员将生活垃圾分类工作存在问题向市、县（市、区）人民政府环境卫生主管部门反映的，市、县（市、区）人民政府环境卫生主管部门应当依法及时处理，并向社会监督员反馈处理情况。
条件下的两项义务
-/
def check_6b16d6615c3e_38 : Branch := ⟨.dd, "社会监督员将生活垃圾分类工作存在问题向市、县（市、区）人民政府环境卫生主管部门反映的", "市、县（市、区）人民政府环境卫生主管部门", "依法及时处理", "向社会监督员反馈处理情况"⟩
theorem rule_6b16d6615c3e_38 (e) :
    evaluate check_6b16d6615c3e_38 e = .opposed ↔ Violated check_6b16d6615c3e_38 e :=
  conflict_iff _ _
example : tests check_6b16d6615c3e_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第二十五条（节选）　采用密闭输送设备作业的，应当在装料、卸料处配备吸尘、喷淋等防尘设施，并保持防尘设施的正常使用。
条件下的两项义务
-/
def check_7915c59f7f4d_25 : Branch := ⟨.dd, "采用密闭输送设备作业的", "", "在装料、卸料处配备吸尘、喷淋等防尘设施", "保持防尘设施的正常使用"⟩
theorem rule_7915c59f7f4d_25 (e) :
    evaluate check_7915c59f7f4d_25 e = .opposed ↔ Violated check_7915c59f7f4d_25 e :=
  conflict_iff _ _
example : tests check_7915c59f7f4d_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第二十九条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_7915c59f7f4d_29 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_7915c59f7f4d_29 (e) :
    evaluate check_7915c59f7f4d_29 e = .opposed ↔ Violated check_7915c59f7f4d_29 e :=
  conflict_iff _ _
example : tests check_7915c59f7f4d_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文节选
第十二条（节选）　已经建设的，应当按照星湖风景名胜区总体规划和七星岩景区详细规划，逐步迁出。
分句条件义务
-/
def check_ee056cda4e03_12 : Branch := ⟨.d, "已经建设的", "", "按照星湖风景名胜区总体规划和七星岩景区详细规划，逐步迁出", ""⟩
theorem rule_ee056cda4e03_12 (e) :
    evaluate check_ee056cda4e03_12 e = .opposed ↔ Violated check_ee056cda4e03_12 e :=
  conflict_iff _ _
example : tests check_ee056cda4e03_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第四十二条（节选）　对于无法立即整改的，应当明确整改措施和时限，并建立安全隐患排查整治台账。
条件下的两项义务
-/
def check_bffdb70d1a41_42 : Branch := ⟨.dd, "对于无法立即整改的", "", "明确整改措施和时限", "建立安全隐患排查整治台账"⟩
theorem rule_bffdb70d1a41_42 (e) :
    evaluate check_bffdb70d1a41_42 e = .opposed ↔ Violated check_bffdb70d1a41_42 e :=
  conflict_iff _ _
example : tests check_bffdb70d1a41_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《肇庆市端砚石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928
原文节选
第七条（节选）　自然资源主管部门接到举报后，应当及时调查处理，并对举报人的身份和联系方式等信息予以保密。
条件下的两项义务
-/
def check_a743344a668c_7 : Branch := ⟨.dd, "自然资源主管部门接到举报后", "", "及时调查处理", "对举报人的身份和联系方式等信息予以保密"⟩
theorem rule_a743344a668c_7 (e) :
    evaluate check_a743344a668c_7 e = .opposed ↔ Violated check_a743344a668c_7 e :=
  conflict_iff _ _
example : tests check_a743344a668c_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
