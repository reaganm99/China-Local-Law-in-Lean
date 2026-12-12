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

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第十八条（节选）　涉及多个行政管理部门的，应当征求相关部门的意见。
分句条件义务
-/
def check_e2c60e2ae236_18 : Branch := ⟨.d, "涉及多个行政管理部门的", "", "征求相关部门的意见", ""⟩
theorem rule_e2c60e2ae236_18 (e) :
    evaluate check_e2c60e2ae236_18 e = .opposed ↔ Violated check_e2c60e2ae236_18 e :=
  conflict_iff _ _
example : tests check_e2c60e2ae236_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第三十一条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告，并向提案人说明。
条件下的两项义务
-/
def check_e2c60e2ae236_31 : Branch := ⟨.dd, "不列入常务委员会会议议程的", "", "向常务委员会会议报告", "向提案人说明"⟩
theorem rule_e2c60e2ae236_31 (e) :
    evaluate check_e2c60e2ae236_31 e = .opposed ↔ Violated check_e2c60e2ae236_31 e :=
  conflict_iff _ _
example : tests check_e2c60e2ae236_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第十四条（节选）　任何单位和个人不得损坏、侵占农村生活垃圾分类收集、运输设施和场所，不得擅自关闭、闲置、拆除农村生活垃圾分类处置设施和场所。
两项禁止
-/
def check_1e8ce9ade0f5_14 : Branch := ⟨.bb, "", "任何单位和个人", "损坏、侵占农村生活垃圾分类收集、运输设施和场所", "擅自关闭、闲置、拆除农村生活垃圾分类处置设施和场所"⟩
theorem rule_1e8ce9ade0f5_14 (e) :
    evaluate check_1e8ce9ade0f5_14 e = .opposed ↔ Violated check_1e8ce9ade0f5_14 e :=
  conflict_iff _ _
example : tests check_1e8ce9ade0f5_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第十九条（节选）　对农村生活垃圾投放不符合分类要求的，村（居）民委员会应当要求投放人改正；
分句条件义务
-/
def check_1e8ce9ade0f5_19 : Branch := ⟨.d, "对农村生活垃圾投放不符合分类要求的", "村（居）民委员会", "要求投放人改正", ""⟩
theorem rule_1e8ce9ade0f5_19 (e) :
    evaluate check_1e8ce9ade0f5_19 e = .opposed ↔ Violated check_1e8ce9ade0f5_19 e :=
  conflict_iff _ _
example : tests check_1e8ce9ade0f5_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第三十六条（节选）　县（市、区）人民政府、乡（镇）人民政府、街道办事处未完成农村生活垃圾治理目标任务的，上一级人民政府应当对其予以通报批评，并约谈其主要负责人。
条件下的两项义务
-/
def check_1e8ce9ade0f5_36 : Branch := ⟨.dd, "县（市、区）人民政府、乡（镇）人民政府、街道办事处未完成农村生活垃圾治理目标任务的", "上一级人民政府", "对其予以通报批评", "约谈其主要负责人"⟩
theorem rule_1e8ce9ade0f5_36 (e) :
    evaluate check_1e8ce9ade0f5_36 e = .opposed ↔ Violated check_1e8ce9ade0f5_36 e :=
  conflict_iff _ _
example : tests check_1e8ce9ade0f5_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第五条（节选）　劝阻、制止无效的，应当向城市管理相关单位报告，并协助处理。
条件下的两项义务
-/
def check_750efd66a66d_5 : Branch := ⟨.dd, "劝阻、制止无效的", "", "向城市管理相关单位报告", "协助处理"⟩
theorem rule_750efd66a66d_5 (e) :
    evaluate check_750efd66a66d_5 e = .opposed ↔ Violated check_750efd66a66d_5 e :=
  conflict_iff _ _
example : tests check_750efd66a66d_5 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第十八条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_750efd66a66d_18 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_750efd66a66d_18 (e) :
    evaluate check_750efd66a66d_18 e = .opposed ↔ Violated check_750efd66a66d_18 e :=
  conflict_iff _ _
example : tests check_750efd66a66d_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第二十四条（节选）　城市道路、桥梁、隧道发生损毁等情况时，其维护单位应当及时组织修复。
分句条件义务
-/
def check_750efd66a66d_24 : Branch := ⟨.d, "城市道路、桥梁、隧道发生损毁等情况时", "其维护单位", "及时组织修复", ""⟩
theorem rule_750efd66a66d_24 (e) :
    evaluate check_750efd66a66d_24 e = .opposed ↔ Violated check_750efd66a66d_24 e :=
  conflict_iff _ _
