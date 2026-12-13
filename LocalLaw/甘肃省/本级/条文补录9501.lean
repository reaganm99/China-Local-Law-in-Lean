import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第七条（节选）　采用格式条款订立合同的，提供格式条款的一方应当遵循公平原则确定当事人之间的权利和义务，不得以优势地位作出对对方当事人不公平、不合理的规定。
对应履行行为与禁止行为
-/
def check_997b5354c23e_7 : Rule :=
  ⟨"采用格式条款订立合同的，提供格式条款的一方", "遵循公平原则确定当事人之间的权利和义务", "以优势地位作出对对方当事人不公平、不合理的规定"⟩
theorem rule_997b5354c23e_7 (e : Evidence) :
    (review check_997b5354c23e_7 e = .bothMet ↔
      e.scope check_997b5354c23e_7.context = .yes ∧ e.linked = .yes ∧
      e.performed check_997b5354c23e_7.required = .yes ∧ e.occurred check_997b5354c23e_7.forbidden = .no) ∧
    (review check_997b5354c23e_7 e = .bothFailed ↔
      e.scope check_997b5354c23e_7.context = .yes ∧ e.linked = .yes ∧
      e.performed check_997b5354c23e_7.required = .no ∧ e.occurred check_997b5354c23e_7.forbidden = .yes) :=
  outcomes check_997b5354c23e_7 e
example : tests check_997b5354c23e_7 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文节选
第九条（节选）　执法机构及其执法人员依法履行职责，应当坚持原则，实事求是，公正执法，诚实守信，不得侵犯公民、法人和其他组织的合法权益。
对应履行行为与禁止行为
-/
def check_92de523f6f46_9 : Rule :=
  ⟨"执法机构及其执法人员依法履行职责，", "坚持原则，实事求是，公正执法，诚实守信", "侵犯公民、法人和其他组织的合法权益"⟩
theorem rule_92de523f6f46_9 (e : Evidence) :
    (review check_92de523f6f46_9 e = .bothMet ↔
      e.scope check_92de523f6f46_9.context = .yes ∧ e.linked = .yes ∧
      e.performed check_92de523f6f46_9.required = .yes ∧ e.occurred check_92de523f6f46_9.forbidden = .no) ∧
    (review check_92de523f6f46_9 e = .bothFailed ↔
      e.scope check_92de523f6f46_9.context = .yes ∧ e.linked = .yes ∧
      e.performed check_92de523f6f46_9.required = .no ∧ e.occurred check_92de523f6f46_9.forbidden = .yes) :=
  outcomes check_92de523f6f46_9 e
example : tests check_92de523f6f46_9 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第四十四条（节选）　按照规定报废和国家明令淘汰的生产设备，应当交付生产企业或者销售企业回收处理，或者由具有资质的再生资源回收利用企业回收利用，不得继续使用或者任意丢弃。
对应履行行为与禁止行为
-/
def check_4a43c0af6082_44 : Rule :=
  ⟨"按照规定报废和国家明令淘汰的生产设备，", "交付生产企业或者销售企业回收处理，或者由具有资质的再生资源回收利用企业回收利用", "继续使用或者任意丢弃"⟩
theorem rule_4a43c0af6082_44 (e : Evidence) :
    (review check_4a43c0af6082_44 e = .bothMet ↔
      e.scope check_4a43c0af6082_44.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4a43c0af6082_44.required = .yes ∧ e.occurred check_4a43c0af6082_44.forbidden = .no) ∧
    (review check_4a43c0af6082_44 e = .bothFailed ↔
      e.scope check_4a43c0af6082_44.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4a43c0af6082_44.required = .no ∧ e.occurred check_4a43c0af6082_44.forbidden = .yes) :=
  outcomes check_4a43c0af6082_44 e
example : tests check_4a43c0af6082_44 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第十三条（节选）　住宅小区、住宅建筑、商住楼、商业建筑、公共建筑等建设项目的开发人、产权人和管理人或者使用人应当为电信业务经营者使用区域内的配套电信设施提供平等接入和使用条件，不得以直接或者变相收取进场费、接入费、分摊费等方式非法阻止或者妨碍电信业务经营者向电信用户提供公共电信服务。
对应履行行为与禁止行为
-/
def check_2b94c47f8c63_13 : Rule :=
  ⟨"住宅小区、住宅建筑、商住楼、商业建筑、公共建筑等建设项目的开发人、产权人和管理人或者使用人", "为电信业务经营者使用区域内的配套电信设施提供平等接入和使用条件", "以直接或者变相收取进场费、接入费、分摊费等方式非法阻止或者妨碍电信业务经营者向电信用户提供公共电信服务"⟩
theorem rule_2b94c47f8c63_13 (e : Evidence) :
    (review check_2b94c47f8c63_13 e = .bothMet ↔
      e.scope check_2b94c47f8c63_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2b94c47f8c63_13.required = .yes ∧ e.occurred check_2b94c47f8c63_13.forbidden = .no) ∧
    (review check_2b94c47f8c63_13 e = .bothFailed ↔
      e.scope check_2b94c47f8c63_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2b94c47f8c63_13.required = .no ∧ e.occurred check_2b94c47f8c63_13.forbidden = .yes) :=
  outcomes check_2b94c47f8c63_13 e
example : tests check_2b94c47f8c63_13 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
