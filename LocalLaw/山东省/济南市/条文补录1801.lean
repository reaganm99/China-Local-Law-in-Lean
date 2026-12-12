import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第三十八条（节选）　市热线工作机构对承办单位办理热线事项情况，应当依照热线工作考核办法规定，定期进行通报。
依明示要求办理
-/
def check_55188a4fd589_38 : Rule := ⟨"市热线工作机构对承办单位办理热线事项情况，", .instruction, "依照热线工作考核办法规定", "定期进行通报"⟩
theorem rule_55188a4fd589_38 (e : Evidence) :
    review check_55188a4fd589_38 e = .missing ↔ gap check_55188a4fd589_38 e :=
  gap_iff check_55188a4fd589_38 e
example : tests check_55188a4fd589_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第五十条（节选）　公司制企业的董事会、监事会，应当依照公司法规定，设立职工董事和职工监事。
依明示要求办理
-/
def check_441b8cf717e2_50 : Rule := ⟨"公司制企业的董事会、监事会，", .instruction, "依照公司法规定", "设立职工董事和职工监事"⟩
theorem rule_441b8cf717e2_50 (e : Evidence) :
    review check_441b8cf717e2_50 e = .missing ↔ gap check_441b8cf717e2_50 e :=
  gap_iff check_441b8cf717e2_50 e
example : tests check_441b8cf717e2_50 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第八条（节选）　市、区县人民政府应当按照营商环境评价体系要求，推进优化营商环境改革，
依明示要求办理
-/
def check_3f81740941e3_8 : Rule := ⟨"市、区县人民政府", .instruction, "按照营商环境评价体系要求", "推进优化营商环境改革"⟩
theorem rule_3f81740941e3_8 (e : Evidence) :
    review check_3f81740941e3_8 e = .missing ↔ gap check_3f81740941e3_8 e :=
  gap_iff check_3f81740941e3_8 e
example : tests check_3f81740941e3_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第十条（节选）　市、区县人民政府应当按照城市功能定位、发展规划以及环保安全等相关规定，制定产业引导政策并向社会公开。
依明示要求办理
-/
def check_3f81740941e3_10 : Rule := ⟨"市、区县人民政府", .instruction, "按照城市功能定位、发展规划以及环保安全等相关规定", "制定产业引导政策并向社会公开"⟩
theorem rule_3f81740941e3_10 (e : Evidence) :
    review check_3f81740941e3_10 e = .missing ↔ gap check_3f81740941e3_10 e :=
  gap_iff check_3f81740941e3_10 e
example : tests check_3f81740941e3_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第十条（节选）　市、区县人民政府应当根据传统产业转型升级、新兴产业发展壮大和未来产业前瞻布局需求，支持关键共性技术、前沿引领技术、现代工程技术、颠覆性技术创新，
根据实际情况办理
-/
def check_0a7fa5f7b162_10 : Rule := ⟨"市、区县人民政府", .circumstance, "根据传统产业转型升级、新兴产业发展壮大和未来产业前瞻布局需求", "支持关键共性技术、前沿引领技术、现代工程技术、颠覆性技术创新"⟩
theorem rule_0a7fa5f7b162_10 (e : Evidence) :
    review check_0a7fa5f7b162_10 e = .missing ↔ gap check_0a7fa5f7b162_10 e :=
  gap_iff check_0a7fa5f7b162_10 e
example : tests check_0a7fa5f7b162_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第五条（节选）　国家机关、社会团体、企事业组织应当按照各自职责，做好老年人权益保障工作。
依明示要求办理
-/
def check_a7c6648bb08a_5 : Rule := ⟨"国家机关、社会团体、企事业组织", .instruction, "按照各自职责", "做好老年人权益保障工作"⟩
theorem rule_a7c6648bb08a_5 (e : Evidence) :
    review check_a7c6648bb08a_5 e = .missing ↔ gap check_a7c6648bb08a_5 e :=
  gap_iff check_a7c6648bb08a_5 e
example : tests check_a7c6648bb08a_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第十二条（节选）　老旧住宅小区、学校、幼儿园、医院、商业聚集区等停车供需矛盾突出的区域，区县人民政府应当按照一点一策的要求，制定并实施片区停车综合改善方案。
依明示要求办理
-/
def check_097c51d32d21_12 : Rule := ⟨"老旧住宅小区、学校、幼儿园、医院、商业聚集区等停车供需矛盾突出的区域，区县人民政府", .instruction, "按照一点一策的要求", "制定并实施片区停车综合改善方案"⟩
theorem rule_097c51d32d21_12 (e : Evidence) :
    review check_097c51d32d21_12 e = .missing ↔ gap check_097c51d32d21_12 e :=
  gap_iff check_097c51d32d21_12 e
