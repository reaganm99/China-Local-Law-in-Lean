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

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第五十二条（节选）　公安机关消防机构、公安派出所在消防监督检查中发现火灾隐患的，应当通知有关单位或者个人立即采取措施消除隐患；
分句条件义务
-/
def check_25a3e998ed82_52 : Branch := ⟨.d, "公安机关消防机构、公安派出所在消防监督检查中发现火灾隐患的", "", "通知有关单位或者个人立即采取措施消除隐患", ""⟩
theorem rule_25a3e998ed82_52 (e) :
    evaluate check_25a3e998ed82_52 e = .opposed ↔ Violated check_25a3e998ed82_52 e :=
  conflict_iff _ _
example : tests check_25a3e998ed82_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第二十三条（节选）　燃气经营企业对燃气设施进行抢修时，有关单位和个人应当配合，不得以任何理由干扰抢修工作。
条件下的义务与禁止
-/
def check_9211ee88d043_23 : Branch := ⟨.db, "燃气经营企业对燃气设施进行抢修时", "有关单位和个人", "配合", "以任何理由干扰抢修工作"⟩
theorem rule_9211ee88d043_23 (e) :
    evaluate check_9211ee88d043_23 e = .opposed ↔ Violated check_9211ee88d043_23 e :=
  conflict_iff _ _
example : tests check_9211ee88d043_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第三十七条（节选）　召开业主大会会议的，业主委员会应当于会议召开十五日前通知业主，将会议议题及其具体内容、时间、地点、方式等在物业管理区域内显著位置公告。
分句条件义务
-/
def check_98bb4f2a7df6_37 : Branch := ⟨.d, "召开业主大会会议的", "业主委员会", "于会议召开十五日前通知业主，将会议议题及其具体内容、时间、地点、方式等在物业管理区域内显著位置公告", ""⟩
theorem rule_98bb4f2a7df6_37 (e) :
    evaluate check_98bb4f2a7df6_37 e = .opposed ↔ Violated check_98bb4f2a7df6_37 e :=
  conflict_iff _ _
example : tests check_98bb4f2a7df6_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第六十一条（节选）　建设单位在出售物业前，应当制定临时管理规约，并报送物业所在地的街道办事处、乡镇人民政府备案。
条件下的两项义务
-/
def check_98bb4f2a7df6_61 : Branch := ⟨.dd, "建设单位在出售物业前", "", "制定临时管理规约", "报送物业所在地的街道办事处、乡镇人民政府备案"⟩
theorem rule_98bb4f2a7df6_61 (e) :
    evaluate check_98bb4f2a7df6_61 e = .opposed ↔ Violated check_98bb4f2a7df6_61 e :=
  conflict_iff _ _
example : tests check_98bb4f2a7df6_61 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第七十二条（节选）　给业主造成经济损失的，建设单位应当依法承担赔偿责任。
分句条件义务
-/
def check_98bb4f2a7df6_72 : Branch := ⟨.d, "给业主造成经济损失的", "建设单位", "依法承担赔偿责任", ""⟩
theorem rule_98bb4f2a7df6_72 (e) :
    evaluate check_98bb4f2a7df6_72 e = .opposed ↔ Violated check_98bb4f2a7df6_72 e :=
  conflict_iff _ _
example : tests check_98bb4f2a7df6_72 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第七十九条（节选）　实行酬金制的，物业服务人应当向全体业主公开物业服务资金年度预决算，并每年定期公开物业服务资金的收支情况。
条件下的两项义务
-/
def check_98bb4f2a7df6_79 : Branch := ⟨.dd, "实行酬金制的", "物业服务人", "向全体业主公开物业服务资金年度预决算", "每年定期公开物业服务资金的收支情况"⟩
theorem rule_98bb4f2a7df6_79 (e) :
    evaluate check_98bb4f2a7df6_79 e = .opposed ↔ Violated check_98bb4f2a7df6_79 e :=
  conflict_iff _ _
