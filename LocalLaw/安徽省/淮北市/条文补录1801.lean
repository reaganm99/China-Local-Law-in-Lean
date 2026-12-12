import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文节选
第十四条（节选）　有关机关、组织应当根据代表团的要求，派人介绍有关情况。
依明示要求办理
-/
def check_fd452a2f425b_14 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍有关情况"⟩
theorem rule_fd452a2f425b_14 (e : Evidence) :
    review check_fd452a2f425b_14 e = .missing ↔ gap check_fd452a2f425b_14 e :=
  gap_iff check_fd452a2f425b_14 e
example : tests check_fd452a2f425b_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第二十三条（节选）　推行工程建设项目分级分类审批，各级工程建设项目审批部门应当按照国家规定，分别制定审批流程图、审批事项、审批时限、申报材料清单。
依明示要求办理
-/
def check_10063d1d9c6d_23 : Rule := ⟨"推行工程建设项目分级分类审批，各级工程建设项目审批部门", .instruction, "按照国家规定", "分别制定审批流程图、审批事项、审批时限、申报材料清单"⟩
theorem rule_10063d1d9c6d_23 (e : Evidence) :
    review check_10063d1d9c6d_23 e = .missing ↔ gap check_10063d1d9c6d_23 e :=
  gap_iff check_10063d1d9c6d_23 e
example : tests check_10063d1d9c6d_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第六条（节选）　市、县（区）人民政府的有关部门和镇人民政府、街道办事处应当按照各自职责，协同做好城乡规划管理的相关工作。
依明示要求办理
-/
def check_8f1c9dab5d9a_6 : Rule := ⟨"市、县（区）人民政府的有关部门和镇人民政府、街道办事处", .instruction, "按照各自职责", "协同做好城乡规划管理的相关工作"⟩
theorem rule_8f1c9dab5d9a_6 (e : Evidence) :
    review check_8f1c9dab5d9a_6 e = .missing ↔ gap check_8f1c9dab5d9a_6 e :=
  gap_iff check_8f1c9dab5d9a_6 e
example : tests check_8f1c9dab5d9a_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第三十一条（节选）　公众聚集场所的电梯、使用年限超过十五年的电梯、故障频发且投诉较多的电梯和日常监督管理过程中发现问题较多的电梯，使用单位和维护保养单位应当根据电梯运行的实际状况，增加维护保养频次和维护保养项目。
根据实际情况办理
-/
def check_daae9d32e122_31 : Rule := ⟨"公众聚集场所的电梯、使用年限超过十五年的电梯、故障频发且投诉较多的电梯和日常监督管理过程中发现问题较多的电梯，使用单位和维护保养单位", .circumstance, "根据电梯运行的实际状况", "增加维护保养频次和维护保养项目"⟩
theorem rule_daae9d32e122_31 (e : Evidence) :
    review check_daae9d32e122_31 e = .missing ↔ gap check_daae9d32e122_31 e :=
  gap_iff check_daae9d32e122_31 e
example : tests check_daae9d32e122_31 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第七条（节选）　市、县（区）人民政府应当根据战略性新兴产业培育、高新技术产业发展和传统产业转型需求，组织实施先进高分子结构材料、铝基高端金属材料及汽车零部件、绿色食品、高端装备制造等优势产业重点领域的应用基础研究、关键核心技术研发、科技成果转化和重大技术改造活动，
根据实际情况办理
-/
def check_d14acd4ec34f_7 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据战略性新兴产业培育、高新技术产业发展和传统产业转型需求", "组织实施先进高分子结构材料、铝基高端金属材料及汽车零部件、绿色食品、高端装备制造等优势产业重点领域的应用基础研究、关键核心技术研发、科技成果转化和重大技术改造活动"⟩
theorem rule_d14acd4ec34f_7 (e : Evidence) :
    review check_d14acd4ec34f_7 e = .missing ↔ gap check_d14acd4ec34f_7 e :=
  gap_iff check_d14acd4ec34f_7 e
example : tests check_d14acd4ec34f_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