example : tests check_750efd66a66d_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第十四条（节选）　电梯安装单位在电梯安装前，应当将拟进行的电梯安装情况书面告知市人民政府市场监督管理部门，并向特种设备检验机构申请监督检验。
条件下的两项义务
-/
def check_d9457914818a_14 : Branch := ⟨.dd, "电梯安装单位在电梯安装前", "", "将拟进行的电梯安装情况书面告知市人民政府市场监督管理部门", "向特种设备检验机构申请监督检验"⟩
theorem rule_d9457914818a_14 (e) :
    evaluate check_d9457914818a_14 e = .opposed ↔ Violated check_d9457914818a_14 e :=
  conflict_iff _ _
example : tests check_d9457914818a_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第七条（节选）　发现水质、水量等未达到规定要求的，应当及时通知有关责任单位采取治理措施。
分句条件义务
-/
def check_a89886fb643f_7 : Branch := ⟨.d, "发现水质、水量等未达到规定要求的", "", "及时通知有关责任单位采取治理措施", ""⟩
theorem rule_a89886fb643f_7 (e) :
    evaluate check_a89886fb643f_7 e = .opposed ↔ Violated check_a89886fb643f_7 e :=
  conflict_iff _ _
example : tests check_a89886fb643f_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第十九条（节选）　经批准建设的项目可能造成水土流失的，建设单位应当依法编制、报批水土保持方案，并按照批准的水土保持方案采取水土流失防治措施。
条件下的两项义务
-/
def check_a89886fb643f_19 : Branch := ⟨.dd, "经批准建设的项目可能造成水土流失的", "建设单位", "依法编制、报批水土保持方案", "按照批准的水土保持方案采取水土流失防治措施"⟩
theorem rule_a89886fb643f_19 (e) :
    evaluate check_a89886fb643f_19 e = .opposed ↔ Violated check_a89886fb643f_19 e :=
  conflict_iff _ _
example : tests check_a89886fb643f_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第二十一条（节选）　因公共利益等原因确需建设的，市、流域区（县）人民政府水行政、生态环境等主管部门应当组织听证和论证评估，并依法进行审批。
条件下的两项义务
-/
def check_a89886fb643f_21 : Branch := ⟨.dd, "因公共利益等原因确需建设的", "市、流域区（县）人民政府水行政、生态环境等主管部门", "组织听证和论证评估", "依法进行审批"⟩
theorem rule_a89886fb643f_21 (e) :
    evaluate check_a89886fb643f_21 e = .opposed ↔ Violated check_a89886fb643f_21 e :=
  conflict_iff _ _
example : tests check_a89886fb643f_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第十二条（节选）　发现水质、水量等未达到规定要求的，应当及时通知有关责任单位采取治理措施。
分句条件义务
-/
def check_d9d13e4a2565_12 : Branch := ⟨.d, "发现水质、水量等未达到规定要求的", "", "及时通知有关责任单位采取治理措施", ""⟩
theorem rule_d9d13e4a2565_12 (e) :
    evaluate check_d9d13e4a2565_12 e = .opposed ↔ Violated check_d9d13e4a2565_12 e :=
  conflict_iff _ _
example : tests check_d9d13e4a2565_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第十一条（节选）　确需变更或者调整的，应当按照规划编制程序重新编制并向社会公布。
分句条件义务
-/
def check_4f9ed77475b2_11 : Branch := ⟨.d, "确需变更或者调整的", "", "按照规划编制程序重新编制并向社会公布", ""⟩
theorem rule_4f9ed77475b2_11 (e) :
    evaluate check_4f9ed77475b2_11 e = .opposed ↔ Violated check_4f9ed77475b2_11 e :=
  conflict_iff _ _
example : tests check_4f9ed77475b2_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第四十五条（节选）　突发事件应急处置工作结束后，市、流域县（市）人民政府应当立即组织评估事件造成的环境影响和损失，并及时将评估结果向社会公布。
条件下的两项义务
-/
def check_4f9ed77475b2_45 : Branch := ⟨.dd, "突发事件应急处置工作结束后", "市、流域县（市）人民政府", "立即组织评估事件造成的环境影响和损失", "及时将评估结果向社会公布"⟩
theorem rule_4f9ed77475b2_45 (e) :
    evaluate check_4f9ed77475b2_45 e = .opposed ↔ Violated check_4f9ed77475b2_45 e :=
  conflict_iff _ _
example : tests check_4f9ed77475b2_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
