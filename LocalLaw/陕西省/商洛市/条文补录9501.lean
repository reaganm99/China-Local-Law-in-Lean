import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第五十七条（节选）　业主、物业使用人、物业服务企业应当按照房屋权属证书载明的用途，或者规划行政主管部门批准的设计用途，使用房屋、物业及公共建筑和共用设施，不得擅自改变用途。
对应履行行为与禁止行为
-/
def check_fce4f4cb8ec2_57 : Rule :=
  ⟨"业主、物业使用人、物业服务企业", "按照房屋权属证书载明的用途，或者规划行政主管部门批准的设计用途，使用房屋、物业及公共建筑和共用设施", "擅自改变用途"⟩
theorem rule_fce4f4cb8ec2_57 (e : Evidence) :
    (review check_fce4f4cb8ec2_57 e = .bothMet ↔
      e.scope check_fce4f4cb8ec2_57.context = .yes ∧ e.linked = .yes ∧
      e.performed check_fce4f4cb8ec2_57.required = .yes ∧ e.occurred check_fce4f4cb8ec2_57.forbidden = .no) ∧
    (review check_fce4f4cb8ec2_57 e = .bothFailed ↔
      e.scope check_fce4f4cb8ec2_57.context = .yes ∧ e.linked = .yes ∧
      e.performed check_fce4f4cb8ec2_57.required = .no ∧ e.occurred check_fce4f4cb8ec2_57.forbidden = .yes) :=
  outcomes check_fce4f4cb8ec2_57 e
example : tests check_fce4f4cb8ec2_57 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
