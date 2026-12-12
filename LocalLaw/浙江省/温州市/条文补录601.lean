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

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第十二条（节选）　确需变更的，建设单位或者养护管理单位应当组织专家对变更方案进行论证，并向社会公布、征求意见。
条件下的两项义务
-/
def check_ef31bf28e3d3_12 : Branch := ⟨.dd, "确需变更的", "建设单位或者养护管理单位", "组织专家对变更方案进行论证", "向社会公布、征求意见"⟩
theorem rule_ef31bf28e3d3_12 (e) :
    evaluate check_ef31bf28e3d3_12 e = .opposed ↔ Violated check_ef31bf28e3d3_12 e :=
  conflict_iff _ _
example : tests check_ef31bf28e3d3_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第十四条（节选）　公共绿地建设项目竣工验收合格后，建设单位应当在约定的施工养护期届满前三个月内，向养护管理单位办理绿地移交手续。
分句条件义务
-/
def check_ef31bf28e3d3_14 : Branch := ⟨.d, "公共绿地建设项目竣工验收合格后", "建设单位", "在约定的施工养护期届满前三个月内，向养护管理单位办理绿地移交手续", ""⟩
theorem rule_ef31bf28e3d3_14 (e) :
    evaluate check_ef31bf28e3d3_14 e = .opposed ↔ Violated check_ef31bf28e3d3_14 e :=
  conflict_iff _ _
example : tests check_ef31bf28e3d3_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第三十八条（节选）　居家养老服务机构及其从业人员有不良信用记录的，应当增加监督检查和指导频次；
分句条件义务
-/
def check_bbae76bc49ab_38 : Branch := ⟨.d, "居家养老服务机构及其从业人员有不良信用记录的", "", "增加监督检查和指导频次", ""⟩
theorem rule_bbae76bc49ab_38 (e) :
    evaluate check_bbae76bc49ab_38 e = .opposed ↔ Violated check_bbae76bc49ab_38 e :=
  conflict_iff _ _
example : tests check_bbae76bc49ab_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第十七条（节选）　对现有不符合城市容貌标准的，应当逐步改造或者采取隐蔽措施。
分句条件义务
-/
def check_82ed56df4de1_17 : Branch := ⟨.d, "对现有不符合城市容貌标准的", "", "逐步改造或者采取隐蔽措施", ""⟩
theorem rule_82ed56df4de1_17 (e) :
    evaluate check_82ed56df4de1_17 e = .opposed ↔ Violated check_82ed56df4de1_17 e :=
  conflict_iff _ _
example : tests check_82ed56df4de1_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第三十二条（节选）　任何单位和个人不得侵占、损坏、关闭、闲置、拆除公共厕所、垃圾转运站、垃圾坞等环境卫生设施，不得擅自改变环境卫生设施的使用性质。
两项禁止
-/
def check_82ed56df4de1_32 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损坏、关闭、闲置、拆除公共厕所、垃圾转运站、垃圾坞等环境卫生设施", "擅自改变环境卫生设施的使用性质"⟩
theorem rule_82ed56df4de1_32 (e) :
    evaluate check_82ed56df4de1_32 e = .opposed ↔ Violated check_82ed56df4de1_32 e :=
  conflict_iff _ _
example : tests check_82ed56df4de1_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第十条（节选）　城市管理部门收到有关信息后，应当会同建设单位确定项目竣工验收合格后的接收管理单位；
分句条件义务
-/
def check_dc034aa30139_10 : Branch := ⟨.d, "城市管理部门收到有关信息后", "", "会同建设单位确定项目竣工验收合格后的接收管理单位", ""⟩
theorem rule_dc034aa30139_10 (e) :
    evaluate check_dc034aa30139_10 e = .opposed ↔ Violated check_dc034aa30139_10 e :=
  conflict_iff _ _
example : tests check_dc034aa30139_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第十九条（节选）　在城镇道路上设置检查井盖的，产权人或者管理人应当稳固安装并保持井盖与道路路面平顺相接，不得有明显沉陷、突起或者异响。
条件下的义务与禁止
-/
def check_dc034aa30139_19 : Branch := ⟨.db, "在城镇道路上设置检查井盖的", "产权人或者管理人", "稳固安装并保持井盖与道路路面平顺相接", "有明显沉陷、突起或者异响"⟩
theorem rule_dc034aa30139_19 (e) :
    evaluate check_dc034aa30139_19 e = .opposed ↔ Violated check_dc034aa30139_19 e :=
  conflict_iff _ _