example : tests check_98bb4f2a7df6_79 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第八十三条（节选）　原物业服务人不得以业主拖欠物业费、对业主共同决定有异议等为由拒绝办理交接，不得以任何理由阻挠新聘物业服务人进场服务。
两项禁止
-/
def check_98bb4f2a7df6_83 : Branch := ⟨.bb, "", "原物业服务人", "以业主拖欠物业费、对业主共同决定有异议等为由拒绝办理交接", "以任何理由阻挠新聘物业服务人进场服务"⟩
theorem rule_98bb4f2a7df6_83 (e) :
    evaluate check_98bb4f2a7df6_83 e = .opposed ↔ Violated check_98bb4f2a7df6_83 e :=
  conflict_iff _ _
example : tests check_98bb4f2a7df6_83 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第九十一条（节选）　劝阻、制止无效的，应当及时报告相关部门、业主委员会。
分句条件义务
-/
def check_98bb4f2a7df6_91 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时报告相关部门、业主委员会", ""⟩
theorem rule_98bb4f2a7df6_91 (e) :
    evaluate check_98bb4f2a7df6_91 e = .opposed ↔ Violated check_98bb4f2a7df6_91 e :=
  conflict_iff _ _
example : tests check_98bb4f2a7df6_91 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第三十六条（节选）　排污单位应当保障防治污染设施、设备正常运行，不得擅自拆除、闲置、停运污染防治设施、设备。
义务与禁止
-/
def check_e8d0998cc9fc_36 : Branch := ⟨.db, "", "排污单位", "保障防治污染设施、设备正常运行", "擅自拆除、闲置、停运污染防治设施、设备"⟩
theorem rule_e8d0998cc9fc_36 (e) :
    evaluate check_e8d0998cc9fc_36 e = .opposed ↔ Violated check_e8d0998cc9fc_36 e :=
  conflict_iff _ _
example : tests check_e8d0998cc9fc_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第三十七条（节选）　未取得排污许可证的，不得排放污染物。
分句条件禁止
-/
def check_e8d0998cc9fc_37 : Branch := ⟨.b, "未取得排污许可证的", "", "排放污染物", ""⟩
theorem rule_e8d0998cc9fc_37 (e) :
    evaluate check_e8d0998cc9fc_37 e = .opposed ↔ Violated check_e8d0998cc9fc_37 e :=
  conflict_iff _ _
example : tests check_e8d0998cc9fc_37 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第三十九条（节选）　自动监测设备不能正常运行期间，重点排污单位应当按照有关规定采取人工监测的方式进行监测，并向当地生态环境主管部门报送监测数据。
条件下的两项义务
-/
def check_e8d0998cc9fc_39 : Branch := ⟨.dd, "自动监测设备不能正常运行期间", "重点排污单位", "按照有关规定采取人工监测的方式进行监测", "向当地生态环境主管部门报送监测数据"⟩
theorem rule_e8d0998cc9fc_39 (e) :
    evaluate check_e8d0998cc9fc_39 e = .opposed ↔ Violated check_e8d0998cc9fc_39 e :=
  conflict_iff _ _
example : tests check_e8d0998cc9fc_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第三十一条（节选）　县级以上人民政府在规划旧城区改造、新城区建设或者工业、产业园区等其他建设项目时，应当将电力设施建设纳入有关设计文件，预留电力设施建设空间。
分句条件义务
-/
def check_d70b7ebaa6e2_31 : Branch := ⟨.d, "县级以上人民政府在规划旧城区改造、新城区建设或者工业、产业园区等其他建设项目时", "", "将电力设施建设纳入有关设计文件，预留电力设施建设空间", ""⟩
theorem rule_d70b7ebaa6e2_31 (e) :
    evaluate check_d70b7ebaa6e2_31 e = .opposed ↔ Violated check_d70b7ebaa6e2_31 e :=
  conflict_iff _ _
example : tests check_d70b7ebaa6e2_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第三十三条（节选）　需要砍伐树木的，应当依法办理林木采伐许可证。
分句条件义务
-/
def check_d70b7ebaa6e2_33 : Branch := ⟨.d, "需要砍伐树木的", "", "依法办理林木采伐许可证", ""⟩
theorem rule_d70b7ebaa6e2_33 (e) :
    evaluate check_d70b7ebaa6e2_33 e = .opposed ↔ Violated check_d70b7ebaa6e2_33 e :=
  conflict_iff _ _
