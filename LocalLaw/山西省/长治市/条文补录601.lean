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

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第十三条（节选）　市、县（区）人民政府在城市拆迁、旧区改建时，应当根据中小学校、幼儿园布局专项规划和现有中小学校、幼儿园用地面积，做好新建、改建、扩建、增容工作。
分句条件义务
-/
def check_0262f14c67f1_13 : Branch := ⟨.d, "市、县（区）人民政府在城市拆迁、旧区改建时", "", "根据中小学校、幼儿园布局专项规划和现有中小学校、幼儿园用地面积，做好新建、改建、扩建、增容工作", ""⟩
theorem rule_0262f14c67f1_13 (e) :
    evaluate check_0262f14c67f1_13 e = .opposed ↔ Violated check_0262f14c67f1_13 e :=
  conflict_iff _ _
example : tests check_0262f14c67f1_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第三十五条（节选）　以出让方式供地的，配建的居民住宅小区幼儿园建设单位应当按照国有土地使用权出让合同约定，将其建设的幼儿园移交县（区）教育部门。
分句条件义务
-/
def check_0262f14c67f1_35 : Branch := ⟨.d, "以出让方式供地的", "配建的居民住宅小区幼儿园建设单位", "按照国有土地使用权出让合同约定，将其建设的幼儿园移交县（区）教育部门", ""⟩
theorem rule_0262f14c67f1_35 (e) :
    evaluate check_0262f14c67f1_35 e = .opposed ↔ Violated check_0262f14c67f1_35 e :=
  conflict_iff _ _
example : tests check_0262f14c67f1_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第十二条（节选）　配套社区养老服务设施竣工验收合格后，建设单位应当按照国家有关规定进行移交，确保用于社区养老服务。
分句条件义务
-/
def check_2a31c16b0e0b_12 : Branch := ⟨.d, "配套社区养老服务设施竣工验收合格后", "建设单位", "按照国家有关规定进行移交，确保用于社区养老服务", ""⟩
theorem rule_2a31c16b0e0b_12 (e) :
    evaluate check_2a31c16b0e0b_12 e = .opposed ↔ Violated check_2a31c16b0e0b_12 e :=
  conflict_iff _ _
example : tests check_2a31c16b0e0b_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第十五条（节选）　任何单位和个人不得擅自改变养老服务设施用地用途或者养老服务设施用途，不得侵占、损害或者擅自拆除养老服务设施。
两项禁止
-/
def check_2a31c16b0e0b_15 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变养老服务设施用地用途或者养老服务设施用途", "侵占、损害或者擅自拆除养老服务设施"⟩
theorem rule_2a31c16b0e0b_15 (e) :
    evaluate check_2a31c16b0e0b_15 e = .opposed ↔ Violated check_2a31c16b0e0b_15 e :=
  conflict_iff _ _
example : tests check_2a31c16b0e0b_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第十二条（节选）　无宅基地的村民申请建房规划许可和宅基地的，乡(镇)人民政府应当依法将《农村宅基地批准书》与《乡村建设规划许可证》合并办理，同时发放。
分句条件义务
-/
def check_c6a002628e8d_12 : Branch := ⟨.d, "无宅基地的村民申请建房规划许可和宅基地的", "乡(镇)人民政府", "依法将《农村宅基地批准书》与《乡村建设规划许可证》合并办理，同时发放", ""⟩
theorem rule_c6a002628e8d_12 (e) :
    evaluate check_c6a002628e8d_12 e = .opposed ↔ Violated check_c6a002628e8d_12 e :=
  conflict_iff _ _
example : tests check_c6a002628e8d_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第二十条（节选）　不能如期完成起草任务的，应当向主任会议提出书面报告。
分句条件义务
-/
def check_ff67299ea24b_20 : Branch := ⟨.d, "不能如期完成起草任务的", "", "向主任会议提出书面报告", ""⟩
theorem rule_ff67299ea24b_20 (e) :
    evaluate check_ff67299ea24b_20 e = .opposed ↔ Violated check_ff67299ea24b_20 e :=
  conflict_iff _ _
example : tests check_ff67299ea24b_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第二十五条（节选）　不列入会议议程的，应当向提案人说明，并向常务委员会报告。
条件下的两项义务
-/
def check_ff67299ea24b_25 : Branch := ⟨.dd, "不列入会议议程的", "", "向提案人说明", "向常务委员会报告"⟩
theorem rule_ff67299ea24b_25 (e) :
    evaluate check_ff67299ea24b_25 e = .opposed ↔ Violated check_ff67299ea24b_25 e :=
  conflict_iff _ _
