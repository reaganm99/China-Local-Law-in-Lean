import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文节选
第五条（节选）　松山战役战场遗址的保护对象：（一）遗迹、遗物等遗存；（二）标志说明碑、界桩及相关标识；（三）原有纪念设施，经批准新建的纪念、保护、管理、展示利用等设施；（四）历史风貌和自然环境；（五）其他需要保护的战役遗存。
列举事项的分项归属
-/
def check_43f55ebdc6cc_5 : Rule :=
  ⟨"松山战役战场遗址的保护对象：", .candidate, ["遗迹、遗物等遗存", "标志说明碑、界桩及相关标识", "原有纪念设施，经批准新建的纪念、保护、管理、展示利用等设施", "历史风貌和自然环境", "其他需要保护的战役遗存"]⟩
theorem rule_43f55ebdc6cc_5 (e : Evidence) :
    confirmed check_43f55ebdc6cc_5 e = true ↔ e.sameCase = true ∧ e.common check_43f55ebdc6cc_5.head = .yes ∧
      (∃ s ∈ check_43f55ebdc6cc_5.items, matched check_43f55ebdc6cc_5 e s = true) ∧
      (requiresAll check_43f55ebdc6cc_5.mode = true → ∀ s ∈ check_43f55ebdc6cc_5.items, accounted check_43f55ebdc6cc_5 e s = true) :=
  confirmed_iff check_43f55ebdc6cc_5 e
set_option maxRecDepth 4096 in
example : tests check_43f55ebdc6cc_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