example : tests check_d70b7ebaa6e2_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第三十四条（节选）　建设其他工程与已建电力设施间的距离不符合安全距离规定的，建设单位应当及时整改，并承担由此造成的损失。
条件下的两项义务
-/
def check_d70b7ebaa6e2_34 : Branch := ⟨.dd, "建设其他工程与已建电力设施间的距离不符合安全距离规定的", "建设单位", "及时整改", "承担由此造成的损失"⟩
theorem rule_d70b7ebaa6e2_34 (e) :
    evaluate check_d70b7ebaa6e2_34 e = .opposed ↔ Violated check_d70b7ebaa6e2_34 e :=
  conflict_iff _ _
example : tests check_d70b7ebaa6e2_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第三十六条（节选）　电力设施保护区划定前已有的树木、建筑物、构筑物需要修剪、砍伐或者拆除、迁移的，电力设施建设单位应当按照国家有关规定给予一次性补偿，并依法办理相关手续。
条件下的两项义务
-/
def check_d70b7ebaa6e2_36 : Branch := ⟨.dd, "电力设施保护区划定前已有的树木、建筑物、构筑物需要修剪、砍伐或者拆除、迁移的", "电力设施建设单位", "按照国家有关规定给予一次性补偿", "依法办理相关手续"⟩
theorem rule_d70b7ebaa6e2_36 (e) :
    evaluate check_d70b7ebaa6e2_36 e = .opposed ↔ Violated check_d70b7ebaa6e2_36 e :=
  conflict_iff _ _
example : tests check_d70b7ebaa6e2_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第三十六条（节选）　采矿权人因开采矿产资源给他人生产、生活造成损失的，应当负责赔偿，并采取必要的补救措施。
条件下的两项义务
-/
def check_14d6367da2ce_36 : Branch := ⟨.dd, "采矿权人因开采矿产资源给他人生产、生活造成损失的", "", "负责赔偿", "采取必要的补救措施"⟩
theorem rule_14d6367da2ce_36 (e) :
    evaluate check_14d6367da2ce_36 e = .opposed ↔ Violated check_14d6367da2ce_36 e :=
  conflict_iff _ _
example : tests check_14d6367da2ce_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第九条（节选）　矿产资源规划经批准后，必须严格执行，不得擅自变更；
条件下的义务与禁止
-/
def check_60f8bc77ca1d_9 : Branch := ⟨.db, "矿产资源规划经批准后", "", "严格执行", "擅自变更"⟩
theorem rule_60f8bc77ca1d_9 (e) :
    evaluate check_60f8bc77ca1d_9 e = .opposed ↔ Violated check_60f8bc77ca1d_9 e :=
  conflict_iff _ _
example : tests check_60f8bc77ca1d_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第二十三条（节选）　统计人员或者统计负责人有变化时，应当按照统计制度规定将统计资料完整移交，不得缺失。
条件下的义务与禁止
-/
def check_b0296096f321_23 : Branch := ⟨.db, "统计人员或者统计负责人有变化时", "", "按照统计制度规定将统计资料完整移交", "缺失"⟩
theorem rule_b0296096f321_23 (e) :
    evaluate check_b0296096f321_23 e = .opposed ↔ Violated check_b0296096f321_23 e :=
  conflict_iff _ _
example : tests check_b0296096f321_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第二十二条（节选）　执法机关以及有关组织和个人应当如实提供有关资料和情况，不得拒绝、隐匿。
义务与禁止
-/
def check_f01f6b2c7517_22 : Branch := ⟨.db, "", "执法机关以及有关组织和个人", "如实提供有关资料和情况", "拒绝、隐匿"⟩
theorem rule_f01f6b2c7517_22 (e) :
    evaluate check_f01f6b2c7517_22 e = .opposed ↔ Violated check_f01f6b2c7517_22 e :=
  conflict_iff _ _
example : tests check_f01f6b2c7517_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第三十一条（节选）　老城区和已建成居住（小）区无养老服务设施或者现有设施没有达到标准要求的，应当通过购置、置换、租赁等方式设置养老服务设施。
分句条件义务
-/
def check_d20e77ef9e0b_31 : Branch := ⟨.d, "老城区和已建成居住（小）区无养老服务设施或者现有设施没有达到标准要求的", "", "通过购置、置换、租赁等方式设置养老服务设施", ""⟩
theorem rule_d20e77ef9e0b_31 (e) :
    evaluate check_d20e77ef9e0b_31 e = .opposed ↔ Violated check_d20e77ef9e0b_31 e :=
  conflict_iff _ _