example : tests check_ff67299ea24b_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第三十七条（节选）　专门委员会审议或者常务委员会工作机构研究法规案时，应当召开全体会议；
分句条件义务
-/
def check_ff67299ea24b_37 : Branch := ⟨.d, "专门委员会审议或者常务委员会工作机构研究法规案时", "", "召开全体会议", ""⟩
theorem rule_ff67299ea24b_37 (e) :
    evaluate check_ff67299ea24b_37 e = .opposed ↔ Violated check_ff67299ea24b_37 e :=
  conflict_iff _ _
example : tests check_ff67299ea24b_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第四十三条（节选）　不提请常务委员会会议审议的，应当向提出修正案的组成人员说明，并向常务委员会会议报告。
条件下的两项义务
-/
def check_ff67299ea24b_43 : Branch := ⟨.dd, "不提请常务委员会会议审议的", "", "向提出修正案的组成人员说明", "向常务委员会会议报告"⟩
theorem rule_ff67299ea24b_43 (e) :
    evaluate check_ff67299ea24b_43 e = .opposed ↔ Violated check_ff67299ea24b_43 e :=
  conflict_iff _ _
example : tests check_ff67299ea24b_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第四十二条（节选）　发现违法行为的，应当及时采取措施并向有关主管部门报告。
分句条件义务
-/
def check_c4f8107887d8_42 : Branch := ⟨.d, "发现违法行为的", "", "及时采取措施并向有关主管部门报告", ""⟩
theorem rule_c4f8107887d8_42 (e) :
    evaluate check_c4f8107887d8_42 e = .opposed ↔ Violated check_c4f8107887d8_42 e :=
  conflict_iff _ _
example : tests check_c4f8107887d8_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
原文节选
第九条（节选）　造成生态破坏的，建设单位应当依法承担生态恢复治理责任。
分句条件义务
-/
def check_a782ba9ca328_9 : Branch := ⟨.d, "造成生态破坏的", "建设单位", "依法承担生态恢复治理责任", ""⟩
theorem rule_a782ba9ca328_9 (e) :
    evaluate check_a782ba9ca328_9 e = .opposed ↔ Violated check_a782ba9ca328_9 e :=
  conflict_iff _ _
example : tests check_a782ba9ca328_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第十三条（节选）　销售时，应当向消费者提供产品质量合格证和发票，并告知所售电动车的安全驾驶知识和注意事项。
条件下的两项义务
-/
def check_f3ddab4cf500_13 : Branch := ⟨.dd, "销售时", "", "向消费者提供产品质量合格证和发票", "告知所售电动车的安全驾驶知识和注意事项"⟩
theorem rule_f3ddab4cf500_13 (e) :
    evaluate check_f3ddab4cf500_13 e = .opposed ↔ Violated check_f3ddab4cf500_13 e :=
  conflict_iff _ _
example : tests check_f3ddab4cf500_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第三十六条（节选）　对不听劝阻、制止的，应当及时向消防救援机构或者公安派出所举报。
分句条件义务
-/
def check_f3ddab4cf500_36 : Branch := ⟨.d, "对不听劝阻、制止的", "", "及时向消防救援机构或者公安派出所举报", ""⟩
theorem rule_f3ddab4cf500_36 (e) :
    evaluate check_f3ddab4cf500_36 e = .opposed ↔ Violated check_f3ddab4cf500_36 e :=
  conflict_iff _ _
example : tests check_f3ddab4cf500_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第四十条（节选）　任何单位和个人不得擅自改变电动车停放场地使用性质，不得擅自撤除电动车停放场地。
两项禁止
-/
def check_f3ddab4cf500_40 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变电动车停放场地使用性质", "擅自撤除电动车停放场地"⟩
theorem rule_f3ddab4cf500_40 (e) :
    evaluate check_f3ddab4cf500_40 e = .opposed ↔ Violated check_f3ddab4cf500_40 e :=
  conflict_iff _ _
