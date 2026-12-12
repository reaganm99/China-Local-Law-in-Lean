import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第九条（节选）　县级市、区教育行政部门应当根据本行政区域内学校布局以及适龄儿童、少年的数量和分布状况，合理确定和调整学校施教区范围、招生规模，
根据实际情况办理
-/
def check_823bd5d3c5d8_9 : Rule := ⟨"县级市、区教育行政部门", .circumstance, "根据本行政区域内学校布局以及适龄儿童、少年的数量和分布状况", "合理确定和调整学校施教区范围、招生规模"⟩
theorem rule_823bd5d3c5d8_9 (e : Evidence) :
    review check_823bd5d3c5d8_9 e = .missing ↔ gap check_823bd5d3c5d8_9 e :=
  gap_iff check_823bd5d3c5d8_9 e
example : tests check_823bd5d3c5d8_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第十一条（节选）　市、县级市、区人民政府应当根据城市功能定位、发展规划以及环境保护、安全生产等有关规定，制定产业引导政策，
依明示要求办理
-/
def check_fdb5285a6d90_11 : Rule := ⟨"市、县级市、区人民政府", .instruction, "根据城市功能定位、发展规划以及环境保护、安全生产等有关规定", "制定产业引导政策"⟩
theorem rule_fdb5285a6d90_11 (e : Evidence) :
    review check_fdb5285a6d90_11 e = .missing ↔ gap check_fdb5285a6d90_11 e :=
  gap_iff check_fdb5285a6d90_11 e
example : tests check_fdb5285a6d90_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第五十八条（节选）　行政执法部门应当按照国家有关规定，全面落实行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度，
依明示要求办理
-/
def check_fdb5285a6d90_58 : Rule := ⟨"行政执法部门", .instruction, "按照国家有关规定", "全面落实行政执法公示制度、执法全过程记录制度、重大执法决定法制审核制度"⟩
theorem rule_fdb5285a6d90_58 (e : Evidence) :
    review check_fdb5285a6d90_58 e = .missing ↔ gap check_fdb5285a6d90_58 e :=
  gap_iff check_fdb5285a6d90_58 e
example : tests check_fdb5285a6d90_58 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第六十六条（节选）　市、县级市、区人民政府应当根据本行政区域人口、经济社会发展水平，合理设置教育、医疗、养老和托幼等机构，
根据实际情况办理
-/
def check_fdb5285a6d90_66 : Rule := ⟨"市、县级市、区人民政府", .circumstance, "根据本行政区域人口、经济社会发展水平", "合理设置教育、医疗、养老和托幼等机构"⟩
theorem rule_fdb5285a6d90_66 (e : Evidence) :
    review check_fdb5285a6d90_66 e = .missing ↔ gap check_fdb5285a6d90_66 e :=
  gap_iff check_fdb5285a6d90_66 e
example : tests check_fdb5285a6d90_66 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第十六条（节选）　低空飞行基础设施建设、运营单位应当按照相关技术规范和标准，定期开展低空飞行基础设施维护保养，
依明示要求办理
-/
def check_87fabaf35add_16 : Rule := ⟨"低空飞行基础设施建设、运营单位", .instruction, "按照相关技术规范和标准", "定期开展低空飞行基础设施维护保养"⟩
theorem rule_87fabaf35add_16 (e : Evidence) :
    review check_87fabaf35add_16 e = .missing ↔ gap check_87fabaf35add_16 e :=
  gap_iff check_87fabaf35add_16 e
example : tests check_87fabaf35add_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第十条（节选）　供水行政主管部门应当根据经济社会发展需要和供水专项规划、城市节约用水专项规划，编制供水、节约用水年度计划。
依明示要求办理
-/
def check_6c0c2b241c1d_10 : Rule := ⟨"供水行政主管部门", .instruction, "根据经济社会发展需要和供水专项规划、城市节约用水专项规划", "编制供水、节约用水年度计划"⟩
theorem rule_6c0c2b241c1d_10 (e : Evidence) :
    review check_6c0c2b241c1d_10 e = .missing ↔ gap check_6c0c2b241c1d_10 e :=
  gap_iff check_6c0c2b241c1d_10 e