example : tests check_d20e77ef9e0b_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第十一条（节选）　经批准的建设项目施工时，应当避免损坏周边耕地的耕作层；
分句条件义务
-/
def check_aed8d7f8c4bc_11 : Branch := ⟨.d, "经批准的建设项目施工时", "", "避免损坏周边耕地的耕作层", ""⟩
theorem rule_aed8d7f8c4bc_11 (e) :
    evaluate check_aed8d7f8c4bc_11 e = .opposed ↔ Violated check_aed8d7f8c4bc_11 e :=
  conflict_iff _ _
example : tests check_aed8d7f8c4bc_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第十六条（节选）　学校与企业就学生参加跟岗实习、顶岗实习和学徒培养达成合作协议的，应当签订学校、企业、学生三方协议，并明确学校与企业在保障学生合法权益方面的责任。
条件下的两项义务
-/
def check_0cf2fb8e93ea_16 : Branch := ⟨.dd, "学校与企业就学生参加跟岗实习、顶岗实习和学徒培养达成合作协议的", "", "签订学校、企业、学生三方协议", "明确学校与企业在保障学生合法权益方面的责任"⟩
theorem rule_0cf2fb8e93ea_16 (e) :
    evaluate check_0cf2fb8e93ea_16 e = .opposed ↔ Violated check_0cf2fb8e93ea_16 e :=
  conflict_iff _ _
example : tests check_0cf2fb8e93ea_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第十六条（节选）　对上岗实习的，应当根据国家有关规定，给予适当的劳动报酬和必要的劳动保护待遇。
分句条件义务
-/
def check_828c7e744b38_16 : Branch := ⟨.d, "对上岗实习的", "", "根据国家有关规定，给予适当的劳动报酬和必要的劳动保护待遇", ""⟩
theorem rule_828c7e744b38_16 (e) :
    evaluate check_828c7e744b38_16 e = .opposed ↔ Violated check_828c7e744b38_16 e :=
  conflict_iff _ _
example : tests check_828c7e744b38_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第三十五条（节选）　企业未按本规定第十九条规定实施职业教育的，县级以上人民政府应当责令其改正；
分句条件义务
-/
def check_828c7e744b38_35 : Branch := ⟨.d, "企业未按本规定第十九条规定实施职业教育的", "县级以上人民政府", "责令其改正", ""⟩
theorem rule_828c7e744b38_35 (e) :
    evaluate check_828c7e744b38_35 e = .opposed ↔ Violated check_828c7e744b38_35 e :=
  conflict_iff _ _
example : tests check_828c7e744b38_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省肉牛种业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975ddc64ae02b1
原文节选
第九条（节选）　仅从事种牛遗传材料经营的，应当符合省人民政府肉牛遗传改良计划；
分句条件义务
-/
def check_e6a6128832ef_9 : Branch := ⟨.d, "仅从事种牛遗传材料经营的", "", "符合省人民政府肉牛遗传改良计划", ""⟩
theorem rule_e6a6128832ef_9 (e) :
    evaluate check_e6a6128832ef_9 e = .opposed ↔ Violated check_e6a6128832ef_9 e :=
  conflict_iff _ _
example : tests check_e6a6128832ef_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第三十五条（节选）　确需征收、征用或者使用草原的，应当经省人民政府草原主管部门审核同意，并依法办理建设用地审批手续。
条件下的两项义务
-/
def check_85509be71e2d_35 : Branch := ⟨.dd, "确需征收、征用或者使用草原的", "", "经省人民政府草原主管部门审核同意", "依法办理建设用地审批手续"⟩
theorem rule_85509be71e2d_35 (e) :
    evaluate check_85509be71e2d_35 e = .opposed ↔ Violated check_85509be71e2d_35 e :=
  conflict_iff _ _
