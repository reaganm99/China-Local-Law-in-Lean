import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第六条（节选）　行政机关及其工作人员应当保障各类所有制企业平等参与市场竞争，在制定规划、政策以及实施行政管理行为时，不得因所有制形式不同设置或者变相设置不平等的准入条件或者实施标准。
对应履行行为与禁止行为
-/
def check_88be323fca16_6 : Rule :=
  ⟨"行政机关及其工作人员", "保障各类所有制企业平等参与市场竞争，在制定规划、政策以及实施行政管理行为时", "因所有制形式不同设置或者变相设置不平等的准入条件或者实施标准"⟩
theorem rule_88be323fca16_6 (e : Evidence) :
    (review check_88be323fca16_6 e = .bothMet ↔
      e.scope check_88be323fca16_6.context = .yes ∧ e.linked = .yes ∧
      e.performed check_88be323fca16_6.required = .yes ∧ e.occurred check_88be323fca16_6.forbidden = .no) ∧
    (review check_88be323fca16_6 e = .bothFailed ↔
      e.scope check_88be323fca16_6.context = .yes ∧ e.linked = .yes ∧
      e.performed check_88be323fca16_6.required = .no ∧ e.occurred check_88be323fca16_6.forbidden = .yes) :=
  outcomes check_88be323fca16_6 e
example : tests check_88be323fca16_6 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第四十八条（节选）　生活垃圾处理费应当专项用于生活垃圾的收集、运输和处置，不得挪作他用。
对应履行行为与禁止行为
-/
def check_d29a035b8004_48 : Rule :=
  ⟨"生活垃圾处理费", "专项用于生活垃圾的收集、运输和处置", "挪作他用"⟩
theorem rule_d29a035b8004_48 (e : Evidence) :
    (review check_d29a035b8004_48 e = .bothMet ↔
      e.scope check_d29a035b8004_48.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d29a035b8004_48.required = .yes ∧ e.occurred check_d29a035b8004_48.forbidden = .no) ∧
    (review check_d29a035b8004_48 e = .bothFailed ↔
      e.scope check_d29a035b8004_48.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d29a035b8004_48.required = .no ∧ e.occurred check_d29a035b8004_48.forbidden = .yes) :=
  outcomes check_d29a035b8004_48 e
example : tests check_d29a035b8004_48 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第二十一条（节选）　被检查对象应当予以配合，如实反映情况，不得拒绝、阻挠和拖延。
对应履行行为与禁止行为
-/
def check_451fcd34a361_21 : Rule :=
  ⟨"被检查对象", "予以配合，如实反映情况", "拒绝、阻挠和拖延"⟩
theorem rule_451fcd34a361_21 (e : Evidence) :
    (review check_451fcd34a361_21 e = .bothMet ↔
      e.scope check_451fcd34a361_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_451fcd34a361_21.required = .yes ∧ e.occurred check_451fcd34a361_21.forbidden = .no) ∧
    (review check_451fcd34a361_21 e = .bothFailed ↔
      e.scope check_451fcd34a361_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_451fcd34a361_21.required = .no ∧ e.occurred check_451fcd34a361_21.forbidden = .yes) :=
  outcomes check_451fcd34a361_21 e
example : tests check_451fcd34a361_21 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第七十一条（节选）　被暂扣行政执法证件的行政执法人员，在扣证期间应当离岗接受教育，不得从事行政执法工作。
对应履行行为与禁止行为
-/
def check_10af3cef6da8_71 : Rule :=
  ⟨"被暂扣行政执法证件的行政执法人员，在扣证期间", "离岗接受教育", "从事行政执法工作"⟩
theorem rule_10af3cef6da8_71 (e : Evidence) :
    (review check_10af3cef6da8_71 e = .bothMet ↔
      e.scope check_10af3cef6da8_71.context = .yes ∧ e.linked = .yes ∧
      e.performed check_10af3cef6da8_71.required = .yes ∧ e.occurred check_10af3cef6da8_71.forbidden = .no) ∧
    (review check_10af3cef6da8_71 e = .bothFailed ↔
      e.scope check_10af3cef6da8_71.context = .yes ∧ e.linked = .yes ∧
      e.performed check_10af3cef6da8_71.required = .no ∧ e.occurred check_10af3cef6da8_71.forbidden = .yes) :=
  outcomes check_10af3cef6da8_71 e
example : tests check_10af3cef6da8_71 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第十二条（节选）　班线客运车辆应当按照许可的线路、班次、客运站点运行和停靠，在规定的客运站点进站上下旅客，不得沿途揽客。
对应履行行为与禁止行为
-/
def check_5a4237eca946_12 : Rule :=
  ⟨"班线客运车辆", "按照许可的线路、班次、客运站点运行和停靠，在规定的客运站点进站上下旅客", "沿途揽客"⟩
theorem rule_5a4237eca946_12 (e : Evidence) :
    (review check_5a4237eca946_12 e = .bothMet ↔
      e.scope check_5a4237eca946_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5a4237eca946_12.required = .yes ∧ e.occurred check_5a4237eca946_12.forbidden = .no) ∧
    (review check_5a4237eca946_12 e = .bothFailed ↔
      e.scope check_5a4237eca946_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5a4237eca946_12.required = .no ∧ e.occurred check_5a4237eca946_12.forbidden = .yes) :=
  outcomes check_5a4237eca946_12 e
example : tests check_5a4237eca946_12 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
