import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第九条（节选）　进行地方金融投资，应当自愿参与、自负盈亏、自担风险，不得损害社会公共利益和他人合法权益。
对应履行行为与禁止行为
-/
def check_62e00ae2e86d_9 : Rule :=
  ⟨"进行地方金融投资，", "自愿参与、自负盈亏、自担风险", "损害社会公共利益和他人合法权益"⟩
theorem rule_62e00ae2e86d_9 (e : Evidence) :
    (review check_62e00ae2e86d_9 e = .bothMet ↔
      e.scope check_62e00ae2e86d_9.context = .yes ∧ e.linked = .yes ∧
      e.performed check_62e00ae2e86d_9.required = .yes ∧ e.occurred check_62e00ae2e86d_9.forbidden = .no) ∧
    (review check_62e00ae2e86d_9 e = .bothFailed ↔
      e.scope check_62e00ae2e86d_9.context = .yes ∧ e.linked = .yes ∧
      e.performed check_62e00ae2e86d_9.required = .no ∧ e.occurred check_62e00ae2e86d_9.forbidden = .yes) :=
  outcomes check_62e00ae2e86d_9 e
example : tests check_62e00ae2e86d_9 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第三十六条（节选）　法律援助人员应当根据案件情况做好会见、阅卷、调查情况、收集证据、参加庭审、提交书面意见等工作，按照有关规定向受援人通报法律援助事项办理情况，不得损害受援人合法权益。
对应履行行为与禁止行为
-/
def check_78fa0e06bc4f_36 : Rule :=
  ⟨"法律援助人员", "根据案件情况做好会见、阅卷、调查情况、收集证据、参加庭审、提交书面意见等工作，按照有关规定向受援人通报法律援助事项办理情况", "损害受援人合法权益"⟩
theorem rule_78fa0e06bc4f_36 (e : Evidence) :
    (review check_78fa0e06bc4f_36 e = .bothMet ↔
      e.scope check_78fa0e06bc4f_36.context = .yes ∧ e.linked = .yes ∧
      e.performed check_78fa0e06bc4f_36.required = .yes ∧ e.occurred check_78fa0e06bc4f_36.forbidden = .no) ∧
    (review check_78fa0e06bc4f_36 e = .bothFailed ↔
      e.scope check_78fa0e06bc4f_36.context = .yes ∧ e.linked = .yes ∧
      e.performed check_78fa0e06bc4f_36.required = .no ∧ e.occurred check_78fa0e06bc4f_36.forbidden = .yes) :=
  outcomes check_78fa0e06bc4f_36 e
example : tests check_78fa0e06bc4f_36 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