example : tests check_85509be71e2d_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第十四条（节选）　药品上市许可持有人委托药品经营企业销售药品的，应当与受托经营企业签订委托协议，并按照规定提供委托范围、委托方式等可供追溯的信息。
条件下的两项义务
-/
def check_2ec210b2fe84_14 : Branch := ⟨.dd, "药品上市许可持有人委托药品经营企业销售药品的", "", "与受托经营企业签订委托协议", "按照规定提供委托范围、委托方式等可供追溯的信息"⟩
theorem rule_2ec210b2fe84_14 (e) :
    evaluate check_2ec210b2fe84_14 e = .opposed ↔ Violated check_2ec210b2fe84_14 e :=
  conflict_iff _ _
example : tests check_2ec210b2fe84_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第三十八条（节选）　公告不当的，应当在原公告范围内予以更正。
分句条件义务
-/
def check_2ec210b2fe84_38 : Branch := ⟨.d, "公告不当的", "", "在原公告范围内予以更正", ""⟩
theorem rule_2ec210b2fe84_38 (e) :
    evaluate check_2ec210b2fe84_38 e = .opposed ↔ Violated check_2ec210b2fe84_38 e :=
  conflict_iff _ _
example : tests check_2ec210b2fe84_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第四十四条（节选）　行政复议机关未将《行政复议决定书》及时备案的，上级行政机关应当责令其限期备案，并予以通报批评；
条件下的两项义务
-/
def check_f7e7571aa064_44 : Branch := ⟨.dd, "行政复议机关未将《行政复议决定书》及时备案的", "上级行政机关", "责令其限期备案", "予以通报批评"⟩
theorem rule_f7e7571aa064_44 (e) :
    evaluate check_f7e7571aa064_44 e = .opposed ↔ Violated check_f7e7571aa064_44 e :=
  conflict_iff _ _
example : tests check_f7e7571aa064_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第四十五条（节选）　行政复议机关或者其他行政机关拒报、瞒报、漏报、迟报行政复议数量和行政赔偿数额的，上级行政机关应当责令改正，并予以通报批评；
条件下的两项义务
-/
def check_f7e7571aa064_45 : Branch := ⟨.dd, "行政复议机关或者其他行政机关拒报、瞒报、漏报、迟报行政复议数量和行政赔偿数额的", "上级行政机关", "责令改正", "予以通报批评"⟩
theorem rule_f7e7571aa064_45 (e) :
    evaluate check_f7e7571aa064_45 e = .opposed ↔ Violated check_f7e7571aa064_45 e :=
  conflict_iff _ _
example : tests check_f7e7571aa064_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第二十四条（节选）　行政执法部门及其行政执法人员应当予以配合，不得拒绝。
义务与禁止
-/
def check_bf93147cfd79_24 : Branch := ⟨.db, "", "行政执法部门及其行政执法人员", "予以配合", "拒绝"⟩
theorem rule_bf93147cfd79_24 (e) :
    evaluate check_bf93147cfd79_24 e = .opposed ↔ Violated check_bf93147cfd79_24 e :=
  conflict_iff _ _
example : tests check_bf93147cfd79_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第八条（节选）　在江河、湖泊、水库和自然保护区、生态功能区保护范围内开采矿产资源的，必须落实生态环境保护措施；
分句条件义务
-/
def check_2aea0b61f66b_8 : Branch := ⟨.d, "在江河、湖泊、水库和自然保护区、生态功能区保护范围内开采矿产资源的", "", "落实生态环境保护措施", ""⟩
theorem rule_2aea0b61f66b_8 (e) :
    evaluate check_2aea0b61f66b_8 e = .opposed ↔ Violated check_2aea0b61f66b_8 e :=
  conflict_iff _ _
example : tests check_2aea0b61f66b_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第十条（节选）　从事经营活动的，应当责令其停止；
分句条件义务
-/
def check_2aea0b61f66b_10 : Branch := ⟨.d, "从事经营活动的", "", "责令其停止", ""⟩
theorem rule_2aea0b61f66b_10 (e) :
    evaluate check_2aea0b61f66b_10 e = .opposed ↔ Violated check_2aea0b61f66b_10 e :=
  conflict_iff _ _
