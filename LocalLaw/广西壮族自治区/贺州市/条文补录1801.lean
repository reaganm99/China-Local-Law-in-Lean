import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文节选
第十一条（节选）　市、县（区）人民政府应当根据碳酸钙产业发展的需要，加强对交通运输基础设施的规划和建设，
根据实际情况办理
-/
def check_611785c54e3e_11 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据碳酸钙产业发展的需要", "加强对交通运输基础设施的规划和建设"⟩
theorem rule_611785c54e3e_11 (e : Evidence) :
    review check_611785c54e3e_11 e = .missing ↔ gap check_611785c54e3e_11 e :=
  gap_iff check_611785c54e3e_11 e
example : tests check_611785c54e3e_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第十一条（节选）　市、县（区）人民政府应当根据法律、法规和自治区有关规定，划定本行政区域的秸秆禁烧区，
依明示要求办理
-/
def check_40c11a770837_11 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据法律、法规和自治区有关规定", "划定本行政区域的秸秆禁烧区"⟩
theorem rule_40c11a770837_11 (e : Evidence) :
    review check_40c11a770837_11 e = .missing ↔ gap check_40c11a770837_11 e :=
  gap_iff check_40c11a770837_11 e
example : tests check_40c11a770837_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
