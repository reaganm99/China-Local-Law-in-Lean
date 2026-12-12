import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第二十八条（节选）　会议期间，市人大财政经济委员会应当根据市人大代表的审议意见，提出关于上一年度国民经济和社会发展计划执行情况及本年度计划草案的审查结果报告、全市和市级预算执行情况及本年度全市和市级预算草案的审查结果报告，
根据实际情况办理
-/
def check_f5f90def05f0_28 : Rule := ⟨"会议期间，市人大财政经济委员会", .circumstance, "根据市人大代表的审议意见", "提出关于上一年度国民经济和社会发展计划执行情况及本年度计划草案的审查结果报告、全市和市级预算执行情况及本年度全市和市级预算草案的审查结果报告"⟩
theorem rule_f5f90def05f0_28 (e : Evidence) :
    review check_f5f90def05f0_28 e = .missing ↔ gap check_f5f90def05f0_28 e :=
  gap_iff check_f5f90def05f0_28 e
example : tests check_f5f90def05f0_28 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第十一条（节选）　热电联产热源生产企业应当按照以热定电的原则，合理制定供热期热电联产机组的电力生产、供应计划，
依明示要求办理
-/
def check_2e87e7ba3a0c_11 : Rule := ⟨"热电联产热源生产企业", .instruction, "按照以热定电的原则", "合理制定供热期热电联产机组的电力生产、供应计划"⟩
theorem rule_2e87e7ba3a0c_11 (e : Evidence) :
    review check_2e87e7ba3a0c_11 e = .missing ↔ gap check_2e87e7ba3a0c_11 e :=
  gap_iff check_2e87e7ba3a0c_11 e
example : tests check_2e87e7ba3a0c_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第四十九条（节选）　市、区人民政府应当按照国家有关规定，组织有关部门制定供热突发事件应急预案。
依明示要求办理
-/
def check_2e87e7ba3a0c_49 : Rule := ⟨"市、区人民政府", .instruction, "按照国家有关规定", "组织有关部门制定供热突发事件应急预案"⟩
theorem rule_2e87e7ba3a0c_49 (e : Evidence) :
    review check_2e87e7ba3a0c_49 e = .missing ↔ gap check_2e87e7ba3a0c_49 e :=
  gap_iff check_2e87e7ba3a0c_49 e
example : tests check_2e87e7ba3a0c_49 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第八条（节选）　市市政设施、市城市管理行政主管部门应当根据城市总体规划和市政设施各专项规划，制定市政设施建设中长期规划和年度计划，
依明示要求办理
-/
def check_0ecadfda04d0_8 : Rule := ⟨"市市政设施、市城市管理行政主管部门", .instruction, "根据城市总体规划和市政设施各专项规划", "制定市政设施建设中长期规划和年度计划"⟩
theorem rule_0ecadfda04d0_8 (e : Evidence) :
    review check_0ecadfda04d0_8 e = .missing ↔ gap check_0ecadfda04d0_8 e :=
  gap_iff check_0ecadfda04d0_8 e
example : tests check_0ecadfda04d0_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第五条（节选）　财政、畜牧、国土资源、农业、水利、交通等部门应当按照职责分工，配合做好森林资源管理工作。
依明示要求办理
-/
def check_ccb04b3dc651_5 : Rule := ⟨"财政、畜牧、国土资源、农业、水利、交通等部门", .instruction, "按照职责分工", "配合做好森林资源管理工作"⟩
theorem rule_ccb04b3dc651_5 (e : Evidence) :
    review check_ccb04b3dc651_5 e = .missing ↔ gap check_ccb04b3dc651_5 e :=
  gap_iff check_ccb04b3dc651_5 e
example : tests check_ccb04b3dc651_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第十八条（节选）　国有林业经营单位，应当根据林业长远规划，编制森林经营方案，
依明示要求办理
-/
def check_ccb04b3dc651_18 : Rule := ⟨"国有林业经营单位，", .instruction, "根据林业长远规划", "编制森林经营方案"⟩
theorem rule_ccb04b3dc651_18 (e : Evidence) :
    review check_ccb04b3dc651_18 e = .missing ↔ gap check_ccb04b3dc651_18 e :=
  gap_iff check_ccb04b3dc651_18 e
example : tests check_ccb04b3dc651_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第七条（节选）　市、县（市）气象主管机构应当根据气象灾害防御规划，编制气象灾害监测、气象灾害信息分析加工处理、气象灾害预报发布、人工影响天气指挥及作业、雷电灾害防御等系统和预警标识设施的建设规划，
依明示要求办理
-/
def check_bc61d3ffe012_7 : Rule := ⟨"市、县（市）气象主管机构", .instruction, "根据气象灾害防御规划", "编制气象灾害监测、气象灾害信息分析加工处理、气象灾害预报发布、人工影响天气指挥及作业、雷电灾害防御等系统和预警标识设施的建设规划"⟩
theorem rule_bc61d3ffe012_7 (e : Evidence) :
    review check_bc61d3ffe012_7 e = .missing ↔ gap check_bc61d3ffe012_7 e :=
  gap_iff check_bc61d3ffe012_7 e
example : tests check_bc61d3ffe012_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