example : tests check_2aea0b61f66b_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第十九条（节选）　对有财政、财务、会计违法行为的，财政部门、有关部门应当依法作出处理、处罚；
分句条件义务
-/
def check_1dc403572e10_19 : Branch := ⟨.d, "对有财政、财务、会计违法行为的", "财政部门、有关部门", "依法作出处理、处罚", ""⟩
theorem rule_1dc403572e10_19 (e) :
    evaluate check_1dc403572e10_19 e = .opposed ↔ Violated check_1dc403572e10_19 e :=
  conflict_iff _ _
example : tests check_1dc403572e10_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第二十五条（节选）　财会监督人员不得泄露知悉的国家秘密、工作秘密、商业秘密、个人隐私和个人信息，不得将检查中取得的材料用于与检查工作无关的事项。
两项禁止
-/
def check_1dc403572e10_25 : Branch := ⟨.bb, "", "财会监督人员", "泄露知悉的国家秘密、工作秘密、商业秘密、个人隐私和个人信息", "将检查中取得的材料用于与检查工作无关的事项"⟩
theorem rule_1dc403572e10_25 (e) :
    evaluate check_1dc403572e10_25 e = .opposed ↔ Violated check_1dc403572e10_25 e :=
  conflict_iff _ _
example : tests check_1dc403572e10_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第十三条（节选）　供电、供水、供热、供气（含蒸汽）等经营者不得分摊户外管线或者其他设施的能源损耗，不得改变计量数据。
两项禁止
-/
def check_b7724ec948d2_13 : Branch := ⟨.bb, "", "供电、供水、供热、供气（含蒸汽）等经营者", "分摊户外管线或者其他设施的能源损耗", "改变计量数据"⟩
theorem rule_b7724ec948d2_13 (e) :
    evaluate check_b7724ec948d2_13 e = .opposed ↔ Violated check_b7724ec948d2_13 e :=
  conflict_iff _ _
example : tests check_b7724ec948d2_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第十二条（节选）　县级以上人民政府进行老旧城区改造时，应当将通信配套设施建设纳入有关规划设计文件，确保建设项目充分预留通信设施配建条件。
分句条件义务
-/
def check_f9868d94c22d_12 : Branch := ⟨.d, "县级以上人民政府进行老旧城区改造时", "", "将通信配套设施建设纳入有关规划设计文件，确保建设项目充分预留通信设施配建条件", ""⟩
theorem rule_f9868d94c22d_12 (e) :
    evaluate check_f9868d94c22d_12 e = .opposed ↔ Violated check_f9868d94c22d_12 e :=
  conflict_iff _ _
example : tests check_f9868d94c22d_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第十四条（节选）　不具备共享条件的，应当采取技术改造、扩建等方式进行共享。
分句条件义务
-/
def check_f9868d94c22d_14 : Branch := ⟨.d, "不具备共享条件的", "", "采取技术改造、扩建等方式进行共享", ""⟩
theorem rule_f9868d94c22d_14 (e) :
    evaluate check_f9868d94c22d_14 e = .opposed ↔ Violated check_f9868d94c22d_14 e :=
  conflict_iff _ _
example : tests check_f9868d94c22d_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第三十七条（节选）　被检查的单位或者个人应当接受检查并予以配合，不得拒绝、阻碍。
义务与禁止
-/
def check_f9868d94c22d_37 : Branch := ⟨.db, "", "被检查的单位或者个人", "接受检查并予以配合", "拒绝、阻碍"⟩
theorem rule_f9868d94c22d_37 (e) :
    evaluate check_f9868d94c22d_37 e = .opposed ↔ Violated check_f9868d94c22d_37 e :=
  conflict_iff _ _
example : tests check_f9868d94c22d_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第十一条（节选）　班线客运经营者应当在许可经营期限内向公众连续提供运输服务，不得擅自暂停、终止客运经营。
义务与禁止
-/
def check_116a26f32e0c_11 : Branch := ⟨.db, "", "班线客运经营者", "在许可经营期限内向公众连续提供运输服务", "擅自暂停、终止客运经营"⟩
theorem rule_116a26f32e0c_11 (e) :
    evaluate check_116a26f32e0c_11 e = .opposed ↔ Violated check_116a26f32e0c_11 e :=
  conflict_iff _ _
