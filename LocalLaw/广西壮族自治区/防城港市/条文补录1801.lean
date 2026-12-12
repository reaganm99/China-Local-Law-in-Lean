import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第十三条（节选）　市、县（市、区）人民政府有关部门应当按照国家和自治区有关规定，优化工程建设项目审批流程，
依明示要求办理
-/
def check_cad716ad2233_13 : Rule := ⟨"市、县（市、区）人民政府有关部门", .instruction, "按照国家和自治区有关规定", "优化工程建设项目审批流程"⟩
theorem rule_cad716ad2233_13 (e : Evidence) :
    review check_cad716ad2233_13 e = .missing ↔ gap check_cad716ad2233_13 e :=
  gap_iff check_cad716ad2233_13 e
example : tests check_cad716ad2233_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第十五条（节选）　交通运输主管部门应当根据公共汽车客运发展规划、城乡发展和旅游发展实际需要，适时组织客流量调查和客运线路普查，
根据实际情况办理
-/
def check_3ef4a50c3a1c_15 : Rule := ⟨"交通运输主管部门", .circumstance, "根据公共汽车客运发展规划、城乡发展和旅游发展实际需要", "适时组织客流量调查和客运线路普查"⟩
theorem rule_3ef4a50c3a1c_15 (e : Evidence) :
    review check_3ef4a50c3a1c_15 e = .missing ↔ gap check_3ef4a50c3a1c_15 e :=
  gap_iff check_3ef4a50c3a1c_15 e
example : tests check_3ef4a50c3a1c_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
