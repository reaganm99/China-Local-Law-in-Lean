import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已经有规定的，按照法律、法规的规定予以处罚。
有外部责任规定时转引
-/
def check_766cd8f4d8c7_45 : Rule :=
  ⟨"违反本条例规定的行为", "法律、法规", "已经有规定的", "按照法律、法规的规定予以处罚", none⟩
theorem rule_766cd8f4d8c7_45 (e : Evidence) (action : String) :
    (review check_766cd8f4d8c7_45 e = .refer check_766cd8f4d8c7_45.referral ↔
      ready check_766cd8f4d8c7_45 e ∧ e.provision check_766cd8f4d8c7_45.sources check_766cd8f4d8c7_45.criterion = .yes) ∧
    (review check_766cd8f4d8c7_45 e = .applyLocal action ↔ ready check_766cd8f4d8c7_45 e ∧
      e.provision check_766cd8f4d8c7_45.sources check_766cd8f4d8c7_45.criterion = .no ∧
      ∃ c, check_766cd8f4d8c7_45.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_766cd8f4d8c7_45 e action
example : tests check_766cd8f4d8c7_45 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
