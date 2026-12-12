import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第十三条（节选）　城镇绿地建设，应当按照国家和地方的绿地系统规划建设标准，加强森林公园、地质公园、湿地公园、社区公园、游园等各类公园绿地建设。
依明示要求办理
-/
def check_f5f96acfdd47_13 : Rule := ⟨"城镇绿地建设，", .instruction, "按照国家和地方的绿地系统规划建设标准", "加强森林公园、地质公园、湿地公园、社区公园、游园等各类公园绿地建设"⟩
theorem rule_f5f96acfdd47_13 (e : Evidence) :
    review check_f5f96acfdd47_13 e = .missing ↔ gap check_f5f96acfdd47_13 e :=
  gap_iff check_f5f96acfdd47_13 e
example : tests check_f5f96acfdd47_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第七条（节选）　乡级人民政府应当根据上一级国土空间规划，组织编制村寨规划。
依明示要求办理
-/
def check_e20c5a812fd7_7 : Rule := ⟨"乡级人民政府", .instruction, "根据上一级国土空间规划", "组织编制村寨规划"⟩
theorem rule_e20c5a812fd7_7 (e : Evidence) :
    review check_e20c5a812fd7_7 e = .missing ↔ gap check_e20c5a812fd7_7 e :=
  gap_iff check_e20c5a812fd7_7 e
example : tests check_e20c5a812fd7_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