example : tests check_6c0c2b241c1d_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第五条（节选）　发展改革、城乡规划、公安、财政、国土、建设、城市管理、安全生产监督、市政园林、环境保护、价格等部门，应当按照各自职责，共同做好公共交通管理相关工作。
依明示要求办理
-/
def check_2d1b19d5a5cd_5 : Rule := ⟨"发展改革、城乡规划、公安、财政、国土、建设、城市管理、安全生产监督、市政园林、环境保护、价格等部门，", .instruction, "按照各自职责", "共同做好公共交通管理相关工作"⟩
theorem rule_2d1b19d5a5cd_5 (e : Evidence) :
    review check_2d1b19d5a5cd_5 e = .missing ↔ gap check_2d1b19d5a5cd_5 e :=
  gap_iff check_2d1b19d5a5cd_5 e
example : tests check_2d1b19d5a5cd_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第七条（节选）　市、县级市人民政府在组织编制和调整城市总体规划、土地利用总体规划时，应当结合公共交通发展和公众出行需求，统筹城乡公共交通发展布局、功能分区和用地配置。
结合特定情况办理
-/
def check_2d1b19d5a5cd_7 : Rule := ⟨"市、县级市人民政府在组织编制和调整城市总体规划、土地利用总体规划时，", .consider, "结合公共交通发展和公众出行需求", "统筹城乡公共交通发展布局、功能分区和用地配置"⟩
theorem rule_2d1b19d5a5cd_7 (e : Evidence) :
    review check_2d1b19d5a5cd_7 e = .missing ↔ gap check_2d1b19d5a5cd_7 e :=
  gap_iff check_2d1b19d5a5cd_7 e
example : tests check_2d1b19d5a5cd_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第九条（节选）　市、县级市、区人民政府及其交通运输主管部门应当根据长江三角洲区域一体化发展需要，加强公路规划、建设、养护、管理和服务协同，
根据实际情况办理
-/
def check_583625fa1c80_9 : Rule := ⟨"市、县级市、区人民政府及其交通运输主管部门", .circumstance, "根据长江三角洲区域一体化发展需要", "加强公路规划、建设、养护、管理和服务协同"⟩
theorem rule_583625fa1c80_9 (e : Evidence) :
    review check_583625fa1c80_9 e = .missing ↔ gap check_583625fa1c80_9 e :=
  gap_iff check_583625fa1c80_9 e
example : tests check_583625fa1c80_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第二十八条（节选）　行政区划的命名、更名，应当按照国务院《行政区划管理条例》的规定，提交风险评估报告、专家论证报告、征求社会公众等意见报告。
依明示要求办理
-/
def check_38bfce2b8504_28 : Rule := ⟨"行政区划的命名、更名，", .instruction, "按照国务院《行政区划管理条例》的规定", "提交风险评估报告、专家论证报告、征求社会公众等意见报告"⟩
theorem rule_38bfce2b8504_28 (e : Evidence) :
    review check_38bfce2b8504_28 e = .missing ↔ gap check_38bfce2b8504_28 e :=
  gap_iff check_38bfce2b8504_28 e
example : tests check_38bfce2b8504_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第十二条（节选）　设置城市照明设施，应当根据城市照明专项规划和国家有关规范，确定各类区域照明的亮度、能耗、装灯率等标准。
依明示要求办理
-/
def check_40e31bcb6950_12 : Rule := ⟨"设置城市照明设施，", .instruction, "根据城市照明专项规划和国家有关规范", "确定各类区域照明的亮度、能耗、装灯率等标准"⟩
theorem rule_40e31bcb6950_12 (e : Evidence) :
    review check_40e31bcb6950_12 e = .missing ↔ gap check_40e31bcb6950_12 e :=
  gap_iff check_40e31bcb6950_12 e
