import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第九条（节选）　市、区人民政府应当根据城乡建设需要和国家、省相关标准、规范等要求，组织编制城乡建设用地竖向规划，
依明示要求办理
-/
def check_e953b6735b21_9 : Rule := ⟨"市、区人民政府", .instruction, "根据城乡建设需要和国家、省相关标准、规范等要求", "组织编制城乡建设用地竖向规划"⟩
theorem rule_e953b6735b21_9 (e : Evidence) :
    review check_e953b6735b21_9 e = .missing ↔ gap check_e953b6735b21_9 e :=
  gap_iff check_e953b6735b21_9 e
example : tests check_e953b6735b21_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第三十条（节选）　市、区人民政府有关部门应当按照职责分工，优化物流营商环境，
依明示要求办理
-/
def check_f56d63836b01_30 : Rule := ⟨"市、区人民政府有关部门", .instruction, "按照职责分工", "优化物流营商环境"⟩
theorem rule_f56d63836b01_30 (e : Evidence) :
    review check_f56d63836b01_30 e = .missing ↔ gap check_f56d63836b01_30 e :=
  gap_iff check_f56d63836b01_30 e
example : tests check_f56d63836b01_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
