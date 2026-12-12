import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《惠州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
原文节选
第十八条（节选）　市、县（区）人民政府应当根据暴雨发展趋势和预警响应的需要，组织有关部门、单位和专家等进行会商研判，
根据实际情况办理
-/
def check_827649f3ef20_18 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据暴雨发展趋势和预警响应的需要", "组织有关部门、单位和专家等进行会商研判"⟩
theorem rule_827649f3ef20_18 (e : Evidence) :
    review check_827649f3ef20_18 e = .missing ↔ gap check_827649f3ef20_18 e :=
  gap_iff check_827649f3ef20_18 e
example : tests check_827649f3ef20_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
