import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第二十七条（节选）　违反本条例，有下列情形之一的，由自然资源主管部门按照以下规定予以处罚：（一）未取得采矿许可证擅自开采硒矿的，责令停止违法行为，没收直接用于违法开采的工具、设备以及违法采出的矿产品，并处违法采出的矿产品市场价值三倍以上五倍以下的罚款；没有采出矿产品或者违法采出的矿产品市场价值不足十万元的，并处十万元以上一百万元以下的罚款；拒不停止违法行为的，可以责令停业整顿；（二）在硒资源保护区擅自开山、采石、挖砂、取土的，责令停止违法行为，限期恢复原状或采取其他补救措施，没收违法所得，并处一千元以上一万元以下的罚款；（三）擅自移动、破坏硒资源保护区界标及其他设施设备的，责令限期恢复原状或采取其他补救措施，并可以根据不同情节处以五百元以上五千元以下的罚款。
连续编号分项核对·择一事由的触发
-/
def check_8aceb647e993_27 : Rule :=
  ⟨"违反本条例，有下列情形之一的，由自然资源主管部门按照以下规定予以处罚：", .reason, ["未取得采矿许可证擅自开采硒矿的，责令停止违法行为，没收直接用于违法开采的工具、设备以及违法采出的矿产品，并处违法采出的矿产品市场价值三倍以上五倍以下的罚款；没有采出矿产品或者违法采出的矿产品市场价值不足十万元的，并处十万元以上一百万元以下的罚款；拒不停止违法行为的，可以责令停业整顿", "在硒资源保护区擅自开山、采石、挖砂、取土的，责令停止违法行为，限期恢复原状或采取其他补救措施，没收违法所得，并处一千元以上一万元以下的罚款", "擅自移动、破坏硒资源保护区界标及其他设施设备的，责令限期恢复原状或采取其他补救措施，并可以根据不同情节处以五百元以上五千元以下的罚款"]⟩
theorem rule_8aceb647e993_27 (e : Evidence) :
    confirmed check_8aceb647e993_27 e = true ↔ e.sameCase = true ∧ e.common check_8aceb647e993_27.head = .yes ∧
      (∃ s ∈ check_8aceb647e993_27.items, matched check_8aceb647e993_27 e s = true) ∧
      (requiresAll check_8aceb647e993_27.mode = true → ∀ s ∈ check_8aceb647e993_27.items, accounted check_8aceb647e993_27 e s = true) :=
  confirmed_iff check_8aceb647e993_27 e
set_option maxRecDepth 4096 in
example : tests check_8aceb647e993_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