example : tests check_097c51d32d21_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第十四条（节选）　市、县自然资源和规划部门应当根据国土空间规划、城市建设和交通需求状况，制定建筑物停车泊位配建标准，
根据实际情况办理
-/
def check_097c51d32d21_14 : Rule := ⟨"市、县自然资源和规划部门", .circumstance, "根据国土空间规划、城市建设和交通需求状况", "制定建筑物停车泊位配建标准"⟩
theorem rule_097c51d32d21_14 (e : Evidence) :
    review check_097c51d32d21_14 e = .missing ↔ gap check_097c51d32d21_14 e :=
  gap_iff check_097c51d32d21_14 e
example : tests check_097c51d32d21_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第十五条（节选）　市、区县住房和城乡建设部门应当根据停车专项规划和实际需求，编制公共停车场年度建设计划，
根据实际情况办理
-/
def check_097c51d32d21_15 : Rule := ⟨"市、区县住房和城乡建设部门", .circumstance, "根据停车专项规划和实际需求", "编制公共停车场年度建设计划"⟩
theorem rule_097c51d32d21_15 (e : Evidence) :
    review check_097c51d32d21_15 e = .missing ↔ gap check_097c51d32d21_15 e :=
  gap_iff check_097c51d32d21_15 e
example : tests check_097c51d32d21_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第二十三条（节选）　县（市、区）、乡（镇）人民政府应当按照农村公路绿化规划和公路工程技术标准，组织实施公路沿线绿化工程。
依明示要求办理
-/
def check_52e8080f99df_23 : Rule := ⟨"县（市、区）、乡（镇）人民政府", .instruction, "按照农村公路绿化规划和公路工程技术标准", "组织实施公路沿线绿化工程"⟩
theorem rule_52e8080f99df_23 (e : Evidence) :
    review check_52e8080f99df_23 e = .missing ↔ gap check_52e8080f99df_23 e :=
  gap_iff check_52e8080f99df_23 e
example : tests check_52e8080f99df_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第四十条（节选）　市、县（区）人民政府应当按照保护规划要求，优先安排并组织相关部门建设和改善历史城区、历史文化街区、传统风貌区保护范围内的道路、供水、排水、电力、环卫、消防等基础设施。
依明示要求办理
-/
def check_bf198918c95b_40 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照保护规划要求", "优先安排并组织相关部门建设和改善历史城区、历史文化街区、传统风貌区保护范围内的道路、供水、排水、电力、环卫、消防等基础设施"⟩
theorem rule_bf198918c95b_40 (e : Evidence) :
    review check_bf198918c95b_40 e = .missing ↔ gap check_bf198918c95b_40 e :=
  gap_iff check_bf198918c95b_40 e
example : tests check_bf198918c95b_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第三十五条（节选）　市、区县人民政府应当根据上一级人民政府下达的煤炭消费总量控制计划，制定本行政区域削减控制燃煤总量和清洁低碳能源改造计划并组织实施。
依明示要求办理
-/
def check_c779bbecc27a_35 : Rule := ⟨"市、区县人民政府", .instruction, "根据上一级人民政府下达的煤炭消费总量控制计划", "制定本行政区域削减控制燃煤总量和清洁低碳能源改造计划并组织实施"⟩
theorem rule_c779bbecc27a_35 (e : Evidence) :
    review check_c779bbecc27a_35 e = .missing ↔ gap check_c779bbecc27a_35 e :=
  gap_iff check_c779bbecc27a_35 e
example : tests check_c779bbecc27a_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第十三条（节选）　学校以及其他教育机构应当根据女性青少年的特点，开展生理健康、心理健康和安全教育活动，
根据实际情况办理
-/
def check_579dbfe4c4c3_13 : Rule := ⟨"学校以及其他教育机构", .circumstance, "根据女性青少年的特点", "开展生理健康、心理健康和安全教育活动"⟩
theorem rule_579dbfe4c4c3_13 (e : Evidence) :
    review check_579dbfe4c4c3_13 e = .missing ↔ gap check_579dbfe4c4c3_13 e :=
  gap_iff check_579dbfe4c4c3_13 e
