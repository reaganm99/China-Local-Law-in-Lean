import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第二十一条（节选）　户外广告、招牌、标志标牌等设施的内容应当合法，文明健康，规格、图案、标示、文字符合规范，不得违背公序良俗。
对应履行行为与禁止行为
-/
def check_0ed34c737008_21 : Rule :=
  ⟨"户外广告、招牌、标志标牌等设施的内容", "合法，文明健康，规格、图案、标示、文字符合规范", "违背公序良俗"⟩
theorem rule_0ed34c737008_21 (e : Evidence) :
    (review check_0ed34c737008_21 e = .bothMet ↔
      e.scope check_0ed34c737008_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0ed34c737008_21.required = .yes ∧ e.occurred check_0ed34c737008_21.forbidden = .no) ∧
    (review check_0ed34c737008_21 e = .bothFailed ↔
      e.scope check_0ed34c737008_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0ed34c737008_21.required = .no ∧ e.occurred check_0ed34c737008_21.forbidden = .yes) :=
  outcomes check_0ed34c737008_21 e
example : tests check_0ed34c737008_21 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第四十八条（节选）　责任区应当容貌整洁有序，空气清新，水源清洁，环境净化、美化、绿化，环境卫生设施齐备，不得有黑臭水体和露天垃圾堆场。
对应履行行为与禁止行为
-/
def check_0ed34c737008_48 : Rule :=
  ⟨"责任区", "容貌整洁有序，空气清新，水源清洁，环境净化、美化、绿化，环境卫生设施齐备", "有黑臭水体和露天垃圾堆场"⟩
theorem rule_0ed34c737008_48 (e : Evidence) :
    (review check_0ed34c737008_48 e = .bothMet ↔
      e.scope check_0ed34c737008_48.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0ed34c737008_48.required = .yes ∧ e.occurred check_0ed34c737008_48.forbidden = .no) ∧
    (review check_0ed34c737008_48 e = .bothFailed ↔
      e.scope check_0ed34c737008_48.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0ed34c737008_48.required = .no ∧ e.occurred check_0ed34c737008_48.forbidden = .yes) :=
  outcomes check_0ed34c737008_48 e
example : tests check_0ed34c737008_48 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