example : tests check_40e31bcb6950_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第七条（节选）　市、县级市人民政府应当根据国土空间总体规划，组织市政园林、自然资源规划、住房城乡建设、交通运输、公安等部门编制城市道路发展规划和专项规划。
依明示要求办理
-/
def check_c208b48f7dc5_7 : Rule := ⟨"市、县级市人民政府", .instruction, "根据国土空间总体规划", "组织市政园林、自然资源规划、住房城乡建设、交通运输、公安等部门编制城市道路发展规划和专项规划"⟩
theorem rule_c208b48f7dc5_7 (e : Evidence) :
    review check_c208b48f7dc5_7 e = .missing ↔ gap check_c208b48f7dc5_7 e :=
  gap_iff check_c208b48f7dc5_7 e
example : tests check_c208b48f7dc5_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第十一条（节选）　两河沿岸区人民政府、园区管理机构应当依据滨水公共空间专项规划，加强对重点片区滨水公共空间的规划设计、控制引导和保护管理。
依明示要求办理
-/
def check_411d801f030f_11 : Rule := ⟨"两河沿岸区人民政府、园区管理机构", .instruction, "依据滨水公共空间专项规划", "加强对重点片区滨水公共空间的规划设计、控制引导和保护管理"⟩
theorem rule_411d801f030f_11 (e : Evidence) :
    review check_411d801f030f_11 e = .missing ↔ gap check_411d801f030f_11 e :=
  gap_iff check_411d801f030f_11 e
example : tests check_411d801f030f_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第十九条（节选）　市人民政府、两河沿岸区人民政府、园区管理机构应当按照可达性、便捷性、舒适性的要求，建立健全综合公共交通体系，
依明示要求办理
-/
def check_411d801f030f_19 : Rule := ⟨"市人民政府、两河沿岸区人民政府、园区管理机构", .instruction, "按照可达性、便捷性、舒适性的要求", "建立健全综合公共交通体系"⟩
theorem rule_411d801f030f_19 (e : Evidence) :
    review check_411d801f030f_19 e = .missing ↔ gap check_411d801f030f_19 e :=
  gap_iff check_411d801f030f_19 e
example : tests check_411d801f030f_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第二十五条（节选）　市人民政府有关部门、两河沿岸区人民政府、园区管理机构应当按照滨水公共空间管理规范，建立滨水公共空间设施管理养护、巡查、监督检查等制度，
依明示要求办理
-/
def check_411d801f030f_25 : Rule := ⟨"市人民政府有关部门、两河沿岸区人民政府、园区管理机构", .instruction, "按照滨水公共空间管理规范", "建立滨水公共空间设施管理养护、巡查、监督检查等制度"⟩
theorem rule_411d801f030f_25 (e : Evidence) :
    review check_411d801f030f_25 e = .missing ↔ gap check_411d801f030f_25 e :=
  gap_iff check_411d801f030f_25 e
example : tests check_411d801f030f_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第四十七条（节选）　市、县级市、区见义勇为基金会应当依照有关法律、法规和章程的规定，筹集、使用、管理见义勇为基金。
依明示要求办理
-/
def check_58f8394d5e5b_47 : Rule := ⟨"市、县级市、区见义勇为基金会", .instruction, "依照有关法律、法规和章程的规定", "筹集、使用、管理见义勇为基金"⟩
theorem rule_58f8394d5e5b_47 (e : Evidence) :
    review check_58f8394d5e5b_47 e = .missing ↔ gap check_58f8394d5e5b_47 e :=
  gap_iff check_58f8394d5e5b_47 e
example : tests check_58f8394d5e5b_47 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第四条（节选）　新产业、新业态、新领域的生产经营单位，应当根据本产业、业态、领域的特点，建立健全并落实全员安全生产责任制，
根据实际情况办理
-/
def check_3f1138a69e6d_4 : Rule := ⟨"新产业、新业态、新领域的生产经营单位，", .circumstance, "根据本产业、业态、领域的特点", "建立健全并落实全员安全生产责任制"⟩
theorem rule_3f1138a69e6d_4 (e : Evidence) :
    review check_3f1138a69e6d_4 e = .missing ↔ gap check_3f1138a69e6d_4 e :=
  gap_iff check_3f1138a69e6d_4 e