example : tests check_116a26f32e0c_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第二十四条（节选）　从事瓶装液化气等压缩气体专业运输的，应当采用厢式专用车辆，并按规定在车体上喷涂标志。
条件下的两项义务
-/
def check_116a26f32e0c_24 : Branch := ⟨.dd, "从事瓶装液化气等压缩气体专业运输的", "", "采用厢式专用车辆", "按规定在车体上喷涂标志"⟩
theorem rule_116a26f32e0c_24 (e) :
    evaluate check_116a26f32e0c_24 e = .opposed ↔ Violated check_116a26f32e0c_24 e :=
  conflict_iff _ _
example : tests check_116a26f32e0c_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第四十条（节选）　任何单位和个人不得垄断货物装卸，不得强制装卸、野蛮装卸。
两项禁止
-/
def check_116a26f32e0c_40 : Branch := ⟨.bb, "", "任何单位和个人", "垄断货物装卸", "强制装卸、野蛮装卸"⟩
theorem rule_116a26f32e0c_40 (e) :
    evaluate check_116a26f32e0c_40 e = .opposed ↔ Violated check_116a26f32e0c_40 e :=
  conflict_iff _ _
example : tests check_116a26f32e0c_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第四十二条（节选）　交通运输主管部门工作人员实施监督检查时，应当佩戴标志，并出示合法有效的执法证件。
条件下的两项义务
-/
def check_116a26f32e0c_42 : Branch := ⟨.dd, "交通运输主管部门工作人员实施监督检查时", "", "佩戴标志", "出示合法有效的执法证件"⟩
theorem rule_116a26f32e0c_42 (e) :
    evaluate check_116a26f32e0c_42 e = .opposed ↔ Violated check_116a26f32e0c_42 e :=
  conflict_iff _ _
example : tests check_116a26f32e0c_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第十三条（节选）　未作出妥善安排前，不得征收。
分句条件禁止
-/
def check_efd5e265efff_13 : Branch := ⟨.b, "未作出妥善安排前", "", "征收", ""⟩
theorem rule_efd5e265efff_13 (e) :
    evaluate check_efd5e265efff_13 e = .opposed ↔ Violated check_efd5e265efff_13 e :=
  conflict_iff _ _
example : tests check_efd5e265efff_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第二十二条（节选）　邮政企业不得强制用户接受延伸服务，不得变相收取延伸服务费。
两项禁止
-/
def check_efd5e265efff_22 : Branch := ⟨.bb, "", "邮政企业", "强制用户接受延伸服务", "变相收取延伸服务费"⟩
theorem rule_efd5e265efff_22 (e) :
    evaluate check_efd5e265efff_22 e = .opposed ↔ Violated check_efd5e265efff_22 e :=
  conflict_iff _ _
example : tests check_efd5e265efff_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第四十六条（节选）　发生或者可能发生用户信息泄露、丢失等情况的，邮政企业、快递企业应当立即采取补救措施，并向所在地邮政管理部门报告。
条件下的两项义务
-/
def check_efd5e265efff_46 : Branch := ⟨.dd, "发生或者可能发生用户信息泄露、丢失等情况的", "邮政企业、快递企业", "立即采取补救措施", "向所在地邮政管理部门报告"⟩
theorem rule_efd5e265efff_46 (e) :
    evaluate check_efd5e265efff_46 e = .opposed ↔ Violated check_efd5e265efff_46 e :=
  conflict_iff _ _
example : tests check_efd5e265efff_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第四十七条（节选）　邮政企业、快递企业为网络购物、电视购物、邮购等寄件人长期、批量提供寄递服务的，应当与寄件人签订安全协议，并将与其签订安全协议的用户名单送所在地邮政管理部门备案。
条件下的两项义务
-/
def check_efd5e265efff_47 : Branch := ⟨.dd, "邮政企业、快递企业为网络购物、电视购物、邮购等寄件人长期、批量提供寄递服务的", "", "与寄件人签订安全协议", "将与其签订安全协议的用户名单送所在地邮政管理部门备案"⟩
theorem rule_efd5e265efff_47 (e) :
    evaluate check_efd5e265efff_47 e = .opposed ↔ Violated check_efd5e265efff_47 e :=
  conflict_iff _ _
