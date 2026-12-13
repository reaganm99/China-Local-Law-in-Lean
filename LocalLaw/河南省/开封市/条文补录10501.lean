import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第三十四条（节选）　违反本条例规定的行为，法律法规已经规定法律责任的，依照其规定执行。
有外部责任规定时转引
-/
def check_07ae270b0e0c_34 : Rule :=
  ⟨"违反本条例规定的行为", "法律法规", "已经规定法律责任的", "依照其规定执行", none⟩
theorem rule_07ae270b0e0c_34 (e : Evidence) (action : String) :
    (review check_07ae270b0e0c_34 e = .refer check_07ae270b0e0c_34.referral ↔
      ready check_07ae270b0e0c_34 e ∧ e.provision check_07ae270b0e0c_34.sources check_07ae270b0e0c_34.criterion = .yes) ∧
    (review check_07ae270b0e0c_34 e = .applyLocal action ↔ ready check_07ae270b0e0c_34 e ∧
      e.provision check_07ae270b0e0c_34.sources check_07ae270b0e0c_34.criterion = .no ∧
      ∃ c, check_07ae270b0e0c_34.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_07ae270b0e0c_34 e action
example : tests check_07ae270b0e0c_34 =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .unspecified, .unspecified, .unspecified] := by rfl

end LocalLaw.Supplement