example : tests check_3f1138a69e6d_4 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第三十八条（节选）　市、县级市、区人民政府应当按照国家和省有关规定，健全长期护理保险制度，
依明示要求办理
-/
def check_61d4f2868fa2_38 : Rule := ⟨"市、县级市、区人民政府", .instruction, "按照国家和省有关规定", "健全长期护理保险制度"⟩
theorem rule_61d4f2868fa2_38 (e : Evidence) :
    review check_61d4f2868fa2_38 e = .missing ↔ gap check_61d4f2868fa2_38 e :=
  gap_iff check_61d4f2868fa2_38 e
example : tests check_61d4f2868fa2_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第三十七条（节选）　市、县级市、区人民政府应当根据实际情况，组织制定建筑垃圾突发事件应急预案，
根据实际情况办理
-/
def check_48608b8dc31b_37 : Rule := ⟨"市、县级市、区人民政府", .circumstance, "根据实际情况", "组织制定建筑垃圾突发事件应急预案"⟩
theorem rule_48608b8dc31b_37 (e : Evidence) :
    review check_48608b8dc31b_37 e = .missing ↔ gap check_48608b8dc31b_37 e :=
  gap_iff check_48608b8dc31b_37 e
example : tests check_48608b8dc31b_37 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第十八条（节选）　建筑机械设备、安全设施等的出租单位应当按照国家、行业和地方的安全技术标准、规范，提供符合要求的设备、设施、材料，
依明示要求办理
-/
def check_ba9e1a2068c9_18 : Rule := ⟨"建筑机械设备、安全设施等的出租单位", .instruction, "按照国家、行业和地方的安全技术标准、规范", "提供符合要求的设备、设施、材料"⟩
theorem rule_ba9e1a2068c9_18 (e : Evidence) :
    review check_ba9e1a2068c9_18 e = .missing ↔ gap check_ba9e1a2068c9_18 e :=
  gap_iff check_ba9e1a2068c9_18 e
example : tests check_ba9e1a2068c9_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第三十八条（节选）　教育、卫生健康、文广旅游、体育、交通运输、商务、民政、民族宗教等部门应当按照职责，督促学校、医疗机构、文体场馆、网吧、景区、车站、商场、宾馆、饭店、集贸市场、公共娱乐场所、养老和福利机构、宗教活动场所等人员密集场所房屋安全责任人开展房屋安全排查及巡查，
依明示要求办理
-/
def check_f073d67d341c_38 : Rule := ⟨"教育、卫生健康、文广旅游、体育、交通运输、商务、民政、民族宗教等部门", .instruction, "按照职责", "督促学校、医疗机构、文体场馆、网吧、景区、车站、商场、宾馆、饭店、集贸市场、公共娱乐场所、养老和福利机构、宗教活动场所等人员密集场所房屋安全责任人开展房屋安全排查及巡查"⟩
theorem rule_f073d67d341c_38 (e : Evidence) :
    review check_f073d67d341c_38 e = .missing ↔ gap check_f073d67d341c_38 e :=
  gap_iff check_f073d67d341c_38 e
example : tests check_f073d67d341c_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第十四条（节选）　市、县级市人民政府应当根据省数字基础设施发展规划，编制、实施本行政区域内数字基础设施发展规划。
依明示要求办理
-/
def check_0274cc242b2c_14 : Rule := ⟨"市、县级市人民政府", .instruction, "根据省数字基础设施发展规划", "编制、实施本行政区域内数字基础设施发展规划"⟩
theorem rule_0274cc242b2c_14 (e : Evidence) :
    review check_0274cc242b2c_14 e = .missing ↔ gap check_0274cc242b2c_14 e :=
  gap_iff check_0274cc242b2c_14 e
example : tests check_0274cc242b2c_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第二十二条（节选）　政府投资建设的公园、广场等公共场所和设施，其管理单位应当根据文明行为促进工作规划和计划要求，建立道德名人园、文明模范墙、善行义举榜等，
依明示要求办理
-/
def check_f8e4ccbfedfb_22 : Rule := ⟨"政府投资建设的公园、广场等公共场所和设施，其管理单位", .instruction, "根据文明行为促进工作规划和计划要求", "建立道德名人园、文明模范墙、善行义举榜等"⟩
theorem rule_f8e4ccbfedfb_22 (e : Evidence) :
    review check_f8e4ccbfedfb_22 e = .missing ↔ gap check_f8e4ccbfedfb_22 e :=
  gap_iff check_f8e4ccbfedfb_22 e
