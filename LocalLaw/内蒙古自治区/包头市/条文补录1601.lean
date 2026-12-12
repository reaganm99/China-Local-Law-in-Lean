import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第二十二条（节选）　市、旗县区人民政府应当建立防范和治理国家机关、事业单位拖欠市场主体账款的长效机制。
建立或设立事项
-/
def check_bdab6769688f_22 : Rule := ⟨.establish, "市、旗县区人民政府", "防范和治理国家机关、事业单位拖欠市场主体账款的长效机制"⟩
theorem rule_bdab6769688f_22 (e : Evidence) :
    review check_bdab6769688f_22 e = .missing ↔ gap check_bdab6769688f_22 e :=
  gap_iff check_bdab6769688f_22 e
example : tests check_bdab6769688f_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第三十六条（节选）　市、旗县区人民政府及其有关部门应当建立政务服务兜底服务机制，
建立或设立事项
-/
def check_bdab6769688f_36 : Rule := ⟨.establish, "市、旗县区人民政府及其有关部门", "政务服务兜底服务机制"⟩
theorem rule_bdab6769688f_36 (e : Evidence) :
    review check_bdab6769688f_36 e = .missing ↔ gap check_bdab6769688f_36 e :=
  gap_iff check_bdab6769688f_36 e
example : tests check_bdab6769688f_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第五条（节选）　市、旗县区人民政府应当将发展供水事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_dd076b7da067_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、旗县区人民政府", "发展供水事业"⟩
theorem rule_dd076b7da067_5 (e : Evidence) :
    review check_dd076b7da067_5 e = .missing ↔ gap check_dd076b7da067_5 e :=
  gap_iff check_dd076b7da067_5 e
example : tests check_dd076b7da067_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第七条（节选）　市、旗县区人民政府应当将政府投资建设的公共再生水利用设施纳入市政及园区基础设施建设和维护计划，
纳入或列入事项
-/
def check_17accc1d7e15_7 : Rule := ⟨.includeIn "市政及园区基础设施建设和维护计划", "市、旗县区人民政府", "政府投资建设的公共再生水利用设施"⟩
theorem rule_17accc1d7e15_7 (e : Evidence) :
    review check_17accc1d7e15_7 e = .missing ↔ gap check_17accc1d7e15_7 e :=
  gap_iff check_17accc1d7e15_7 e
example : tests check_17accc1d7e15_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第十六条（节选）　市、旗县区人民政府地名行政主管部门应当建立地名资料信息库，
建立或设立事项
-/
def check_be39493878b4_16 : Rule := ⟨.establish, "市、旗县区人民政府地名行政主管部门", "地名资料信息库"⟩
theorem rule_be39493878b4_16 (e : Evidence) :
    review check_be39493878b4_16 e = .missing ↔ gap check_be39493878b4_16 e :=
  gap_iff check_be39493878b4_16 e
example : tests check_be39493878b4_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第五条（节选）　市、旗县区人民政府应当将城乡规划编制和管理经费列入本级财政预算。
纳入或列入事项
-/
def check_4bcc27febdad_5 : Rule := ⟨.includeIn "本级财政预算", "市、旗县区人民政府", "城乡规划编制和管理经费"⟩
theorem rule_4bcc27febdad_5 (e : Evidence) :
    review check_4bcc27febdad_5 e = .missing ↔ gap check_4bcc27febdad_5 e :=
  gap_iff check_4bcc27febdad_5 e
example : tests check_4bcc27febdad_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第六十六条（节选）　城乡规划主管部门应当建立城乡规划监督检查和信息公开、查询制度，
建立或设立事项
-/
def check_4bcc27febdad_66 : Rule := ⟨.establish, "城乡规划主管部门", "城乡规划监督检查和信息公开、查询制度"⟩
theorem rule_4bcc27febdad_66 (e : Evidence) :
    review check_4bcc27febdad_66 e = .missing ↔ gap check_4bcc27febdad_66 e :=
  gap_iff check_4bcc27febdad_66 e
example : tests check_4bcc27febdad_66 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第二十八条（节选）　市、旗县区人民政府应当建立城市公共汽车客运运营成本核算以及补贴、补偿机制，
建立或设立事项
-/
def check_843d252c2bb0_28 : Rule := ⟨.establish, "市、旗县区人民政府", "城市公共汽车客运运营成本核算以及补贴、补偿机制"⟩
theorem rule_843d252c2bb0_28 (e : Evidence) :
    review check_843d252c2bb0_28 e = .missing ↔ gap check_843d252c2bb0_28 e :=
  gap_iff check_843d252c2bb0_28 e
