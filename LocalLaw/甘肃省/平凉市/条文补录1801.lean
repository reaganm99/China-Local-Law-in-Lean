import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第二十六条（节选）　市、县（市、区）人民政府住房和城乡建设部门应当按照国家有关规定，加强对海绵城市建设项目的建设、勘察、设计、施工、监理、施工图审查等单位和相关从业人员的信用监管。
依明示要求办理
-/
def check_472b7fc01d59_26 : Rule := ⟨"市、县（市、区）人民政府住房和城乡建设部门", .instruction, "按照国家有关规定", "加强对海绵城市建设项目的建设、勘察、设计、施工、监理、施工图审查等单位和相关从业人员的信用监管"⟩
theorem rule_472b7fc01d59_26 (e : Evidence) :
    review check_472b7fc01d59_26 e = .missing ↔ gap check_472b7fc01d59_26 e :=
  gap_iff check_472b7fc01d59_26 e
example : tests check_472b7fc01d59_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