example : tests check_f8e4ccbfedfb_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第八条（节选）　市、县级市和旅游资源丰富的区人民政府应当根据国民经济和社会发展规划、城市总体规划、土地利用总体规划，组织编制本行政区域旅游发展规划。
依明示要求办理
-/
def check_f83dc4fde213_8 : Rule := ⟨"市、县级市和旅游资源丰富的区人民政府", .instruction, "根据国民经济和社会发展规划、城市总体规划、土地利用总体规划", "组织编制本行政区域旅游发展规划"⟩
theorem rule_f83dc4fde213_8 (e : Evidence) :
    review check_f83dc4fde213_8 e = .missing ↔ gap check_f83dc4fde213_8 e :=
  gap_iff check_f83dc4fde213_8 e
example : tests check_f83dc4fde213_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第二十一条（节选）　地下管线工程项目的建设单位，应当按照有关规定，加强地下管线工程档案资料的收集、整理、归档和移交工作，
依明示要求办理
-/
def check_494774c1e335_21 : Rule := ⟨"地下管线工程项目的建设单位，", .instruction, "按照有关规定", "加强地下管线工程档案资料的收集、整理、归档和移交工作"⟩
theorem rule_494774c1e335_21 (e : Evidence) :
    review check_494774c1e335_21 e = .missing ↔ gap check_494774c1e335_21 e :=
  gap_iff check_494774c1e335_21 e
example : tests check_494774c1e335_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第四十五条（节选）　市、县级市、区人民政府和有关部门应当按照有关规定，发放困难残疾人生活补贴和重度残疾人护理补贴，
依明示要求办理
-/
def check_cd04728146cd_45 : Rule := ⟨"市、县级市、区人民政府和有关部门", .instruction, "按照有关规定", "发放困难残疾人生活补贴和重度残疾人护理补贴"⟩
theorem rule_cd04728146cd_45 (e : Evidence) :
    review check_cd04728146cd_45 e = .missing ↔ gap check_cd04728146cd_45 e :=
  gap_iff check_cd04728146cd_45 e
example : tests check_cd04728146cd_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第十一条（节选）　市、县级市、区人民政府应当按照长江流域发展规划、国土空间规划的要求，加快调整产业结构，
依明示要求办理
-/
def check_163d6b0a7b41_11 : Rule := ⟨"市、县级市、区人民政府", .instruction, "按照长江流域发展规划、国土空间规划的要求", "加快调整产业结构"⟩
theorem rule_163d6b0a7b41_11 (e : Evidence) :
    review check_163d6b0a7b41_11 e = .missing ↔ gap check_163d6b0a7b41_11 e :=
  gap_iff check_163d6b0a7b41_11 e
example : tests check_163d6b0a7b41_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第十二条（节选）　市、县级市、区人民政府有关部门应当根据各自职责，组织完善生态环境风险防控、风险预警和报告机制，
依明示要求办理
-/
def check_163d6b0a7b41_12 : Rule := ⟨"市、县级市、区人民政府有关部门", .instruction, "根据各自职责", "组织完善生态环境风险防控、风险预警和报告机制"⟩
theorem rule_163d6b0a7b41_12 (e : Evidence) :
    review check_163d6b0a7b41_12 e = .missing ↔ gap check_163d6b0a7b41_12 e :=
  gap_iff check_163d6b0a7b41_12 e
