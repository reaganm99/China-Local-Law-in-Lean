import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第二十条（节选）　人才中介服务机构开展授权代理或者委托代理业务，应当遵守法律、法规和国家政策，制定并实施规范化管理制度，提高服务水平和质量，不得超出授权代理或者委托代理的范围开展活动。
对应履行行为与禁止行为
-/
def check_16809ba9a83b_20 : Rule :=
  ⟨"人才中介服务机构开展授权代理或者委托代理业务，", "遵守法律、法规和国家政策，制定并实施规范化管理制度，提高服务水平和质量", "超出授权代理或者委托代理的范围开展活动"⟩
theorem rule_16809ba9a83b_20 (e : Evidence) :
    (review check_16809ba9a83b_20 e = .bothMet ↔
      e.scope check_16809ba9a83b_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_16809ba9a83b_20.required = .yes ∧ e.occurred check_16809ba9a83b_20.forbidden = .no) ∧
    (review check_16809ba9a83b_20 e = .bothFailed ↔
      e.scope check_16809ba9a83b_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_16809ba9a83b_20.required = .no ∧ e.occurred check_16809ba9a83b_20.forbidden = .yes) :=
  outcomes check_16809ba9a83b_20 e
example : tests check_16809ba9a83b_20 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第十五条（节选）　被监督对象在接受财政监督时，应当真实、完整、及时的提供与财政监督有关的资料和情况，如实回答财政监督工作人员的询问，并在有关证明资料和笔录上签字、盖章，不得拒绝、阻挠。
对应履行行为与禁止行为
-/
def check_19302e142b0f_15 : Rule :=
  ⟨"被监督对象在接受财政监督时，", "真实、完整、及时的提供与财政监督有关的资料和情况，如实回答财政监督工作人员的询问，并在有关证明资料和笔录上签字、盖章", "拒绝、阻挠"⟩
theorem rule_19302e142b0f_15 (e : Evidence) :
    (review check_19302e142b0f_15 e = .bothMet ↔
      e.scope check_19302e142b0f_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_19302e142b0f_15.required = .yes ∧ e.occurred check_19302e142b0f_15.forbidden = .no) ∧
    (review check_19302e142b0f_15 e = .bothFailed ↔
      e.scope check_19302e142b0f_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_19302e142b0f_15.required = .no ∧ e.occurred check_19302e142b0f_15.forbidden = .yes) :=
  outcomes check_19302e142b0f_15 e
example : tests check_19302e142b0f_15 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
