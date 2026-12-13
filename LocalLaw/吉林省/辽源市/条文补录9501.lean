import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文节选
第十一条（节选）　河道管理相邻区内工业生产、加工制作产生的废弃物应当安全分类存放，回收利用或者采取无害化处理措施，不得乱堆乱放。
对应履行行为与禁止行为
-/
def check_5e7102f40bf4_11 : Rule :=
  ⟨"河道管理相邻区内工业生产、加工制作产生的废弃物", "安全分类存放，回收利用或者采取无害化处理措施", "乱堆乱放"⟩
theorem rule_5e7102f40bf4_11 (e : Evidence) :
    (review check_5e7102f40bf4_11 e = .bothMet ↔
      e.scope check_5e7102f40bf4_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5e7102f40bf4_11.required = .yes ∧ e.occurred check_5e7102f40bf4_11.forbidden = .no) ∧
    (review check_5e7102f40bf4_11 e = .bothFailed ↔
      e.scope check_5e7102f40bf4_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5e7102f40bf4_11.required = .no ∧ e.occurred check_5e7102f40bf4_11.forbidden = .yes) :=
  outcomes check_5e7102f40bf4_11 e
example : tests check_5e7102f40bf4_11 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