example : tests check_579dbfe4c4c3_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第十九条（节选）　市、县、区人民政府应当按照山体保护规划要求，实施生态保护工程，
依明示要求办理
-/
def check_f1add642c296_19 : Rule := ⟨"市、县、区人民政府", .instruction, "按照山体保护规划要求", "实施生态保护工程"⟩
theorem rule_f1add642c296_19 (e : Evidence) :
    review check_f1add642c296_19 e = .missing ↔ gap check_f1add642c296_19 e :=
  gap_iff check_f1add642c296_19 e
example : tests check_f1add642c296_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第十一条（节选）　城市新区开发和旧城改造建设项目，应当依据市政设施的专项规划的要求，同步配套建设市政设施。
依明示要求办理
-/
def check_1d68ba7b3e30_11 : Rule := ⟨"城市新区开发和旧城改造建设项目，", .instruction, "依据市政设施的专项规划的要求", "同步配套建设市政设施"⟩
theorem rule_1d68ba7b3e30_11 (e : Evidence) :
    review check_1d68ba7b3e30_11 e = .missing ↔ gap check_1d68ba7b3e30_11 e :=
  gap_iff check_1d68ba7b3e30_11 e
example : tests check_1d68ba7b3e30_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第六十条（节选）　城区河道维护管理单位应当按照防汛要求，加强城区河道的全面检查、维护、清疏，
依明示要求办理
-/
def check_1d68ba7b3e30_60 : Rule := ⟨"城区河道维护管理单位", .instruction, "按照防汛要求", "加强城区河道的全面检查、维护、清疏"⟩
theorem rule_1d68ba7b3e30_60 (e : Evidence) :
    review check_1d68ba7b3e30_60 e = .missing ↔ gap check_1d68ba7b3e30_60 e :=
  gap_iff check_1d68ba7b3e30_60 e
example : tests check_1d68ba7b3e30_60 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第四十一条（节选）　网信、公安、工业和信息化、大数据等部门应当按照职责分工，采取数据分类分级、标识登记、资产权益凭证等安全措施，
依明示要求办理
-/
def check_bc4d8377eac5_41 : Rule := ⟨"网信、公安、工业和信息化、大数据等部门", .instruction, "按照职责分工", "采取数据分类分级、标识登记、资产权益凭证等安全措施"⟩
theorem rule_bc4d8377eac5_41 (e : Evidence) :
    review check_bc4d8377eac5_41 e = .missing ↔ gap check_bc4d8377eac5_41 e :=
  gap_iff check_bc4d8377eac5_41 e
example : tests check_bc4d8377eac5_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第二十一条（节选）　市和区县人民政府及相关部门，应当按照重点治理工作方案要求，建立健全综合整治工作机制和查处协调联动机制，
依明示要求办理
-/
def check_4a785150e67e_21 : Rule := ⟨"市和区县人民政府及相关部门，", .instruction, "按照重点治理工作方案要求", "建立健全综合整治工作机制和查处协调联动机制"⟩
theorem rule_4a785150e67e_21 (e : Evidence) :
    review check_4a785150e67e_21 e = .missing ↔ gap check_4a785150e67e_21 e :=
  gap_iff check_4a785150e67e_21 e
example : tests check_4a785150e67e_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第二十四条（节选）　促进旅游发展应当按照旅游强国建设要求，健全完善现代旅游业体系，
依明示要求办理
-/
def check_ea6bed7598ef_24 : Rule := ⟨"促进旅游发展", .instruction, "按照旅游强国建设要求", "健全完善现代旅游业体系"⟩
theorem rule_ea6bed7598ef_24 (e : Evidence) :
    review check_ea6bed7598ef_24 e = .missing ↔ gap check_ea6bed7598ef_24 e :=
  gap_iff check_ea6bed7598ef_24 e
example : tests check_ea6bed7598ef_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第四十四条（节选）　市、区县人民政府应当根据旅游发展需要，规划建设旅游服务中心、旅游道路、停车场等基础设施，
根据实际情况办理
-/
def check_ea6bed7598ef_44 : Rule := ⟨"市、区县人民政府", .circumstance, "根据旅游发展需要", "规划建设旅游服务中心、旅游道路、停车场等基础设施"⟩
theorem rule_ea6bed7598ef_44 (e : Evidence) :
    review check_ea6bed7598ef_44 e = .missing ↔ gap check_ea6bed7598ef_44 e :=
  gap_iff check_ea6bed7598ef_44 e
