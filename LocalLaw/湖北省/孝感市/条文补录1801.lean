import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当按照财政事权和支出责任划分原则，合理安排农村公路养护资金，
依明示要求办理
-/
def check_755d4a1cd18f_29 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照财政事权和支出责任划分原则", "合理安排农村公路养护资金"⟩
theorem rule_755d4a1cd18f_29 (e : Evidence) :
    review check_755d4a1cd18f_29 e = .missing ↔ gap check_755d4a1cd18f_29 e :=
  gap_iff check_755d4a1cd18f_29 e
example : tests check_755d4a1cd18f_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第二十七条（节选）　集贸市场经营、管理单位应当按照市场规范化管理的要求，做好市场内部的区域划分、环境卫生、车辆停放、消防安全等管理服务工作，
依明示要求办理
-/
def check_43dd72750018_27 : Rule := ⟨"集贸市场经营、管理单位", .instruction, "按照市场规范化管理的要求", "做好市场内部的区域划分、环境卫生、车辆停放、消防安全等管理服务工作"⟩
theorem rule_43dd72750018_27 (e : Evidence) :
    review check_43dd72750018_27 e = .missing ↔ gap check_43dd72750018_27 e :=
  gap_iff check_43dd72750018_27 e
example : tests check_43dd72750018_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第三十一条（节选）　生活垃圾应当按照减量化、资源化、无害化管理的要求，逐步实行分类投放、收集、运输和处理。
依明示要求办理
-/
def check_43dd72750018_31 : Rule := ⟨"生活垃圾", .instruction, "按照减量化、资源化、无害化管理的要求", "逐步实行分类投放、收集、运输和处理"⟩
theorem rule_43dd72750018_31 (e : Evidence) :
    review check_43dd72750018_31 e = .missing ↔ gap check_43dd72750018_31 e :=
  gap_iff check_43dd72750018_31 e
example : tests check_43dd72750018_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第十五条（节选）　市、县（市、区）人民政府应当按照国家有关规定在府澴河流域组织实施水资源刚性约束制度，加强流域水资源统一调度管理，
依明示要求办理
-/
def check_8876d6ab3c17_15 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照国家有关规定在府澴河流域组织实施水资源刚性约束制度", "加强流域水资源统一调度管理"⟩
theorem rule_8876d6ab3c17_15 (e : Evidence) :
    review check_8876d6ab3c17_15 e = .missing ↔ gap check_8876d6ab3c17_15 e :=
  gap_iff check_8876d6ab3c17_15 e
example : tests check_8876d6ab3c17_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当根据城乡污水收集与处理专项规划，加强污水集中处理设施及配套管网建设和改造，
依明示要求办理
-/
def check_8876d6ab3c17_28 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据城乡污水收集与处理专项规划", "加强污水集中处理设施及配套管网建设和改造"⟩
theorem rule_8876d6ab3c17_28 (e : Evidence) :
    review check_8876d6ab3c17_28 e = .missing ↔ gap check_8876d6ab3c17_28 e :=
  gap_iff check_8876d6ab3c17_28 e
example : tests check_8876d6ab3c17_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第六条（节选）　国家机关、人民团体、企业事业单位、社会组织和个人应当结合自身实际，积极支持、参与文明行为促进工作。
结合特定情况办理
-/
def check_f8042fac423a_6 : Rule := ⟨"国家机关、人民团体、企业事业单位、社会组织和个人", .consider, "结合自身实际", "积极支持、参与文明行为促进工作"⟩
theorem rule_f8042fac423a_6 (e : Evidence) :
    review check_f8042fac423a_6 e = .missing ↔ gap check_f8042fac423a_6 e :=
  gap_iff check_f8042fac423a_6 e
example : tests check_f8042fac423a_6 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第二十六条（节选）　加装电梯的使用管理、维护保养、改造维修、检验检测、安全监督管理等责任主体，应当依照有关法律、法规的规定，保障电梯功能正常和使用安全。
依明示要求办理
-/
def check_20238084f8b0_26 : Rule := ⟨"加装电梯的使用管理、维护保养、改造维修、检验检测、安全监督管理等责任主体，", .instruction, "依照有关法律、法规的规定", "保障电梯功能正常和使用安全"⟩
theorem rule_20238084f8b0_26 (e : Evidence) :
    review check_20238084f8b0_26 e = .missing ↔ gap check_20238084f8b0_26 e :=
  gap_iff check_20238084f8b0_26 e
example : tests check_20238084f8b0_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第十条（节选）　市、县（市、区）人民政府应当按照国家和省有关规定，规划建设本区域的饮用水备用水源和完备的供水系统，
依明示要求办理
-/
def check_0e4efea901d2_10 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照国家和省有关规定", "规划建设本区域的饮用水备用水源和完备的供水系统"⟩
theorem rule_0e4efea901d2_10 (e : Evidence) :
    review check_0e4efea901d2_10 e = .missing ↔ gap check_0e4efea901d2_10 e :=
  gap_iff check_0e4efea901d2_10 e
example : tests check_0e4efea901d2_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第十一条（节选）　对饮用水水源地应当按照国家有关技术规范要求，划定一定范围的水域、陆域作为饮用水水源保护区。
依明示要求办理
-/
def check_0e4efea901d2_11 : Rule := ⟨"对饮用水水源地", .instruction, "按照国家有关技术规范要求", "划定一定范围的水域、陆域作为饮用水水源保护区"⟩
theorem rule_0e4efea901d2_11 (e : Evidence) :
    review check_0e4efea901d2_11 e = .missing ↔ gap check_0e4efea901d2_11 e :=
  gap_iff check_0e4efea901d2_11 e
example : tests check_0e4efea901d2_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
