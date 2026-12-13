import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文节选
第十三条（节选）　在重点工程建设中，建设单位应当依法切实保护当地群众的生产、生活基本条件，不得以任何理由损害群众的基本生产、生活资料。
对应履行行为与禁止行为
-/
def check_c5bd880177c3_13 : Rule :=
  ⟨"在重点工程建设中，建设单位", "依法切实保护当地群众的生产、生活基本条件", "以任何理由损害群众的基本生产、生活资料"⟩
theorem rule_c5bd880177c3_13 (e : Evidence) :
    (review check_c5bd880177c3_13 e = .bothMet ↔
      e.scope check_c5bd880177c3_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c5bd880177c3_13.required = .yes ∧ e.occurred check_c5bd880177c3_13.forbidden = .no) ∧
    (review check_c5bd880177c3_13 e = .bothFailed ↔
      e.scope check_c5bd880177c3_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c5bd880177c3_13.required = .no ∧ e.occurred check_c5bd880177c3_13.forbidden = .yes) :=
  outcomes check_c5bd880177c3_13 e
example : tests check_c5bd880177c3_13 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文节选
第十八条（节选）　工业生产和机动车清洗、空调机冷却等用水应当循环使用，提高水的重复利用率，不得直接排放。
对应履行行为与禁止行为
-/
def check_56c3efcd5cb8_18 : Rule :=
  ⟨"工业生产和机动车清洗、空调机冷却等用水", "循环使用，提高水的重复利用率", "直接排放"⟩
theorem rule_56c3efcd5cb8_18 (e : Evidence) :
    (review check_56c3efcd5cb8_18 e = .bothMet ↔
      e.scope check_56c3efcd5cb8_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_56c3efcd5cb8_18.required = .yes ∧ e.occurred check_56c3efcd5cb8_18.forbidden = .no) ∧
    (review check_56c3efcd5cb8_18 e = .bothFailed ↔
      e.scope check_56c3efcd5cb8_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_56c3efcd5cb8_18.required = .no ∧ e.occurred check_56c3efcd5cb8_18.forbidden = .yes) :=
  outcomes check_56c3efcd5cb8_18 e
example : tests check_56c3efcd5cb8_18 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
