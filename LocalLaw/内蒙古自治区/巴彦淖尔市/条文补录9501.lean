import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文节选
第八条（节选）　养犬人应当依法养犬、文明养犬，不得损害社会公共利益和他人合法权益。
对应履行行为与禁止行为
-/
def check_dd0c30e2b8cb_8 : Rule :=
  ⟨"养犬人", "依法养犬、文明养犬", "损害社会公共利益和他人合法权益"⟩
theorem rule_dd0c30e2b8cb_8 (e : Evidence) :
    (review check_dd0c30e2b8cb_8 e = .bothMet ↔
      e.scope check_dd0c30e2b8cb_8.context = .yes ∧ e.linked = .yes ∧
      e.performed check_dd0c30e2b8cb_8.required = .yes ∧ e.occurred check_dd0c30e2b8cb_8.forbidden = .no) ∧
    (review check_dd0c30e2b8cb_8 e = .bothFailed ↔
      e.scope check_dd0c30e2b8cb_8.context = .yes ∧ e.linked = .yes ∧
      e.performed check_dd0c30e2b8cb_8.required = .no ∧ e.occurred check_dd0c30e2b8cb_8.forbidden = .yes) :=
  outcomes check_dd0c30e2b8cb_8 e
example : tests check_dd0c30e2b8cb_8 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文节选
第十三条（节选）　任何单位和个人利用水库、渠沟道水域等水利工程开展的旅游、水产养殖等经营活动，应当经主管单位核准同意，并不得危害水利工程安全和污染水体。
对应履行行为与禁止行为
-/
def check_846b11b91c01_13 : Rule :=
  ⟨"任何单位和个人利用水库、渠沟道水域等水利工程开展的旅游、水产养殖等经营活动，", "经主管单位核准同意", "危害水利工程安全和污染水体"⟩
theorem rule_846b11b91c01_13 (e : Evidence) :
    (review check_846b11b91c01_13 e = .bothMet ↔
      e.scope check_846b11b91c01_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_846b11b91c01_13.required = .yes ∧ e.occurred check_846b11b91c01_13.forbidden = .no) ∧
    (review check_846b11b91c01_13 e = .bothFailed ↔
      e.scope check_846b11b91c01_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_846b11b91c01_13.required = .no ∧ e.occurred check_846b11b91c01_13.forbidden = .yes) :=
  outcomes check_846b11b91c01_13 e
example : tests check_846b11b91c01_13 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
