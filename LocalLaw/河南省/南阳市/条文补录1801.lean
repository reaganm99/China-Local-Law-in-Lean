import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第九条（节选）　中小学校、幼儿园规划建设应当按照国家和省有关规定，科学确定服务半径、建设数量、用地面积、规模、班额等各项指标体系。
依明示要求办理
-/
def check_190ef75e96d2_9 : Rule := ⟨"中小学校、幼儿园规划建设", .instruction, "按照国家和省有关规定", "科学确定服务半径、建设数量、用地面积、规模、班额等各项指标体系"⟩
theorem rule_190ef75e96d2_9 (e : Evidence) :
    review check_190ef75e96d2_9 e = .missing ↔ gap check_190ef75e96d2_9 e :=
  gap_iff check_190ef75e96d2_9 e
example : tests check_190ef75e96d2_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第十三条（节选）　市、县（市）、区人民政府应当按照河湖管理权限，依法划定管理范围，
依明示要求办理
-/
def check_3ecf2e2ebba4_13 : Rule := ⟨"市、县（市）、区人民政府", .instruction, "按照河湖管理权限", "依法划定管理范围"⟩
theorem rule_3ecf2e2ebba4_13 (e : Evidence) :
    review check_3ecf2e2ebba4_13 e = .missing ↔ gap check_3ecf2e2ebba4_13 e :=
  gap_iff check_3ecf2e2ebba4_13 e
example : tests check_3ecf2e2ebba4_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当根据本行政区域生态旅游资源实际情况，推进生态旅游项目建设，
根据实际情况办理
-/
def check_1626f539fee1_44 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据本行政区域生态旅游资源实际情况", "推进生态旅游项目建设"⟩
theorem rule_1626f539fee1_44 (e : Evidence) :
    review check_1626f539fee1_44 e = .missing ↔ gap check_1626f539fee1_44 e :=
  gap_iff check_1626f539fee1_44 e
example : tests check_1626f539fee1_44 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