example : tests check_dc034aa30139_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第二十一条（节选）　确需挖掘城镇道路的，应当依法取得相应许可，并不得擅自改变道路结构。
条件下的义务与禁止
-/
def check_dc034aa30139_21 : Branch := ⟨.db, "确需挖掘城镇道路的", "", "依法取得相应许可", "擅自改变道路结构"⟩
theorem rule_dc034aa30139_21 (e) :
    evaluate check_dc034aa30139_21 e = .opposed ↔ Violated check_dc034aa30139_21 e :=
  conflict_iff _ _
example : tests check_dc034aa30139_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文节选
第九条（节选）　编制或者修改教育设施布局专项规划涉及技工学校的，教育主管部门应当征求人力资源社会保障主管部门的意见，并在规划报批时说明相关意见采纳情况。
条件下的两项义务
-/
def check_3a601538e98a_9 : Branch := ⟨.dd, "编制或者修改教育设施布局专项规划涉及技工学校的", "教育主管部门", "征求人力资源社会保障主管部门的意见", "在规划报批时说明相关意见采纳情况"⟩
theorem rule_3a601538e98a_9 (e) :
    evaluate check_3a601538e98a_9 e = .opposed ↔ Violated check_3a601538e98a_9 e :=
  conflict_iff _ _
example : tests check_3a601538e98a_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文节选
第十七条（节选）　以组织会审形式进行审查的，应当通知教育主管部门参加。
分句条件义务
-/
def check_3a601538e98a_17 : Branch := ⟨.d, "以组织会审形式进行审查的", "", "通知教育主管部门参加", ""⟩
theorem rule_3a601538e98a_17 (e) :
    evaluate check_3a601538e98a_17 e = .opposed ↔ Violated check_3a601538e98a_17 e :=
  conflict_iff _ _
example : tests check_3a601538e98a_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第十五条（节选）　公民应当文明使用互联网租赁自行车，不得故意损坏车辆；
义务与禁止
-/
def check_32d176ff7408_15 : Branch := ⟨.db, "", "公民", "文明使用互联网租赁自行车", "故意损坏车辆"⟩
theorem rule_32d176ff7408_15 (e) :
    evaluate check_32d176ff7408_15 e = .opposed ↔ Violated check_32d176ff7408_15 e :=
  conflict_iff _ _
example : tests check_32d176ff7408_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《温州市楠溪江保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27
原文节选
第五条（节选）　永嘉县人民政府及其有关部门受理举报后，应当及时依法查处，并将查处结果向举报人反馈。
条件下的两项义务
-/
def check_081b90d7483a_5 : Branch := ⟨.dd, "永嘉县人民政府及其有关部门受理举报后", "", "及时依法查处", "将查处结果向举报人反馈"⟩
theorem rule_081b90d7483a_5 (e) :
    evaluate check_081b90d7483a_5 e = .opposed ↔ Violated check_081b90d7483a_5 e :=
  conflict_iff _ _
example : tests check_081b90d7483a_5 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第十三条（节选）　民营企业自主评价认定的职业技能人才符合规定条件的，市、县（市、区）人民政府及其有关部门应当在子女入学、住房安置等方面提供便利条件和服务。
分句条件义务
-/
def check_d245458ab8c0_13 : Branch := ⟨.d, "民营企业自主评价认定的职业技能人才符合规定条件的", "市、县（市、区）人民政府及其有关部门", "在子女入学、住房安置等方面提供便利条件和服务", ""⟩
theorem rule_d245458ab8c0_13 (e) :
    evaluate check_d245458ab8c0_13 e = .opposed ↔ Violated check_d245458ab8c0_13 e :=
  conflict_iff _ _
example : tests check_d245458ab8c0_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第九条（节选）　调整核心保护区、重点保护区范围的，应当及时变更保护标志相关内容。
分句条件义务
-/
def check_0c1985eb45d7_9 : Branch := ⟨.d, "调整核心保护区、重点保护区范围的", "", "及时变更保护标志相关内容", ""⟩
theorem rule_0c1985eb45d7_9 (e) :
    evaluate check_0c1985eb45d7_9 e = .opposed ↔ Violated check_0c1985eb45d7_9 e :=
  conflict_iff _ _
