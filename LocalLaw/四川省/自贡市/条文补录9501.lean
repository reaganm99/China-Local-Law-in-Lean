import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第十二条（节选）　山体保护范围周边建设控制区内，新建项目的建筑布局、风格等应当与山体景观相协调，不得破坏保护规划确定的重要视线廊道。
对应履行行为与禁止行为
-/
def check_4fb45ad8b517_12 : Rule :=
  ⟨"山体保护范围周边建设控制区内，新建项目的建筑布局、风格等", "与山体景观相协调", "破坏保护规划确定的重要视线廊道"⟩
theorem rule_4fb45ad8b517_12 (e : Evidence) :
    (review check_4fb45ad8b517_12 e = .bothMet ↔
      e.scope check_4fb45ad8b517_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4fb45ad8b517_12.required = .yes ∧ e.occurred check_4fb45ad8b517_12.forbidden = .no) ∧
    (review check_4fb45ad8b517_12 e = .bothFailed ↔
      e.scope check_4fb45ad8b517_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4fb45ad8b517_12.required = .no ∧ e.occurred check_4fb45ad8b517_12.forbidden = .yes) :=
  outcomes check_4fb45ad8b517_12 e
example : tests check_4fb45ad8b517_12 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
