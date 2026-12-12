import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《鹰潭市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3
原文节选
第十五条（节选）　市、区（市）人民政府有关部门应当按照有关规定，建立完善市场主体轻微违法经营行为免罚清单，
依明示要求办理
-/
def check_cb71a0211777_15 : Rule := ⟨"市、区（市）人民政府有关部门", .instruction, "按照有关规定", "建立完善市场主体轻微违法经营行为免罚清单"⟩
theorem rule_cb71a0211777_15 (e : Evidence) :
    review check_cb71a0211777_15 e = .missing ↔ gap check_cb71a0211777_15 e :=
  gap_iff check_cb71a0211777_15 e
example : tests check_cb71a0211777_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第十一条（节选）　鹰潭市、贵溪市人民政府应当按照法律、法规规定的程序和国家饮用水水源保护区划分技术规范的要求，提出信江饮用水水源保护区、准保护区的划定方案，
依明示要求办理
-/
def check_b61346a612a5_11 : Rule := ⟨"鹰潭市、贵溪市人民政府", .instruction, "按照法律、法规规定的程序和国家饮用水水源保护区划分技术规范的要求", "提出信江饮用水水源保护区、准保护区的划定方案"⟩
theorem rule_b61346a612a5_11 (e : Evidence) :
    review check_b61346a612a5_11 e = .missing ↔ gap check_b61346a612a5_11 e :=
  gap_iff check_b61346a612a5_11 e
example : tests check_b61346a612a5_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文节选
第十八条（节选）　市、区（市）人民政府有关部门应当按照重点治理工作方案要求，建立健全执法协作和联动机制，
依明示要求办理
-/
def check_5847a1d72e0f_18 : Rule := ⟨"市、区（市）人民政府有关部门", .instruction, "按照重点治理工作方案要求", "建立健全执法协作和联动机制"⟩
theorem rule_5847a1d72e0f_18 (e : Evidence) :
    review check_5847a1d72e0f_18 e = .missing ↔ gap check_5847a1d72e0f_18 e :=
  gap_iff check_5847a1d72e0f_18 e
example : tests check_5847a1d72e0f_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文节选
第十六条（节选）　市、区（市）人民政府农业农村主管部门和市场监督管理部门应当按照各自职责，定期开展农产品质量安全风险监测、风险评估，
依明示要求办理
-/
def check_b9c1d544fdb0_16 : Rule := ⟨"市、区（市）人民政府农业农村主管部门和市场监督管理部门", .instruction, "按照各自职责", "定期开展农产品质量安全风险监测、风险评估"⟩
theorem rule_b9c1d544fdb0_16 (e : Evidence) :
    review check_b9c1d544fdb0_16 e = .missing ↔ gap check_b9c1d544fdb0_16 e :=
  gap_iff check_b9c1d544fdb0_16 e
example : tests check_b9c1d544fdb0_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
