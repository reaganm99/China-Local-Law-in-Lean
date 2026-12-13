import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第十八条（节选）　辅警应当按照本条例和国家有关规定履行工作职责，不得超越权限开展工作。
对应履行行为与禁止行为
-/
def check_27ae4f0e088d_18 : Rule :=
  ⟨"辅警", "按照本条例和国家有关规定履行工作职责", "超越权限开展工作"⟩
theorem rule_27ae4f0e088d_18 (e : Evidence) :
    (review check_27ae4f0e088d_18 e = .bothMet ↔
      e.scope check_27ae4f0e088d_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_27ae4f0e088d_18.required = .yes ∧ e.occurred check_27ae4f0e088d_18.forbidden = .no) ∧
    (review check_27ae4f0e088d_18 e = .bothFailed ↔
      e.scope check_27ae4f0e088d_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_27ae4f0e088d_18.required = .no ∧ e.occurred check_27ae4f0e088d_18.forbidden = .yes) :=
  outcomes check_27ae4f0e088d_18 e
example : tests check_27ae4f0e088d_18 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第二十五条（节选）　历史文化名城、街区、名镇、名村应当整体保护，保持传统格局、历史风貌和空间尺度，不得改变与其相互依存的自然景观和环境。
对应履行行为与禁止行为
-/
def check_40b7dda35bc5_25 : Rule :=
  ⟨"历史文化名城、街区、名镇、名村", "整体保护，保持传统格局、历史风貌和空间尺度", "改变与其相互依存的自然景观和环境"⟩
theorem rule_40b7dda35bc5_25 (e : Evidence) :
    (review check_40b7dda35bc5_25 e = .bothMet ↔
      e.scope check_40b7dda35bc5_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_40b7dda35bc5_25.required = .yes ∧ e.occurred check_40b7dda35bc5_25.forbidden = .no) ∧
    (review check_40b7dda35bc5_25 e = .bothFailed ↔
      e.scope check_40b7dda35bc5_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_40b7dda35bc5_25.required = .no ∧ e.occurred check_40b7dda35bc5_25.forbidden = .yes) :=
  outcomes check_40b7dda35bc5_25 e
example : tests check_40b7dda35bc5_25 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第四条（节选）　台湾同胞投资应当遵守法律、法规，符合国家和省产业政策，不得损害国家利益、社会公共利益和他人合法权益。
对应履行行为与禁止行为
-/
def check_68e78f9bb642_4 : Rule :=
  ⟨"台湾同胞投资", "遵守法律、法规，符合国家和省产业政策", "损害国家利益、社会公共利益和他人合法权益"⟩
theorem rule_68e78f9bb642_4 (e : Evidence) :
    (review check_68e78f9bb642_4 e = .bothMet ↔
      e.scope check_68e78f9bb642_4.context = .yes ∧ e.linked = .yes ∧
      e.performed check_68e78f9bb642_4.required = .yes ∧ e.occurred check_68e78f9bb642_4.forbidden = .no) ∧
    (review check_68e78f9bb642_4 e = .bothFailed ↔
      e.scope check_68e78f9bb642_4.context = .yes ∧ e.linked = .yes ∧
      e.performed check_68e78f9bb642_4.required = .no ∧ e.occurred check_68e78f9bb642_4.forbidden = .yes) :=
  outcomes check_68e78f9bb642_4 e
example : tests check_68e78f9bb642_4 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第四十八条（节选）　维护妇女权益应当基于事实和法律规定，不得滥用法律、法规规定的各项权利。
对应履行行为与禁止行为
-/
def check_a5c2b52a8d2a_48 : Rule :=
  ⟨"维护妇女权益", "基于事实和法律规定", "滥用法律、法规规定的各项权利"⟩
theorem rule_a5c2b52a8d2a_48 (e : Evidence) :
    (review check_a5c2b52a8d2a_48 e = .bothMet ↔
      e.scope check_a5c2b52a8d2a_48.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a5c2b52a8d2a_48.required = .yes ∧ e.occurred check_a5c2b52a8d2a_48.forbidden = .no) ∧
    (review check_a5c2b52a8d2a_48 e = .bothFailed ↔
      e.scope check_a5c2b52a8d2a_48.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a5c2b52a8d2a_48.required = .no ∧ e.occurred check_a5c2b52a8d2a_48.forbidden = .yes) :=
  outcomes check_a5c2b52a8d2a_48 e
example : tests check_a5c2b52a8d2a_48 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第三十一条（节选）　风景名胜区内的景观和自然环境，应当根据可持续发展的原则，严格保护，不得破坏或者随意改变。
对应履行行为与禁止行为
-/
def check_5e3d94522811_31 : Rule :=
  ⟨"风景名胜区内的景观和自然环境，", "根据可持续发展的原则，严格保护", "破坏或者随意改变"⟩
theorem rule_5e3d94522811_31 (e : Evidence) :
    (review check_5e3d94522811_31 e = .bothMet ↔
      e.scope check_5e3d94522811_31.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5e3d94522811_31.required = .yes ∧ e.occurred check_5e3d94522811_31.forbidden = .no) ∧
    (review check_5e3d94522811_31 e = .bothFailed ↔
      e.scope check_5e3d94522811_31.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5e3d94522811_31.required = .no ∧ e.occurred check_5e3d94522811_31.forbidden = .yes) :=
  outcomes check_5e3d94522811_31 e
example : tests check_5e3d94522811_31 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第二十五条（节选）　民间资金管理企业自有财产应当承担的债务，不得由定向集合资金及其收益承担。
对应履行行为与禁止行为
-/
def check_4dca232a2ed6_25 : Rule :=
  ⟨"民间资金管理企业自有财产", "承担的债务", "由定向集合资金及其收益承担"⟩
theorem rule_4dca232a2ed6_25 (e : Evidence) :
    (review check_4dca232a2ed6_25 e = .bothMet ↔
      e.scope check_4dca232a2ed6_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4dca232a2ed6_25.required = .yes ∧ e.occurred check_4dca232a2ed6_25.forbidden = .no) ∧
    (review check_4dca232a2ed6_25 e = .bothFailed ↔
      e.scope check_4dca232a2ed6_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4dca232a2ed6_25.required = .no ∧ e.occurred check_4dca232a2ed6_25.forbidden = .yes) :=
  outcomes check_4dca232a2ed6_25 e
example : tests check_4dca232a2ed6_25 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
