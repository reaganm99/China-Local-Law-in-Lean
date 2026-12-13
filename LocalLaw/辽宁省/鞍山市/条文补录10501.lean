import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第三十七条（节选）　违反本条例的其他行为，相关法律、法规已有规定的，依照其规定处理。
有外部责任规定时转引
-/
def check_984b0df7da74_37 : Rule :=
  ⟨"违反本条例的其他行为", "相关法律、法规", "已有规定的", "依照其规定处理", none⟩
theorem rule_984b0df7da74_37 (e : Evidence) (action : String) :
    (review check_984b0df7da74_37 e = .refer check_984b0df7da74_37.referral ↔
      ready check_984b0df7da74_37 e ∧ e.provision check_984b0df7da74_37.sources check_984b0df7da74_37.criterion = .yes) ∧
    (review check_984b0df7da74_37 e = .applyLocal action ↔ ready check_984b0df7da74_37 e ∧
      e.provision check_984b0df7da74_37.sources check_984b0df7da74_37.criterion = .no ∧
      ∃ c, check_984b0df7da74_37.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_984b0df7da74_37 e action
example : tests check_984b0df7da74_37 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