example : tests check_163d6b0a7b41_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第四十七条（节选）　发展改革、工业和信息化、财政、生态环境、市政园林、金融、保险等部门和机构，应当根据国家有关规定，制定有利于水生态保护的政策。
依明示要求办理
-/
def check_163d6b0a7b41_47 : Rule := ⟨"发展改革、工业和信息化、财政、生态环境、市政园林、金融、保险等部门和机构，", .instruction, "根据国家有关规定", "制定有利于水生态保护的政策"⟩
theorem rule_163d6b0a7b41_47 (e : Evidence) :
    review check_163d6b0a7b41_47 e = .missing ↔ gap check_163d6b0a7b41_47 e :=
  gap_iff check_163d6b0a7b41_47 e
example : tests check_163d6b0a7b41_47 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第六条（节选）　发展改革、教育、科技、工业和信息化、财政、自然资源规划、生态环境、住房城乡建设、农业农村、文广旅游、市场监督管理、数据、地方金融管理、机关事务管理等部门应当按照各自职责，共同做好水资源节约利用的相关工作。
依明示要求办理
-/
def check_27c77244cd8b_6 : Rule := ⟨"发展改革、教育、科技、工业和信息化、财政、自然资源规划、生态环境、住房城乡建设、农业农村、文广旅游、市场监督管理、数据、地方金融管理、机关事务管理等部门", .instruction, "按照各自职责", "共同做好水资源节约利用的相关工作"⟩
theorem rule_27c77244cd8b_6 (e : Evidence) :
    review check_27c77244cd8b_6 e = .missing ↔ gap check_27c77244cd8b_6 e :=
  gap_iff check_27c77244cd8b_6 e
example : tests check_27c77244cd8b_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第十一条（节选）　市、县级市、区人民政府及其有关部门应当根据海绵城市专项规划，制定海绵城市建设实施方案，
依明示要求办理
-/
def check_7af869af640b_11 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .instruction, "根据海绵城市专项规划", "制定海绵城市建设实施方案"⟩
theorem rule_7af869af640b_11 (e : Evidence) :
    review check_7af869af640b_11 e = .missing ↔ gap check_7af869af640b_11 e :=
  gap_iff check_7af869af640b_11 e
example : tests check_7af869af640b_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第三十四条（节选）　密室逃脱、剧本杀等场所应当按照公共娱乐场所的消防安全管理要求，开展火灾风险自查整改，
依明示要求办理
-/
def check_93335003cc38_34 : Rule := ⟨"密室逃脱、剧本杀等场所", .instruction, "按照公共娱乐场所的消防安全管理要求", "开展火灾风险自查整改"⟩
theorem rule_93335003cc38_34 (e : Evidence) :
    review check_93335003cc38_34 e = .missing ↔ gap check_93335003cc38_34 e :=
  gap_iff check_93335003cc38_34 e
example : tests check_93335003cc38_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第五十三条（节选）　市、县级市、区人民政府应当按照共用共享、互联互通、分级管理的原则，加快推进燃气安全监督管理信息化建设，
依明示要求办理
-/
def check_4034f05c8b82_53 : Rule := ⟨"市、县级市、区人民政府", .instruction, "按照共用共享、互联互通、分级管理的原则", "加快推进燃气安全监督管理信息化建设"⟩
theorem rule_4034f05c8b82_53 (e : Evidence) :
    review check_4034f05c8b82_53 e = .missing ↔ gap check_4034f05c8b82_53 e :=
  gap_iff check_4034f05c8b82_53 e
example : tests check_4034f05c8b82_53 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第五条（节选）　发展改革、教育、公安、司法行政、财政、人力资源社会保障、自然资源规划、住房城乡建设、城市管理、市政园林、交通运输、文广旅游、应急管理、医疗保障等部门应当按照各自职责，共同做好献血工作。
依明示要求办理
-/
def check_9dd445fd9ce9_5 : Rule := ⟨"发展改革、教育、公安、司法行政、财政、人力资源社会保障、自然资源规划、住房城乡建设、城市管理、市政园林、交通运输、文广旅游、应急管理、医疗保障等部门", .instruction, "按照各自职责", "共同做好献血工作"⟩
theorem rule_9dd445fd9ce9_5 (e : Evidence) :
    review check_9dd445fd9ce9_5 e = .missing ↔ gap check_9dd445fd9ce9_5 e :=
  gap_iff check_9dd445fd9ce9_5 e
