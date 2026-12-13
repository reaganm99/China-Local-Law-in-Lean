import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第四十条（节选）　居住区内道路路面应当完好畅通，整洁卫生，不得违章搭建、占路设摊、乱堆乱放。
对应履行行为与禁止行为
-/
def check_62465ef20e47_40 : Rule :=
  ⟨"居住区内道路路面", "完好畅通，整洁卫生", "违章搭建、占路设摊、乱堆乱放"⟩
theorem rule_62465ef20e47_40 (e : Evidence) :
    (review check_62465ef20e47_40 e = .bothMet ↔
      e.scope check_62465ef20e47_40.context = .yes ∧ e.linked = .yes ∧
      e.performed check_62465ef20e47_40.required = .yes ∧ e.occurred check_62465ef20e47_40.forbidden = .no) ∧
    (review check_62465ef20e47_40 e = .bothFailed ↔
      e.scope check_62465ef20e47_40.context = .yes ∧ e.linked = .yes ∧
      e.performed check_62465ef20e47_40.required = .no ∧ e.occurred check_62465ef20e47_40.forbidden = .yes) :=
  outcomes check_62465ef20e47_40 e
example : tests check_62465ef20e47_40 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第十一条（节选）　村集体的各项收款必须由财会人员经办，使用农业行政主管部门或者财政部门统一制式的收款收据，不得无据收款。
对应履行行为与禁止行为
-/
def check_d3bbc6e4d1fc_11 : Rule :=
  ⟨"村集体的各项收款", "由财会人员经办，使用农业行政主管部门或者财政部门统一制式的收款收据", "无据收款"⟩
theorem rule_d3bbc6e4d1fc_11 (e : Evidence) :
    (review check_d3bbc6e4d1fc_11 e = .bothMet ↔
      e.scope check_d3bbc6e4d1fc_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d3bbc6e4d1fc_11.required = .yes ∧ e.occurred check_d3bbc6e4d1fc_11.forbidden = .no) ∧
    (review check_d3bbc6e4d1fc_11 e = .bothFailed ↔
      e.scope check_d3bbc6e4d1fc_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d3bbc6e4d1fc_11.required = .no ∧ e.occurred check_d3bbc6e4d1fc_11.forbidden = .yes) :=
  outcomes check_d3bbc6e4d1fc_11 e
example : tests check_d3bbc6e4d1fc_11 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第四十四条（节选）　各级人民政府及其部门和高新区管委会，应当采取措施制止垄断行为，维护市场公平竞争秩序，不得滥用行政权力限制正当的商业竞争。
对应履行行为与禁止行为
-/
def check_83f3af86cb9d_44 : Rule :=
  ⟨"各级人民政府及其部门和高新区管委会，", "采取措施制止垄断行为，维护市场公平竞争秩序", "滥用行政权力限制正当的商业竞争"⟩
theorem rule_83f3af86cb9d_44 (e : Evidence) :
    (review check_83f3af86cb9d_44 e = .bothMet ↔
      e.scope check_83f3af86cb9d_44.context = .yes ∧ e.linked = .yes ∧
      e.performed check_83f3af86cb9d_44.required = .yes ∧ e.occurred check_83f3af86cb9d_44.forbidden = .no) ∧
    (review check_83f3af86cb9d_44 e = .bothFailed ↔
      e.scope check_83f3af86cb9d_44.context = .yes ∧ e.linked = .yes ∧
      e.performed check_83f3af86cb9d_44.required = .no ∧ e.occurred check_83f3af86cb9d_44.forbidden = .yes) :=
  outcomes check_83f3af86cb9d_44 e
example : tests check_83f3af86cb9d_44 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
