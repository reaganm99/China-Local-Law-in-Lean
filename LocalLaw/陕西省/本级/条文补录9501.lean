import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第十条（节选）　列入规划的公路建设项目，应当有计划地组织实施，未纳入公路规划的项目，不得开工建设。
对应履行行为与禁止行为
-/
def check_d932bb9df816_10 : Rule :=
  ⟨"列入规划的公路建设项目，", "有计划地组织实施，未纳入公路规划的项目", "开工建设"⟩
theorem rule_d932bb9df816_10 (e : Evidence) :
    (review check_d932bb9df816_10 e = .bothMet ↔
      e.scope check_d932bb9df816_10.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d932bb9df816_10.required = .yes ∧ e.occurred check_d932bb9df816_10.forbidden = .no) ∧
    (review check_d932bb9df816_10 e = .bothFailed ↔
      e.scope check_d932bb9df816_10.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d932bb9df816_10.required = .no ∧ e.occurred check_d932bb9df816_10.forbidden = .yes) :=
  outcomes check_d932bb9df816_10 e
example : tests check_d932bb9df816_10 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第二十六条（节选）　历史文化名城、名镇、名村，以及历史文化街区、历史地段和传统村落应当整体保护，保持传统格局、历史风貌和空间尺度，不得擅自改变与其相互依存的自然景观和人文环境。
对应履行行为与禁止行为
-/
def check_d3e0ed22b841_26 : Rule :=
  ⟨"历史文化名城、名镇、名村，以及历史文化街区、历史地段和传统村落", "整体保护，保持传统格局、历史风貌和空间尺度", "擅自改变与其相互依存的自然景观和人文环境"⟩
theorem rule_d3e0ed22b841_26 (e : Evidence) :
    (review check_d3e0ed22b841_26 e = .bothMet ↔
      e.scope check_d3e0ed22b841_26.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d3e0ed22b841_26.required = .yes ∧ e.occurred check_d3e0ed22b841_26.forbidden = .no) ∧
    (review check_d3e0ed22b841_26 e = .bothFailed ↔
      e.scope check_d3e0ed22b841_26.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d3e0ed22b841_26.required = .no ∧ e.occurred check_d3e0ed22b841_26.forbidden = .yes) :=
  outcomes check_d3e0ed22b841_26 e
example : tests check_d3e0ed22b841_26 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第十六条（节选）　在重点保护建筑保护范围内，除因保护需要必须建设的附属设施外，不得进行工程建设。
对应履行行为与禁止行为
-/
def check_08393770acca_16 : Rule :=
  ⟨"在重点保护建筑保护范围内，除因保护需要", "建设的附属设施外", "进行工程建设"⟩
theorem rule_08393770acca_16 (e : Evidence) :
    (review check_08393770acca_16 e = .bothMet ↔
      e.scope check_08393770acca_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_08393770acca_16.required = .yes ∧ e.occurred check_08393770acca_16.forbidden = .no) ∧
    (review check_08393770acca_16 e = .bothFailed ↔
      e.scope check_08393770acca_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_08393770acca_16.required = .no ∧ e.occurred check_08393770acca_16.forbidden = .yes) :=
  outcomes check_08393770acca_16 e
example : tests check_08393770acca_16 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第九条（节选）　森林、林木、林地的所有者和使用者应当依法保护和合理利用森林、林木、林地，不得毁坏森林、林木、林地和非法改变林地用途。
对应履行行为与禁止行为
-/
def check_d5a3e04a9e1a_9 : Rule :=
  ⟨"森林、林木、林地的所有者和使用者", "依法保护和合理利用森林、林木、林地", "毁坏森林、林木、林地和非法改变林地用途"⟩
theorem rule_d5a3e04a9e1a_9 (e : Evidence) :
    (review check_d5a3e04a9e1a_9 e = .bothMet ↔
      e.scope check_d5a3e04a9e1a_9.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d5a3e04a9e1a_9.required = .yes ∧ e.occurred check_d5a3e04a9e1a_9.forbidden = .no) ∧
    (review check_d5a3e04a9e1a_9 e = .bothFailed ↔
      e.scope check_d5a3e04a9e1a_9.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d5a3e04a9e1a_9.required = .no ∧ e.occurred check_d5a3e04a9e1a_9.forbidden = .yes) :=
  outcomes check_d5a3e04a9e1a_9 e
example : tests check_d5a3e04a9e1a_9 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
