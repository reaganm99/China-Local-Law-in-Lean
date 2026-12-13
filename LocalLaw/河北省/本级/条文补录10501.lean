import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第六十七条（节选）　违反本条例规定的其他行为，法律、行政法规已经规定法律责任的，适用其规定。
有外部责任规定时转引
-/
def check_e6bc2931737d_67 : Rule :=
  ⟨"违反本条例规定的其他行为", "法律、行政法规", "已经规定法律责任的", "适用其规定", none⟩
theorem rule_e6bc2931737d_67 (e : Evidence) (action : String) :
    (review check_e6bc2931737d_67 e = .refer check_e6bc2931737d_67.referral ↔
      ready check_e6bc2931737d_67 e ∧ e.provision check_e6bc2931737d_67.sources check_e6bc2931737d_67.criterion = .yes) ∧
    (review check_e6bc2931737d_67 e = .applyLocal action ↔ ready check_e6bc2931737d_67 e ∧
      e.provision check_e6bc2931737d_67.sources check_e6bc2931737d_67.criterion = .no ∧
      ∃ c, check_e6bc2931737d_67.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_e6bc2931737d_67 e action
example : tests check_e6bc2931737d_67 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