example : tests check_9dd445fd9ce9_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文节选
第十条（节选）　制定生态补偿标准应当根据生态文明建设要求，统筹考虑地区国内生产总值、财政收入和生态服务功能等因素。
依明示要求办理
-/
def check_1699a8a9a1bc_10 : Rule := ⟨"制定生态补偿标准", .instruction, "根据生态文明建设要求", "统筹考虑地区国内生产总值、财政收入和生态服务功能等因素"⟩
theorem rule_1699a8a9a1bc_10 (e : Evidence) :
    review check_1699a8a9a1bc_10 e = .missing ↔ gap check_1699a8a9a1bc_10 e :=
  gap_iff check_1699a8a9a1bc_10 e
example : tests check_1699a8a9a1bc_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第十二条（节选）　市、县级市、区人民政府应当按照控制性详细规划，建设可回收物分拣中心、有害垃圾分拣场所等转运设施、场所和生活垃圾处理设施、场所，
依明示要求办理
-/
def check_9e42d22ba14c_12 : Rule := ⟨"市、县级市、区人民政府", .instruction, "按照控制性详细规划", "建设可回收物分拣中心、有害垃圾分拣场所等转运设施、场所和生活垃圾处理设施、场所"⟩
theorem rule_9e42d22ba14c_12 (e : Evidence) :
    review check_9e42d22ba14c_12 e = .missing ↔ gap check_9e42d22ba14c_12 e :=
  gap_iff check_9e42d22ba14c_12 e
example : tests check_9e42d22ba14c_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第四十二条（节选）　农业农村、市场监管等行政管理部门应当根据职责分工，采取措施加强对农产品产地、集贸市场和超市等的管理，
依明示要求办理
-/
def check_9e42d22ba14c_42 : Rule := ⟨"农业农村、市场监管等行政管理部门", .instruction, "根据职责分工", "采取措施加强对农产品产地、集贸市场和超市等的管理"⟩
theorem rule_9e42d22ba14c_42 (e : Evidence) :
    review check_9e42d22ba14c_42 e = .missing ↔ gap check_9e42d22ba14c_42 e :=
  gap_iff check_9e42d22ba14c_42 e
example : tests check_9e42d22ba14c_42 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第六十六条（节选）　市、县级市、区人民政府应当根据经济社会发展情况，制定促进慈善事业发展的政策和措施。
根据实际情况办理
-/
def check_db966d46a0bc_66 : Rule := ⟨"市、县级市、区人民政府", .circumstance, "根据经济社会发展情况", "制定促进慈善事业发展的政策和措施"⟩
theorem rule_db966d46a0bc_66 (e : Evidence) :
    review check_db966d46a0bc_66 e = .missing ↔ gap check_db966d46a0bc_66 e :=
  gap_iff check_db966d46a0bc_66 e
example : tests check_db966d46a0bc_66 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第四十六条（节选）　市、县级市、区人民政府应当根据科技创新发展专项规划和产业发展规划，统筹建设各类创新载体，
依明示要求办理
-/
def check_89eadd110cc4_46 : Rule := ⟨"市、县级市、区人民政府", .instruction, "根据科技创新发展专项规划和产业发展规划", "统筹建设各类创新载体"⟩
theorem rule_89eadd110cc4_46 (e : Evidence) :
    review check_89eadd110cc4_46 e = .missing ↔ gap check_89eadd110cc4_46 e :=
  gap_iff check_89eadd110cc4_46 e
example : tests check_89eadd110cc4_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第六十条（节选）　市、县级市人民政府应当根据需要，统筹安排中小企业转贷应急资金，
根据实际情况办理
-/
def check_89eadd110cc4_60 : Rule := ⟨"市、县级市人民政府", .circumstance, "根据需要", "统筹安排中小企业转贷应急资金"⟩
theorem rule_89eadd110cc4_60 (e : Evidence) :
    review check_89eadd110cc4_60 e = .missing ↔ gap check_89eadd110cc4_60 e :=
  gap_iff check_89eadd110cc4_60 e