example : tests check_ea6bed7598ef_44 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第二十一条（节选）　综合档案馆、专门档案馆和单位档案机构应当根据社会需要，完善检索工具，
根据实际情况办理
-/
def check_ccc88742b8a6_21 : Rule := ⟨"综合档案馆、专门档案馆和单位档案机构", .circumstance, "根据社会需要", "完善检索工具"⟩
theorem rule_ccc88742b8a6_21 (e : Evidence) :
    review check_ccc88742b8a6_21 e = .missing ↔ gap check_ccc88742b8a6_21 e :=
  gap_iff check_ccc88742b8a6_21 e
example : tests check_ccc88742b8a6_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第五条（节选）　应急管理、水行政、自然资源和规划、生态环境、农业农村、住房城乡建设、城市管理、交通运输、园林和林业绿化、文化和旅游、卫生健康、消防救援、民政、通信等有关部门，应当按照各自职责，做好气象灾害防御工作。
依明示要求办理
-/
def check_556720ee47d8_5 : Rule := ⟨"应急管理、水行政、自然资源和规划、生态环境、农业农村、住房城乡建设、城市管理、交通运输、园林和林业绿化、文化和旅游、卫生健康、消防救援、民政、通信等有关部门，", .instruction, "按照各自职责", "做好气象灾害防御工作"⟩
theorem rule_556720ee47d8_5 (e : Evidence) :
    review check_556720ee47d8_5 e = .missing ↔ gap check_556720ee47d8_5 e :=
  gap_iff check_556720ee47d8_5 e
example : tests check_556720ee47d8_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第十八条（节选）　在城市规划区范围内，新建、改建、扩建项目应当根据规划、建设的管控要求，建设下凹式绿地、透水铺装、雨水集蓄利用等设施，
依明示要求办理
-/
def check_3c9b7394c1ce_18 : Rule := ⟨"在城市规划区范围内，新建、改建、扩建项目", .instruction, "根据规划、建设的管控要求", "建设下凹式绿地、透水铺装、雨水集蓄利用等设施"⟩
theorem rule_3c9b7394c1ce_18 (e : Evidence) :
    review check_3c9b7394c1ce_18 e = .missing ↔ gap check_3c9b7394c1ce_18 e :=
  gap_iff check_3c9b7394c1ce_18 e
example : tests check_3c9b7394c1ce_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第十四条（节选）　市、县（市）人民政府应当根据燃气发展规划，加大对燃气设施建设的投入，
依明示要求办理
-/
def check_828f9557fba9_14 : Rule := ⟨"市、县（市）人民政府", .instruction, "根据燃气发展规划", "加大对燃气设施建设的投入"⟩
theorem rule_828f9557fba9_14 (e : Evidence) :
    review check_828f9557fba9_14 e = .missing ↔ gap check_828f9557fba9_14 e :=
  gap_iff check_828f9557fba9_14 e
example : tests check_828f9557fba9_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第六条（节选）　本市各级人民政府及其部门、人民法院、人民检察院、人民团体、基层群众性自治组织和其他组织，应当按照各自职责，完善社会矛盾纠纷源头预防、排查预警、化解工作机制，
依明示要求办理
-/
def check_dab875d950e5_6 : Rule := ⟨"本市各级人民政府及其部门、人民法院、人民检察院、人民团体、基层群众性自治组织和其他组织，", .instruction, "按照各自职责", "完善社会矛盾纠纷源头预防、排查预警、化解工作机制"⟩
theorem rule_dab875d950e5_6 (e : Evidence) :
    review check_dab875d950e5_6 e = .missing ↔ gap check_dab875d950e5_6 e :=
  gap_iff check_dab875d950e5_6 e
example : tests check_dab875d950e5_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第四条（节选）　市、县（市、区）人民政府应当根据经济和社会发展的需要，制定本行政区域内科学技术进步发展规划，
根据实际情况办理
-/
def check_a73b39daba73_4 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据经济和社会发展的需要", "制定本行政区域内科学技术进步发展规划"⟩
theorem rule_a73b39daba73_4 (e : Evidence) :
    review check_a73b39daba73_4 e = .missing ↔ gap check_a73b39daba73_4 e :=
  gap_iff check_a73b39daba73_4 e
