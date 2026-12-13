import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第十条（节选）　家政服务机构招用家政服务人员或者为家政服务人员介绍家政服务工作，应当查验其身份、技能、健康等有效证件，了解其从业经历、服务特长、服务意愿、家庭住址等基本情况，不得扣押家政服务人员的身份证、技能证、健康证明等证件。
对应履行行为与禁止行为
-/
def check_fe5edb0236a4_10 : Rule :=
  ⟨"家政服务机构招用家政服务人员或者为家政服务人员介绍家政服务工作，", "查验其身份、技能、健康等有效证件，了解其从业经历、服务特长、服务意愿、家庭住址等基本情况", "扣押家政服务人员的身份证、技能证、健康证明等证件"⟩
theorem rule_fe5edb0236a4_10 (e : Evidence) :
    (review check_fe5edb0236a4_10 e = .bothMet ↔
      e.scope check_fe5edb0236a4_10.context = .yes ∧ e.linked = .yes ∧
      e.performed check_fe5edb0236a4_10.required = .yes ∧ e.occurred check_fe5edb0236a4_10.forbidden = .no) ∧
    (review check_fe5edb0236a4_10 e = .bothFailed ↔
      e.scope check_fe5edb0236a4_10.context = .yes ∧ e.linked = .yes ∧
      e.performed check_fe5edb0236a4_10.required = .no ∧ e.occurred check_fe5edb0236a4_10.forbidden = .yes) :=
  outcomes check_fe5edb0236a4_10 e
example : tests check_fe5edb0236a4_10 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第十一条（节选）　辽河老街历史文化街区应当整体保护，保持和延续其传统格局、空间尺度、历史风貌，保护与之相联系的建筑物、构筑物等物质形态和环境要素，不得改变与其相互依存的自然景观和环境。
对应履行行为与禁止行为
-/
def check_02d0249ae2b0_11 : Rule :=
  ⟨"辽河老街历史文化街区", "整体保护，保持和延续其传统格局、空间尺度、历史风貌，保护与之相联系的建筑物、构筑物等物质形态和环境要素", "改变与其相互依存的自然景观和环境"⟩
theorem rule_02d0249ae2b0_11 (e : Evidence) :
    (review check_02d0249ae2b0_11 e = .bothMet ↔
      e.scope check_02d0249ae2b0_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_02d0249ae2b0_11.required = .yes ∧ e.occurred check_02d0249ae2b0_11.forbidden = .no) ∧
    (review check_02d0249ae2b0_11 e = .bothFailed ↔
      e.scope check_02d0249ae2b0_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_02d0249ae2b0_11.required = .no ∧ e.occurred check_02d0249ae2b0_11.forbidden = .yes) :=
  outcomes check_02d0249ae2b0_11 e
example : tests check_02d0249ae2b0_11 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