example : tests check_0c1985eb45d7_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市生态环境服务机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0
原文节选
第八条（节选）　需要踏勘现场、论证评估的，应当踏勘现场、参与论证评估。
分句条件义务
-/
def check_ab14418ded0d_8 : Branch := ⟨.d, "需要踏勘现场、论证评估的", "", "踏勘现场、参与论证评估", ""⟩
theorem rule_ab14418ded0d_8 (e) :
    evaluate check_ab14418ded0d_8 e = .opposed ↔ Violated check_ab14418ded0d_8 e :=
  conflict_iff _ _
example : tests check_ab14418ded0d_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce3cd5b409bc
原文节选
第六条（节选）　市人民政府拟定荣誉市民人选名单后，应当在举行市人民代表大会常务委员会会议三十日前，向市人民代表大会常务委员会提出授予荣誉市民称号的议案。
分句条件义务
-/
def check_3539a86ca16b_6 : Branch := ⟨.d, "市人民政府拟定荣誉市民人选名单后", "", "在举行市人民代表大会常务委员会会议三十日前，向市人民代表大会常务委员会提出授予荣誉市民称号的议案", ""⟩
theorem rule_3539a86ca16b_6 (e) :
    evaluate check_3539a86ca16b_6 e = .opposed ↔ Violated check_3539a86ca16b_6 e :=
  conflict_iff _ _
example : tests check_3539a86ca16b_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第八条（节选）　轨道交通规划控制区内新建、改建、扩建建（构）筑物的，市、县（市）自然资源和规划主管部门应当在确定规划条件和建设要求阶段，征求市交通运输主管部门意见。
分句条件义务
-/
def check_c206b574bfef_8 : Branch := ⟨.d, "轨道交通规划控制区内新建、改建、扩建建（构）筑物的", "市、县（市）自然资源和规划主管部门", "在确定规划条件和建设要求阶段，征求市交通运输主管部门意见", ""⟩
theorem rule_c206b574bfef_8 (e) :
    evaluate check_c206b574bfef_8 e = .opposed ↔ Violated check_c206b574bfef_8 e :=
  conflict_iff _ _
example : tests check_c206b574bfef_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第十四条（节选）　轨道交通建设影响道路交通的，轨道交通建设单位应当制定施工期间的交通组织方案，并征得市、县（市）公安机关交通管理部门的同意。
条件下的两项义务
-/
def check_c206b574bfef_14 : Branch := ⟨.dd, "轨道交通建设影响道路交通的", "轨道交通建设单位", "制定施工期间的交通组织方案", "征得市、县（市）公安机关交通管理部门的同意"⟩
theorem rule_c206b574bfef_14 (e) :
    evaluate check_c206b574bfef_14 e = .opposed ↔ Violated check_c206b574bfef_14 e :=
  conflict_iff _ _
example : tests check_c206b574bfef_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第四十条（节选）　造成损失的，应当依法予以补偿。
分句条件义务
-/
def check_c206b574bfef_40 : Branch := ⟨.d, "造成损失的", "", "依法予以补偿", ""⟩
theorem rule_c206b574bfef_40 (e) :
    evaluate check_c206b574bfef_40 e = .opposed ↔ Violated check_c206b574bfef_40 e :=
  conflict_iff _ _
example : tests check_c206b574bfef_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第四十四条（节选）　对轨道交通建设或者运营单位造成损失的，应当依法给予赔偿。
分句条件义务
-/
def check_c206b574bfef_44 : Branch := ⟨.d, "对轨道交通建设或者运营单位造成损失的", "", "依法给予赔偿", ""⟩
theorem rule_c206b574bfef_44 (e) :
    evaluate check_c206b574bfef_44 e = .opposed ↔ Violated check_c206b574bfef_44 e :=
  conflict_iff _ _
example : tests check_c206b574bfef_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0acba751ca9
原文节选
第八条（节选）　对不听劝阻的，应当及时报告应急管理部门或者公安机关。
分句条件义务
-/
def check_1944cb4d62f2_8 : Branch := ⟨.d, "对不听劝阻的", "", "及时报告应急管理部门或者公安机关", ""⟩
theorem rule_1944cb4d62f2_8 (e) :
    evaluate check_1944cb4d62f2_8 e = .opposed ↔ Violated check_1944cb4d62f2_8 e :=
  conflict_iff _ _
example : tests check_1944cb4d62f2_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
