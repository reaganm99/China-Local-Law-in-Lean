import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第十八条（节选）　驾驶电动摩托车上道路行驶，应当遵守下列规定:（一）城市道路同一方向设有两条以上车道的，在最右侧车道右侧行驶；在城市其他道路或者农村道路的，靠道路右侧行驶；（二）按照交通标志、标线进行转弯或者掉头；（三）在有交通信号灯的路段，按照交通信号灯行驶；在没有交通信号灯的路段或者农村道路，确认安全后通行；（四）行经人行横道或者在没有人行道的道路行驶时，主动避让行人；（五）不得在人行道、步行街等禁止通行的区域行驶；（六）在规定的通行路段和时间内行驶;（七）在规定位置悬挂号牌或者通行标识，保持车辆整洁；（八）与相邻行驶的车辆保持安全距离；（九）法律、法规规定的其他情形。
逐项要求的履行记录
-/
def check_a1ac5bac45f4_18 : Rule :=
  ⟨"驾驶电动摩托车上道路行驶，应当遵守下列规定:", .duty, ["城市道路同一方向设有两条以上车道的，在最右侧车道右侧行驶；在城市其他道路或者农村道路的，靠道路右侧行驶", "按照交通标志、标线进行转弯或者掉头", "在有交通信号灯的路段，按照交通信号灯行驶；在没有交通信号灯的路段或者农村道路，确认安全后通行", "行经人行横道或者在没有人行道的道路行驶时，主动避让行人", "不得在人行道、步行街等禁止通行的区域行驶", "在规定的通行路段和时间内行驶", "在规定位置悬挂号牌或者通行标识，保持车辆整洁", "与相邻行驶的车辆保持安全距离", "法律、法规规定的其他情形"]⟩
theorem rule_a1ac5bac45f4_18 (e : Evidence) :
    confirmed check_a1ac5bac45f4_18 e = true ↔ e.sameCase = true ∧ e.common check_a1ac5bac45f4_18.head = .yes ∧
      (∃ s ∈ check_a1ac5bac45f4_18.items, matched check_a1ac5bac45f4_18 e s = true) ∧
      (requiresAll check_a1ac5bac45f4_18.mode = true → ∀ s ∈ check_a1ac5bac45f4_18.items, accounted check_a1ac5bac45f4_18 e s = true) :=
  confirmed_iff check_a1ac5bac45f4_18 e
set_option maxRecDepth 4096 in
example : tests check_a1ac5bac45f4_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
