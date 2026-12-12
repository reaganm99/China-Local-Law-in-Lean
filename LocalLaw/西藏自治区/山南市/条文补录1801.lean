import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文节选
第五条（节选）　市、县（区）人民政府应当按照属地管理原则，统筹城乡社区治理工作，
依明示要求办理
-/
def check_22bdd2e2cd33_5 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照属地管理原则", "统筹城乡社区治理工作"⟩
theorem rule_22bdd2e2cd33_5 (e : Evidence) :
    review check_22bdd2e2cd33_5 e = .missing ↔ gap check_22bdd2e2cd33_5 e :=
  gap_iff check_22bdd2e2cd33_5 e
example : tests check_22bdd2e2cd33_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第六条（节选）　单位和有劳动能力的适龄公民应当按照国家有关规定，履行植树的义务。
依明示要求办理
-/
def check_97f37fe3d4c7_6 : Rule := ⟨"单位和有劳动能力的适龄公民", .instruction, "按照国家有关规定", "履行植树的义务"⟩
theorem rule_97f37fe3d4c7_6 (e : Evidence) :
    review check_97f37fe3d4c7_6 e = .missing ↔ gap check_97f37fe3d4c7_6 e :=
  gap_iff check_97f37fe3d4c7_6 e
example : tests check_97f37fe3d4c7_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第十二条（节选）　市、县（区）人民政府应当按照防沙治沙规划，组织有关部门、单位和个人，
依明示要求办理
-/
def check_97f37fe3d4c7_12 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照防沙治沙规划", "组织有关部门、单位和个人"⟩
theorem rule_97f37fe3d4c7_12 (e : Evidence) :
    review check_97f37fe3d4c7_12 e = .missing ↔ gap check_97f37fe3d4c7_12 e :=
  gap_iff check_97f37fe3d4c7_12 e
example : tests check_97f37fe3d4c7_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第五条（节选）　市、县（区、市）人民政府应当根据促进文化旅游融合发展工作需要，加大投入力度，
根据实际情况办理
-/
def check_1e7beb315855_5 : Rule := ⟨"市、县（区、市）人民政府", .circumstance, "根据促进文化旅游融合发展工作需要", "加大投入力度"⟩
theorem rule_1e7beb315855_5 (e : Evidence) :
    review check_1e7beb315855_5 e = .missing ↔ gap check_1e7beb315855_5 e :=
  gap_iff check_1e7beb315855_5 e
example : tests check_1e7beb315855_5 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第九条（节选）　市、县（区、市）人民政府应当按照国民经济和社会发展规划的要求，组织编制文化旅游发展规划；
依明示要求办理
-/
def check_1e7beb315855_9 : Rule := ⟨"市、县（区、市）人民政府", .instruction, "按照国民经济和社会发展规划的要求", "组织编制文化旅游发展规划"⟩
theorem rule_1e7beb315855_9 (e : Evidence) :
    review check_1e7beb315855_9 e = .missing ↔ gap check_1e7beb315855_9 e :=
  gap_iff check_1e7beb315855_9 e
example : tests check_1e7beb315855_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第十七条（节选）　市、县（区）人民政府应当根据红色文化资源保护需要以及周围环境的历史和现实情况，编制红色文化资源保护规划，
根据实际情况办理
-/
def check_5b6f965d9a34_17 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据红色文化资源保护需要以及周围环境的历史和现实情况", "编制红色文化资源保护规划"⟩
theorem rule_5b6f965d9a34_17 (e : Evidence) :
    review check_5b6f965d9a34_17 e = .missing ↔ gap check_5b6f965d9a34_17 e :=
  gap_iff check_5b6f965d9a34_17 e
example : tests check_5b6f965d9a34_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