example : tests check_a73b39daba73_4 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第三十条（节选）　绩效考核奖励应当根据经济社会发展情况，建立正常增长机制。
根据实际情况办理
-/
def check_183554a0a20c_30 : Rule := ⟨"绩效考核奖励", .circumstance, "根据经济社会发展情况", "建立正常增长机制"⟩
theorem rule_183554a0a20c_30 (e : Evidence) :
    review check_183554a0a20c_30 e = .missing ↔ gap check_183554a0a20c_30 e :=
  gap_iff check_183554a0a20c_30 e
example : tests check_183554a0a20c_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第十四条（节选）　县（市、区）人民政府和乡（镇）人民政府、街道办事处应当按照省、市有关地震群测群防工作要求，组织建设地震前兆观测站、地震宏观观测点，
依明示要求办理
-/
def check_6130f85cc416_14 : Rule := ⟨"县（市、区）人民政府和乡（镇）人民政府、街道办事处", .instruction, "按照省、市有关地震群测群防工作要求", "组织建设地震前兆观测站、地震宏观观测点"⟩
theorem rule_6130f85cc416_14 (e : Evidence) :
    review check_6130f85cc416_14 e = .missing ↔ gap check_6130f85cc416_14 e :=
  gap_iff check_6130f85cc416_14 e
example : tests check_6130f85cc416_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第八条（节选）　市、县（区）人民政府应当按照本市院前医疗急救网络布局专项规划，组织设置急救站及其相关设施。
依明示要求办理
-/
def check_cbf5d8cc7190_8 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照本市院前医疗急救网络布局专项规划", "组织设置急救站及其相关设施"⟩
theorem rule_cbf5d8cc7190_8 (e : Evidence) :
    review check_cbf5d8cc7190_8 e = .missing ↔ gap check_cbf5d8cc7190_8 e :=
  gap_iff check_cbf5d8cc7190_8 e
example : tests check_cbf5d8cc7190_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第十条（节选）　市、县（区）卫生健康行政部门应当根据院前医疗急救网络布局专项规划，确定本市行政区域内二级及以上综合医院和具有医疗急救服务能力的其他医疗机构为急救网络医院，
依明示要求办理
-/
def check_cbf5d8cc7190_10 : Rule := ⟨"市、县（区）卫生健康行政部门", .instruction, "根据院前医疗急救网络布局专项规划", "确定本市行政区域内二级及以上综合医院和具有医疗急救服务能力的其他医疗机构为急救网络医院"⟩
theorem rule_cbf5d8cc7190_10 (e : Evidence) :
    review check_cbf5d8cc7190_10 e = .missing ↔ gap check_cbf5d8cc7190_10 e :=
  gap_iff check_cbf5d8cc7190_10 e
example : tests check_cbf5d8cc7190_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文节选
第四条（节选）　市、区县人民政府应当按照黄河流域生态保护和高质量发展要求，建立水资源节约集约利用统筹协调机制，
依明示要求办理
-/
def check_52433873a7c3_4 : Rule := ⟨"市、区县人民政府", .instruction, "按照黄河流域生态保护和高质量发展要求", "建立水资源节约集约利用统筹协调机制"⟩
theorem rule_52433873a7c3_4 (e : Evidence) :
    review check_52433873a7c3_4 e = .missing ↔ gap check_52433873a7c3_4 e :=
  gap_iff check_52433873a7c3_4 e
example : tests check_52433873a7c3_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第二十三条（节选）　高新区管委会应当根据科技资源和市场需要，定期提出产业发展目标和项目指南，
根据实际情况办理
-/
def check_83f3af86cb9d_23 : Rule := ⟨"高新区管委会", .circumstance, "根据科技资源和市场需要", "定期提出产业发展目标和项目指南"⟩
theorem rule_83f3af86cb9d_23 (e : Evidence) :
    review check_83f3af86cb9d_23 e = .missing ↔ gap check_83f3af86cb9d_23 e :=
  gap_iff check_83f3af86cb9d_23 e
example : tests check_83f3af86cb9d_23 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第四十七条（节选）　高新区的基础设施和其他公共设施的建设应当按照高新区规划，依法采取招投标的方式实施。
依明示要求办理
-/
def check_83f3af86cb9d_47 : Rule := ⟨"高新区的基础设施和其他公共设施的建设", .instruction, "按照高新区规划", "依法采取招投标的方式实施"⟩
theorem rule_83f3af86cb9d_47 (e : Evidence) :
    review check_83f3af86cb9d_47 e = .missing ↔ gap check_83f3af86cb9d_47 e :=
  gap_iff check_83f3af86cb9d_47 e
example : tests check_83f3af86cb9d_47 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
