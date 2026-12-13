import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第三条（节选）　市人民代表大会及其常务委员会制定地方性法规，应当坚持中国共产党的领导，遵循《中华人民共和国立法法》规定的基本原则，不得与宪法、法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规相抵触。
对应履行行为与禁止行为
-/
def check_5754e60f6ea6_3 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定地方性法规，", "坚持中国共产党的领导，遵循《中华人民共和国立法法》规定的基本原则", "与宪法、法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规相抵触"⟩
theorem rule_5754e60f6ea6_3 (e : Evidence) :
    (review check_5754e60f6ea6_3 e = .bothMet ↔
      e.scope check_5754e60f6ea6_3.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5754e60f6ea6_3.required = .yes ∧ e.occurred check_5754e60f6ea6_3.forbidden = .no) ∧
    (review check_5754e60f6ea6_3 e = .bothFailed ↔
      e.scope check_5754e60f6ea6_3.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5754e60f6ea6_3.required = .no ∧ e.occurred check_5754e60f6ea6_3.forbidden = .yes) :=
  outcomes check_5754e60f6ea6_3 e
example : tests check_5754e60f6ea6_3 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
