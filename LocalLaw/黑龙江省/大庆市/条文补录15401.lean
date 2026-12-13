import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第三十三条（节选）　在旅游方面，重点治理下列不文明行为：（一）诱导、欺骗、强迫或者变相强迫旅游者购物或者参加另行付费的旅游项目；（二）破坏景区景观、植被、地形地貌，攀爬、刻画、涂污或者以其他方式损坏旅游地文物古迹及其他设备设施；（三）伤害动物或者违反规定向动物投喂食物。
连续编号分项核对·列举事项的分项归属
-/
def check_7db97db6278d_33 : Rule :=
  ⟨"在旅游方面，重点治理下列不文明行为：", .candidate, ["诱导、欺骗、强迫或者变相强迫旅游者购物或者参加另行付费的旅游项目", "破坏景区景观、植被、地形地貌，攀爬、刻画、涂污或者以其他方式损坏旅游地文物古迹及其他设备设施", "伤害动物或者违反规定向动物投喂食物"]⟩
theorem rule_7db97db6278d_33 (e : Evidence) :
    confirmed check_7db97db6278d_33 e = true ↔ e.sameCase = true ∧ e.common check_7db97db6278d_33.head = .yes ∧
      (∃ s ∈ check_7db97db6278d_33.items, matched check_7db97db6278d_33 e s = true) ∧
      (requiresAll check_7db97db6278d_33.mode = true → ∀ s ∈ check_7db97db6278d_33.items, accounted check_7db97db6278d_33 e s = true) :=
  confirmed_iff check_7db97db6278d_33 e
set_option maxRecDepth 4096 in
example : tests check_7db97db6278d_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第二十六条（节选）　有下列情形之一的，公安机关交通管理部门应当撤除路内停车泊位：（一）妨碍行人、车辆通行的；（二）妨碍市政设施安全运行的；（三）城市道路周边停车场能够满足公众停车需求的；（四）需要撤除的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_ca3aba27e2bb_26 : Rule :=
  ⟨"有下列情形之一的，公安机关交通管理部门应当撤除路内停车泊位：", .reason, ["妨碍行人、车辆通行的", "妨碍市政设施安全运行的", "城市道路周边停车场能够满足公众停车需求的", "需要撤除的其他情形"]⟩
theorem rule_ca3aba27e2bb_26 (e : Evidence) :
    confirmed check_ca3aba27e2bb_26 e = true ↔ e.sameCase = true ∧ e.common check_ca3aba27e2bb_26.head = .yes ∧
      (∃ s ∈ check_ca3aba27e2bb_26.items, matched check_ca3aba27e2bb_26 e s = true) ∧
      (requiresAll check_ca3aba27e2bb_26.mode = true → ∀ s ∈ check_ca3aba27e2bb_26.items, accounted check_ca3aba27e2bb_26 e s = true) :=
  confirmed_iff check_ca3aba27e2bb_26 e
set_option maxRecDepth 4096 in
example : tests check_ca3aba27e2bb_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
