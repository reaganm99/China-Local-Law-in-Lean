import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第二十条（节选）　中介服务机构及其从业人员应当依法开展中介服务活动，维护委托人的合法权益，不得损害国家利益、公共利益以及他人的合法权益。
对应履行行为与禁止行为
-/
def check_d487ee24f5d7_20 : Rule :=
  ⟨"中介服务机构及其从业人员", "依法开展中介服务活动，维护委托人的合法权益", "损害国家利益、公共利益以及他人的合法权益"⟩
theorem rule_d487ee24f5d7_20 (e : Evidence) :
    (review check_d487ee24f5d7_20 e = .bothMet ↔
      e.scope check_d487ee24f5d7_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d487ee24f5d7_20.required = .yes ∧ e.occurred check_d487ee24f5d7_20.forbidden = .no) ∧
    (review check_d487ee24f5d7_20 e = .bothFailed ↔
      e.scope check_d487ee24f5d7_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d487ee24f5d7_20.required = .no ∧ e.occurred check_d487ee24f5d7_20.forbidden = .yes) :=
  outcomes check_d487ee24f5d7_20 e
example : tests check_d487ee24f5d7_20 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
