import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第四十七条（节选）　市、县（区）人民政府自然资源部门应当根据城市居住人口密度、流动人口数量或公共场所等特定区域的需要，制定公共厕所建设规划。
根据实际情况办理
-/
def check_76ff025e8a28_47 : Rule := ⟨"市、县（区）人民政府自然资源部门", .circumstance, "根据城市居住人口密度、流动人口数量或公共场所等特定区域的需要", "制定公共厕所建设规划"⟩
theorem rule_76ff025e8a28_47 (e : Evidence) :
    review check_76ff025e8a28_47 e = .missing ↔ gap check_76ff025e8a28_47 e :=
  gap_iff check_76ff025e8a28_47 e
example : tests check_76ff025e8a28_47 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第十五条（节选）　市、县区人民政府应当根据红色革命遗址遗迹的保护需要编制保护规划，划定不可移动红色革命遗址遗迹的保护范围并予以公布。
依明示要求办理
-/
def check_51abef99a56e_15 : Rule := ⟨"市、县区人民政府", .instruction, "根据红色革命遗址遗迹的保护需要编制保护规划", "划定不可移动红色革命遗址遗迹的保护范围并予以公布"⟩
theorem rule_51abef99a56e_15 (e : Evidence) :
    review check_51abef99a56e_15 e = .missing ↔ gap check_51abef99a56e_15 e :=
  gap_iff check_51abef99a56e_15 e
example : tests check_51abef99a56e_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
