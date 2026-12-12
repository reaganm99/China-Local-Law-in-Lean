import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文节选
第十二条（节选）　有关机关、组织应当根据代表团的要求，派人介绍有关情况。
依明示要求办理
-/
def check_8ec3d3110e81_12 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍有关情况"⟩
theorem rule_8ec3d3110e81_12 (e : Evidence) :
    review check_8ec3d3110e81_12 e = .missing ↔ gap check_8ec3d3110e81_12 e :=
  gap_iff check_8ec3d3110e81_12 e
example : tests check_8ec3d3110e81_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第九条（节选）　市、县、区人民政府住房和城乡建设管理部门应当根据停车设施专项规划，制定公共停车设施年度建设计划，
依明示要求办理
-/
def check_ee42c72bc1f9_9 : Rule := ⟨"市、县、区人民政府住房和城乡建设管理部门", .instruction, "根据停车设施专项规划", "制定公共停车设施年度建设计划"⟩
theorem rule_ee42c72bc1f9_9 (e : Evidence) :
    review check_ee42c72bc1f9_9 e = .missing ↔ gap check_ee42c72bc1f9_9 e :=
  gap_iff check_ee42c72bc1f9_9 e
example : tests check_ee42c72bc1f9_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文节选
第六条（节选）　市公共资源交易中心及其分中心是公共资源交易平台运行服务机构，应当按照场所服务标准，提供评标评审、验证、业务办理等交易服务。
依明示要求办理
-/
def check_394f4cc1c28f_6 : Rule := ⟨"市公共资源交易中心及其分中心是公共资源交易平台运行服务机构，", .instruction, "按照场所服务标准", "提供评标评审、验证、业务办理等交易服务"⟩
theorem rule_394f4cc1c28f_6 (e : Evidence) :
    review check_394f4cc1c28f_6 e = .missing ↔ gap check_394f4cc1c28f_6 e :=
  gap_iff check_394f4cc1c28f_6 e
example : tests check_394f4cc1c28f_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第十四条（节选）　市、县、区人民政府应当按照环境保护、资源节约与生产生活安全等要求，推动企业清洁生产。
依明示要求办理
-/
def check_d3ef94b8b963_14 : Rule := ⟨"市、县、区人民政府", .instruction, "按照环境保护、资源节约与生产生活安全等要求", "推动企业清洁生产"⟩
theorem rule_d3ef94b8b963_14 (e : Evidence) :
    review check_d3ef94b8b963_14 e = .missing ↔ gap check_d3ef94b8b963_14 e :=
  gap_iff check_d3ef94b8b963_14 e
example : tests check_d3ef94b8b963_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第四条（节选）　市、县区人民政府应当根据区域面积、人口数量、管理需要等状况，合理配置城市管理行政执法部门和有关行政管理部门的执法人员、协管人员，
根据实际情况办理
-/
def check_4f39c0c07268_4 : Rule := ⟨"市、县区人民政府", .circumstance, "根据区域面积、人口数量、管理需要等状况", "合理配置城市管理行政执法部门和有关行政管理部门的执法人员、协管人员"⟩
theorem rule_4f39c0c07268_4 (e : Evidence) :
    review check_4f39c0c07268_4 e = .missing ↔ gap check_4f39c0c07268_4 e :=
  gap_iff check_4f39c0c07268_4 e
example : tests check_4f39c0c07268_4 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第十条（节选）　市、县（区）人民政府应当根据城镇绿地系统规划，制定和实施城镇绿化建设方案，
依明示要求办理
-/
def check_28538618fb8a_10 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据城镇绿地系统规划", "制定和实施城镇绿化建设方案"⟩
theorem rule_28538618fb8a_10 (e : Evidence) :
    review check_28538618fb8a_10 e = .missing ↔ gap check_28538618fb8a_10 e :=
  gap_iff check_28538618fb8a_10 e
example : tests check_28538618fb8a_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第三十三条（节选）　政府投资建设的公园、广场等公共场所和设施的管理单位应当根据文明行为促进工作要求，建立道德名人园、文明模范墙、善行义举榜等，
依明示要求办理
-/
def check_21fdee3ac3dc_33 : Rule := ⟨"政府投资建设的公园、广场等公共场所和设施的管理单位", .instruction, "根据文明行为促进工作要求", "建立道德名人园、文明模范墙、善行义举榜等"⟩
theorem rule_21fdee3ac3dc_33 (e : Evidence) :
    review check_21fdee3ac3dc_33 e = .missing ↔ gap check_21fdee3ac3dc_33 e :=
  gap_iff check_21fdee3ac3dc_33 e
example : tests check_21fdee3ac3dc_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文节选
第二十六条（节选）　急救车辆到达医疗机构后，医疗机构应当按照首诊负责制原则，及时完成患者的交接，
依明示要求办理
-/
def check_58d3bbc0e1b1_26 : Rule := ⟨"急救车辆到达医疗机构后，医疗机构", .instruction, "按照首诊负责制原则", "及时完成患者的交接"⟩
theorem rule_58d3bbc0e1b1_26 (e : Evidence) :
    review check_58d3bbc0e1b1_26 e = .missing ↔ gap check_58d3bbc0e1b1_26 e :=
  gap_iff check_58d3bbc0e1b1_26 e
example : tests check_58d3bbc0e1b1_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