example : tests check_843d252c2bb0_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第十七条（节选）　市、旗县区人民政府有关部门应当建立容缺受理机制，
建立或设立事项
-/
def check_ece0151f5db6_17 : Rule := ⟨.establish, "市、旗县区人民政府有关部门", "容缺受理机制"⟩
theorem rule_ece0151f5db6_17 (e : Evidence) :
    review check_ece0151f5db6_17 e = .missing ↔ gap check_ece0151f5db6_17 e :=
  gap_iff check_ece0151f5db6_17 e
example : tests check_ece0151f5db6_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第四条（节选）　市、区人民政府应当将城市绿化事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_fb6ea4ccd338_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "城市绿化事业"⟩
theorem rule_fb6ea4ccd338_4 (e : Evidence) :
    review check_fb6ea4ccd338_4 e = .missing ↔ gap check_fb6ea4ccd338_4 e :=
  gap_iff check_fb6ea4ccd338_4 e
example : tests check_fb6ea4ccd338_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第三十二条（节选）　市、区人民政府城市绿化主管部门、自然资源主管部门以及其他相关部门应当建立健全信息共享的协作机制，
建立与健全事项
-/
def check_fb6ea4ccd338_32 : Rule := ⟨.both, "市、区人民政府城市绿化主管部门、自然资源主管部门以及其他相关部门", "信息共享的协作机制"⟩
theorem rule_fb6ea4ccd338_32 (e : Evidence) :
    review check_fb6ea4ccd338_32 e = .missing ↔ gap check_fb6ea4ccd338_32 e :=
  gap_iff check_fb6ea4ccd338_32 e
example : tests check_fb6ea4ccd338_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市城镇开发边界管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4
原文节选
第十七条（节选）　市和石拐区、土默特右旗、达尔罕茂明安联合旗、固阳县人民政府，应当完善城镇开发边界管理的工作机制，
健全或完善事项
-/
def check_6b6085fcc2d8_17 : Rule := ⟨.improve, "市和石拐区、土默特右旗、达尔罕茂明安联合旗、固阳县人民政府，", "城镇开发边界管理的工作机制"⟩
theorem rule_6b6085fcc2d8_17 (e : Evidence) :
    review check_6b6085fcc2d8_17 e = .missing ↔ gap check_6b6085fcc2d8_17 e :=
  gap_iff check_6b6085fcc2d8_17 e
example : tests check_6b6085fcc2d8_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第四十四条（节选）　国家机关、社会团体、企业事业单位及其他组织应当将预防和制止家庭暴力纳入基层社会治理工作。
纳入或列入事项
-/
def check_a0e9d924ed5c_44 : Rule := ⟨.includeIn "基层社会治理工作", "国家机关、社会团体、企业事业单位及其他组织", "预防和制止家庭暴力"⟩
theorem rule_a0e9d924ed5c_44 (e : Evidence) :
    review check_a0e9d924ed5c_44 e = .missing ↔ gap check_a0e9d924ed5c_44 e :=
  gap_iff check_a0e9d924ed5c_44 e
example : tests check_a0e9d924ed5c_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第六条（节选）　市、旗县区人民政府应当建立健全市政设施和城市道路地下设施管理信息档案系统，
建立与健全事项
-/
def check_2adbdcce9b70_6 : Rule := ⟨.both, "市、旗县区人民政府", "市政设施和城市道路地下设施管理信息档案系统"⟩
theorem rule_2adbdcce9b70_6 (e : Evidence) :
    review check_2adbdcce9b70_6 e = .missing ↔ gap check_2adbdcce9b70_6 e :=
  gap_iff check_2adbdcce9b70_6 e
example : tests check_2adbdcce9b70_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文节选
第二十二条（节选）　建筑垃圾贮存点、消纳场、综合利用场运营单位应当建立规范完整的生产台账，
建立或设立事项
-/
def check_93474a5f59a9_22 : Rule := ⟨.establish, "建筑垃圾贮存点、消纳场、综合利用场运营单位", "规范完整的生产台账"⟩
theorem rule_93474a5f59a9_22 (e : Evidence) :
    review check_93474a5f59a9_22 e = .missing ↔ gap check_93474a5f59a9_22 e :=
  gap_iff check_93474a5f59a9_22 e
