import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第二十二条（节选）　提倡公民主动学习健康知识，提高健康素养，养成文明健康绿色环保的生活方式，遵守下列公共卫生文明行为规范要求：（一）爱护公共环境，不随地吐痰、便溺，不乱扔垃圾；（二）呼吸道有不适症状时佩戴口罩，咳嗽、打喷嚏应当遮掩口鼻；（三）合理膳食，用餐使用公筷公勺，杜绝浪费食物；（四）注意个人卫生，坚持科学运动；（五）其他维护公共卫生的文明行为规范要求。
按项核对政策支持
-/
def check_872408d1a3ee_22 : Rule :=
  ⟨"提倡公民主动学习健康知识，提高健康素养，养成文明健康绿色环保的生活方式，遵守下列公共卫生文明行为规范要求：", .support, ["爱护公共环境，不随地吐痰、便溺，不乱扔垃圾", "呼吸道有不适症状时佩戴口罩，咳嗽、打喷嚏应当遮掩口鼻", "合理膳食，用餐使用公筷公勺，杜绝浪费食物", "注意个人卫生，坚持科学运动", "其他维护公共卫生的文明行为规范要求"]⟩
theorem rule_872408d1a3ee_22 (i : Nat) (e : Evidence) :
    review check_872408d1a3ee_22 i e = positive check_872408d1a3ee_22.mode ↔
    e.scope check_872408d1a3ee_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_872408d1a3ee_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_872408d1a3ee_22 i e
example : tests check_872408d1a3ee_22 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
