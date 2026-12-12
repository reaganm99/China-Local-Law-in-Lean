import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文节选
第六条（节选）　莲都区人民政府及其有关部门、乡（镇）人民政府、街道办事处应当按照属地管理原则，做好本辖区内涉及南明湖的建设、保护、管理和利用工作。
依明示要求办理
-/
def check_2e6147f04e90_6 : Rule := ⟨"莲都区人民政府及其有关部门、乡（镇）人民政府、街道办事处", .instruction, "按照属地管理原则", "做好本辖区内涉及南明湖的建设、保护、管理和利用工作"⟩
theorem rule_2e6147f04e90_6 (e : Evidence) :
    review check_2e6147f04e90_6 e = .missing ↔ gap check_2e6147f04e90_6 e :=
  gap_iff check_2e6147f04e90_6 e
example : tests check_2e6147f04e90_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第二十条（节选）　市、县（市、区）人民政府应当根据需要，统筹安排农村饮用水工程维修养护资金，
根据实际情况办理
-/
def check_e73df4ca2105_20 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据需要", "统筹安排农村饮用水工程维修养护资金"⟩
theorem rule_e73df4ca2105_20 (e : Evidence) :
    review check_e73df4ca2105_20 e = .missing ↔ gap check_e73df4ca2105_20 e :=
  gap_iff check_e73df4ca2105_20 e
example : tests check_e73df4ca2105_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