example : tests check_93474a5f59a9_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第二十九条（节选）　市、旗县区人民政府应当将志愿服务工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_194f17f0e88d_29 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、旗县区人民政府", "志愿服务工作"⟩
theorem rule_194f17f0e88d_29 (e : Evidence) :
    review check_194f17f0e88d_29 e = .missing ↔ gap check_194f17f0e88d_29 e :=
  gap_iff check_194f17f0e88d_29 e
example : tests check_194f17f0e88d_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第四条（节选）　市、旗县区人民政府应当将未成年人保护工作纳入国民经济和社会发展规划、计划，
纳入或列入事项
-/
def check_99d6c6655cee_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、计划", "市、旗县区人民政府", "未成年人保护工作"⟩
theorem rule_99d6c6655cee_4 (e : Evidence) :
    review check_99d6c6655cee_4 e = .missing ↔ gap check_99d6c6655cee_4 e :=
  gap_iff check_99d6c6655cee_4 e
example : tests check_99d6c6655cee_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第三十六条（节选）　市、旗县区人民政府应当建立未成年人医疗保障制度，
建立或设立事项
-/
def check_99d6c6655cee_36 : Rule := ⟨.establish, "市、旗县区人民政府", "未成年人医疗保障制度"⟩
theorem rule_99d6c6655cee_36 (e : Evidence) :
    review check_99d6c6655cee_36 e = .missing ↔ gap check_99d6c6655cee_36 e :=
  gap_iff check_99d6c6655cee_36 e
example : tests check_99d6c6655cee_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第十三条（节选）　市、旗县区人民政府应当建立气象助理员、信息员制度；
建立或设立事项
-/
def check_fbcaefad7311_13 : Rule := ⟨.establish, "市、旗县区人民政府", "气象助理员、信息员制度"⟩
theorem rule_fbcaefad7311_13 (e : Evidence) :
    review check_fbcaefad7311_13 e = .missing ↔ gap check_fbcaefad7311_13 e :=
  gap_iff check_fbcaefad7311_13 e
example : tests check_fbcaefad7311_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第三十二条（节选）　市、旗县区人民政府应当建立气象预警和应急响应联动机制，
建立或设立事项
-/
def check_fbcaefad7311_32 : Rule := ⟨.establish, "市、旗县区人民政府", "气象预警和应急响应联动机制"⟩
theorem rule_fbcaefad7311_32 (e : Evidence) :
    review check_fbcaefad7311_32 e = .missing ↔ gap check_fbcaefad7311_32 e :=
  gap_iff check_fbcaefad7311_32 e
example : tests check_fbcaefad7311_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第六条（节选）　市、旗县区人民政府应当将永久基本农田保护所需经费列入本级财政预算，
纳入或列入事项
-/
def check_e86f86c458f6_6 : Rule := ⟨.includeIn "本级财政预算", "市、旗县区人民政府", "永久基本农田保护所需经费"⟩
theorem rule_e86f86c458f6_6 (e : Evidence) :
    review check_e86f86c458f6_6 e = .missing ↔ gap check_e86f86c458f6_6 e :=
  gap_iff check_e86f86c458f6_6 e
example : tests check_e86f86c458f6_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第七条（节选）　市、旗县区人民政府应当将永久基本农田保护情况纳入年度目标考核。
纳入或列入事项
-/
def check_e86f86c458f6_7 : Rule := ⟨.includeIn "年度目标考核", "市、旗县区人民政府", "永久基本农田保护情况"⟩
theorem rule_e86f86c458f6_7 (e : Evidence) :
    review check_e86f86c458f6_7 e = .missing ↔ gap check_e86f86c458f6_7 e :=
  gap_iff check_e86f86c458f6_7 e
example : tests check_e86f86c458f6_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第十六条（节选）　市、旗县区人民政府应当建立永久基本农田保护激励机制，
建立或设立事项
-/
def check_e86f86c458f6_16 : Rule := ⟨.establish, "市、旗县区人民政府", "永久基本农田保护激励机制"⟩
theorem rule_e86f86c458f6_16 (e : Evidence) :
    review check_e86f86c458f6_16 e = .missing ↔ gap check_e86f86c458f6_16 e :=
  gap_iff check_e86f86c458f6_16 e
