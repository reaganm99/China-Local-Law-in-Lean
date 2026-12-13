import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第八条（节选）　保护范围内进行建设活动，应当符合规划要求，在布局、高度、体量、建筑风格、色调等方面与历史风貌相协调，不得破坏传统格局和历史风貌。
对应履行行为与禁止行为
-/
def check_89a2459f3a48_8 : Rule :=
  ⟨"保护范围内进行建设活动，", "符合规划要求，在布局、高度、体量、建筑风格、色调等方面与历史风貌相协调", "破坏传统格局和历史风貌"⟩
theorem rule_89a2459f3a48_8 (e : Evidence) :
    (review check_89a2459f3a48_8 e = .bothMet ↔
      e.scope check_89a2459f3a48_8.context = .yes ∧ e.linked = .yes ∧
      e.performed check_89a2459f3a48_8.required = .yes ∧ e.occurred check_89a2459f3a48_8.forbidden = .no) ∧
    (review check_89a2459f3a48_8 e = .bothFailed ↔
      e.scope check_89a2459f3a48_8.context = .yes ∧ e.linked = .yes ∧
      e.performed check_89a2459f3a48_8.required = .no ∧ e.occurred check_89a2459f3a48_8.forbidden = .yes) :=
  outcomes check_89a2459f3a48_8 e
example : tests check_89a2459f3a48_8 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