example : tests check_f3ddab4cf500_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第九条（节选）　不能设置双回路供电系统的，应当配置备用电源或者安装电梯应急平层装置。
分句条件义务
-/
def check_c8d1b7493e21_9 : Branch := ⟨.d, "不能设置双回路供电系统的", "", "配置备用电源或者安装电梯应急平层装置", ""⟩
theorem rule_c8d1b7493e21_9 (e) :
    evaluate check_c8d1b7493e21_9 e = .opposed ↔ Violated check_c8d1b7493e21_9 e :=
  conflict_iff _ _
example : tests check_c8d1b7493e21_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第十条（节选）　存在严重事故隐患的，应当立即向电梯使用单位提出停止使用的建议，并向所在地市场监督管理部门报告；
条件下的两项义务
-/
def check_c8d1b7493e21_10 : Branch := ⟨.dd, "存在严重事故隐患的", "", "立即向电梯使用单位提出停止使用的建议", "向所在地市场监督管理部门报告"⟩
theorem rule_c8d1b7493e21_10 (e) :
    evaluate check_c8d1b7493e21_10 e = .opposed ↔ Violated check_c8d1b7493e21_10 e :=
  conflict_iff _ _
example : tests check_c8d1b7493e21_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第十二条（节选）　电梯经营单位销售电梯时，应当查验电梯的设计文件、产品质量合格证明、安装以及使用维护保养说明、主要部件型式试验报告等文件，并建立检查验收和销售记录等制度。
条件下的两项义务
-/
def check_c8d1b7493e21_12 : Branch := ⟨.dd, "电梯经营单位销售电梯时", "", "查验电梯的设计文件、产品质量合格证明、安装以及使用维护保养说明、主要部件型式试验报告等文件", "建立检查验收和销售记录等制度"⟩
theorem rule_c8d1b7493e21_12 (e) :
    evaluate check_c8d1b7493e21_12 e = .opposed ↔ Violated check_c8d1b7493e21_12 e :=
  conflict_iff _ _
example : tests check_c8d1b7493e21_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第二十四条（节选）　未经检验、检测或者经检验不合格、检测存在严重不符合安全要求的，不得使用。
分句条件禁止
-/
def check_c8d1b7493e21_24 : Branch := ⟨.b, "未经检验、检测或者经检验不合格、检测存在严重不符合安全要求的", "", "使用", ""⟩
theorem rule_c8d1b7493e21_24 (e) :
    evaluate check_c8d1b7493e21_24 e = .opposed ↔ Violated check_c8d1b7493e21_24 e :=
  conflict_iff _ _
example : tests check_c8d1b7493e21_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第二十六条（节选）　电梯检验、检测机构在检验、检测中发现电梯存在事故隐患的，应当书面告知电梯使用单位；
分句条件义务
-/
def check_c8d1b7493e21_26 : Branch := ⟨.d, "电梯检验、检测机构在检验、检测中发现电梯存在事故隐患的", "", "书面告知电梯使用单位", ""⟩
theorem rule_c8d1b7493e21_26 (e) :
    evaluate check_c8d1b7493e21_26 e = .opposed ↔ Violated check_c8d1b7493e21_26 e :=
  conflict_iff _ _
example : tests check_c8d1b7493e21_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第十四条（节选）　对拟确认为见义勇为人员的，主管机构应当将人员名单和主要事迹在本行政区域内向社会公示，公示期为五个工作日。
分句条件义务
-/
def check_510a1c28f8af_14 : Branch := ⟨.d, "对拟确认为见义勇为人员的", "主管机构", "将人员名单和主要事迹在本行政区域内向社会公示，公示期为五个工作日", ""⟩
theorem rule_510a1c28f8af_14 (e) :
    evaluate check_510a1c28f8af_14 e = .opposed ↔ Violated check_510a1c28f8af_14 e :=
  conflict_iff _ _
example : tests check_510a1c28f8af_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第二十六条（节选）　因见义勇为受伤的，医疗机构及其医务人员应当及时抢救治疗，不得拒绝、推诿和拖延。
条件下的义务与禁止
-/
def check_510a1c28f8af_26 : Branch := ⟨.db, "因见义勇为受伤的", "医疗机构及其医务人员", "及时抢救治疗", "拒绝、推诿和拖延"⟩
theorem rule_510a1c28f8af_26 (e) :
    evaluate check_510a1c28f8af_26 e = .opposed ↔ Violated check_510a1c28f8af_26 e :=
  conflict_iff _ _
example : tests check_510a1c28f8af_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
