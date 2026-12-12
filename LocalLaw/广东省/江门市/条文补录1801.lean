import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《江门市市区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8
原文节选
第二十一条（节选）　市、区人民政府应当按照管辖权限，开展市区山体保护规划范围内既有建设情况的调查和建档工作，
依明示要求办理
-/
def check_9579775e6cac_21 : Rule := ⟨"市、区人民政府", .instruction, "按照管辖权限", "开展市区山体保护规划范围内既有建设情况的调查和建档工作"⟩
theorem rule_9579775e6cac_21 (e : Evidence) :
    review check_9579775e6cac_21 e = .missing ↔ gap check_9579775e6cac_21 e :=
  gap_iff check_9579775e6cac_21 e
example : tests check_9579775e6cac_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第四十三条（节选）　工会、共青团、妇联、残联等群团组织应当根据各自章程规定，发挥自身优势，
依明示要求办理
-/
def check_a3288ac936e8_43 : Rule := ⟨"工会、共青团、妇联、残联等群团组织", .instruction, "根据各自章程规定", "发挥自身优势"⟩
theorem rule_a3288ac936e8_43 (e : Evidence) :
    review check_a3288ac936e8_43 e = .missing ↔ gap check_a3288ac936e8_43 e :=
  gap_iff check_a3288ac936e8_43 e
example : tests check_a3288ac936e8_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文节选
第十四条（节选）　市、县（市、区）人民政府及有关部门应当结合电动自行车通行特征与道路实际状况，科学规划建设非机动车道，
结合特定情况办理
-/
def check_0ad1a04685be_14 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .consider, "结合电动自行车通行特征与道路实际状况", "科学规划建设非机动车道"⟩
theorem rule_0ad1a04685be_14 (e : Evidence) :
    review check_0ad1a04685be_14 e = .missing ↔ gap check_0ad1a04685be_14 e :=
  gap_iff check_0ad1a04685be_14 e
example : tests check_0ad1a04685be_14 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
