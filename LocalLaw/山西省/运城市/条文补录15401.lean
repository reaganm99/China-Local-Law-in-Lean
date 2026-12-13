import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第十七条（节选）　公民应当维护医疗秩序，遵守下列文明行为规范：（一）文明就医，遵守诊疗服务制度；（二）尊重医务人员和医学规律，配合开展诊疗活动；（三）通过合法途径解决医疗纠纷，不在医疗场所聚众闹事；（四）不侮辱、诽谤、谩骂、威胁、殴打医务人员，不扰乱正常的诊疗秩序；（五）其他维护医疗秩序的文明行为规范。
连续编号分项核对·逐项要求的履行记录
-/
def check_731e89f3927c_17 : Rule :=
  ⟨"公民应当维护医疗秩序，遵守下列文明行为规范：", .duty, ["文明就医，遵守诊疗服务制度", "尊重医务人员和医学规律，配合开展诊疗活动", "通过合法途径解决医疗纠纷，不在医疗场所聚众闹事", "不侮辱、诽谤、谩骂、威胁、殴打医务人员，不扰乱正常的诊疗秩序", "其他维护医疗秩序的文明行为规范"]⟩
theorem rule_731e89f3927c_17 (e : Evidence) :
    confirmed check_731e89f3927c_17 e = true ↔ e.sameCase = true ∧ e.common check_731e89f3927c_17.head = .yes ∧
      (∃ s ∈ check_731e89f3927c_17.items, matched check_731e89f3927c_17 e s = true) ∧
      (requiresAll check_731e89f3927c_17.mode = true → ∀ s ∈ check_731e89f3927c_17.items, accounted check_731e89f3927c_17 e s = true) :=
  confirmed_iff check_731e89f3927c_17 e
set_option maxRecDepth 4096 in
example : tests check_731e89f3927c_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