example : tests check_efd5e265efff_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第五条（节选）　不属于职责范围内的，应当及时通报铁路运输企业或者铁路监督管理机构依法处理。
分句条件义务
-/
def check_72b5d14dd88c_5 : Branch := ⟨.d, "不属于职责范围内的", "", "及时通报铁路运输企业或者铁路监督管理机构依法处理", ""⟩
theorem rule_72b5d14dd88c_5 (e) :
    evaluate check_72b5d14dd88c_5 e = .opposed ↔ Violated check_72b5d14dd88c_5 e :=
  conflict_iff _ _
example : tests check_72b5d14dd88c_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第十七条（节选）　未征得铁路运输企业同意并签订安全协议进行建设施工作业的，铁路运输企业应当立即制止并采取安全防护措施；
分句条件义务
-/
def check_72b5d14dd88c_17 : Branch := ⟨.d, "未征得铁路运输企业同意并签订安全协议进行建设施工作业的", "铁路运输企业", "立即制止并采取安全防护措施", ""⟩
theorem rule_72b5d14dd88c_17 (e) :
    evaluate check_72b5d14dd88c_17 e = .opposed ↔ Violated check_72b5d14dd88c_17 e :=
  conflict_iff _ _
example : tests check_72b5d14dd88c_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第三十四条（节选）　当洪水威胁群众安全时，当地人民政府应当及时组织群众撤离至安全地带，并做好生活安排。
条件下的两项义务
-/
def check_b7f3355d82a7_34 : Branch := ⟨.dd, "当洪水威胁群众安全时", "当地人民政府", "及时组织群众撤离至安全地带", "做好生活安排"⟩
theorem rule_b7f3355d82a7_34 (e) :
    evaluate check_b7f3355d82a7_34 e = .opposed ↔ Violated check_b7f3355d82a7_34 e :=
  conflict_iff _ _
example : tests check_b7f3355d82a7_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第四十一条（节选）　发布火山喷发预报或者发生火山喷发事件后，所在地县级以上人民政府抗震救灾指挥机构应当根据应急预案，立即启动火山灾害应急响应。
分句条件义务
-/
def check_2d817a16367d_41 : Branch := ⟨.d, "发布火山喷发预报或者发生火山喷发事件后", "所在地县级以上人民政府抗震救灾指挥机构", "根据应急预案，立即启动火山灾害应急响应", ""⟩
theorem rule_2d817a16367d_41 (e) :
    evaluate check_2d817a16367d_41 e = .opposed ↔ Violated check_2d817a16367d_41 e :=
  conflict_iff _ _
example : tests check_2d817a16367d_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第十九条（节选）　任何单位和个人不得泄露举报人信息和举报内容，不得打击报复举报人。
两项禁止
-/
def check_8459f33416d3_19 : Branch := ⟨.bb, "", "任何单位和个人", "泄露举报人信息和举报内容", "打击报复举报人"⟩
theorem rule_8459f33416d3_19 (e) :
    evaluate check_8459f33416d3_19 e = .opposed ↔ Violated check_8459f33416d3_19 e :=
  conflict_iff _ _
example : tests check_8459f33416d3_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第十九条（节选）　逾期仍达不到治理要求的，应当依法拆迁。
分句条件义务
-/
def check_37f9f0266aea_19 : Branch := ⟨.d, "逾期仍达不到治理要求的", "", "依法拆迁", ""⟩
theorem rule_37f9f0266aea_19 (e) :
    evaluate check_37f9f0266aea_19 e = .opposed ↔ Violated check_37f9f0266aea_19 e :=
  conflict_iff _ _
example : tests check_37f9f0266aea_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第二十八条（节选）　所在地的文物行政主管部门接到报告后，应当依法采取保护措施，并及时向省人民政府文物行政主管部门报告。
条件下的两项义务
-/
def check_37f9f0266aea_28 : Branch := ⟨.dd, "所在地的文物行政主管部门接到报告后", "", "依法采取保护措施", "及时向省人民政府文物行政主管部门报告"⟩
theorem rule_37f9f0266aea_28 (e) :
    evaluate check_37f9f0266aea_28 e = .opposed ↔ Violated check_37f9f0266aea_28 e :=
  conflict_iff _ _
example : tests check_37f9f0266aea_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
