import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第十六条（节选）　建筑垃圾应当交由经核准的单位处置，不得擅自处置。
对应履行行为与禁止行为
-/
def check_cbe634df6daf_16 : Rule :=
  ⟨"建筑垃圾", "交由经核准的单位处置", "擅自处置"⟩
theorem rule_cbe634df6daf_16 (e : Evidence) :
    (review check_cbe634df6daf_16 e = .bothMet ↔
      e.scope check_cbe634df6daf_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_cbe634df6daf_16.required = .yes ∧ e.occurred check_cbe634df6daf_16.forbidden = .no) ∧
    (review check_cbe634df6daf_16 e = .bothFailed ↔
      e.scope check_cbe634df6daf_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_cbe634df6daf_16.required = .no ∧ e.occurred check_cbe634df6daf_16.forbidden = .yes) :=
  outcomes check_cbe634df6daf_16 e
example : tests check_cbe634df6daf_16 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第十二条（节选）　在交通工程建设过程中，生产建设单位应当科学选址，合理安排线路，减少土石方开挖和植被破坏，将废弃的土、石、渣堆放在已批复水土保持方案指定的地点，不得随意倾倒。
对应履行行为与禁止行为
-/
def check_184970c0b804_12 : Rule :=
  ⟨"在交通工程建设过程中，生产建设单位", "科学选址，合理安排线路，减少土石方开挖和植被破坏，将废弃的土、石、渣堆放在已批复水土保持方案指定的地点", "随意倾倒"⟩
theorem rule_184970c0b804_12 (e : Evidence) :
    (review check_184970c0b804_12 e = .bothMet ↔
      e.scope check_184970c0b804_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_184970c0b804_12.required = .yes ∧ e.occurred check_184970c0b804_12.forbidden = .no) ∧
    (review check_184970c0b804_12 e = .bothFailed ↔
      e.scope check_184970c0b804_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_184970c0b804_12.required = .no ∧ e.occurred check_184970c0b804_12.forbidden = .yes) :=
  outcomes check_184970c0b804_12 e
example : tests check_184970c0b804_12 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第三条（节选）　制定地方性法规应当从本地的具体情况和实际需要出发，体现地方特色，法规规范明确具体，具有针对性和可行性，不得同宪法、法律、行政法规和本省地方性法规相抵触。
对应履行行为与禁止行为
-/
def check_b2672f70f034_3 : Rule :=
  ⟨"制定地方性法规", "从本地的具体情况和实际需要出发，体现地方特色，法规规范明确具体，具有针对性和可行性", "同宪法、法律、行政法规和本省地方性法规相抵触"⟩
theorem rule_b2672f70f034_3 (e : Evidence) :
    (review check_b2672f70f034_3 e = .bothMet ↔
      e.scope check_b2672f70f034_3.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b2672f70f034_3.required = .yes ∧ e.occurred check_b2672f70f034_3.forbidden = .no) ∧
    (review check_b2672f70f034_3 e = .bothFailed ↔
      e.scope check_b2672f70f034_3.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b2672f70f034_3.required = .no ∧ e.occurred check_b2672f70f034_3.forbidden = .yes) :=
  outcomes check_b2672f70f034_3 e
example : tests check_b2672f70f034_3 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
