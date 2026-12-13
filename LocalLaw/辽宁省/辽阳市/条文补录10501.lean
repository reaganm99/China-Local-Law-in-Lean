import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第四十二条（节选）　违反本条例规定，法律、法规有处理规定的，从其规定。
有外部责任规定时转引
-/
def check_83e6d764a761_42 : Rule :=
  ⟨"违反本条例规定", "法律、法规", "有处理规定的", "从其规定", none⟩
theorem rule_83e6d764a761_42 (e : Evidence) (action : String) :
    (review check_83e6d764a761_42 e = .refer check_83e6d764a761_42.referral ↔
      ready check_83e6d764a761_42 e ∧ e.provision check_83e6d764a761_42.sources check_83e6d764a761_42.criterion = .yes) ∧
    (review check_83e6d764a761_42 e = .applyLocal action ↔ ready check_83e6d764a761_42 e ∧
      e.provision check_83e6d764a761_42.sources check_83e6d764a761_42.criterion = .no ∧
      ∃ c, check_83e6d764a761_42.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_83e6d764a761_42 e action
example : tests check_83e6d764a761_42 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
