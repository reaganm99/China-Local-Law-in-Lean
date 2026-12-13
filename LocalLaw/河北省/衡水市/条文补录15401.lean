import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第二十七条（节选）　电梯维护保养单位发现电梯使用单位有下列情形的，应当及时向电梯所在地市场监督管理部门报告：（一）使用未依法办理使用登记的电梯；（二）使用未经检验、检测或者检验、检测不合格的电梯；（三）使用存在严重事故隐患或者报停、报废的电梯；（四）违法进行电梯改造、修理、维护保养；（五）其他危及电梯使用安全的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_3c3275fb22f5_27 : Rule :=
  ⟨"电梯维护保养单位发现电梯使用单位有下列情形的，应当及时向电梯所在地市场监督管理部门报告：", .candidate, ["使用未依法办理使用登记的电梯", "使用未经检验、检测或者检验、检测不合格的电梯", "使用存在严重事故隐患或者报停、报废的电梯", "违法进行电梯改造、修理、维护保养", "其他危及电梯使用安全的情形"]⟩
theorem rule_3c3275fb22f5_27 (e : Evidence) :
    confirmed check_3c3275fb22f5_27 e = true ↔ e.sameCase = true ∧ e.common check_3c3275fb22f5_27.head = .yes ∧
      (∃ s ∈ check_3c3275fb22f5_27.items, matched check_3c3275fb22f5_27 e s = true) ∧
      (requiresAll check_3c3275fb22f5_27.mode = true → ∀ s ∈ check_3c3275fb22f5_27.items, accounted check_3c3275fb22f5_27 e s = true) :=
  confirmed_iff check_3c3275fb22f5_27 e
set_option maxRecDepth 4096 in
example : tests check_3c3275fb22f5_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