example : tests check_e86f86c458f6_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文节选
第七条（节选）　市和旗县区人民政府交通运输主管部门应当将违法超限超载运输行为纳入道路运输企业质量信誉考核和驾驶人诚信考核。
纳入或列入事项
-/
def check_9192bddd54e8_7 : Rule := ⟨.includeIn "道路运输企业质量信誉考核和驾驶人诚信考核", "市和旗县区人民政府交通运输主管部门", "违法超限超载运输行为"⟩
theorem rule_9192bddd54e8_7 (e : Evidence) :
    review check_9192bddd54e8_7 e = .missing ↔ gap check_9192bddd54e8_7 e :=
  gap_iff check_9192bddd54e8_7 e
example : tests check_9192bddd54e8_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文节选
第七条（节选）　市和旗县区爱卫会应当建立委员会会议、工作报告、重大事项协调、工作通报、社会监督等制度，
建立或设立事项
-/
def check_a9f5e7c9cad1_7 : Rule := ⟨.establish, "市和旗县区爱卫会", "委员会会议、工作报告、重大事项协调、工作通报、社会监督等制度"⟩
theorem rule_a9f5e7c9cad1_7 (e : Evidence) :
    review check_a9f5e7c9cad1_7 e = .missing ↔ gap check_a9f5e7c9cad1_7 e :=
  gap_iff check_a9f5e7c9cad1_7 e
example : tests check_a9f5e7c9cad1_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文节选
第二十条（节选）　市和旗县区爱卫会应当将病媒生物预防控制纳入爱卫会工作计划，
纳入或列入事项
-/
def check_a9f5e7c9cad1_20 : Rule := ⟨.includeIn "爱卫会工作计划", "市和旗县区爱卫会", "病媒生物预防控制"⟩
theorem rule_a9f5e7c9cad1_20 (e : Evidence) :
    review check_a9f5e7c9cad1_20 e = .missing ↔ gap check_a9f5e7c9cad1_20 e :=
  gap_iff check_a9f5e7c9cad1_20 e
example : tests check_a9f5e7c9cad1_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第二十一条（节选）　各级人民政府应当将科普场所、设施建设纳入城乡建设规划和基本建设计划，
纳入或列入事项
-/
def check_db1eac3e8e24_21 : Rule := ⟨.includeIn "城乡建设规划和基本建设计划", "各级人民政府", "科普场所、设施建设"⟩
theorem rule_db1eac3e8e24_21 (e : Evidence) :
    review check_db1eac3e8e24_21 e = .missing ↔ gap check_db1eac3e8e24_21 e :=
  gap_iff check_db1eac3e8e24_21 e
example : tests check_db1eac3e8e24_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第二十一条（节选）　将长城段落辟为参观游览区，应当编制相关长城段落利用规划和保护工作方案，
编制文件
-/
def check_ba4ec63e8bdc_21 : Rule := ⟨.compile, "将长城段落辟为参观游览区，", "相关长城段落利用规划和保护工作方案"⟩
theorem rule_ba4ec63e8bdc_21 (e : Evidence) :
    review check_ba4ec63e8bdc_21 e = .missing ↔ gap check_ba4ec63e8bdc_21 e :=
  gap_iff check_ba4ec63e8bdc_21 e
example : tests check_ba4ec63e8bdc_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第五条（节选）　市、旗县区人民政府对本行政区域内的饮用水水源的质量负责，应当将饮用水水源保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_bf934df222ff_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、旗县区人民政府对本行政区域内的饮用水水源的质量负责，", "饮用水水源保护"⟩
theorem rule_bf934df222ff_5 (e : Evidence) :
    review check_bf934df222ff_5 e = .missing ↔ gap check_bf934df222ff_5 e :=
  gap_iff check_bf934df222ff_5 e
example : tests check_bf934df222ff_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第二十五条（节选）　市和旗县区人民政府、包头稀土高新技术产业开发区管理机构应当制定饮用水安全突发事件应急预案，
制定文件
-/
def check_bf934df222ff_25 : Rule := ⟨.formulate, "市和旗县区人民政府、包头稀土高新技术产业开发区管理机构", "饮用水安全突发事件应急预案"⟩
theorem rule_bf934df222ff_25 (e : Evidence) :
    review check_bf934df222ff_25 e = .missing ↔ gap check_bf934df222ff_25 e :=
  gap_iff check_bf934df222ff_25 e
example : tests check_bf934df222ff_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
