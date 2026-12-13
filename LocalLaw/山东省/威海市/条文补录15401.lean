import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第十三条（节选）　下列区域应当划定为严格保护区域：（一）优质沙滩；（二）典型地质地貌景观；（三）海滨风景名胜区的核心景区；（四）重要滨海湿地和候鸟栖息地、越冬地；（五）自然保护区和海洋特别保护区；（六）沿海防护林带；（七）领海基点海岛保护范围；（八）其他自然形态保持完好、生态功能与资源价值显著的区域。
连续编号分项核对·列举事项的分项归属
-/
def check_329ec2c4b1d8_13 : Rule :=
  ⟨"下列区域应当划定为严格保护区域：", .candidate, ["优质沙滩", "典型地质地貌景观", "海滨风景名胜区的核心景区", "重要滨海湿地和候鸟栖息地、越冬地", "自然保护区和海洋特别保护区", "沿海防护林带", "领海基点海岛保护范围", "其他自然形态保持完好、生态功能与资源价值显著的区域"]⟩
theorem rule_329ec2c4b1d8_13 (e : Evidence) :
    confirmed check_329ec2c4b1d8_13 e = true ↔ e.sameCase = true ∧ e.common check_329ec2c4b1d8_13.head = .yes ∧
      (∃ s ∈ check_329ec2c4b1d8_13.items, matched check_329ec2c4b1d8_13 e s = true) ∧
      (requiresAll check_329ec2c4b1d8_13.mode = true → ∀ s ∈ check_329ec2c4b1d8_13.items, accounted check_329ec2c4b1d8_13 e s = true) :=
  confirmed_iff check_329ec2c4b1d8_13 e
set_option maxRecDepth 4096 in
example : tests check_329ec2c4b1d8_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
