import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第六条（节选）　市自然资源部门依据国土空间规划会同市住建、林草、生态环境、民政等部门，组织编制中心城区山体保护专项规划，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_3672ba66ac04_6 : Rule := ⟨"市自然资源部门依据国土空间规划会同市住建、林草、生态环境、民政等部门，组织编制中心城区山体保护专项规划，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_3672ba66ac04_6 (e : Evidence) : review check_3672ba66ac04_6 e = .met ↔ inOrder check_3672ba66ac04_6 e :=
  ordered_iff check_3672ba66ac04_6 e
example : tests check_3672ba66ac04_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第九条（节选）　确需开采地下水源的，由市、自治县人民政府供水行政主管部门依照相关法规的规定提出方案，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_2e50890532d3_9 : Rule := ⟨"确需开采地下水源的，由市、自治县人民政府供水行政主管部门依照相关法规的规定提出方案，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_2e50890532d3_9 (e : Evidence) : review check_2e50890532d3_9 e = .met ↔ inOrder check_2e50890532d3_9 e :=
  ordered_iff check_2e50890532d3_9 e
example : tests check_2e50890532d3_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