example : tests check_89eadd110cc4_60 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第四条（节选）　市城乡规划、建设、国土资源、交通运输、环境保护、市政公用、水利、农业、公安、城市管理、旅游等有关部门，以及蠡湖景区所在地的区人民政府应当按照各自职责，共同做好蠡湖景区的保护管理工作。
依明示要求办理
-/
def check_1c39d13e45bf_4 : Rule := ⟨"市城乡规划、建设、国土资源、交通运输、环境保护、市政公用、水利、农业、公安、城市管理、旅游等有关部门，以及蠡湖景区所在地的区人民政府", .instruction, "按照各自职责", "共同做好蠡湖景区的保护管理工作"⟩
theorem rule_1c39d13e45bf_4 (e : Evidence) :
    review check_1c39d13e45bf_4 e = .missing ↔ gap check_1c39d13e45bf_4 e :=
  gap_iff check_1c39d13e45bf_4 e
example : tests check_1c39d13e45bf_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第十四条（节选）　蠡湖景区资源的开发利用，应当按照太湖风景名胜区总体规划和详细规划及其功能要求，统筹兼顾，
依明示要求办理
-/
def check_1c39d13e45bf_14 : Rule := ⟨"蠡湖景区资源的开发利用，", .instruction, "按照太湖风景名胜区总体规划和详细规划及其功能要求", "统筹兼顾"⟩
theorem rule_1c39d13e45bf_14 (e : Evidence) :
    review check_1c39d13e45bf_14 e = .missing ↔ gap check_1c39d13e45bf_14 e :=
  gap_iff check_1c39d13e45bf_14 e
example : tests check_1c39d13e45bf_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第十六条（节选）　车联网基础设施产权单位、管理单位应当按照相关技术规范和标准，制定车联网基础设施维护保养计划，
依明示要求办理
-/
def check_1449a441bb63_16 : Rule := ⟨"车联网基础设施产权单位、管理单位", .instruction, "按照相关技术规范和标准", "制定车联网基础设施维护保养计划"⟩
theorem rule_1449a441bb63_16 (e : Evidence) :
    review check_1449a441bb63_16 e = .missing ↔ gap check_1449a441bb63_16 e :=
  gap_iff check_1449a441bb63_16 e
example : tests check_1449a441bb63_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第三十七条（节选）　车联网领域相关主体应当依照数据安全法律、法规规定，落实数据安全保护责任，
依明示要求办理
-/
def check_1449a441bb63_37 : Rule := ⟨"车联网领域相关主体", .instruction, "依照数据安全法律、法规规定", "落实数据安全保护责任"⟩
theorem rule_1449a441bb63_37 (e : Evidence) :
    review check_1449a441bb63_37 e = .missing ↔ gap check_1449a441bb63_37 e :=
  gap_iff check_1449a441bb63_37 e
example : tests check_1449a441bb63_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第三十八条（节选）　车联网领域相关主体应当依照个人信息保护法律、法规规定，建立个人信息保护制度，
依明示要求办理
-/
def check_1449a441bb63_38 : Rule := ⟨"车联网领域相关主体", .instruction, "依照个人信息保护法律、法规规定", "建立个人信息保护制度"⟩
theorem rule_1449a441bb63_38 (e : Evidence) :
    review check_1449a441bb63_38 e = .missing ↔ gap check_1449a441bb63_38 e :=
  gap_iff check_1449a441bb63_38 e
example : tests check_1449a441bb63_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第五十二条（节选）　市、县级市、区人民政府及其有关部门应当按照鼓励创新和发展、确保质量和安全的原则，建立车联网领域创新创业容错机制，
依明示要求办理
-/
def check_1449a441bb63_52 : Rule := ⟨"市、县级市、区人民政府及其有关部门", .instruction, "按照鼓励创新和发展、确保质量和安全的原则", "建立车联网领域创新创业容错机制"⟩
theorem rule_1449a441bb63_52 (e : Evidence) :
    review check_1449a441bb63_52 e = .missing ↔ gap check_1449a441bb63_52 e :=
  gap_iff check_1449a441bb63_52 e
example : tests check_1449a441bb63_52 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
